from pathlib import Path

def main():
    from playwright.sync_api import sync_playwright

    with sync_playwright() as pw:
        browser = pw.chromium.launch()
        page = browser.new_page()
        page.goto(Path(__file__).with_name("index.html").resolve().as_uri())
        def check(n):
            assert page.locator("#detail tr").count() == (n+1 if n else 0)
            assert page.evaluate("""() => {
              const num=s=>Number(s.replace(/[^0-9]/g,''));
              const total=num(el('total').textContent);
              return ['#chart article','#pivot tr td:last-child','#detail tr td:last-child']
                .every(q=>[...document.querySelectorAll(q)].reduce((s,c)=>s+num(c.textContent),0)===total)
            }""")
        check(36)
        page.select_option('#area','Nord')
        page.select_option('#linea','Hardware')
        check(6)
        before=page.inner_text('main').split('Dettaglio')[0]
        page.select_option('#local','Assente')
        assert page.locator('#detail td').count()==5
        assert page.inner_text('main').split('Dettaglio')[0]==before
        page.select_option('#local','')
        page.select_option('#agente','Assente')
        check(1)
        page.fill('#from','2026-01-10')
        page.fill('#to','2026-01-10')
        check(1)
        page.select_option('#area','Sud')
        check(0)
        page.fill('#from','2026-02-10')
        check(0)
        assert 'non valido' in page.inner_text('#status')
        page.click('button')
        page.wait_for_selector('#detail td')
        check(36)
        page.select_option('#area','Nord')
        check(12)
        page.select_option('#area','')
        check(36)
        browser.close()


if __name__ == "__main__":
    main()
