# ChangLog

預覽站 [bct-guideline-preview](https://ginny-chang.github.io/bct-guideline-preview/) 的更新紀錄。新的在上面。

## 2026-12-23

SEO

- 每一頁都有自己的標題、描述和標準網址（canonical）。案例頁標題統一成「名稱 · Case Study | BCT Taipei」。
- 新增 `sitemap.xml` 和 `robots.txt`。之後新增頁面時，網址也要加進 `sitemap.xml`。
- 首頁加上公司結構化資料，其他頁加上麵包屑結構化資料。
- 首頁和 `/life/` 的預設語言標記改成英文，和實際顯示的內容一致。
- `clay-world-b.html` 和 `work/Claude/BCT Taipei Dark.html` 不再讓搜尋引擎收錄。
- 刪掉 6 個案例頁裡看不見的舊頁尾，裡面是舊信箱和失效連結。

服務卡

- 桌機「Let's take it」後面的小卡會在字型載入後重新對準句子裡的位置，不再壓到 from。

藍色

- 畫面上的 Deepsea `#0042B7` 全部改成 BCT Blue `#0092D7`，包含小標、按鈕、CTA 區塊、漸層和色塊。

小標

- 灰色小標從 Charcoal `#3B4144` 改成較淺的 `#5D6673`，包含 The solution 和 Design & UX。
- Drug Review 的 Design principle 改回 mint，What changed for reviewers 改回 coral。Dynamic Cycling Fit 的 Technology 改回頁面的 lime。

Tablet 768

- Case study 和 Design Team 在 900px 以下改成選單。DataLake 的 Contact us 不再被裁掉。
- 首頁和 `/life/` 在 1100px 以下改成圖在上、文字在下。故事標題改成一行，不再一個單字一行。
- Design Team 在 768px 改用手機版 What we do 和 How we work。
- 首頁「to production」、DataLake「Manufacturer」、eShipping「Efficiency」不再單獨佔一行。
- Custom Bike 平板和手機的主視覺改成看得到右側價格卡。桌機創新標題加寬，不再讓 Efficient 單獨一行。
- 手機和桌機上仍會一個單字一行的標題已改過，包含 DataLake、Account System、Middle Platform、FLIR、Dynamic Cycling Fit。

12/22 重測

- 首頁在 768 和 1024 不再橫向溢出。產品圖改由比例決定高度。首頁導覽在 900px 以下改成選單，Contact us 不再被裁掉。
- Design Team 手機版 How we work：每一步停在畫面中間，滑過一半才換到下一步。停在兩步之間時，標題不會被裁掉。
- 手機版案例卡的英文說明改成最多三行。
- `/life/` 場景名稱不再被 CSS 改成全大寫。
- 首頁產品小標、Design Team 的 UX Research 和 Usability Testing、Middle Platform 的 Middle platform 改成 Deepsea。
- Drug Review、Middle Platform、Dynamic Cycling Fit 的灰色小標改成 Charcoal。
- Design Team 手機版 What we do 的 tab 改成 16px，點擊高度至少 44px。標題維持 22px。
- Design Team 捲動後的頁首改成不透明的 `#FAF8F5`。

## 2026-12-22

How we work

- 第一個 Insight 停在中間時改回不透明。外層畫布會在這一步出現前淡入完成，不再整塊變淡。
- 拿掉每一步停住的效果。四個步驟跟著滑動往左走，不再停頓。
- 藍色標籤維持 BCT Blue。

Case study 頁首

- 每個畫面的 Header 背景改成和該畫面的背景色一樣，往回滑時內容不會再從頁首透出來。

`9321a92` 套用 12/21 design review

- Design Team 手機版：What we do 圖裡的示意字改回原本大小，避免超出框或疊在一起。
- Design Team 手機版：How we work 仍往左滑，停下來時每一步停在中間；最後的 Verify 留在畫面上。
- 首頁服務卡在視窗寬度改變後會重新排列，不再偏出白框。
- 小字對比：Contact 按鈕和目前的導覽維持 BCT Blue。Middle Platform 的 After、Middle platform、01–04 改成 Deepsea。Custom Bike 深色底上的小標籤改成 `#C2F1FF`。Design Team 藍色標籤維持 BCT Blue。
- `/life/` 頁首改成和頁面一樣的 `#FAF8F5`，場景名稱改成 sentence case。
- 8 個 case study 的導覽改成「Case studies」「Contact us」。
- eShipping、DataLake、Account System、Dynamic Cycling Fit 的頁首改成不透明。

## 2026-12-21

- `7e24d0c` What we do 的圖片改回正方形卡片，左右不再被裁掉。
- `a4c2a57` 拿掉 How we work 手機版的步驟圓點。
- `777e641` What we do 手機版改成底線 tab，選中的名稱不再重複出現在下方。
- `60d3d32` How we work 手機版改成由中間往左滑。
- `7cf975b` How we work 的標籤恢復散落，超出畫面也可以。
- `4372e13` What we do 手機版改成 tab：標題、內文，圖片在最下面。How we work 維持一次一個步驟。
- `2b81946` 發布 case study 的版面修正。

## 2026-12-18

- `c5c506c` 發布最新的 guideline review。

## 2026-12-16

- `7e98316` 第一次發布 2026 guideline 預覽站。
