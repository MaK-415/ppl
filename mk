<!DOCTYPE html>
<html lang="zh-Hant-TW">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0, viewport-fit=cover" />
  <meta name="theme-color" content="#1D4ED8" />
  <meta name="apple-mobile-web-app-capable" content="yes" />
  <meta name="apple-mobile-web-app-status-bar-style" content="default" />
  <meta name="apple-mobile-web-app-title" content="Writing Lab" />
  <title>English Writing Lab — 個人英文作文 AI 學習網站</title>

  <!-- Tailwind CSS CDN -->
  <script src="https://cdn.tailwindcss.com"></script>
  <script>
    tailwind.config = {
      theme: {
        extend: {
          fontFamily: {
            sans: ['Inter', '"Noto Sans TC"', '-apple-system', 'BlinkMacSystemFont', 'sans-serif'],
          },
          colors: {
            ice: '#F4F7FB',
            academic: {
              50: '#EFF6FF',
              100: '#DBEAFE',
              500: '#2563EB',
              600: '#1D4ED8',
              700: '#1E40AF',
            }
          }
        }
      }
    };
  </script>

  <!-- Google Fonts: Inter + Noto Sans TC -->
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Noto+Sans+TC:wght@400;500;600;700&display=swap" rel="stylesheet" />

  <style>
    /* 基礎樣式與 iPhone Safari 最佳化 */
    :root {
      --safe-bottom: env(safe-area-inset-bottom, 0px);
      --safe-top: env(safe-area-inset-top, 0px);
    }

    html, body {
      background-color: #F4F7FB;
      color: #0F172A;
      font-family: 'Inter', 'Noto Sans TC', -apple-system, BlinkMacSystemFont, sans-serif;
      -webkit-tap-highlight-color: transparent;
      overflow-x: hidden;
    }

    /* 關鍵：防止 iOS Safari 點擊輸入框時自動放大畫面 (必須 >= 16px) */
    input, textarea, select {
      font-size: 16px !important;
      line-height: 1.5;
    }

    /* 確保所有互動元件符合 44px 單手觸控標準 */
    .touch-target {
      min-height: 44px;
    }

    /* 底部導覽列安全區域適配 */
    .bottom-nav-safe {
      padding-bottom: calc(0.35rem + var(--safe-bottom));
    }

    .main-content-safe {
      padding-bottom: calc(6.5rem + var(--safe-bottom));
    }

    /* 隱藏水平捲動條但保留滑動手勢 */
    .no-scrollbar::-webkit-scrollbar {
      display: none;
    }
    .no-scrollbar {
      -ms-overflow-style: none;
      scrollbar-width: none;
    }

    /* 柔和卡片陰影 */
    .academic-card {
      background: #FFFFFF;
      border: 1px solid #E2E8F0;
      border-radius: 16px;
      box-shadow: 0 2px 8px rgba(15, 23, 42, 0.03);
    }
  </style>
</head>
<body class="min-h-screen antialiased selection:bg-blue-100 selection:text-blue-900">

  <!-- 頂部固定導覽列 -->
  <header class="sticky top-0 z-30 bg-white/95 backdrop-blur-md border-b border-slate-200">
    <div class="max-w-2xl mx-auto px-4 py-3 flex items-center justify-between gap-2">
      <div class="flex items-center gap-2.5 min-w-0">
        <div class="w-9 h-9 rounded-xl bg-blue-700 text-white flex items-center justify-center shrink-0 shadow-sm">
          <!-- 鋼筆/寫作圖示 -->
          <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M16.862 4.487l1.687-1.688a1.875 1.875 0 112.652 2.652L10.582 16.07a4.5 4.5 0 01-1.897 1.13L6 18l.8-2.685a4.5 4.5 0 011.13-1.897l8.932-8.931zm0 0L19.5 7.125M18 14v4.75A2.25 2.25 0 0115.75 21H5.25A2.25 2.25 0 013 18.75V8.25A2.25 2.25 0 015.25 6H10" />
          </svg>
        </div>
        <div class="min-w-0">
          <h1 class="text-base font-bold text-slate-900 truncate leading-tight">English Writing Lab</h1>
          <p class="text-[11px] text-slate-500 truncate">學測英文作文 · 個人本機學習庫</p>
        </div>
      </div>

      <!-- 系統狀態指示膠囊 -->
      <div class="flex items-center gap-1.5 shrink-0">
        <span id="header-ai-badge" class="inline-flex items-center gap-1 px-2.5 py-1 rounded-full text-[11px] font-medium bg-slate-100 text-slate-600 border border-slate-200">
          <span class="w-1.5 h-1.5 rounded-full bg-slate-400"></span>
          AI 未載入
        </span>
        <span id="header-db-badge" class="inline-flex items-center gap-1 px-2.5 py-1 rounded-full text-[11px] font-medium bg-blue-50 text-blue-700 border border-blue-200">
          本機儲存
        </span>
      </div>
    </div>
  </header>

  <!-- 主內容區塊 -->
  <main id="app-main" class="max-w-2xl mx-auto px-4 pt-4 main-content-safe">
    <!-- 由 JavaScript 動態渲染目前分頁內容 -->
    <div class="academic-card p-8 text-center text-slate-500">
      正在初始化本機資料庫...
    </div>
  </main>

  <!-- 底部單手操作導覽列 (5大核心分頁) -->
  <nav aria-label="主要導覽" class="fixed bottom-0 inset-x-0 z-40 bg-white/95 backdrop-blur-md border-t border-slate-200 bottom-nav-safe">
    <div class="max-w-2xl mx-auto grid grid-cols-5 px-1 pt-1">
      <button type="button" data-tab="dashboard" class="nav-btn touch-target flex flex-col items-center justify-center rounded-xl py-1 text-blue-700 bg-blue-50/80 transition">
        <svg class="w-5 h-5 mb-0.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M2.25 12l8.954-8.955c.44-.439 1.152-.439 1.591 0L21.75 12M4.5 9.75v10.125c0 .621.504 1.125 1.125 1.125H9.75v-4.875c0-.621.504-1.125 1.125-1.125h2.25c.621 0 1.125.504 1.125 1.125V21h4.125c.621 0 1.125-.504 1.125-1.125V9.75M8.25 21h8.25" />
        </svg>
        <span class="text-[11px] font-semibold">首頁</span>
      </button>

      <button type="button" data-tab="import" class="nav-btn touch-target flex flex-col items-center justify-center rounded-xl py-1 text-slate-500 hover:text-slate-900 transition">
        <svg class="w-5 h-5 mb-0.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M6.827 6.175A2.31 2.31 0 015.186 7.23c-.38.054-.757.112-1.134.175C2.999 7.58 2.25 8.507 2.25 9.574V18a2.25 2.25 0 002.25 2.25h15A2.25 2.25 0 0021.75 18V9.574c0-1.067-.75-1.994-1.802-2.169a47.865 47.865 0 00-1.134-.175 2.31 2.31 0 01-1.64-1.055l-.822-1.316a2.192 2.192 0 00-1.736-1.039 48.774 48.774 0 00-5.232 0 2.192 2.192 0 00-1.736 1.039l-.821 1.316z" />
          <path stroke-linecap="round" stroke-linejoin="round" d="M16.5 12.75a4.5 4.5 0 11-9 0 4.5 4.5 0 019 0z" />
        </svg>
        <span class="text-[11px] font-medium">題本匯入</span>
      </button>

      <button type="button" data-tab="library" class="nav-btn touch-target flex flex-col items-center justify-center rounded-xl py-1 text-slate-500 hover:text-slate-900 transition">
        <svg class="w-5 h-5 mb-0.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M12 6.042A8.967 8.967 0 006 3.75c-1.052 0-2.062.18-3 .512v14.25A8.987 8.987 0 016 18c2.305 0 4.408.867 6 2.292m0-14.25a8.966 8.966 0 016-2.292c1.052 0 2.062.18 3 .512v14.25A8.987 8.987 0 0018 18a8.967 8.967 0 00-6 2.292m0-14.25v14.25" />
        </svg>
        <span class="text-[11px] font-medium">素材庫</span>
      </button>

      <button type="button" data-tab="practice" class="nav-btn touch-target flex flex-col items-center justify-center rounded-xl py-1 text-slate-500 hover:text-slate-900 transition">
        <svg class="w-5 h-5 mb-0.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M9.813 15.904L9 18.75l-.813-2.846a4.5 4.5 0 00-3.09-3.09L2.25 12l2.846-.813a4.5 4.5 0 003.09-3.09L9 5.25l.813 2.846a4.5 4.5 0 003.09 3.09L15.75 12l-2.846.813a4.5 4.5 0 00-3.09 3.09zM18.259 8.715L18 9.75l-.259-1.035a3.375 3.375 0 00-2.455-2.456L14.25 6l1.036-.259a3.375 3.375 0 002.455-2.456L18 2.25l.259 1.035a3.375 3.375 0 002.456 2.456L21.75 6l-1.035.259a3.375 3.375 0 00-2.456 2.456z" />
        </svg>
        <span class="text-[11px] font-medium">練習區</span>
      </button>

      <button type="button" data-tab="records" class="nav-btn touch-target flex flex-col items-center justify-center rounded-xl py-1 text-slate-500 hover:text-slate-900 transition">
        <svg class="w-5 h-5 mb-0.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M20.25 6.375c0 2.278-3.694 4.125-8.25 4.125S3.75 8.653 3.75 6.375m16.5 0c0-2.278-3.694-4.125-8.25-4.125S3.75 4.097 3.75 6.375m16.5 0v11.25c0 2.278-3.694 4.125-8.25 4.125s-8.25-1.847-8.25-4.125V6.375m16.5 0v3.75m-16.5-3.75v3.75m16.5 0v3.75C20.25 16.153 16.556 18 12 18s-8.25-1.847-8.25-4.125v-3.75m16.5 0c0 2.278-3.694 4.125-8.25 4.125s-8.25-1.847-8.25-4.125" />
        </svg>
        <span class="text-[11px] font-medium">紀錄備份</span>
      </button>
    </div>
  </nav>

  <!-- 全域 Toast 提示訊息 (取代 alert) -->
  <div id="toast-container" class="fixed bottom-24 inset-x-4 z-50 pointer-events-none flex flex-col items-center gap-2"></div>

  <!-- 全域確認與編輯彈窗容器 (取代 confirm) -->
  <div id="modal-root" class="fixed inset-0 z-50 hidden items-end sm:items-center justify-center bg-slate-900/50 backdrop-blur-xs p-0 sm:p-4"></div>

  <script>
    /**
     * ============================================================================
     * 0. PWA Manifest 動態註冊 (支援 HTTPS 環境下 iOS Safari「加入主畫面」)
     * ============================================================================
     */
    (function setupDynamicManifest() {
      try {
        const svgIcon = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 192 192"><rect width="192" height="192" rx="40" fill="#1D4ED8"/><text x="96" y="118" font-family="sans-serif" font-size="84" font-weight="bold" fill="#FFFFFF" text-anchor="middle">EW</text></svg>`;
        const iconUrl = 'data:image/svg+xml;charset=utf-8,' + encodeURIComponent(svgIcon);
        const manifest = {
          name: 'English Writing Lab — 個人英文作文 AI 學習網站',
          short_name: 'Writing Lab',
          description: '台灣高中生學測英文作文個人句型詞彙庫、OCR 題本分析與本機 AI 練習工具',
          start_url: './',
          display: 'standalone',
          background_color: '#F4F7FB',
          theme_color: '#1D4ED8',
          icons: [{ src: iconUrl, sizes: '192x192', type: 'image/svg+xml' }]
        };
        const blob = new Blob([JSON.stringify(manifest)], { type: 'application/manifest+json' });
        const link = document.createElement('link');
        link.rel = 'manifest';
        link.href = URL.createObjectURL(blob);
        document.head.appendChild(link);
      } catch (e) {
        // 忽略本地 file:// 協定限制
      }
    })();

    /**
     * ============================================================================
     * 1. 全域常數與學測作文主題定義
     * ============================================================================
     */
    const CATEGORIES = ['實用句型', '進階詞彙', '搭配詞', '論述技巧'];
    const MASTERY_LEVELS = ['尚未學會', '正在學習', '已掌握'];
    const GSAT_THEMES = ['科技與網路', '環境與永續', '校園與學習', '社會與文化', '健康與生活', '通用萬用'];
    const MISTAKE_TYPES = ['文法結構', '搭配詞誤用', '中式英文 (Chinglish)', '時態與語態', '單複數與冠詞', '拼字與標點'];

    // 學測作文常見議題題庫（供「學測議題論述」練習模式使用）
    const GSAT_ESSAY_PROMPTS = [
      {
        id: 'gsat-ai-learning',
        theme: '科技與網路',
        title: '高中生使用生成式 AI 輔助學習的利與弊',
        promptEn: 'Many high school students now rely on AI tools to summarize articles or draft essays. Write a short paragraph (4-6 sentences) explaining one major advantage and one potential risk of using AI in learning.',
        promptZh: '請用 4～6 句英文寫一段論述，說明高中生使用 AI 輔助學習的一項主要優點，以及一項潛在風險（例如過度依賴導致獨立思考退化）。'
      },
      {
        id: 'gsat-plastic-campus',
        theme: '環境與永續',
        title: '校園減塑與環保行動的落實',
        promptEn: 'Disposable plastic cups and takeout containers remain common on campus. Write a paragraph proposing a practical solution for students and explaining its long-term impact.',
        promptZh: '校園中一次性塑膠杯與餐盒仍相當普遍。請寫一段 4～6 句英文，提出一項學生可執行的具體減塑做法，並說明其長遠影響。'
      },
      {
        id: 'gsat-social-media',
        theme: '社會與文化',
        title: '社群媒體上的同儕比較與焦慮',
        promptEn: 'Social media often displays idealized lifestyles, causing teenagers to feel anxious or inadequate. Explain why this happens and how young people can maintain a healthy mindset.',
        promptZh: '社群媒體常展現過度美化的生活樣貌，使青少年感到焦慮或自卑。請用英文分析此現象的成因，並提出保持健康心態的建議。'
      },
      {
        id: 'gsat-sleep-health',
        theme: '健康與生活',
        title: '熬夜讀書與睡眠不足對學習效率的影響',
        promptEn: 'Many students sacrifice sleep to prepare for exams, yet they struggle to stay awake in class. Discuss why adequate sleep is essential for academic performance.',
        promptZh: '許多學生為了準備考試犧牲睡眠，卻在課堂上難以專心。請寫一段英文論述充足睡眠對學習表現的重要性。'
      },
      {
        id: 'gsat-teamwork',
        theme: '校園與學習',
        title: '分組報告與跨領域團隊合作',
        promptEn: 'Group projects often lead to conflicts when members fail to communicate effectively. Describe how students can turn disagreements into productive collaboration.',
        promptZh: '分組報告常因溝通不良引發衝突。請用英文說明學生如何將意見分歧轉化為有建設性的團隊合作。'
      }
    ];

    // 明確標記的學測精選示範素材（僅在使用者主動點擊「載入示範素材」時寫入，並可隨時一鍵清除）
    const DEMO_STARTER_MATERIALS = [
      {
        id: 'demo-pattern-1',
        isDemo: true,
        category: '實用句型',
        theme: '通用萬用',
        english: 'It is undeniable that [A] has exerted a profound influence on [B], yet we should not overlook [C].',
        pos: '',
        chinese: '無可否認地，[A] 對 [B] 產生了深遠的影響，然而我們不應忽視 [C]。',
        grammarStructure: 'It is undeniable that + S + V (讓步肯定) + , yet + S + should not overlook + N (轉折點出隱憂)',
        usageCondition: '適合放在學測作文第一段破題，或第二段正反並陳時的開頭句，展現客觀思辨能力。',
        essayContext: '科技雙面刃、社群媒體影響、AI 發展等正反議題論述。',
        paraphrase: 'While [A] plays a pivotal role in [B], its potential drawbacks merit serious attention.',
        commonMistake: '誤將 exert influence on 寫成 exert influence to；或將 overlook 誤拼為 over look。',
        exampleEn: 'It is undeniable that smartphones have exerted a profound influence on modern communication, yet we should not overlook the decline in face-to-face interaction.',
        exampleZh: '無可否認地，智慧型手機對現代溝通產生了深遠影響，然而我們不應忽視面對面互動的減少。',
        sourceBook: '示範素材（可一鍵清除）',
        sourceChapter: '學測高分破題句型',
        sourcePage: 'Demo-1',
        mastery: '尚未學會',
        createdAt: Date.now() - 50000,
        lastPracticed: null
      },
      {
        id: 'demo-pattern-2',
        isDemo: true,
        category: '實用句型',
        theme: '環境與永續',
        english: 'Only when [S + V] can we [V (原形)] and achieve sustainable development.',
        pos: '',
        chinese: '唯有當……的時候，我們才能……並達成永續發展。',
        grammarStructure: 'Only when + 副詞子句 + 助動詞 (can/will/should) + S + 原形動詞 (倒裝句型)',
        usageCondition: '用於作文結論段呼籲行動，比一般 If we..., we can... 更具強調語氣與句型變化分數。',
        essayContext: '環保減塑、節能減碳、公共議題解決方案之結論段。',
        paraphrase: 'Not until [S + V] will we be able to [V].',
        commonMistake: '忘記倒裝！錯誤寫法：Only when we take action we can protect...（必須把 can 移到 we 前面）。',
        exampleEn: 'Only when every citizen reduces plastic waste in daily life can we alleviate marine pollution and achieve sustainable development.',
        exampleZh: '唯有當每位公民在日常生活中減少塑膠垃圾時，我們才能減輕海洋污染並達成永續發展。',
        sourceBook: '示範素材（可一鍵清除）',
        sourceChapter: '結論段倒裝強調句',
        sourcePage: 'Demo-2',
        mastery: '正在學習',
        createdAt: Date.now() - 40000,
        lastPracticed: null
      },
      {
        id: 'demo-vocab-1',
        isDemo: true,
        category: '進階詞彙',
        theme: '科技與網路',
        english: 'indispensable',
        pos: 'adj. 形容詞',
        chinese: '不可或缺的、極其重要的',
        grammarStructure: 'be indispensable to + N / for + V-ing',
        usageCondition: '用來升級 basic 的 "very important" 或 "necessary"。',
        essayContext: '論述網路資源、自律能力、睡眠或團隊合作的重要性。',
        collocations: 'an indispensable part of...（……不可或缺的一部分）、become indispensable to...（對……變得不可或缺）',
        synonymsNuance: 'essential（本質上必要的，較中性）、crucial（決定性關鍵的）、vital（攸關生死的／極重要的）；indispensable 強調「少了它就無法運作」。',
        commonMistake: '拼字常漏掉中間的 s（誤拼為 indipensable）；介系詞誤用 of（正確為 indispensable to/for）。',
        exampleEn: 'Critical thinking has become an indispensable skill for high school students in the age of artificial intelligence.',
        exampleZh: '在人工智慧時代，批判性思考已成為高中生不可或缺的能力。',
        sourceBook: '示範素材（可一鍵清除）',
        sourceChapter: '學測高頻核心字彙',
        sourcePage: 'Demo-3',
        mastery: '尚未學會',
        createdAt: Date.now() - 30000,
        lastPracticed: null
      },
      {
        id: 'demo-colloc-1',
        isDemo: true,
        category: '搭配詞',
        theme: '健康與生活',
        english: 'strike a balance between A and B',
        pos: 'v. phr. 動詞片語',
        chinese: '在 A 與 B 之間取得平衡',
        grammarStructure: 'strike / maintain / achieve a healthy balance between + N1 + and + N2',
        usageCondition: '學測作文「時間管理、課業與社團、科技使用與現實生活」萬用搭配詞。',
        essayContext: '討論讀書與休閒、線上學習與實體互動、經濟發展與環境保護的平衡。',
        collocations: 'strike a delicate balance between...、maintain a work-life balance',
        synonymsNuance: '比 "make a balance" 道地得多（英文母語者不說 make a balance）。',
        commonMistake: '中式英文誤用 "make a balance" 或 "get a balance"。',
        exampleEn: 'Students must learn to strike a balance between academic studies and extracurricular activities to avoid burnout.',
        exampleZh: '學生必須學會如何在學業與課外活動之間取得平衡，以避免過度倦怠。',
        sourceBook: '示範素材（可一鍵清除）',
        sourceChapter: '高頻動詞搭配詞',
        sourcePage: 'Demo-4',
        mastery: '已掌握',
        createdAt: Date.now() - 20000,
        lastPracticed: Date.now() - 86400000
      },
      {
        id: 'demo-rhetoric-1',
        isDemo: true,
        category: '論述技巧',
        theme: '校園與學習',
        english: 'Counterargument + Rebuttal (讓步反駁法)',
        pos: '論述架構',
        chinese: '先承認對立觀點的部分合理性，再提出更強的理由反駁',
        grammarStructure: 'Admittedly, [對立觀點]. However, [己方核心論點], primarily because [原因].',
        usageCondition: '用於議論文第二段，能大幅提升論證深度與說服力，避免單向武斷。',
        essayContext: '任何正反立場選擇題（例如：是否該開放校園使用手機、是否該取消早自習）。',
        collocations: 'Admittedly, ... However, ... / While some argue that..., it is worth noting that...',
        synonymsNuance: '比單純用 "Some people think... I think..." 更具學術成熟度。',
        commonMistake: 'Admittedly 後面忘了加逗號，或反駁力道不足導致立場模糊。',
        exampleEn: 'Admittedly, studying late at night may help students finish more worksheets. However, chronic sleep deprivation impairs memory consolidation and lowers daytime focus.',
        exampleZh: '誠然，熬夜讀書或許能幫助學生寫完更多考卷。然而，長期睡眠不足會損害記憶鞏固並降低白天的專注力。',
        sourceBook: '示範素材（可一鍵清除）',
        sourceChapter: '議論文高分架構',
        sourcePage: 'Demo-5',
        mastery: '尚未學會',
        createdAt: Date.now() - 10000,
        lastPracticed: null
      }
    ];

    /**
     * ============================================================================
     * 2. 真實 IndexedDB 資料庫層 (附自動 LocalStorage 備援與 JSON 備份還原)
     * ============================================================================
     */
    const StorageEngine = {
      dbName: 'EnglishWritingLabDB',
      dbVersion: 1,
      db: null,
      useFallback: false,
      fallbackKey: 'EWL_FALLBACK_STORE_V1',

      async init() {
        return new Promise((resolve) => {
          if (!('indexedDB' in window)) {
            this.useFallback = true;
            this.updateBadge();
            resolve();
            return;
          }
          try {
            const req = indexedDB.open(this.dbName, this.dbVersion);
            req.onupgradeneeded = (event) => {
              const db = event.target.result;
              if (!db.objectStoreNames.contains('materials')) {
                db.createObjectStore('materials', { keyPath: 'id' });
              }
              if (!db.objectStoreNames.contains('sources')) {
                db.createObjectStore('sources', { keyPath: 'id' });
              }
              if (!db.objectStoreNames.contains('practiceLogs')) {
                db.createObjectStore('practiceLogs', { keyPath: 'id' });
              }
              if (!db.objectStoreNames.contains('mistakes')) {
                db.createObjectStore('mistakes', { keyPath: 'id' });
              }
            };
            req.onsuccess = (event) => {
              this.db = event.target.result;
              this.useFallback = false;
              this.updateBadge();
              resolve();
            };
            req.onerror = () => {
              this.useFallback = true;
              this.updateBadge();
              resolve();
            };
          } catch (err) {
            this.useFallback = true;
            this.updateBadge();
            resolve();
          }
        });
      },

      updateBadge() {
        const badge = document.getElementById('header-db-badge');
        if (!badge) return;
        if (this.useFallback) {
          badge.textContent = 'LocalStorage 備援';
          badge.className = 'inline-flex items-center gap-1 px-2.5 py-1 rounded-full text-[11px] font-medium bg-amber-50 text-amber-800 border border-amber-200';
        } else {
          badge.textContent = 'IndexedDB 就緒';
          badge.className = 'inline-flex items-center gap-1 px-2.5 py-1 rounded-full text-[11px] font-medium bg-blue-50 text-blue-700 border border-blue-200';
        }
      },

      _readFallback() {
        try {
          const raw = localStorage.getItem(this.fallbackKey);
          return raw ? JSON.parse(raw) : { materials: [], sources: [], practiceLogs: [], mistakes: [] };
        } catch (e) {
          return { materials: [], sources: [], practiceLogs: [], mistakes: [] };
        }
      },

      _writeFallback(data) {
        localStorage.setItem(this.fallbackKey, JSON.stringify(data));
      },

      async getAll(storeName) {
        if (this.useFallback || !this.db) {
          const all = this._readFallback();
          return Array.isArray(all[storeName]) ? all[storeName] : [];
        }
        return new Promise((resolve, reject) => {
          try {
            const tx = this.db.transaction(storeName, 'readonly');
            const store = tx.objectStore(storeName);
            const req = store.getAll();
            req.onsuccess = () => resolve(req.result || []);
            req.onerror = () => reject(req.error);
          } catch (err) {
            resolve([]);
          }
        });
      },

      async put(storeName, item) {
        if (this.useFallback || !this.db) {
          const all = this._readFallback();
          if (!all[storeName]) all[storeName] = [];
          const idx = all[storeName].findIndex(x => x.id === item.id);
          if (idx >= 0) all[storeName][idx] = item;
          else all[storeName].push(item);
          this._writeFallback(all);
          return item;
        }
        return new Promise((resolve, reject) => {
          const tx = this.db.transaction(storeName, 'readwrite');
          const store = tx.objectStore(storeName);
          const req = store.put(item);
          req.onsuccess = () => resolve(item);
          req.onerror = () => reject(req.error);
        });
      },

      async delete(storeName, id) {
        if (this.useFallback || !this.db) {
          const all = this._readFallback();
          if (all[storeName]) {
            all[storeName] = all[storeName].filter(x => x.id !== id);
            this._writeFallback(all);
          }
          return;
        }
        return new Promise((resolve, reject) => {
          const tx = this.db.transaction(storeName, 'readwrite');
          const store = tx.objectStore(storeName);
          const req = store.delete(id);
          req.onsuccess = () => resolve();
          req.onerror = () => reject(req.error);
        });
      },

      async clearStore(storeName) {
        if (this.useFallback || !this.db) {
          const all = this._readFallback();
          all[storeName] = [];
          this._writeFallback(all);
          return;
        }
        return new Promise((resolve, reject) => {
          const tx = this.db.transaction(storeName, 'readwrite');
          const store = tx.objectStore(storeName);
          const req = store.clear();
          req.onsuccess = () => resolve();
          req.onerror = () => reject(req.error);
        });
      },

      async exportAll() {
        const [materials, sources, practiceLogs, mistakes] = await Promise.all([
          this.getAll('materials'),
          this.getAll('sources'),
          this.getAll('practiceLogs'),
          this.getAll('mistakes')
        ]);
        return {
          app: 'English Writing Lab',
          schemaVersion: 1,
          exportedAt: new Date().toISOString(),
          data: { materials, sources, practiceLogs, mistakes }
        };
      },

      async importAll(payload, mode = 'merge') {
        if (!payload || !payload.data || !Array.isArray(payload.data.materials)) {
          throw new Error('JSON 檔案格式不符，請確認這是 English Writing Lab 匯出的備份檔。');
        }
        const stores = ['materials', 'sources', 'practiceLogs', 'mistakes'];
        if (mode === 'replace') {
          for (const s of stores) {
            await this.clearStore(s);
          }
        }
        let importedCount = 0;
        for (const s of stores) {
          const items = Array.isArray(payload.data[s]) ? payload.data[s] : [];
          for (const item of items) {
            if (item && item.id) {
              await this.put(s, item);
              if (s === 'materials') importedCount++;
            }
          }
        }
        return importedCount;
      },

      async getStorageStats() {
        if (navigator.storage && navigator.storage.estimate) {
          try {
            const est = await navigator.storage.estimate();
            return {
              supported: true,
              usageBytes: est.usage || 0,
              quotaBytes: est.quota || 0
            };
          } catch (e) {
            return { supported: false };
          }
        }
        return { supported: false };
      }
    };

    /**
     * ============================================================================
     * 3. 瀏覽器本機 AI 引擎管理 (Transformers.js + 誠實硬體偵測)
     * ============================================================================
     */
    const LocalAIManager = {
      status: 'unloaded', // 'unloaded' | 'loading' | 'ready' | 'error'
      selectedModel: 'HuggingFaceTB/SmolLM2-360M-Instruct',
      progressText: '',
      errorMessage: '',
      generator: null,

      models: [
        {
          id: 'HuggingFaceTB/SmolLM2-360M-Instruct',
          name: 'SmolLM2-360M-Instruct (輕量推薦)',
          size: '約 260 MB (Q4 量化)',
          license: 'Apache 2.0 授權',
          note: '記憶體需求較低，較適合 iPhone Safari 嘗試載入。'
        },
        {
          id: 'Qwen/Qwen2.5-0.5B-Instruct',
          name: 'Qwen2.5-0.5B-Instruct (雙語理解較佳)',
          size: '約 390 MB (Q4 量化)',
          license: 'Apache 2.0 授權',
          note: '中英指令理解較強，但 iPhone 需較多可用 RAM（建議 6GB+ 機型）。'
        }
      ],

      getDiagnostics() {
        const hasWebGPU = !!navigator.gpu;
        const deviceMemory = navigator.deviceMemory ? `${navigator.deviceMemory} GB` : 'Safari 隱私保護未公開';
        const cores = navigator.hardwareConcurrency || '未知';
        const ua = navigator.userAgent || '';
        const isIOS = /iPhone|iPad|iPod/.test(ua);
        const isSafari = /Safari/.test(ua) && !/CriOS|FxiOS|EdgiOS/.test(ua);
        return { hasWebGPU, deviceMemory, cores, isIOS, isSafari };
      },

      updateHeaderBadge() {
        const badge = document.getElementById('header-ai-badge');
        if (!badge) return;
        if (this.status === 'ready') {
          badge.innerHTML = `<span class="w-1.5 h-1.5 rounded-full bg-emerald-500"></span>本機 AI 就緒`;
          badge.className = 'inline-flex items-center gap-1 px-2.5 py-1 rounded-full text-[11px] font-medium bg-emerald-50 text-emerald-700 border border-emerald-200';
        } else if (this.status === 'loading') {
          badge.innerHTML = `<span class="w-1.5 h-1.5 rounded-full bg-amber-500 animate-pulse"></span>載入模型中`;
          badge.className = 'inline-flex items-center gap-1 px-2.5 py-1 rounded-full text-[11px] font-medium bg-amber-50 text-amber-800 border border-amber-200';
        } else if (this.status === 'error') {
          badge.innerHTML = `<span class="w-1.5 h-1.5 rounded-full bg-rose-500"></span>AI 受限`;
          badge.className = 'inline-flex items-center gap-1 px-2.5 py-1 rounded-full text-[11px] font-medium bg-rose-50 text-rose-700 border border-rose-200';
        } else {
          badge.innerHTML = `<span class="w-1.5 h-1.5 rounded-full bg-slate-400"></span>AI 未載入`;
          badge.className = 'inline-flex items-center gap-1 px-2.5 py-1 rounded-full text-[11px] font-medium bg-slate-100 text-slate-600 border border-slate-200';
        }
      },

      async loadModel(onUpdate) {
        if (this.status === 'loading') return;
        this.status = 'loading';
        this.errorMessage = '';
        this.progressText = '正在從 jsDelivr 載入 Transformers.js 推論引擎...';
        this.updateHeaderBadge();
        if (onUpdate) onUpdate();

        try {
          const transformers = await import('https://cdn.jsdelivr.net/npm/@huggingface/transformers@3.1.2');
          const { pipeline, env } = transformers;
          env.allowLocalModels = false;
          env.useBrowserCache = true;

          const diag = this.getDiagnostics();
          const device = diag.hasWebGPU ? 'webgpu' : 'wasm';

          this.progressText = `偵測到推論後端：${device.toUpperCase()}，開始下載模型權重...`;
          if (onUpdate) onUpdate();

          this.generator = await pipeline('text-generation', this.selectedModel, {
            dtype: 'q4',
            device: device,
            progress_callback: (info) => {
              if (info.status === 'progress' && info.file) {
                const pct = info.progress ? Math.round(info.progress) : 0;
                this.progressText = `下載中：${info.file} (${pct}%)`;
                if (onUpdate) onUpdate();
              } else if (info.status === 'initiate') {
                this.progressText = `準備檔案：${info.file || ''}`;
                if (onUpdate) onUpdate();
              } else if (info.status === 'ready') {
                this.progressText = '模型載入完成！';
                if (onUpdate) onUpdate();
              }
            }
          });

          this.status = 'ready';
          this.progressText = `已載入 ${this.selectedModel.split('/')[1]} (${device.toUpperCase()})`;
          this.updateHeaderBadge();
          if (onUpdate) onUpdate();
          showToast('本機 AI 模型載入成功！', 'success');
        } catch (err) {
          console.error('Local AI Load Error:', err);
          this.status = 'error';
          this.generator = null;
          this.errorMessage = `載入失敗：${err?.message || '瀏覽器記憶體不足或網路中斷'}。iPhone Safari 若超出分頁記憶體上限會中斷載入，建議改用下方「複製零記憶體提示詞」或手動整理素材。`;
          this.updateHeaderBadge();
          if (onUpdate) onUpdate();
        }
      },

      async unloadModel(onUpdate) {
        try {
          if (this.generator && typeof this.generator.dispose === 'function') {
            await this.generator.dispose();
          }
        } catch (e) {}
        this.generator = null;
        this.status = 'unloaded';
        this.progressText = '';
        this.errorMessage = '';
        this.updateHeaderBadge();
        if (onUpdate) onUpdate();
        showToast('已釋放本機 AI 模型記憶體', 'info');
      },

      async runInference(systemPrompt, userPrompt) {
        if (this.status !== 'ready' || !this.generator) {
          throw new Error('本機模型尚未載入。');
        }
        const messages = [
          { role: 'system', content: systemPrompt },
          { role: 'user', content: userPrompt }
        ];
        const output = await this.generator(messages, {
          max_new_tokens: 260,
          temperature: 0.4,
          do_sample: true
        });
        const generated = output?.[0]?.generated_text;
        if (Array.isArray(generated)) {
          const lastMsg = generated[generated.length - 1];
          return lastMsg?.content || '';
        }
        return String(generated || '');
      }
    };

    /**
     * ============================================================================
     * 4. OCR (Tesseract.js) 與 PDF (PDF.js) 隨需動態載入模組
     * ============================================================================
     */
    const DocumentExtractor = {
      tesseractLoaded: false,
      pdfjsLoaded: false,

      loadScript(src) {
        return new Promise((resolve, reject) => {
          if (document.querySelector(`script[src="${src}"]`)) {
            resolve();
            return;
          }
          const s = document.createElement('script');
          s.src = src;
          s.async = true;
          s.onload = () => resolve();
          s.onerror = () => reject(new Error(`無法載入外部函式庫：${src}`));
          document.head.appendChild(s);
        });
      },

      async runImageOCR(file, onProgress) {
        if (!this.tesseractLoaded) {
          onProgress('正在下載 Tesseract.js OCR 引擎 (首次約需數秒)...', 5);
          await this.loadScript('https://cdn.jsdelivr.net/npm/tesseract.js@5/dist/tesseract.min.js');
          this.tesseractLoaded = true;
        }
        onProgress('正在初始化英文辨識模型 (eng)...', 15);
        const worker = await window.Tesseract.createWorker('eng', 1, {
          logger: (m) => {
            if (m.status === 'recognizing text') {
              const pct = 20 + Math.round((m.progress || 0) * 75);
              onProgress(`辨識文字中... ${Math.round((m.progress || 0) * 100)}%`, pct);
            } else if (m.status) {
              onProgress(`OCR 狀態：${m.status}`, 20);
            }
          }
        });
        try {
          const ret = await worker.recognize(file);
          onProgress('辨識完成！請檢查並修正下方文字。', 100);
          return ret?.data?.text || '';
        } finally {
          // 關鍵：辨識完立即釋放 Worker 記憶體，避免 iPhone Safari 崩潰
          await worker.terminate();
        }
      },

      async extractPdfText(file, pageInputStr, onProgress) {
        if (!this.pdfjsLoaded) {
          onProgress('正在載入 PDF.js 解析引擎...');
          await this.loadScript('https://cdnjs.cloudflare.com/ajax/libs/pdf.js/3.11.174/pdf.min.js');
          window.pdfjsLib.GlobalWorkerOptions.workerSrc = 'https://cdnjs.cloudflare.com/ajax/libs/pdf.js/3.11.174/pdf.worker.min.js';
          this.pdfjsLoaded = true;
        }
        onProgress('正在讀取 PDF 檔案...');
        const arrayBuffer = await file.arrayBuffer();
        const pdf = await window.pdfjsLib.getDocument({ data: arrayBuffer }).promise;
        const totalPages = pdf.numPages;

        // 解析使用者指定的頁碼（預設第 1 頁，最多一次擷取 5 頁以保護手機效能）
        let targetPages = [1];
        if (pageInputStr && pageInputStr.trim()) {
          const parsed = pageInputStr
            .split(/[,，\s-]+/)
            .map(n => parseInt(n, 10))
            .filter(n => !isNaN(n) && n >= 1 && n <= totalPages);
          if (parsed.length > 0) {
            targetPages = [...new Set(parsed)].slice(0, 5);
          }
        }

        let extractedAll = [];
        for (const pNum of targetPages) {
          onProgress(`正在擷取第 ${pNum} / ${totalPages} 頁文字...`);
          const page = await pdf.getPage(pNum);
          const content = await page.getTextContent();
          const pageText = content.items.map(item => item.str).join(' ').replace(/\s+/g, ' ').trim();
          if (pageText) {
            extractedAll.push(`[Page ${pNum}]\n${pageText}`);
          }
        }

        const joined = extractedAll.join('\n\n').trim();
        return {
          totalPages,
          targetPages,
          text: joined,
          isLikelyScanned: joined.replace(/\[Page \d+\]/g, '').trim().length < 20
        };
      }
    };

    /**
     * ============================================================================
     * 5. 全域應用程式狀態 (AppState)
     * ============================================================================
     */
    const AppState = {
      activeTab: 'dashboard', // 'dashboard' | 'import' | 'library' | 'practice' | 'records'
      materials: [],
      sources: [],
      practiceLogs: [],
      mistakes: [],

      // Tab 2: 題本匯入狀態
      importState: {
        inputMode: 'paste', // 'paste' | 'ocr' | 'pdf'
        sourceBook: '',
        sourceChapter: '',
        sourcePage: '',
        pdfTargetPages: '1',
        rawText: '',
        statusMsg: '',
        statusType: 'info', // 'info' | 'warn' | 'error' | 'success'
        progressPct: 0,
        sentences: [],
        selectedSentenceIdx: -1,
        aiDraftOutput: '',
        aiBusy: false,
        // 建檔表單狀態
        form: {
          category: '實用句型',
          theme: '通用萬用',
          english: '',
          pos: '',
          chinese: '',
          grammarStructure: '',
          usageCondition: '',
          essayContext: '',
          paraphrase: '',
          collocations: '',
          synonymsNuance: '',
          commonMistake: '',
          exampleEn: '',
          exampleZh: '',
          mastery: '尚未學會'
        }
      },

      // Tab 3: 素材庫篩選狀態
      libraryState: {
        searchQuery: '',
        filterCategory: '全部',
        filterMastery: '全部',
        filterTheme: '全部',
        expandedIds: {}
      },

      // Tab 4: 英文練習區狀態
      practiceState: {
        mode: '中翻英', // '中翻英' | '句型改寫' | '詞彙搭配填空' | '主題造句' | '學測議題論述' | '素材庫組合寫作'
        currentQuestion: null,
        userAnswer: '',
        showHint: false,
        submitted: false,
        aiFeedback: '',
        aiChecking: false
      }
    };

    /**
     * ============================================================================
     * 6. 通用工具函式 (Toast, Confirm Modal, Clipboard, HTML Escape)
     * ============================================================================
     */
    function escapeHtml(str) {
      if (str === null || str === undefined) return '';
      return String(str)
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;')
        .replace(/'/g, '&#39;');
    }

    function generateId(prefix = 'item') {
      return `${prefix}-${Date.now()}-${Math.random().toString(36).slice(2, 7)}`;
    }

    function formatDate(ts) {
      if (!ts) return '尚未練習';
      const d = new Date(ts);
      const y = d.getFullYear();
      const m = String(d.getMonth() + 1).padStart(2, '0');
      const day = String(d.getDate()).padStart(2, '0');
      const hh = String(d.getHours()).padStart(2, '0');
      const mm = String(d.getMinutes()).padStart(2, '0');
      return `${y}/${m}/${day} ${hh}:${mm}`;
    }

    function showToast(message, type = 'info') {
      const container = document.getElementById('toast-container');
      if (!container) return;
      const colors = {
        success: 'bg-emerald-700 text-white',
        error: 'bg-rose-700 text-white',
        warn: 'bg-amber-600 text-white',
        info: 'bg-slate-800 text-white'
      };
      const el = document.createElement('div');
      el.className = `${colors[type] || colors.info} px-4 py-2.5 rounded-full text-sm font-medium shadow-lg max-w-sm text-center transition-opacity duration-300`;
      el.textContent = message;
      container.appendChild(el);
      setTimeout(() => {
        el.style.opacity = '0';
        setTimeout(() => el.remove(), 300);
      }, 2600);
    }

    // 遵照系統規範：使用 document.execCommand('copy') 確保 Safari / iFrame 皆可複製
    function copyTextToClipboard(text, successMsg = '已複製到剪貼簿') {
      try {
        const ta = document.createElement('textarea');
        ta.value = text;
        ta.style.position = 'fixed';
        ta.style.left = '-9999px';
        ta.style.top = '0';
        document.body.appendChild(ta);
        ta.focus();
        ta.select();
        const ok = document.execCommand('copy');
        document.body.removeChild(ta);
        if (ok) {
          showToast(successMsg, 'success');
        } else {
          showToast('複製失敗，請手動選取文字複製', 'warn');
        }
      } catch (e) {
        showToast('複製失敗，請手動選取文字複製', 'warn');
      }
    }

    function closeModal() {
      const root = document.getElementById('modal-root');
      if (root) {
        root.classList.add('hidden');
        root.classList.remove('flex');
        root.innerHTML = '';
      }
    }

    function showConfirm({ title, message, confirmText = '確認執行', danger = false, onConfirm }) {
      const root = document.getElementById('modal-root');
      if (!root) return;
      root.innerHTML = `
        <div class="bg-white w-full sm:max-w-md rounded-t-2xl sm:rounded-2xl p-5 shadow-xl border border-slate-200 animate-fade-in">
          <h3 class="text-lg font-bold text-slate-900 mb-2">${escapeHtml(title)}</h3>
          <p class="text-sm text-slate-600 leading-relaxed mb-5">${escapeHtml(message)}</p>
          <div class="grid grid-cols-2 gap-3">
            <button type="button" id="modal-cancel-btn" class="touch-target rounded-xl border border-slate-300 bg-white text-slate-700 font-semibold text-sm active:bg-slate-100">
              取消
            </button>
            <button type="button" id="modal-confirm-btn" class="touch-target rounded-xl ${danger ? 'bg-rose-600 hover:bg-rose-700' : 'bg-blue-700 hover:bg-blue-800'} text-white font-semibold text-sm">
              ${escapeHtml(confirmText)}
            </button>
          </div>
        </div>
      `;
      root.classList.remove('hidden');
      root.classList.add('flex');
      document.getElementById('modal-cancel-btn').onclick = closeModal;
      document.getElementById('modal-confirm-btn').onclick = async () => {
        closeModal();
        if (onConfirm) await onConfirm();
      };
    }

    async function reloadAllData() {
      const [materials, sources, practiceLogs, mistakes] = await Promise.all([
        StorageEngine.getAll('materials'),
        StorageEngine.getAll('sources'),
        StorageEngine.getAll('practiceLogs'),
        StorageEngine.getAll('mistakes')
      ]);
      AppState.materials = materials.sort((a, b) => (b.createdAt || 0) - (a.createdAt || 0));
      AppState.sources = sources.sort((a, b) => (b.createdAt || 0) - (a.createdAt || 0));
      AppState.practiceLogs = practiceLogs.sort((a, b) => (b.practicedAt || 0) - (a.practicedAt || 0));
      AppState.mistakes = mistakes.sort((a, b) => (b.createdAt || 0) - (a.createdAt || 0));
    }

    function switchTab(tabName) {
      AppState.activeTab = tabName;
      document.querySelectorAll('.nav-btn').forEach(btn => {
        const isTarget = btn.dataset.tab === tabName;
        btn.className = isTarget
          ? 'nav-btn touch-target flex flex-col items-center justify-center rounded-xl py-1 text-blue-700 bg-blue-50/80 transition font-semibold'
          : 'nav-btn touch-target flex flex-col items-center justify-center rounded-xl py-1 text-slate-500 hover:text-slate-900 transition font-medium';
      });
      window.scrollTo({ top: 0, behavior: 'smooth' });
      renderApp();
    }

    /**
     * ============================================================================
     * 7. 分頁一：首頁與學習儀表板 (Dashboard)
     * ============================================================================
     */
    function renderDashboard() {
      const mats = AppState.materials;
      const patternCount = mats.filter(m => m.category === '實用句型' || m.category === '論述技巧').length;
      const vocabCount = mats.filter(m => m.category === '進階詞彙' || m.category === '搭配詞').length;
      const masteredCount = mats.filter(m => m.mastery === '已掌握').length;
      const masteryPct = mats.length > 0 ? Math.round((masteredCount / mats.length) * 100) : 0;
      const practiceCount = AppState.practiceLogs.length;

      const demoItems = mats.filter(m => m.isDemo);
      const reviewQueue = mats
        .filter(m => m.mastery !== '已掌握')
        .sort((a, b) => (a.mastery === '尚未學會' ? -1 : 1));

      return `
        <div class="space-y-4">
          <!-- 學習數據總覽卡片 -->
          <section class="academic-card p-4">
            <div class="flex items-center justify-between mb-3">
              <div>
                <h2 class="text-base font-bold text-slate-900">學測英文作文儀表板</h2>
                <p class="text-xs text-slate-500">累積個人可用句型，並透過主動輸出檢驗精熟度</p>
              </div>
              <span class="px-2.5 py-1 rounded-lg bg-blue-50 text-blue-700 text-xs font-bold">
                精熟度 ${masteryPct}%
              </span>
            </div>

            <div class="grid grid-cols-2 gap-2.5">
              <div class="rounded-xl bg-slate-50 border border-slate-200/80 p-3">
                <div class="text-xs text-slate-500 mb-0.5">實用句型 / 論述</div>
                <div class="text-2xl font-bold text-blue-700">${patternCount} <span class="text-xs font-normal text-slate-500">則</span></div>
              </div>
              <div class="rounded-xl bg-slate-50 border border-slate-200/80 p-3">
                <div class="text-xs text-slate-500 mb-0.5">進階詞彙 / 搭配詞</div>
                <div class="text-2xl font-bold text-indigo-700">${vocabCount} <span class="text-xs font-normal text-slate-500">個</span></div>
              </div>
              <div class="rounded-xl bg-slate-50 border border-slate-200/80 p-3">
                <div class="text-xs text-slate-500 mb-0.5">已完全掌握</div>
                <div class="text-2xl font-bold text-emerald-700">${masteredCount} <span class="text-xs font-normal text-slate-500">/ ${mats.length}</span></div>
              </div>
              <div class="rounded-xl bg-slate-50 border border-slate-200/80 p-3">
                <div class="text-xs text-slate-500 mb-0.5">累計自主練習</div>
                <div class="text-2xl font-bold text-slate-800">${practiceCount} <span class="text-xs font-normal text-slate-500">次</span></div>
              </div>
            </div>

            <!-- 精熟度進度條 -->
            <div class="mt-3">
              <div class="w-full h-2 bg-slate-100 rounded-full overflow-hidden">
                <div class="h-full bg-blue-600 rounded-full transition-all duration-300" style="width: ${masteryPct}%"></div>
              </div>
            </div>
          </section>

          <!-- 單手快速行動入口 -->
          <section class="grid grid-cols-3 gap-2.5">
            <button type="button" onclick="switchTab('import')" class="touch-target academic-card p-3 flex flex-col items-center justify-center text-center active:scale-[0.98] transition border-blue-200 bg-blue-50/40">
              <span class="w-9 h-9 rounded-full bg-blue-700 text-white flex items-center justify-center mb-1.5">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15"/></svg>
              </span>
              <span class="text-xs font-bold text-slate-900">匯入題本</span>
              <span class="text-[10px] text-slate-500 mt-0.5">拍照 / PDF / 貼上</span>
            </button>

            <button type="button" onclick="switchTab('practice')" class="touch-target academic-card p-3 flex flex-col items-center justify-center text-center active:scale-[0.98] transition">
              <span class="w-9 h-9 rounded-full bg-indigo-600 text-white flex items-center justify-center mb-1.5">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16.862 4.487l1.687-1.688a1.875 1.875 0 112.652 2.652L6.832 19.82a4.5 4.5 0 01-1.897 1.13l-2.685.8.8-2.685a4.5 4.5 0 011.13-1.897L16.863 4.487z"/></svg>
              </span>
              <span class="text-xs font-bold text-slate-900">開始練習</span>
              <span class="text-[10px] text-slate-500 mt-0.5">6大寫作實戰模式</span>
            </button>

            <button type="button" onclick="switchTab('records')" class="touch-target academic-card p-3 flex flex-col items-center justify-center text-center active:scale-[0.98] transition">
              <span class="w-9 h-9 rounded-full bg-slate-700 text-white flex items-center justify-center mb-1.5">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M3 16.5v2.25A2.25 2.25 0 005.25 21h13.5A2.25 2.25 0 0021 18.75V16.5M16.5 12L12 16.5m0 0L7.5 12m4.5 4.5V3"/></svg>
              </span>
              <span class="text-xs font-bold text-slate-900">JSON 備份</span>
              <span class="text-[10px] text-slate-500 mt-0.5">防 Safari 資料清除</span>
            </button>
          </section>

          <!-- 示範素材管理區 (誠實標示，絕不混充真實上傳資料) -->
          <section class="academic-card p-4 border-blue-100 bg-gradient-to-br from-white to-blue-50/40">
            <div class="flex items-start justify-between gap-3">
              <div>
                <h3 class="text-sm font-bold text-slate-900">學測高分示範素材包</h3>
                <p class="text-xs text-slate-600 mt-0.5 leading-relaxed">
                  ${mats.length === 0
                    ? '目前素材庫為空。你可以直接匯入自己的題本，或先載入 5 則內建學測示範素材（皆清楚標記，可隨時一鍵清除）。'
                    : demoItems.length > 0
                      ? `目前已載入 ${demoItems.length} 則「示範素材（可一鍵清除）」，不會與你自建的題本混淆。`
                      : '你已開始建立專屬素材庫！若需要參考格式，仍可載入示範包。'}
                </p>
              </div>
            </div>
            <div class="mt-3 flex flex-wrap gap-2">
              ${demoItems.length === 0 ? `
                <button type="button" onclick="loadStarterDemoPack()" class="touch-target px-3.5 py-2 rounded-xl bg-blue-700 text-white text-xs font-semibold active:bg-blue-800">
                  載入學測示範素材（5則）
                </button>
              ` : `
                <button type="button" onclick="confirmClearDemoPack()" class="touch-target px-3.5 py-2 rounded-xl bg-white border border-rose-200 text-rose-700 text-xs font-semibold active:bg-rose-50">
                  一鍵清除示範素材 (${demoItems.length})
                </button>
              `}
              <button type="button" onclick="switchTab('library')" class="touch-target px-3.5 py-2 rounded-xl bg-white border border-slate-200 text-slate-700 text-xs font-semibold active:bg-slate-50">
                瀏覽全部素材庫
              </button>
            </div>
          </section>

          <!-- 待複習素材清單 (尚未學會 & 正在學習) -->
          <section class="academic-card p-4">
            <div class="flex items-center justify-between mb-3">
              <h3 class="text-sm font-bold text-slate-900">待複習素材清單 (${reviewQueue.length})</h3>
              <span class="text-[11px] text-slate-500">優先複習尚未學會項目</span>
            </div>

            ${reviewQueue.length === 0 ? `
              <div class="rounded-xl bg-slate-50 border border-dashed border-slate-200 p-5 text-center">
                <p class="text-sm font-medium text-slate-700">目前沒有待複習的素材</p>
                <p class="text-xs text-slate-500 mt-1">前往「題本匯入」新增學測句型與詞彙，開始累積寫作武器！</p>
              </div>
            ` : `
              <div class="space-y-2.5">
                ${reviewQueue.slice(0, 5).map(item => `
                  <div class="rounded-xl border border-slate-200 p-3 bg-white hover:border-blue-300 transition">
                    <div class="flex items-center justify-between gap-2 mb-1">
                      <div class="flex items-center gap-1.5 flex-wrap">
                        <span class="px-2 py-0.5 rounded-md text-[11px] font-semibold ${item.mastery === '尚未學會' ? 'bg-amber-100 text-amber-800' : 'bg-blue-100 text-blue-800'}">
                          ${escapeHtml(item.mastery)}
                        </span>
                        <span class="px-2 py-0.5 rounded-md text-[11px] font-medium bg-slate-100 text-slate-600">
                          ${escapeHtml(item.category)}
                        </span>
                        ${item.isDemo ? `<span class="px-2 py-0.5 rounded-md text-[10px] font-medium bg-purple-50 text-purple-700 border border-purple-200">示範素材</span>` : ''}
                      </div>
                      <button type="button" onclick="startPracticeWithItem('${escapeHtml(item.id)}')" class="px-2.5 py-1 rounded-lg bg-blue-50 text-blue-700 text-xs font-semibold active:bg-blue-100 shrink-0">
                        立即練習 →
                      </button>
                    </div>
                    <p class="text-sm font-semibold text-slate-900 leading-snug mt-1">${escapeHtml(item.english)}</p>
                    <p class="text-xs text-slate-600 mt-0.5">${escapeHtml(item.chinese)}</p>
                  </div>
                `).join('')}
                ${reviewQueue.length > 5 ? `
                  <button type="button" onclick="switchTab('library')" class="w-full touch-target py-2 text-xs font-semibold text-blue-700 hover:underline">
                    查看全部 ${reviewQueue.length} 則待複習素材 →
                  </button>
                ` : ''}
              </div>
            `}
          </section>
        </div>
      `;
    }

    async function loadStarterDemoPack() {
      for (const item of DEMO_STARTER_MATERIALS) {
        await StorageEngine.put('materials', { ...item });
      }
      await reloadAllData();
      renderApp();
      showToast('已載入 5 則學測示範素材（標記為「示範素材」）', 'success');
    }

    function confirmClearDemoPack() {
      showConfirm({
        title: '清除所有示範素材？',
        message: '這只會移除系統內建的「示範素材（可一鍵清除）」，你自行建立的題本、句型與練習紀錄都會完整保留。',
        confirmText: '確認清除示範',
        danger: true,
        onConfirm: async () => {
          const demos = AppState.materials.filter(m => m.isDemo);
          for (const d of demos) {
            await StorageEngine.delete('materials', d.id);
          }
          await reloadAllData();
          renderApp();
          showToast('已清除所有示範素材', 'info');
        }
      });
    }

    /**
     * ============================================================================
     * 8. 分頁二：題本匯入、OCR/PDF 擷取與本機 AI 分析 (Source Import & Analyzer)
     * ============================================================================
     */
    function renderImportTab() {
      const st = AppState.importState;
      const form = st.form;
      const isPatternType = form.category === '實用句型' || form.category === '論述技巧';
      const diag = LocalAIManager.getDiagnostics();

      return `
        <div class="space-y-4">
          <!-- 步驟一：題本出處紀錄 -->
          <section class="academic-card p-4">
            <h2 class="text-base font-bold text-slate-900 mb-1">1. 題本與文章出處</h2>
            <p class="text-xs text-slate-500 mb-3">記錄來源題本與頁碼，方便考前翻閱原題上下文。</p>

            <div class="space-y-2.5">
              <div>
                <label class="block text-xs font-semibold text-slate-700 mb-1">題本 / 文章名稱</label>
                <input type="text" value="${escapeHtml(st.sourceBook)}" oninput="AppState.importState.sourceBook = this.value" placeholder="例如：113學測英文範文、妙妙卷第3回" class="w-full touch-target px-3.5 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900 focus:outline-none focus:border-blue-600" />
              </div>
              <div class="grid grid-cols-2 gap-2.5">
                <div>
                  <label class="block text-xs font-semibold text-slate-700 mb-1">章節 / 單元</label>
                  <input type="text" value="${escapeHtml(st.sourceChapter)}" oninput="AppState.importState.sourceChapter = this.value" placeholder="例如：Unit 4 環保" class="w-full touch-target px-3.5 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900 focus:outline-none focus:border-blue-600" />
                </div>
                <div>
                  <label class="block text-xs font-semibold text-slate-700 mb-1">頁碼 (Page)</label>
                  <input type="text" value="${escapeHtml(st.sourcePage)}" oninput="AppState.importState.sourcePage = this.value" placeholder="例如：P.42" class="w-full touch-target px-3.5 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900 focus:outline-none focus:border-blue-600" />
                </div>
              </div>
            </div>
          </section>

          <!-- 步驟二：三種輸入模式 (貼上 / 圖片OCR / PDF擷取) -->
          <section class="academic-card p-4">
            <h2 class="text-base font-bold text-slate-900 mb-2">2. 匯入英文內容</h2>

            <!-- 模式切換 Tabs -->
            <div class="grid grid-cols-3 gap-1.5 p-1 rounded-xl bg-slate-100 mb-3">
              <button type="button" onclick="setImportMode('paste')" class="touch-target rounded-lg text-xs font-semibold transition ${st.inputMode === 'paste' ? 'bg-white text-blue-700 shadow-xs' : 'text-slate-600'}">
                手動貼上文字
              </button>
              <button type="button" onclick="setImportMode('ocr')" class="touch-target rounded-lg text-xs font-semibold transition ${st.inputMode === 'ocr' ? 'bg-white text-blue-700 shadow-xs' : 'text-slate-600'}">
                拍照 / 圖片 OCR
              </button>
              <button type="button" onclick="setImportMode('pdf')" class="touch-target rounded-lg text-xs font-semibold transition ${st.inputMode === 'pdf' ? 'bg-white text-blue-700 shadow-xs' : 'text-slate-600'}">
                PDF 文字擷取
              </button>
            </div>

            ${st.inputMode === 'ocr' ? `
              <div class="rounded-xl border border-dashed border-blue-300 bg-blue-50/40 p-3.5 mb-3">
                <p class="text-xs text-slate-700 font-medium mb-2">
                  支援 iPhone 相機直接拍攝題本，或從照片圖庫選取截圖（使用免費開源 Tesseract.js 本機辨識）：
                </p>
                <label class="touch-target w-full flex items-center justify-center gap-2 rounded-xl bg-blue-700 text-white text-sm font-semibold px-4 py-2.5 cursor-pointer active:bg-blue-800">
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M6.827 6.175A2.31 2.31 0 015.186 7.23c-.38.054-.757.112-1.134.175C2.999 7.58 2.25 8.507 2.25 9.574V18a2.25 2.25 0 002.25 2.25h15A2.25 2.25 0 0021.75 18V9.574c0-1.067-.75-1.994-1.802-2.169a47.865 47.865 0 00-1.134-.175 2.31 2.31 0 01-1.64-1.055l-.822-1.316a2.192 2.192 0 00-1.736-1.039 48.774 48.774 0 00-5.232 0 2.192 2.192 0 00-1.736 1.039l-.821 1.316z"/><path stroke-linecap="round" stroke-linejoin="round" d="M16.5 12.75a4.5 4.5 0 11-9 0 4.5 4.5 0 019 0z"/></svg>
                  <span>拍照或選擇題本照片</span>
                  <input type="file" accept="image/*" onchange="handleImageOcrUpload(this)" class="hidden" />
                </label>
                <p class="text-[11px] text-slate-500 mt-2">
                  提示：光線充足、文字水平對齊時辨識率最高。辨識完成後請務必在下方文字框修正錯字。
                </p>
              </div>
            ` : ''}

            ${st.inputMode === 'pdf' ? `
              <div class="rounded-xl border border-dashed border-indigo-300 bg-indigo-50/40 p-3.5 mb-3 space-y-2.5">
                <p class="text-xs text-slate-700 font-medium">
                  支援「文字型 PDF」直接擷取內文（使用 PDF.js 本機解析）：
                </p>
                <div class="flex items-center gap-2">
                  <label class="text-xs font-semibold text-slate-700 shrink-0">指定擷取頁碼：</label>
                  <input type="text" value="${escapeHtml(st.pdfTargetPages)}" oninput="AppState.importState.pdfTargetPages = this.value" placeholder="例如：1 或 1,2" class="w-full touch-target px-3 py-2 rounded-lg border border-slate-300 bg-white text-slate-900" />
                </div>
                <label class="touch-target w-full flex items-center justify-center gap-2 rounded-xl bg-indigo-700 text-white text-sm font-semibold px-4 py-2.5 cursor-pointer active:bg-indigo-800">
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m2.25 0H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z"/></svg>
                  <span>選擇 PDF 檔案</span>
                  <input type="file" accept="application/pdf" onchange="handlePdfUpload(this)" class="hidden" />
                </label>
                <p class="text-[11px] text-slate-500">
                  註：若該 PDF 為純圖片掃描版（無文字層），系統會自動提醒你改用「螢幕截圖 + 圖片 OCR」處理。
                </p>
              </div>
            ` : ''}

            <!-- 狀態 / 進度 / 錯誤訊息橫幅 -->
            ${st.statusMsg ? `
              <div class="mb-3 p-3 rounded-xl text-xs leading-relaxed border ${
                st.statusType === 'error' ? 'bg-rose-50 border-rose-200 text-rose-800' :
                st.statusType === 'warn' ? 'bg-amber-50 border-amber-200 text-amber-900' :
                st.statusType === 'success' ? 'bg-emerald-50 border-emerald-200 text-emerald-800' :
                'bg-blue-50 border-blue-200 text-blue-800'
              }">
                <div class="font-medium">${escapeHtml(st.statusMsg)}</div>
                ${st.progressPct > 0 && st.progressPct < 100 ? `
                  <div class="w-full h-1.5 bg-white/80 rounded-full overflow-hidden mt-2">
                    <div class="h-full bg-blue-600 transition-all" style="width: ${st.progressPct}%"></div>
                  </div>
                ` : ''}
              </div>
            ` : ''}

            <!-- 可編輯英文原文框 (修正 OCR 錯誤 / 貼上段落) -->
            <div>
              <div class="flex items-center justify-between mb-1">
                <label class="text-xs font-semibold text-slate-700">英文原文（可自由修正 OCR 辨識錯誤）</label>
                ${st.rawText ? `
                  <button type="button" onclick="clearImportText()" class="text-xs text-slate-500 hover:text-rose-600">清空文字</button>
                ` : ''}
              </div>
              <textarea id="import-raw-textarea" rows="5" oninput="AppState.importState.rawText = this.value" placeholder="在此貼上英文範文、閱讀測驗段落，或透過上方 OCR / PDF 自動填入..." class="w-full p-3 rounded-xl border border-slate-300 bg-white text-slate-900 focus:outline-none focus:border-blue-600">${escapeHtml(st.rawText)}</textarea>
            </div>

            <div class="mt-3 grid grid-cols-2 gap-2.5">
              <button type="button" onclick="splitImportedSentences()" class="touch-target rounded-xl bg-blue-700 text-white text-sm font-semibold px-4 py-2.5 active:bg-blue-800">
                拆解句子挑選素材
              </button>
              <button type="button" onclick="saveCurrentSourceRecord()" class="touch-target rounded-xl border border-slate-300 bg-white text-slate-700 text-sm font-semibold px-4 py-2.5 active:bg-slate-50">
                保存原文紀錄
              </button>
            </div>
          </section>

          <!-- 步驟三：互動式句子拆解列表 -->
          ${st.sentences.length > 0 ? `
            <section class="academic-card p-4">
              <div class="flex items-center justify-between mb-2">
                <h3 class="text-sm font-bold text-slate-900">3. 點選值得模仿的句子 (${st.sentences.length} 句)</h3>
                <span class="text-[11px] text-blue-700 font-medium">點擊帶入下方建檔表單</span>
              </div>
              <div class="space-y-2 max-h-72 overflow-y-auto pr-1">
                ${st.sentences.map((sent, idx) => `
                  <button type="button" onclick="selectSentenceForForm(${idx})" class="w-full text-left p-3 rounded-xl border transition ${
                    st.selectedSentenceIdx === idx
                      ? 'border-blue-600 bg-blue-50/70 ring-1 ring-blue-600'
                      : 'border-slate-200 bg-white hover:border-blue-300'
                  }">
                    <div class="flex items-start gap-2">
                      <span class="px-1.5 py-0.5 rounded bg-slate-100 text-slate-600 text-[11px] font-bold shrink-0 mt-0.5">#${idx + 1}</span>
                      <span class="text-sm text-slate-800 leading-relaxed">${escapeHtml(sent)}</span>
                    </div>
                  </button>
                `).join('')}
              </div>
            </section>
          ` : ''}

          <!-- 步驟四：瀏覽器本機 AI 引擎區塊 (Transformers.js 誠實相容性與可選載入) -->
          <section class="academic-card p-4 border-slate-200">
            <div class="flex items-center justify-between gap-2 mb-2">
              <h3 class="text-sm font-bold text-slate-900">4. 本機小型語言模型輔助（選用）</h3>
              <span class="px-2 py-0.5 rounded-md text-[11px] font-semibold ${
                LocalAIManager.status === 'ready' ? 'bg-emerald-100 text-emerald-800' : 'bg-slate-100 text-slate-600'
              }">
                ${LocalAIManager.status === 'ready' ? '已載入本機模型' : '未載入（零記憶體佔用）'}
              </span>
            </div>

            <!-- 硬體與 Safari 誠實狀態診斷 -->
            <div class="rounded-xl bg-slate-50 border border-slate-200/80 p-3 text-xs text-slate-600 space-y-1 mb-3">
              <div class="flex justify-between">
                <span>WebGPU 硬體加速：</span>
                <span class="font-semibold text-slate-800">${diag.hasWebGPU ? '支援 (WebGPU)' : '不支援（將退回 WASM CPU 推論）'}</span>
              </div>
              <div class="flex justify-between">
                <span>裝置記憶體資訊：</span>
                <span class="font-semibold text-slate-800">${escapeHtml(diag.deviceMemory)}</span>
              </div>
              <p class="text-[11px] text-slate-500 pt-1 border-t border-slate-200/70 leading-relaxed">
                iPhone Safari 限制說明：單一分頁記憶體上限約 1.5GB–2.5GB，過大模型會導致分頁重新整理。僅建議在電量充足、關閉背景分頁時嘗試載入下方開源輕量模型（Apache 2.0 授權）。
              </p>
            </div>

            <!-- 模型選擇與下載控制 -->
            <div class="space-y-2.5">
              <select onchange="LocalAIManager.selectedModel = this.value" ${LocalAIManager.status === 'loading' ? 'disabled' : ''} class="w-full touch-target px-3 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900 text-sm">
                ${LocalAIManager.models.map(m => `
                  <option value="${escapeHtml(m.id)}" ${LocalAIManager.selectedModel === m.id ? 'selected' : ''}>
                    ${escapeHtml(m.name)} — ${escapeHtml(m.size)}
                  </option>
                `).join('')}
              </select>

              ${LocalAIManager.progressText ? `
                <div class="p-2.5 rounded-xl bg-blue-50 text-blue-800 text-xs font-medium">
                  ${escapeHtml(LocalAIManager.progressText)}
                </div>
              ` : ''}

              ${LocalAIManager.errorMessage ? `
                <div class="p-3 rounded-xl bg-rose-50 border border-rose-200 text-rose-800 text-xs leading-relaxed">
                  ${escapeHtml(LocalAIManager.errorMessage)}
                </div>
              ` : ''}

              <div class="grid grid-cols-1 sm:grid-cols-2 gap-2">
                ${LocalAIManager.status !== 'ready' ? `
                  <button type="button" onclick="triggerLoadLocalAI()" ${LocalAIManager.status === 'loading' ? 'disabled' : ''} class="touch-target rounded-xl bg-slate-800 text-white text-xs font-semibold px-3.5 py-2.5 disabled:opacity-50 active:bg-slate-900">
                    ${LocalAIManager.status === 'loading' ? '模型下載載入中...' : '下載並載入本機模型 (Transformers.js)'}
                  </button>
                ` : `
                  <button type="button" onclick="triggerRunLocalAIAnalysis()" ${st.aiBusy ? 'disabled' : ''} class="touch-target rounded-xl bg-emerald-700 text-white text-xs font-semibold px-3.5 py-2.5 disabled:opacity-50 active:bg-emerald-800">
                    ${st.aiBusy ? '本機 AI 推論中...' : '請本機 AI 解析目前句型/詞彙'}
                  </button>
                `}

                <button type="button" onclick="copyZeroRamAnalysisPrompt()" class="touch-target rounded-xl border border-slate-300 bg-white text-slate-700 text-xs font-semibold px-3.5 py-2.5 active:bg-slate-50">
                  複製零記憶體 AI 分析提示詞
                </button>
              </div>

              ${LocalAIManager.status === 'ready' ? `
                <button type="button" onclick="triggerUnloadLocalAI()" class="w-full py-1.5 text-xs text-slate-500 hover:text-rose-600">
                  卸載模型以釋放 iPhone 記憶體
                </button>
              ` : ''}

              ${st.aiDraftOutput ? `
                <div class="mt-2 p-3 rounded-xl bg-emerald-50/70 border border-emerald-200">
                  <div class="flex items-center justify-between mb-1">
                    <span class="text-xs font-bold text-emerald-900">本機模型實際輸出結果（請人工核對後再填入下方表單）：</span>
                    <button type="button" onclick="AppState.importState.aiDraftOutput=''; renderApp();" class="text-xs text-slate-500">關閉</button>
                  </div>
                  <pre class="whitespace-pre-wrap font-sans text-xs text-slate-800 leading-relaxed">${escapeHtml(st.aiDraftOutput)}</pre>
                </div>
              ` : ''}
            </div>
          </section>

          <!-- 步驟五：結構化素材建檔表單 (確認後寫入 IndexedDB) -->
          <section id="material-builder-section" class="academic-card p-4 border-blue-200">
            <h2 class="text-base font-bold text-slate-900 mb-1">5. 加入個人作文素材庫</h2>
            <p class="text-xs text-slate-500 mb-3">整理文法結構、搭配詞與學測適用情境，確認無誤後儲存。</p>

            <form onsubmit="handleSaveMaterialForm(event)" class="space-y-3">
              <!-- 類型與學測主題 -->
              <div class="grid grid-cols-2 gap-2.5">
                <div>
                  <label class="block text-xs font-semibold text-slate-700 mb-1">素材類型 *</label>
                  <select onchange="updateImportFormField('category', this.value, true)" class="w-full touch-target px-3 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900">
                    ${CATEGORIES.map(c => `<option value="${c}" ${form.category === c ? 'selected' : ''}>${c}</option>`).join('')}
                  </select>
                </div>
                <div>
                  <label class="block text-xs font-semibold text-slate-700 mb-1">學測作文主題</label>
                  <select onchange="updateImportFormField('theme', this.value, false)" class="w-full touch-target px-3 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900">
                    ${GSAT_THEMES.map(t => `<option value="${t}" ${form.theme === t ? 'selected' : ''}>${t}</option>`).join('')}
                  </select>
                </div>
              </div>

              <!-- 英文句型 / 單字 -->
              <div>
                <label class="block text-xs font-semibold text-slate-700 mb-1">
                  ${isPatternType ? '英文句型 / 論述架構 *' : '進階單字 / 搭配詞 *'}
                </label>
                <textarea rows="2" required oninput="updateImportFormField('english', this.value, false)" placeholder="${isPatternType ? '例如：It is undeniable that..., yet we should not overlook...' : '例如：strike a balance between A and B'}" class="w-full p-3 rounded-xl border border-slate-300 bg-white text-slate-900 focus:outline-none focus:border-blue-600">${escapeHtml(form.english)}</textarea>
              </div>

              ${!isPatternType ? `
                <div>
                  <label class="block text-xs font-semibold text-slate-700 mb-1">詞性 (Part of Speech)</label>
                  <input type="text" value="${escapeHtml(form.pos)}" oninput="updateImportFormField('pos', this.value, false)" placeholder="例如：adj. 形容詞 / v. phr. 動詞片語" class="w-full touch-target px-3.5 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900" />
                </div>
              ` : ''}

              <!-- 中文意思 -->
              <div>
                <label class="block text-xs font-semibold text-slate-700 mb-1">中文意思 *</label>
                <input type="text" required value="${escapeHtml(form.chinese)}" oninput="updateImportFormField('chinese', this.value, false)" placeholder="精準自然的繁體中文解釋" class="w-full touch-target px-3.5 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900" />
              </div>

              ${isPatternType ? `
                <div>
                  <label class="block text-xs font-semibold text-slate-700 mb-1">文法結構公式</label>
                  <input type="text" value="${escapeHtml(form.grammarStructure)}" oninput="updateImportFormField('grammarStructure', this.value, false)" placeholder="例如：Only when + S + V + 助動詞 + S + 原形V" class="w-full touch-target px-3.5 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900" />
                </div>
                <div>
                  <label class="block text-xs font-semibold text-slate-700 mb-1">使用條件與段落位置</label>
                  <input type="text" value="${escapeHtml(form.usageCondition)}" oninput="updateImportFormField('usageCondition', this.value, false)" placeholder="例如：適合放在結論段呼籲行動" class="w-full touch-target px-3.5 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900" />
                </div>
                <div>
                  <label class="block text-xs font-semibold text-slate-700 mb-1">句型替換方式 (Paraphrase)</label>
                  <input type="text" value="${escapeHtml(form.paraphrase)}" oninput="updateImportFormField('paraphrase', this.value, false)" placeholder="同義高分句型替換寫法" class="w-full touch-target px-3.5 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900" />
                </div>
              ` : `
                <div>
                  <label class="block text-xs font-semibold text-slate-700 mb-1">常見搭配詞 (Collocations)</label>
                  <input type="text" value="${escapeHtml(form.collocations)}" oninput="updateImportFormField('collocations', this.value, false)" placeholder="例如：exert a profound influence on..." class="w-full touch-target px-3.5 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900" />
                </div>
                <div>
                  <label class="block text-xs font-semibold text-slate-700 mb-1">同義詞及語氣差異</label>
                  <input type="text" value="${escapeHtml(form.synonymsNuance)}" oninput="updateImportFormField('synonymsNuance', this.value, false)" placeholder="比較相近字彙的正式度與語意差別" class="w-full touch-target px-3.5 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900" />
                </div>
              `}

              <div>
                <label class="block text-xs font-semibold text-slate-700 mb-1">適用的學測作文情境</label>
                <input type="text" value="${escapeHtml(form.essayContext)}" oninput="updateImportFormField('essayContext', this.value, false)" placeholder="例如：科技雙面刃、時間管理、環境保護議題" class="w-full touch-target px-3.5 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900" />
              </div>

              <div>
                <label class="block text-xs font-semibold text-slate-700 mb-1">台灣學生常見錯誤提醒</label>
                <input type="text" value="${escapeHtml(form.commonMistake)}" oninput="updateImportFormField('commonMistake', this.value, false)" placeholder="例如：介系詞誤用、忘記倒裝、中式英文直譯" class="w-full touch-target px-3.5 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900" />
              </div>

              <div>
                <label class="block text-xs font-semibold text-slate-700 mb-1">自然英文例句（原句或衍生造句）</label>
                <textarea rows="2" oninput="updateImportFormField('exampleEn', this.value, false)" placeholder="寫下可在學測作文中直接靈活套用的完整英文例句" class="w-full p-3 rounded-xl border border-slate-300 bg-white text-slate-900">${escapeHtml(form.exampleEn)}</textarea>
              </div>

              <div>
                <label class="block text-xs font-semibold text-slate-700 mb-1">例句中文翻譯</label>
                <input type="text" value="${escapeHtml(form.exampleZh)}" oninput="updateImportFormField('exampleZh', this.value, false)" placeholder="對應的中文翻譯" class="w-full touch-target px-3.5 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900" />
              </div>

              <div>
                <label class="block text-xs font-semibold text-slate-700 mb-1">初始學習狀態</label>
                <select onchange="updateImportFormField('mastery', this.value, false)" class="w-full touch-target px-3 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-900">
                  ${MASTERY_LEVELS.map(m => `<option value="${m}" ${form.mastery === m ? 'selected' : ''}>${m}</option>`).join('')}
                </select>
              </div>

              <button type="submit" class="w-full touch-target rounded-xl bg-blue-700 hover:bg-blue-800 text-white font-bold text-base py-3 shadow-sm active:scale-[0.99] transition">
                確認加入個人素材庫
              </button>
            </form>
          </section>
        </div>
      `;
    }

    function setImportMode(mode) {
      AppState.importState.inputMode = mode;
      AppState.importState.statusMsg = '';
      AppState.importState.progressPct = 0;
      renderApp();
    }

    function updateImportFormField(key, value, shouldRerender) {
      AppState.importState.form[key] = value;
      if (shouldRerender) renderApp();
    }

    function clearImportText() {
      AppState.importState.rawText = '';
      AppState.importState.sentences = [];
      AppState.importState.selectedSentenceIdx = -1;
      AppState.importState.statusMsg = '';
      renderApp();
    }

    async function handleImageOcrUpload(inputEl) {
      const file = inputEl.files?.[0];
      if (!file) return;
      const st = AppState.importState;
      st.statusType = 'info';
      st.statusMsg = '準備進行圖片文字辨識...';
      st.progressPct = 5;
      renderApp();

      try {
        const text = await DocumentExtractor.runImageOCR(file, (msg, pct) => {
          st.statusMsg = msg;
          st.progressPct = pct;
          renderApp();
        });
        const cleaned = text.replace(/\n{3,}/g, '\n\n').trim();
        if (!cleaned) {
          st.statusType = 'warn';
          st.statusMsg = '未能從圖片中辨識出清楚的英文字元，請確認照片清晰度或改為手動輸入。';
        } else {
          st.rawText = cleaned;
          st.statusType = 'success';
          st.statusMsg = '圖片 OCR 辨識完成！請在下方文字框核對並修正可能的辨識錯字。';
        }
      } catch (err) {
        st.statusType = 'error';
        st.statusMsg = `OCR 辨識發生錯誤：${err?.message || '無法讀取圖片'}。請確認網路連線（首次需下載辨識引擎）或改用貼上文字。`;
      } finally {
        st.progressPct = 0;
        inputEl.value = '';
        renderApp();
      }
    }

    async function handlePdfUpload(inputEl) {
      const file = inputEl.files?.[0];
      if (!file) return;
      const st = AppState.importState;
      st.statusType = 'info';
      st.statusMsg = '正在解析 PDF 檔案...';
      st.progressPct = 20;
      renderApp();

      try {
        const result = await DocumentExtractor.extractPdfText(file, st.pdfTargetPages, (msg) => {
          st.statusMsg = msg;
          renderApp();
        });
        if (!st.sourceBook) {
          st.sourceBook = file.name.replace(/\.pdf$/i, '');
        }
        if (result.isLikelyScanned) {
          st.statusType = 'warn';
          st.statusMsg = `此 PDF（共 ${result.totalPages} 頁）偵測不到內嵌文字層，研判為「掃描圖片版 PDF」。受限於 iPhone 瀏覽器記憶體，無法直接對整份掃描 PDF 執行 OCR；替代方案：請在 iPhone 上開啟該 PDF 頁面並「螢幕截圖」，再切換上方「拍照 / 圖片 OCR」上傳截圖即可辨識！`;
        } else {
          st.rawText = result.text;
          st.statusType = 'success';
          st.statusMsg = `已成功從 PDF（共 ${result.totalPages} 頁）擷取第 ${result.targetPages.join(', ')} 頁文字！`;
        }
      } catch (err) {
        st.statusType = 'error';
        st.statusMsg = `PDF 讀取失敗：${err?.message || '檔案損毀或受密碼保護'}。請改用截圖 OCR 或手動貼上。`;
      } finally {
        st.progressPct = 0;
        inputEl.value = '';
        renderApp();
      }
    }

    function splitImportedSentences() {
      const raw = (AppState.importState.rawText || '').trim();
      if (!raw) {
        showToast('請先輸入或辨識英文內容', 'warn');
        return;
      }
      // 依句點、問號、驚嘆號拆解英文句子，保留合理長度句型
      const cleaned = raw.replace(/\[Page \d+\]/g, ' ').replace(/\s+/g, ' ').trim();
      const parts = cleaned
        .match(/[^.!?]+[.!?]+|[^.!?]+$/g)
        ?.map(s => s.trim())
        .filter(s => s.length >= 8) || [];

      if (parts.length === 0) {
        showToast('找不到可拆解的完整英文句子', 'warn');
        return;
      }
      AppState.importState.sentences = parts;
      AppState.importState.selectedSentenceIdx = 0;
      AppState.importState.form.english = parts[0];
      AppState.importState.form.exampleEn = parts[0];
      renderApp();
      showToast(`已拆解出 ${parts.length} 個句子`, 'success');
    }

    function selectSentenceForForm(idx) {
      const sent = AppState.importState.sentences[idx];
      if (!sent) return;
      AppState.importState.selectedSentenceIdx = idx;
      AppState.importState.form.english = sent;
      AppState.importState.form.exampleEn = sent;
      renderApp();
      const target = document.getElementById('material-builder-section');
      if (target) target.scrollIntoView({ behavior: 'smooth', block: 'start' });
      showToast('已帶入下方素材建檔表單', 'info');
    }

    async function saveCurrentSourceRecord() {
      const st = AppState.importState;
      const text = (st.rawText || '').trim();
      if (!text) {
        showToast('請先輸入英文內容再保存原文紀錄', 'warn');
        return;
      }
      const record = {
        id: generateId('src'),
        sourceBook: st.sourceBook.trim() || '未命名題本',
        sourceChapter: st.sourceChapter.trim(),
        sourcePage: st.sourcePage.trim(),
        text,
        createdAt: Date.now()
      };
      await StorageEngine.put('sources', record);
      await reloadAllData();
      showToast('已保存題本原文紀錄', 'success');
    }

    async function triggerLoadLocalAI() {
      await LocalAIManager.loadModel(() => renderApp());
    }

    async function triggerUnloadLocalAI() {
      await LocalAIManager.unloadModel(() => renderApp());
    }

    async function triggerRunLocalAIAnalysis() {
      const st = AppState.importState;
      const targetText = (st.form.english || st.rawText || '').trim();
      if (!targetText) {
        showToast('請先輸入或點選一句英文再進行分析', 'warn');
        return;
      }
      st.aiBusy = true;
      renderApp();
      try {
        const sysPrompt = 'You are a helpful Taiwanese GSAT (學測) English writing tutor. Analyze the given English sentence briefly in Traditional Chinese: 1) Key sentence pattern or advanced vocabulary, 2) Traditional Chinese meaning, 3) GSAT essay usage tip.';
        const userPrompt = `請用繁體中文簡要解析這句英文的實用句型、進階詞彙與學測作文用法：\n"${targetText}"`;
        const reply = await LocalAIManager.runInference(sysPrompt, userPrompt);
        st.aiDraftOutput = reply || '（模型未回傳文字，請重試或手動整理）';
      } catch (err) {
        st.aiDraftOutput = `推論發生錯誤：${err?.message || '記憶體不足或逾時'}`;
      } finally {
        st.aiBusy = false;
        renderApp();
      }
    }

    function copyZeroRamAnalysisPrompt() {
      const st = AppState.importState;
      const targetText = (st.form.english || st.rawText || '').trim();
      if (!targetText) {
        showToast('請先在上方輸入或點選一句英文', 'warn');
        return;
      }
      const prompt = `請擔任台灣高中學測英文作文老師，用繁體中文幫我分析以下英文句子，並整理成可直接背誦的寫作素材：
原文：「${targetText}」

請依序提供：
1. 【實用句型】英文公式、文法結構、使用條件、句型替換方式、台灣學生常見錯誤、2句不同學測主題的衍生例句（附中譯）。
2. 【進階詞彙與搭配詞】單字詞性、精準中文意思、常見搭配詞、同義詞語氣差異、自然例句（附中譯）。
3. 【學測作文適用情境】適合用在哪些議題或段落。`;
      copyTextToClipboard(prompt, '已複製學測分析提示詞！');
    }

    async function handleSaveMaterialForm(e) {
      e.preventDefault();
      const st = AppState.importState;
      const f = st.form;
      if (!f.english.trim() || !f.chinese.trim()) {
        showToast('請填寫英文內容與中文意思', 'warn');
        return;
      }

      const newItem = {
        id: generateId('mat'),
        isDemo: false,
        category: f.category,
        theme: f.theme,
        english: f.english.trim(),
        pos: f.pos.trim(),
        chinese: f.chinese.trim(),
        grammarStructure: f.grammarStructure.trim(),
        usageCondition: f.usageCondition.trim(),
        essayContext: f.essayContext.trim(),
        paraphrase: f.paraphrase.trim(),
        collocations: f.collocations.trim(),
        synonymsNuance: f.synonymsNuance.trim(),
        commonMistake: f.commonMistake.trim(),
        exampleEn: f.exampleEn.trim(),
        exampleZh: f.exampleZh.trim(),
        sourceBook: st.sourceBook.trim() || '個人整理',
        sourceChapter: st.sourceChapter.trim(),
        sourcePage: st.sourcePage.trim(),
        mastery: f.mastery,
        createdAt: Date.now(),
        lastPracticed: null
      };

      await StorageEngine.put('materials', newItem);
      await reloadAllData();

      // 重置表單內容（保留題本名稱與章節方便連續建檔）
      st.form = {
        category: f.category,
        theme: f.theme,
        english: '',
        pos: '',
        chinese: '',
        grammarStructure: '',
        usageCondition: '',
        essayContext: '',
        paraphrase: '',
        collocations: '',
        synonymsNuance: '',
        commonMistake: '',
        exampleEn: '',
        exampleZh: '',
        mastery: '尚未學會'
      };
      st.aiDraftOutput = '';
      renderApp();
      showToast('已成功加入個人素材庫！', 'success');
    }

    /**
     * ============================================================================
     * 9. 分頁三：個人作文素材庫 (Personal Library + 搜尋/篩選/編輯/刪除)
     * ============================================================================
     */
    function renderLibraryTab() {
      const ls = AppState.libraryState;
      const q = ls.searchQuery.trim().toLowerCase();

      const filtered = AppState.materials.filter(item => {
        if (ls.filterCategory !== '全部' && item.category !== ls.filterCategory) return false;
        if (ls.filterMastery !== '全部' && item.mastery !== ls.filterMastery) return false;
        if (ls.filterTheme !== '全部' && item.theme !== ls.filterTheme) return false;
        if (q) {
          const haystack = [
            item.english, item.chinese, item.grammarStructure, item.collocations,
            item.paraphrase, item.synonymsNuance, item.essayContext, item.exampleEn,
            item.exampleZh, item.sourceBook, item.sourceChapter
          ].join(' ').toLowerCase();
          if (!haystack.includes(q)) return false;
        }
        return true;
      });

      return `
        <div class="space-y-3.5">
          <!-- 搜尋與篩選控制面板 -->
          <section class="academic-card p-3.5 space-y-2.5">
            <div class="relative">
              <input type="search" value="${escapeHtml(ls.searchQuery)}" oninput="AppState.libraryState.searchQuery = this.value; renderApp();" placeholder="搜尋英文句型、單字、中文解釋或題本..." class="w-full touch-target pl-9 pr-3.5 py-2.5 rounded-xl border border-slate-300 bg-slate-50/70 text-slate-900 focus:bg-white focus:outline-none focus:border-blue-600" />
              <svg class="w-4 h-4 text-slate-400 absolute left-3 top-3.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-5.197-5.197m0 0A7.5 7.5 0 105.196 5.196a7.5 7.5 0 0010.607 10.607z"/></svg>
            </div>

            <!-- 類型篩選橫向捲動列 -->
            <div class="flex items-center gap-1.5 overflow-x-auto no-scrollbar pb-0.5">
              ${['全部', ...CATEGORIES].map(cat => `
                <button type="button" onclick="AppState.libraryState.filterCategory = '${cat}'; renderApp();" class="shrink-0 px-3 py-1.5 rounded-full text-xs font-semibold transition ${
                  ls.filterCategory === cat ? 'bg-blue-700 text-white' : 'bg-slate-100 text-slate-600'
                }">
                  ${cat}
                </button>
              `).join('')}
            </div>

            <!-- 熟練度與主題雙下拉選單 -->
            <div class="grid grid-cols-2 gap-2">
              <select onchange="AppState.libraryState.filterMastery = this.value; renderApp();" class="touch-target px-3 py-2 rounded-xl border border-slate-200 bg-white text-slate-700 text-xs font-medium">
                <option value="全部" ${ls.filterMastery === '全部' ? 'selected' : ''}>熟練度：全部</option>
                ${MASTERY_LEVELS.map(m => `<option value="${m}" ${ls.filterMastery === m ? 'selected' : ''}>${m}</option>`).join('')}
              </select>

              <select onchange="AppState.libraryState.filterTheme = this.value; renderApp();" class="touch-target px-3 py-2 rounded-xl border border-slate-200 bg-white text-slate-700 text-xs font-medium">
                <option value="全部" ${ls.filterTheme === '全部' ? 'selected' : ''}>作文主題：全部</option>
                ${GSAT_THEMES.map(t => `<option value="${t}" ${ls.filterTheme === t ? 'selected' : ''}>${t}</option>`).join('')}
              </select>
            </div>
          </section>

          <!-- 結果統計 -->
          <div class="flex items-center justify-between px-1">
            <span class="text-xs font-semibold text-slate-600">顯示 ${filtered.length} / ${AppState.materials.length} 則素材</span>
            <button type="button" onclick="switchTab('import')" class="text-xs font-bold text-blue-700">+ 新增素材</button>
          </div>

          <!-- 素材卡片列表 -->
          ${filtered.length === 0 ? `
            <div class="academic-card p-8 text-center">
              <p class="text-sm font-bold text-slate-800">找不到符合條件的素材</p>
              <p class="text-xs text-slate-500 mt-1">請嘗試調整搜尋關鍵字，或前往「題本匯入」新增學習素材。</p>
            </div>
          ` : `
            <div class="space-y-3">
              ${filtered.map(item => renderMaterialCard(item)).join('')}
            </div>
          `}
        </div>
      `;
    }

    function renderMaterialCard(item) {
      const expanded = !!AppState.libraryState.expandedIds[item.id];
      const masteryBadgeClass =
        item.mastery === '已掌握' ? 'bg-emerald-100 text-emerald-800 border-emerald-200' :
        item.mastery === '正在學習' ? 'bg-blue-100 text-blue-800 border-blue-200' :
        'bg-amber-100 text-amber-800 border-amber-200';

      const sourceMeta = [item.sourceBook, item.sourceChapter, item.sourcePage].filter(Boolean).join(' · ');

      return `
        <article class="academic-card p-4 transition">
          <!-- 頂部標籤與熟練度快速切換 -->
          <div class="flex items-center justify-between gap-2 mb-2">
            <div class="flex items-center gap-1.5 flex-wrap">
              <span class="px-2 py-0.5 rounded-md text-[11px] font-bold bg-blue-50 text-blue-700 border border-blue-100">
                ${escapeHtml(item.category)}
              </span>
              <span class="px-2 py-0.5 rounded-md text-[11px] font-medium bg-slate-100 text-slate-600">
                ${escapeHtml(item.theme || '通用萬用')}
              </span>
              ${item.isDemo ? `
                <span class="px-2 py-0.5 rounded-md text-[10px] font-semibold bg-purple-50 text-purple-700 border border-purple-200">
                  示範素材
                </span>
              ` : ''}
            </div>

            <button type="button" onclick="cycleItemMastery('${escapeHtml(item.id)}')" title="點擊切換熟練度" class="px-2.5 py-1 rounded-full text-[11px] font-bold border ${masteryBadgeClass} active:scale-95 transition shrink-0">
              ${escapeHtml(item.mastery)} ↻
            </button>
          </div>

          <!-- 核心英文與中文意思 -->
          <div class="mb-2">
            <h3 class="text-base font-bold text-slate-900 leading-snug">
              ${escapeHtml(item.english)}
              ${item.pos ? `<span class="text-xs font-normal text-slate-500 ml-1">(${escapeHtml(item.pos)})</span>` : ''}
            </h3>
            <p class="text-sm text-slate-700 mt-1">${escapeHtml(item.chinese)}</p>
          </div>

          <!-- 出處頁碼標籤 -->
          ${sourceMeta ? `
            <div class="text-[11px] text-slate-500 mb-2.5 flex items-center gap-1">
              <span>📖 出處：${escapeHtml(sourceMeta)}</span>
            </div>
          ` : ''}

          <!-- 展開詳細解析區 -->
          ${expanded ? `
            <div class="mt-3 pt-3 border-t border-slate-100 space-y-2 text-xs text-slate-700 leading-relaxed">
              ${item.grammarStructure ? `<div><span class="font-bold text-slate-900">文法結構：</span>${escapeHtml(item.grammarStructure)}</div>` : ''}
              ${item.usageCondition ? `<div><span class="font-bold text-slate-900">使用條件：</span>${escapeHtml(item.usageCondition)}</div>` : ''}
              ${item.paraphrase ? `<div><span class="font-bold text-slate-900">句型替換：</span>${escapeHtml(item.paraphrase)}</div>` : ''}
              ${item.collocations ? `<div><span class="font-bold text-slate-900">常見搭配詞：</span>${escapeHtml(item.collocations)}</div>` : ''}
              ${item.synonymsNuance ? `<div><span class="font-bold text-slate-900">同義詞與語氣：</span>${escapeHtml(item.synonymsNuance)}</div>` : ''}
              ${item.essayContext ? `<div><span class="font-bold text-slate-900">適用作文情境：</span>${escapeHtml(item.essayContext)}</div>` : ''}
              ${item.commonMistake ? `<div class="p-2 rounded-lg bg-rose-50/70 text-rose-900"><span class="font-bold">常見錯誤：</span>${escapeHtml(item.commonMistake)}</div>` : ''}
              ${item.exampleEn ? `
                <div class="p-2.5 rounded-xl bg-slate-50 border border-slate-200/80">
                  <div class="font-bold text-slate-800 mb-0.5">例句：</div>
                  <div class="text-slate-900 font-medium">${escapeHtml(item.exampleEn)}</div>
                  ${item.exampleZh ? `<div class="text-slate-600 mt-1">${escapeHtml(item.exampleZh)}</div>` : ''}
                </div>
              ` : ''}
            </div>
          ` : ''}

          <!-- 卡片底部操作列 -->
          <div class="mt-3 pt-2.5 border-t border-slate-100 flex items-center justify-between gap-2">
            <button type="button" onclick="toggleExpandMaterial('${escapeHtml(item.id)}')" class="touch-target px-2.5 py-1.5 rounded-lg text-xs font-semibold text-slate-600 hover:bg-slate-100">
              ${expanded ? '收合解析 ▲' : '展開解析與例句 ▼'}
            </button>

            <div class="flex items-center gap-1.5">
              <button type="button" onclick="startPracticeWithItem('${escapeHtml(item.id)}')" class="touch-target px-2.5 py-1.5 rounded-lg bg-blue-50 text-blue-700 text-xs font-semibold active:bg-blue-100">
                練習
              </button>
              <button type="button" onclick="openEditMaterialModal('${escapeHtml(item.id)}')" class="touch-target px-2.5 py-1.5 rounded-lg bg-slate-100 text-slate-700 text-xs font-semibold active:bg-slate-200">
                編輯
              </button>
              <button type="button" onclick="confirmDeleteMaterial('${escapeHtml(item.id)}')" class="touch-target px-2.5 py-1.5 rounded-lg text-rose-600 hover:bg-rose-50 text-xs font-semibold">
                刪除
              </button>
            </div>
          </div>
        </article>
      `;
    }

    function toggleExpandMaterial(id) {
      AppState.libraryState.expandedIds[id] = !AppState.libraryState.expandedIds[id];
      renderApp();
    }

    async function cycleItemMastery(id) {
      const item = AppState.materials.find(m => m.id === id);
      if (!item) return;
      const nextIdx = (MASTERY_LEVELS.indexOf(item.mastery) + 1) % MASTERY_LEVELS.length;
      item.mastery = MASTERY_LEVELS[nextIdx];
      await StorageEngine.put('materials', item);
      await reloadAllData();
      renderApp();
      showToast(`已更新狀態為「${item.mastery}」`, 'info');
    }

    function confirmDeleteMaterial(id) {
      showConfirm({
        title: '刪除此筆素材？',
        message: '刪除後將無法復原（除非你曾匯出 JSON 備份）。確定要移除這則句型/詞彙嗎？',
        confirmText: '確認刪除',
        danger: true,
        onConfirm: async () => {
          await StorageEngine.delete('materials', id);
          await reloadAllData();
          renderApp();
          showToast('已刪除素材', 'info');
        }
      });
    }

    function openEditMaterialModal(id) {
      const item = AppState.materials.find(m => m.id === id);
      if (!item) return;
      const root = document.getElementById('modal-root');
      root.innerHTML = `
        <div class="bg-white w-full sm:max-w-lg max-h-[90vh] overflow-y-auto rounded-t-2xl sm:rounded-2xl p-5 shadow-2xl border border-slate-200">
          <div class="flex items-center justify-between mb-3">
            <h3 class="text-base font-bold text-slate-900">編輯素材內容</h3>
            <button type="button" onclick="closeModal()" class="touch-target px-3 text-sm text-slate-500">關閉</button>
          </div>
          <form id="edit-material-form" class="space-y-3">
            <div class="grid grid-cols-2 gap-2">
              <div>
                <label class="block text-xs font-semibold text-slate-700 mb-1">類型</label>
                <select name="category" class="w-full touch-target px-3 py-2 rounded-xl border border-slate-300">
                  ${CATEGORIES.map(c => `<option value="${c}" ${item.category === c ? 'selected' : ''}>${c}</option>`).join('')}
                </select>
              </div>
              <div>
                <label class="block text-xs font-semibold text-slate-700 mb-1">主題</label>
                <select name="theme" class="w-full touch-target px-3 py-2 rounded-xl border border-slate-300">
                  ${GSAT_THEMES.map(t => `<option value="${t}" ${item.theme === t ? 'selected' : ''}>${t}</option>`).join('')}
                </select>
              </div>
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 mb-1">英文句型 / 單字 *</label>
              <textarea name="english" rows="2" required class="w-full p-3 rounded-xl border border-slate-300">${escapeHtml(item.english)}</textarea>
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 mb-1">中文意思 *</label>
              <input type="text" name="chinese" required value="${escapeHtml(item.chinese)}" class="w-full touch-target px-3 py-2 rounded-xl border border-slate-300" />
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 mb-1">文法結構 / 搭配詞</label>
              <input type="text" name="grammarOrColloc" value="${escapeHtml(item.grammarStructure || item.collocations || '')}" class="w-full touch-target px-3 py-2 rounded-xl border border-slate-300" />
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 mb-1">替換方式 / 同義詞差異</label>
              <input type="text" name="paraphraseOrSyn" value="${escapeHtml(item.paraphrase || item.synonymsNuance || '')}" class="w-full touch-target px-3 py-2 rounded-xl border border-slate-300" />
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 mb-1">常見錯誤提醒</label>
              <input type="text" name="commonMistake" value="${escapeHtml(item.commonMistake || '')}" class="w-full touch-target px-3 py-2 rounded-xl border border-slate-300" />
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 mb-1">英文例句</label>
              <textarea name="exampleEn" rows="2" class="w-full p-3 rounded-xl border border-slate-300">${escapeHtml(item.exampleEn || '')}</textarea>
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 mb-1">例句中文翻譯</label>
              <input type="text" name="exampleZh" value="${escapeHtml(item.exampleZh || '')}" class="w-full touch-target px-3 py-2 rounded-xl border border-slate-300" />
            </div>
            <div class="grid grid-cols-3 gap-2">
              <input type="text" name="sourceBook" value="${escapeHtml(item.sourceBook || '')}" placeholder="題本" class="touch-target px-2.5 py-2 rounded-xl border border-slate-300" />
              <input type="text" name="sourceChapter" value="${escapeHtml(item.sourceChapter || '')}" placeholder="章節" class="touch-target px-2.5 py-2 rounded-xl border border-slate-300" />
              <input type="text" name="sourcePage" value="${escapeHtml(item.sourcePage || '')}" placeholder="頁碼" class="touch-target px-2.5 py-2 rounded-xl border border-slate-300" />
            </div>
            <button type="submit" class="w-full touch-target rounded-xl bg-blue-700 text-white font-bold py-3">儲存修改</button>
          </form>
        </div>
      `;
      root.classList.remove('hidden');
      root.classList.add('flex');

      document.getElementById('edit-material-form').onsubmit = async (ev) => {
        ev.preventDefault();
        const fd = new FormData(ev.target);
        const cat = fd.get('category');
        const isPat = cat === '實用句型' || cat === '論述技巧';
        const updated = {
          ...item,
          category: cat,
          theme: fd.get('theme'),
          english: fd.get('english').trim(),
          chinese: fd.get('chinese').trim(),
          grammarStructure: isPat ? fd.get('grammarOrColloc').trim() : '',
          collocations: !isPat ? fd.get('grammarOrColloc').trim() : '',
          paraphrase: isPat ? fd.get('paraphraseOrSyn').trim() : '',
          synonymsNuance: !isPat ? fd.get('paraphraseOrSyn').trim() : '',
          commonMistake: fd.get('commonMistake').trim(),
          exampleEn: fd.get('exampleEn').trim(),
          exampleZh: fd.get('exampleZh').trim(),
          sourceBook: fd.get('sourceBook').trim(),
          sourceChapter: fd.get('sourceChapter').trim(),
          sourcePage: fd.get('sourcePage').trim()
        };
        await StorageEngine.put('materials', updated);
        await reloadAllData();
        closeModal();
        renderApp();
        showToast('素材已更新', 'success');
      };
    }

    /**
     * ============================================================================
     * 10. 分頁四：英文練習區 (Practice Studio — 先自主作答，後揭示提示與解析)
     * ============================================================================
     */
    const PRACTICE_MODES = ['中翻英', '句型改寫', '詞彙搭配填空', '主題造句', '學測議題論述', '素材庫組合寫作'];

    function pickWeightedMaterial(filterFn = null) {
      let pool = AppState.materials;
      if (filterFn) {
        const sub = pool.filter(filterFn);
        if (sub.length > 0) pool = sub;
      }
      if (pool.length === 0) return null;
      // 優先抽選「尚未學會」與「正在學習」
      const unmastered = pool.filter(m => m.mastery !== '已掌握');
      const targetPool = unmastered.length > 0 ? unmastered : pool;
      return targetPool[Math.floor(Math.random() * targetPool.length)];
    }

    function generatePracticeQuestion(mode, specificItem = null) {
      const ps = AppState.practiceState;
      ps.mode = mode;
      ps.userAnswer = '';
      ps.showHint = false;
      ps.submitted = false;
      ps.aiFeedback = '';

      if (mode === '學測議題論述') {
        const essayPrompt = GSAT_ESSAY_PROMPTS[Math.floor(Math.random() * GSAT_ESSAY_PROMPTS.length)];
        const bonusItem = specificItem || pickWeightedMaterial();
        ps.currentQuestion = {
          mode,
          title: essayPrompt.title,
          theme: essayPrompt.theme,
          instruction: essayPrompt.promptZh,
          subInstruction: essayPrompt.promptEn,
          hintText: bonusItem
            ? `建議嘗試在段落中融入素材：「${bonusItem.english}」（${bonusItem.chinese}）`
            : '段落結構建議：Topic Sentence (主旨句) → Supporting Reasons & Example (理由與舉例) → Concluding Sentence (小結)。',
          items: bonusItem ? [bonusItem] : []
        };
        return;
      }

      if (AppState.materials.length === 0) {
        ps.currentQuestion = null;
        return;
      }

      if (mode === '素材庫組合寫作') {
        const shuffled = [...AppState.materials].sort(() => Math.random() - 0.5);
        const picked = specificItem
          ? [specificItem, ...shuffled.filter(x => x.id !== specificItem.id).slice(0, 2)]
          : shuffled.slice(0, Math.min(3, shuffled.length));
        ps.currentQuestion = {
          mode,
          title: '多素材串聯寫作挑戰',
          theme: picked[0]?.theme || '通用萬用',
          instruction: `請選定一個學測作文主題，寫一段 3～5 句連貫的英文段落，並自然串聯以下 ${picked.length} 項個人素材：`,
          subInstruction: picked.map((p, i) => `(${i + 1}) ${p.english} — ${p.chinese}`).join('\n'),
          hintText: `可先用句型或背景句破題，再將進階詞彙放入原因說明句中。`,
          items: picked
        };
        return;
      }

      const item = specificItem || (
        mode === '句型改寫'
          ? pickWeightedMaterial(m => m.category === '實用句型' || m.category === '論述技巧')
          : mode === '詞彙搭配填空'
            ? pickWeightedMaterial(m => Boolean(m.exampleEn))
            : pickWeightedMaterial()
      );

      if (!item) {
        ps.currentQuestion = null;
        return;
      }

      if (mode === '中翻英') {
        ps.currentQuestion = {
          mode,
          title: '中翻英實戰訓練',
          theme: item.theme,
          instruction: '請將下列中文句子翻譯為自然、符合學測高分標準的英文：',
          subInstruction: item.exampleZh || item.chinese,
          hintText: `目標類型：${item.category}｜結構/詞性線索：${item.grammarStructure || item.pos || '請回想該主題的核心表達'}`,
          items: [item]
        };
      } else if (mode === '句型改寫') {
        ps.currentQuestion = {
          mode,
          title: '高分句型升級與改寫',
          theme: item.theme,
          instruction: '請運用你收集的目標句型，將下方中文語意或基礎敘述改寫為進階學測句型：',
          subInstruction: `語意要求：${item.exampleZh || item.chinese}`,
          hintText: `句型骨架線索：${item.grammarStructure || item.paraphrase || '使用強調、倒裝或讓步轉折結構'}`,
          items: [item]
        };
      } else if (mode === '詞彙搭配填空') {
        // 從例句中挖空目標單字或片語的第一個實詞
        const sentence = item.exampleEn || item.english;
        const targetWords = item.english
          .replace(/\[.*?\]/g, '')
          .split(/\s+/)
          .filter(w => w.replace(/[^a-zA-Z]/g, '').length >= 4);
        const keyword = targetWords[0]?.replace(/[^a-zA-Z-]/g, '') || '';
        const masked = keyword
          ? sentence.replace(new RegExp(keyword, 'i'), '________')
          : `________ (${item.chinese})`;

        ps.currentQuestion = {
          mode,
          title: '詞彙與搭配詞填空',
          theme: item.theme,
          instruction: '請根據上下文與中文提示，填入正確的英文單字或片語（注意時態與詞性變化）：',
          subInstruction: `${masked}\n（中文提示：${item.exampleZh || item.chinese}）`,
          hintText: `首字母提示：${keyword ? keyword[0].toUpperCase() + '...' : item.english.slice(0, 2) + '...'}｜詞性/搭配：${item.pos || item.collocations || item.category}`,
          items: [item]
        };
      } else {
        // 主題造句
        ps.currentQuestion = {
          mode: '主題造句',
          title: `學測主題造句（${item.theme}）`,
          theme: item.theme,
          instruction: `請針對「${item.theme}」議題，親自造出 1～2 句完整英文句子，並正確使用下列目標素材：`,
          subInstruction: `目標素材：${item.english}（${item.chinese}）`,
          hintText: `適用情境：${item.essayContext || item.usageCondition || '可用於論述原因、影響或提出建議'}`,
          items: [item]
        };
      }
    }

    function startPracticeWithItem(id) {
      const item = AppState.materials.find(m => m.id === id);
      if (!item) return;
      const defaultMode = (item.category === '實用句型' || item.category === '論述技巧') ? '中翻英' : '主題造句';
      generatePracticeQuestion(defaultMode, item);
      switchTab('practice');
    }

    function renderPracticeTab() {
      const ps = AppState.practiceState;

      // 若尚未產生題目且素材庫有資料，自動產生一題
      if (!ps.currentQuestion && (AppState.materials.length > 0 || ps.mode === '學測議題論述')) {
        generatePracticeQuestion(ps.mode);
      }

      const q = ps.currentQuestion;

      return `
        <div class="space-y-4">
          <!-- 練習模式選擇器 -->
          <section class="academic-card p-3.5">
            <div class="flex items-center justify-between mb-2">
              <h2 class="text-sm font-bold text-slate-900">選擇寫作練習模式</h2>
              <span class="text-[11px] text-slate-500">先自主作答，再看解析</span>
            </div>
            <div class="grid grid-cols-2 sm:grid-cols-3 gap-1.5">
              ${PRACTICE_MODES.map(m => `
                <button type="button" onclick="generatePracticeQuestion('${m}'); renderApp();" class="touch-target px-2.5 py-2 rounded-xl text-xs font-semibold border transition ${
                  ps.mode === m
                    ? 'bg-blue-700 text-white border-blue-700 shadow-xs'
                    : 'bg-slate-50 text-slate-700 border-slate-200 hover:bg-white'
                }">
                  ${m}
                </button>
              `).join('')}
            </div>
          </section>

          ${!q ? `
            <section class="academic-card p-6 text-center space-y-3">
              <h3 class="text-base font-bold text-slate-900">素材庫尚無可出題的資料</h3>
              <p class="text-xs text-slate-600 leading-relaxed">
                你可以先前往「題本匯入」加入自己的句型與單字，或先切換至「學測議題論述」模式練習段落寫作。
              </p>
              <div class="flex justify-center gap-2">
                <button type="button" onclick="switchTab('import')" class="touch-target px-4 py-2.5 rounded-xl bg-blue-700 text-white text-xs font-semibold">
                  前往匯入素材
                </button>
                <button type="button" onclick="generatePracticeQuestion('學測議題論述'); renderApp();" class="touch-target px-4 py-2.5 rounded-xl border border-slate-300 bg-white text-slate-700 text-xs font-semibold">
                  練習學測議題論述
                </button>
              </div>
            </section>
          ` : `
            <!-- 題目卡片 (作答前絕不洩漏參考解答) -->
            <section class="academic-card p-4 space-y-3">
              <div class="flex items-center justify-between gap-2">
                <div class="flex items-center gap-1.5">
                  <span class="px-2.5 py-0.5 rounded-md bg-blue-100 text-blue-800 text-xs font-bold">${escapeHtml(q.mode)}</span>
                  <span class="px-2 py-0.5 rounded-md bg-slate-100 text-slate-600 text-[11px] font-medium">${escapeHtml(q.theme)}</span>
                </div>
                <button type="button" onclick="generatePracticeQuestion('${escapeHtml(ps.mode)}'); renderApp();" class="touch-target px-2.5 py-1 rounded-lg text-xs font-semibold text-blue-700 hover:bg-blue-50">
                  換一題 ↻
                </button>
              </div>

              <div>
                <h3 class="text-base font-bold text-slate-900">${escapeHtml(q.title)}</h3>
                <p class="text-xs text-slate-600 mt-1">${escapeHtml(q.instruction)}</p>
              </div>

              <div class="p-3.5 rounded-xl bg-slate-50 border border-slate-200 text-sm font-medium text-slate-900 whitespace-pre-line leading-relaxed">
                ${escapeHtml(q.subInstruction)}
              </div>

              <!-- 微提示按鈕（僅在尚未提交時提供結構線索，不給完整答案） -->
              ${!ps.submitted ? `
                <div>
                  <button type="button" onclick="AppState.practiceState.showHint = !AppState.practiceState.showHint; renderApp();" class="text-xs font-semibold text-amber-700 hover:underline">
                    ${ps.showHint ? '隱藏微提示 ▲' : '需要一點結構線索？（僅顯示提示，不給答案）▼'}
                  </button>
                  ${ps.showHint ? `
                    <div class="mt-2 p-2.5 rounded-xl bg-amber-50 border border-amber-200 text-xs text-amber-900 leading-relaxed">
                      💡 ${escapeHtml(q.hintText)}
                    </div>
                  ` : ''}
                </div>
              ` : ''}

              <!-- 使用者作答輸入框 -->
              <div>
                <div class="flex items-center justify-between mb-1">
                  <label class="text-xs font-bold text-slate-800">你的英文作答：</label>
                  <span class="text-[11px] text-slate-500">
                    字數：${ps.userAnswer.trim() ? ps.userAnswer.trim().split(/\s+/).length : 0} words
                  </span>
                </div>
                <textarea rows="4" ${ps.submitted ? 'readonly' : ''} oninput="AppState.practiceState.userAnswer = this.value" placeholder="請先憑記憶與文法理解寫出你的英文句子或段落，送出後即可查看完整解析..." class="w-full p-3 rounded-xl border ${ps.submitted ? 'border-slate-200 bg-slate-50 text-slate-800' : 'border-slate-300 bg-white text-slate-900 focus:outline-none focus:border-blue-600'}">${escapeHtml(ps.userAnswer)}</textarea>
              </div>

              ${!ps.submitted ? `
                <button type="button" onclick="submitPracticeAnswer()" class="w-full touch-target rounded-xl bg-blue-700 hover:bg-blue-800 text-white font-bold text-sm py-3 shadow-sm active:scale-[0.99] transition">
                  提交作答並查看解析
                </button>
              ` : ''}
            </section>

            <!-- 提交後才顯示的參考解析、關鍵字比對與自我評量 -->
            ${ps.submitted ? renderPracticeReviewPanel(q) : ''}
          `}
        </div>
      `;
    }

    function submitPracticeAnswer() {
      const ans = (AppState.practiceState.userAnswer || '').trim();
      if (!ans) {
        showToast('請先寫下你的英文作答，再查看解析喔！', 'warn');
        return;
      }
      AppState.practiceState.submitted = true;
      renderApp();
    }

    function renderPracticeReviewPanel(q) {
      const ps = AppState.practiceState;
      const ansLower = ps.userAnswer.toLowerCase();

      // 客觀本機檢核：檢查目標素材中的關鍵英文字彙是否有出現在學生作答中
      const tokenChecks = q.items.map(item => {
        const keywords = item.english
          .replace(/\[.*?\]/g, '')
          .toLowerCase()
          .split(/[^a-z-]+/)
          .filter(w => w.length >= 4 && !['that', 'with', 'from', 'should', 'would', 'could', 'between'].includes(w));
        const matched = keywords.filter(k => ansLower.includes(k.slice(0, Math.max(4, k.length - 1))));
        return { item, keywords, matched };
      });

      return `
        <section class="academic-card p-4 border-emerald-200 space-y-4">
          <div class="flex items-center justify-between">
            <h3 class="text-base font-bold text-slate-900">作答檢討與參考解析</h3>
            <button type="button" onclick="AppState.practiceState.submitted = false; renderApp();" class="text-xs font-semibold text-blue-700">
              修改我的作答
            </button>
          </div>

          <!-- 客觀用字覆蓋率檢核 -->
          ${tokenChecks.length > 0 ? `
            <div class="p-3 rounded-xl bg-slate-50 border border-slate-200 space-y-1.5">
              <div class="text-xs font-bold text-slate-800">目標表達檢核（本機自動比對）：</div>
              ${tokenChecks.map(tc => `
                <div class="text-xs text-slate-700">
                  • 目標：<span class="font-semibold text-blue-800">${escapeHtml(tc.item.english)}</span>
                  ${tc.keywords.length > 0 ? `
                    <span class="ml-1 px-2 py-0.5 rounded text-[11px] font-semibold ${tc.matched.length > 0 ? 'bg-emerald-100 text-emerald-800' : 'bg-amber-100 text-amber-800'}">
                      ${tc.matched.length > 0 ? `已運用關鍵字 (${tc.matched.join(', ')})` : '未偵測到目標關鍵字（請確認是否使用同義替換）'}
                    </span>
                  ` : ''}
                </div>
              `).join('')}
            </div>
          ` : ''}

          <!-- 參考句型、例句與常見錯誤對照 -->
          <div class="space-y-3">
            ${q.items.map(item => `
              <div class="p-3.5 rounded-xl bg-blue-50/50 border border-blue-100 space-y-1.5 text-xs leading-relaxed">
                <div class="font-bold text-blue-900 text-sm">${escapeHtml(item.english)}</div>
                <div class="text-slate-700"><span class="font-bold">中文意思：</span>${escapeHtml(item.chinese)}</div>
                ${item.grammarStructure ? `<div class="text-slate-700"><span class="font-bold">文法結構：</span>${escapeHtml(item.grammarStructure)}</div>` : ''}
                ${item.collocations ? `<div class="text-slate-700"><span class="font-bold">常見搭配詞：</span>${escapeHtml(item.collocations)}</div>` : ''}
                ${item.paraphrase ? `<div class="text-slate-700"><span class="font-bold">句型替換：</span>${escapeHtml(item.paraphrase)}</div>` : ''}
                ${item.exampleEn ? `
                  <div class="pt-1.5 border-t border-blue-200/60">
                    <div class="font-bold text-slate-800">參考例句：</div>
                    <div class="text-slate-900 font-medium">${escapeHtml(item.exampleEn)}</div>
                    <div class="text-slate-600">${escapeHtml(item.exampleZh || '')}</div>
                  </div>
                ` : ''}
                ${item.commonMistake ? `
                  <div class="p-2 rounded-lg bg-rose-50 text-rose-900 mt-1">
                    <span class="font-bold">自我檢查常見錯誤：</span>${escapeHtml(item.commonMistake)}
                  </div>
                ` : ''}
              </div>
            `).join('')}
          </div>

          <!-- 可選本機 AI 批改 / 複製批改提示詞 -->
          <div class="pt-2 border-t border-slate-100 space-y-2">
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-2">
              ${LocalAIManager.status === 'ready' ? `
                <button type="button" onclick="runPracticeLocalAIFeedback()" ${ps.aiChecking ? 'disabled' : ''} class="touch-target rounded-xl bg-emerald-700 text-white text-xs font-semibold px-3 py-2.5 disabled:opacity-50">
                  ${ps.aiChecking ? '本機 AI 檢查中...' : '請本機 AI 檢查文法與用字'}
                </button>
              ` : `
                <button type="button" onclick="switchTab('import')" class="touch-target rounded-xl bg-slate-100 text-slate-700 text-xs font-semibold px-3 py-2.5">
                  本機 AI 未載入（前往載入模型）
                </button>
              `}
              <button type="button" onclick="copyPracticeFeedbackPrompt()" class="touch-target rounded-xl border border-slate-300 bg-white text-slate-700 text-xs font-semibold px-3 py-2.5">
                複製 AI 批改提示詞
              </button>
            </div>

            ${ps.aiFeedback ? `
              <div class="p-3 rounded-xl bg-emerald-50 border border-emerald-200 text-xs text-slate-800 whitespace-pre-wrap leading-relaxed">
                <div class="font-bold text-emerald-900 mb-1">本機模型批改建議：</div>
                ${escapeHtml(ps.aiFeedback)}
              </div>
            ` : ''}
          </div>

          <!-- 自我評量並更新精熟度與學習紀錄 -->
          <div class="pt-3 border-t border-slate-200">
            <div class="text-xs font-bold text-slate-900 mb-2">請根據對照結果，評估本次寫作掌握度（將自動更新複習排程）：</div>
            <div class="grid grid-cols-3 gap-2">
              <button type="button" onclick="recordPracticeOutcome('需加強', '尚未學會')" class="touch-target rounded-xl bg-amber-100 text-amber-900 border border-amber-200 text-xs font-bold py-2.5 active:scale-95 transition">
                需加強
              </button>
              <button type="button" onclick="recordPracticeOutcome('大致正確', '正在學習')" class="touch-target rounded-xl bg-blue-100 text-blue-900 border border-blue-200 text-xs font-bold py-2.5 active:scale-95 transition">
                大致正確
              </button>
              <button type="button" onclick="recordPracticeOutcome('完全掌握', '已掌握')" class="touch-target rounded-xl bg-emerald-600 text-white text-xs font-bold py-2.5 active:scale-95 transition">
                完全掌握
              </button>
            </div>
          </div>
        </section>
      `;
    }

    async function runPracticeLocalAIFeedback() {
      const ps = AppState.practiceState;
      const q = ps.currentQuestion;
      if (!q || !ps.userAnswer.trim()) return;
      ps.aiChecking = true;
      renderApp();
      try {
        const sysPrompt = 'You are an encouraging Taiwanese high school GSAT English writing teacher. Reply in Traditional Chinese. Check the student sentence for grammar errors, unnatural Chinglish, and suggest 1 polished version.';
        const userPrompt = `題目要求：${q.instruction}\n${q.subInstruction}\n\n學生作答：「${ps.userAnswer}」\n\n請用繁體中文指出文法或搭配詞問題，並提供 1 句更道地的修改建議。`;
        ps.aiFeedback = await LocalAIManager.runInference(sysPrompt, userPrompt);
      } catch (err) {
        ps.aiFeedback = `本機 AI 檢查失敗：${err?.message || '推論錯誤'}`;
      } finally {
        ps.aiChecking = false;
        renderApp();
      }
    }

    function copyPracticeFeedbackPrompt() {
      const ps = AppState.practiceState;
      const q = ps.currentQuestion;
      if (!q) return;
      const text = `請擔任台灣高中學測英文作文閱卷老師，用繁體中文批改我的英文練習：
【練習模式】${q.mode}
【題目要求】${q.instruction}
${q.subInstruction}
【我的作答】${ps.userAnswer}

請幫我：
1. 檢查文法、時態、單複數與介系詞錯誤。
2. 指出是否有中式英文 (Chinglish) 或搭配詞不自然之處。
3. 給予 1 個符合學測高分標準的潤飾版本並說明原因。`;
      copyTextToClipboard(text, '已複製批改提示詞！');
    }

    async function recordPracticeOutcome(ratingLabel, newMastery) {
      const ps = AppState.practiceState;
      const q = ps.currentQuestion;
      if (!q) return;

      const now = Date.now();
      // 1. 寫入練習歷史紀錄
      const logEntry = {
        id: generateId('log'),
        mode: q.mode,
        theme: q.theme,
        promptSummary: q.subInstruction.slice(0, 120),
        userAnswer: ps.userAnswer.trim(),
        rating: ratingLabel,
        materialIds: q.items.map(i => i.id),
        practicedAt: now
      };
      await StorageEngine.put('practiceLogs', logEntry);

      // 2. 更新相關素材的熟練度與最後練習時間
      for (const item of q.items) {
        const fresh = AppState.materials.find(m => m.id === item.id);
        if (fresh) {
          fresh.mastery = newMastery;
          fresh.lastPracticed = now;
          await StorageEngine.put('materials', fresh);
        }
      }

      await reloadAllData();
      showToast(`已紀錄「${ratingLabel}」，並更新素材熟練度！`, 'success');
      generatePracticeQuestion(ps.mode);
      renderApp();
    }

    /**
     * ============================================================================
     * 11. 分頁五：學習紀錄、常見錯誤筆記與 JSON 備份 (Records & Backup)
     * ============================================================================
     */
    function renderRecordsTab() {
      const unmastered = AppState.materials.filter(m => m.mastery !== '已掌握');
      const logs = AppState.practiceLogs;
      const mistakes = AppState.mistakes;

      return `
        <div class="space-y-4">
          <!-- 1. JSON 備份還原與 iOS Safari 資料保存提醒 -->
          <section class="academic-card p-4 border-blue-200">
            <div class="flex items-center justify-between mb-1">
              <h2 class="text-base font-bold text-slate-900">1. 資料備份與還原 (JSON)</h2>
              <span id="storage-usage-text" class="text-[11px] font-medium text-slate-500">計算容量中...</span>
            </div>
            <p class="text-xs text-slate-600 leading-relaxed mb-3">
              所有句型、詞彙、練習紀錄與錯誤筆記皆儲存在你的 iPhone 本機瀏覽器中，不經過任何外部伺服器。
            </p>

            <!-- iOS Safari 7天清理機制誠實提醒 -->
            <div class="p-3 rounded-xl bg-amber-50 border border-amber-200 text-xs text-amber-900 leading-relaxed mb-3">
              <div class="font-bold mb-0.5">⚠️ iPhone Safari 資料保存重要提醒：</div>
              若在 Safari 一般分頁連續 7 天未開啟網站，iOS 系統可能會自動清除網站本機資料；「私密瀏覽」關閉分頁也會立即清空。強烈建議：
              <br/>1) 定期點擊下方「匯出 JSON 備份」存至 iPhone「檔案 (Files)」。
              <br/>2) 透過 Safari 底部分享按鈕 →「加入主畫面」，可大幅提升本機儲存穩定度。
            </div>

            <div class="grid grid-cols-2 gap-2.5">
              <button type="button" onclick="handleExportJsonBackup()" class="touch-target rounded-xl bg-blue-700 text-white text-xs font-bold px-3.5 py-3 active:bg-blue-800">
                匯出 JSON 備份檔
              </button>
              <label class="touch-target rounded-xl border border-slate-300 bg-white text-slate-800 text-xs font-bold px-3.5 py-3 flex items-center justify-center cursor-pointer active:bg-slate-50">
                <span>匯入 JSON 還原</span>
                <input type="file" accept=".json,application/json" onchange="handleImportJsonFile(this)" class="hidden" />
              </label>
            </div>
          </section>

          <!-- 2. 常見錯誤筆記本 (手動紀錄易錯點) -->
          <section class="academic-card p-4">
            <div class="flex items-center justify-between mb-2">
              <div>
                <h2 class="text-base font-bold text-slate-900">2. 個人常見錯誤筆記本 (${mistakes.length})</h2>
                <p class="text-xs text-slate-500">記錄模考或練習時常犯的文法、搭配詞與中式英文盲點</p>
              </div>
              <button type="button" onclick="openMistakeModal()" class="touch-target px-3 py-1.5 rounded-xl bg-blue-50 text-blue-700 text-xs font-bold active:bg-blue-100 shrink-0">
                + 新增錯題
              </button>
            </div>

            ${mistakes.length === 0 ? `
              <div class="p-4 rounded-xl bg-slate-50 border border-dashed border-slate-200 text-center text-xs text-slate-500">
                尚未建立錯誤筆記。每次寫作發現介系詞誤用或中式英文時，建議立即記下！
              </div>
            ` : `
              <div class="space-y-2.5 mt-2">
                ${mistakes.map(mk => `
                  <div class="p-3 rounded-xl border border-slate-200 bg-white space-y-1.5">
                    <div class="flex items-center justify-between">
                      <span class="px-2 py-0.5 rounded-md bg-rose-50 text-rose-700 text-[11px] font-bold border border-rose-200">
                        ${escapeHtml(mk.type)}
                      </span>
                      <div class="flex items-center gap-2">
                        <span class="text-[10px] text-slate-400">${formatDate(mk.createdAt)}</span>
                        <button type="button" onclick="confirmDeleteMistake('${escapeHtml(mk.id)}')" class="text-xs text-slate-400 hover:text-rose-600">刪除</button>
                      </div>
                    </div>
                    <div class="text-xs text-rose-800 bg-rose-50/60 p-2 rounded-lg">
                      <span class="font-bold">✗ 誤：</span>${escapeHtml(mk.wrongSentence)}
                    </div>
                    <div class="text-xs text-emerald-900 bg-emerald-50/60 p-2 rounded-lg">
                      <span class="font-bold">✓ 正：</span>${escapeHtml(mk.correctSentence)}
                    </div>
                    ${mk.note ? `<p class="text-xs text-slate-600 pt-0.5">💡 ${escapeHtml(mk.note)}</p>` : ''}
                  </div>
                `).join('')}
              </div>
            `}
          </section>

          <!-- 3. 自訂複習清單 (未掌握素材快速抽考) -->
          <section class="academic-card p-4">
            <div class="flex items-center justify-between mb-2">
              <h2 class="text-base font-bold text-slate-900">3. 待複習清單 (${unmastered.length})</h2>
              ${unmastered.length > 0 ? `
                <button type="button" onclick="generatePracticeQuestion('中翻英'); switchTab('practice');" class="text-xs font-bold text-blue-700">
                  全部開始抽考 →
                </button>
              ` : ''}
            </div>
            ${unmastered.length === 0 ? `
              <p class="text-xs text-slate-500">所有已建檔素材皆已標記為「已掌握」！</p>
            ` : `
              <div class="divide-y divide-slate-100">
                ${unmastered.slice(0, 8).map(item => `
                  <div class="py-2.5 flex items-center justify-between gap-2">
                    <div class="min-w-0">
                      <div class="text-xs font-bold text-slate-900 truncate">${escapeHtml(item.english)}</div>
                      <div class="text-[11px] text-slate-500 truncate">${escapeHtml(item.chinese)} · 上次練習：${formatDate(item.lastPracticed)}</div>
                    </div>
                    <button type="button" onclick="startPracticeWithItem('${escapeHtml(item.id)}')" class="px-2.5 py-1.5 rounded-lg bg-slate-100 text-slate-700 text-xs font-semibold shrink-0 active:bg-slate-200">
                      複習
                    </button>
                  </div>
                `).join('')}
              </div>
            `}
          </section>

          <!-- 4. 練習歷史紀錄 -->
          <section class="academic-card p-4">
            <h2 class="text-base font-bold text-slate-900 mb-2">4. 近期練習紀錄 (${logs.length})</h2>
            ${logs.length === 0 ? `
              <p class="text-xs text-slate-500">尚無練習紀錄，前往「練習區」完成第一道題目吧！</p>
            ` : `
              <div class="space-y-2.5">
                ${logs.slice(0, 15).map(log => `
                  <div class="p-3 rounded-xl border border-slate-200 bg-slate-50/50 space-y-1">
                    <div class="flex items-center justify-between">
                      <span class="text-xs font-bold text-blue-800">${escapeHtml(log.mode)} · ${escapeHtml(log.theme || '')}</span>
                      <span class="px-2 py-0.5 rounded-full text-[11px] font-bold ${
                        log.rating === '完全掌握' ? 'bg-emerald-100 text-emerald-800' :
                        log.rating === '大致正確' ? 'bg-blue-100 text-blue-800' :
                        'bg-amber-100 text-amber-800'
                      }">
                        ${escapeHtml(log.rating)}
                      </span>
                    </div>
                    <p class="text-xs text-slate-800 font-medium leading-relaxed">「${escapeHtml(log.userAnswer)}」</p>
                    <div class="text-[10px] text-slate-400">${formatDate(log.practicedAt)}</div>
                  </div>
                `).join('')}
              </div>
            `}
          </section>

          <!-- 5. iPhone Safari 加入主畫面與 PWA 限制說明 -->
          <section class="academic-card p-4 text-xs text-slate-600 space-y-1.5 leading-relaxed">
            <h3 class="text-sm font-bold text-slate-900">iPhone Safari「加入主畫面」教學與 PWA 說明</h3>
            <p>1. 使用 iPhone <strong>Safari</strong> 開啟本網站（Chrome 或 LINE 內建瀏覽器無法加入主畫面）。</p>
            <p>2. 點擊工具列中央的「分享」圖示（方框向上箭頭），往下滑選擇「<strong>加入主畫面</strong>」。</p>
            <p>3. <strong>iOS PWA 實際限制說明</strong>：加入主畫面後可獲得獨立全螢幕圖示與較穩定的本機資料庫，但它仍屬於 Web 應用程式而非原生 App，受限於 iOS 系統規範，無法在背景持續下載或執行大型 AI 模型，每次開啟頁面若需使用本機模型皆須手動載入。</p>
          </section>
        </div>
      `;
    }

    async function refreshStorageUsageDisplay() {
      const el = document.getElementById('storage-usage-text');
      if (!el) return;
      const stats = await StorageEngine.getStorageStats();
      if (stats.supported) {
        const usedKB = (stats.usageBytes / 1024).toFixed(1);
        el.textContent = `已用空間約 ${usedKB} KB`;
      } else {
        el.textContent = `共 ${AppState.materials.length} 筆素材`;
      }
    }

    async function handleExportJsonBackup() {
      try {
        const payload = await StorageEngine.exportAll();
        const jsonStr = JSON.stringify(payload, null, 2);
        const now = new Date();
        const stamp = `${now.getFullYear()}${String(now.getMonth() + 1).padStart(2, '0')}${String(now.getDate()).padStart(2, '0')}-${String(now.getHours()).padStart(2, '0')}${String(now.getMinutes()).padStart(2, '0')}`;
        const fileName = `english-writing-lab-backup-${stamp}.json`;

        const blob = new Blob([jsonStr], { type: 'application/json' });
        const url = URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = fileName;
        document.body.appendChild(a);
        a.click();
        document.body.removeChild(a);
        setTimeout(() => URL.revokeObjectURL(url), 5000);

        showToast(`已匯出備份檔：${fileName}`, 'success');
      } catch (err) {
        showToast('匯出失敗，請重試', 'error');
      }
    }

    function handleImportJsonFile(inputEl) {
      const file = inputEl.files?.[0];
      if (!file) return;
      const reader = new FileReader();
      reader.onload = () => {
        try {
          const parsed = JSON.parse(String(reader.result || '{}'));
          if (!parsed?.data?.materials) {
            throw new Error('找不到有效的素材資料欄位');
          }
          const root = document.getElementById('modal-root');
          root.innerHTML = `
            <div class="bg-white w-full sm:max-w-md rounded-t-2xl sm:rounded-2xl p-5 shadow-xl border border-slate-200">
              <h3 class="text-base font-bold text-slate-900 mb-2">選擇 JSON 備份還原方式</h3>
              <p class="text-xs text-slate-600 leading-relaxed mb-4">
                備份檔內含 <strong>${parsed.data.materials.length}</strong> 則素材、<strong>${(parsed.data.practiceLogs || []).length}</strong> 筆練習紀錄。請選擇還原模式：
              </p>
              <div class="space-y-2.5">
                <button type="button" id="import-merge-btn" class="w-full touch-target rounded-xl bg-blue-700 text-white text-sm font-bold py-2.5">
                  合併匯入（保留現有資料，更新相同 ID）
                </button>
                <button type="button" id="import-replace-btn" class="w-full touch-target rounded-xl bg-rose-600 text-white text-sm font-bold py-2.5">
                  覆蓋還原（清空目前本機資料後匯入）
                </button>
                <button type="button" onclick="closeModal()" class="w-full touch-target rounded-xl border border-slate-300 text-slate-700 text-sm font-semibold py-2.5">
                  取消
                </button>
              </div>
            </div>
          `;
          root.classList.remove('hidden');
          root.classList.add('flex');

          document.getElementById('import-merge-btn').onclick = async () => {
            const count = await StorageEngine.importAll(parsed, 'merge');
            await reloadAllData();
            closeModal();
            renderApp();
            showToast(`已合併匯入 ${count} 則素材！`, 'success');
          };
          document.getElementById('import-replace-btn').onclick = async () => {
            const count = await StorageEngine.importAll(parsed, 'replace');
            await reloadAllData();
            closeModal();
            renderApp();
            showToast(`已覆蓋還原 ${count} 則素材！`, 'success');
          };
        } catch (err) {
          showToast(`JSON 解析失敗：${err.message}`, 'error');
        } finally {
          inputEl.value = '';
        }
      };
      reader.readAsText(file);
    }

    function openMistakeModal() {
      const root = document.getElementById('modal-root');
      root.innerHTML = `
        <div class="bg-white w-full sm:max-w-md rounded-t-2xl sm:rounded-2xl p-5 shadow-xl border border-slate-200">
          <div class="flex items-center justify-between mb-3">
            <h3 class="text-base font-bold text-slate-900">新增常見錯誤筆記</h3>
            <button type="button" onclick="closeModal()" class="touch-target px-2 text-sm text-slate-500">關閉</button>
          </div>
          <form id="add-mistake-form" class="space-y-3">
            <div>
              <label class="block text-xs font-semibold text-slate-700 mb-1">錯誤類型</label>
              <select name="type" class="w-full touch-target px-3 py-2.5 rounded-xl border border-slate-300">
                ${MISTAKE_TYPES.map(t => `<option value="${t}">${t}</option>`).join('')}
              </select>
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 mb-1">錯誤原句 *</label>
              <textarea name="wrongSentence" rows="2" required placeholder="例如：Although it rained heavily, but we still went out." class="w-full p-3 rounded-xl border border-slate-300"></textarea>
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 mb-1">正確寫法 *</label>
              <textarea name="correctSentence" rows="2" required placeholder="例如：Although it rained heavily, we still went out." class="w-full p-3 rounded-xl border border-slate-300"></textarea>
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 mb-1">考前提醒筆記</label>
              <input type="text" name="note" placeholder="英文 Although 與 but 不可同時出現" class="w-full touch-target px-3 py-2.5 rounded-xl border border-slate-300" />
            </div>
            <button type="submit" class="w-full touch-target rounded-xl bg-blue-700 text-white font-bold py-3">儲存錯誤筆記</button>
          </form>
        </div>
      `;
      root.classList.remove('hidden');
      root.classList.add('flex');

      document.getElementById('add-mistake-form').onsubmit = async (ev) => {
        ev.preventDefault();
        const fd = new FormData(ev.target);
        const mk = {
          id: generateId('mk'),
          type: fd.get('type'),
          wrongSentence: fd.get('wrongSentence').trim(),
          correctSentence: fd.get('correctSentence').trim(),
          note: fd.get('note').trim(),
          createdAt: Date.now()
        };
        await StorageEngine.put('mistakes', mk);
        await reloadAllData();
        closeModal();
        renderApp();
        showToast('已加入常見錯誤筆記本', 'success');
      };
    }

    function confirmDeleteMistake(id) {
      showConfirm({
        title: '刪除此筆錯誤筆記？',
        message: '確定要移除這筆錯誤紀錄嗎？',
        confirmText: '刪除',
        danger: true,
        onConfirm: async () => {
          await StorageEngine.delete('mistakes', id);
          await reloadAllData();
          renderApp();
          showToast('已刪除錯誤筆記', 'info');
        }
      });
    }

    /**
     * ============================================================================
     * 12. 主渲染引擎與應用程式啟動入口
     * ============================================================================
     */
    function renderApp() {
      const main = document.getElementById('app-main');
      if (!main) return;

      switch (AppState.activeTab) {
        case 'dashboard':
          main.innerHTML = renderDashboard();
          break;
        case 'import':
          main.innerHTML = renderImportTab();
          break;
        case 'library':
          main.innerHTML = renderLibraryTab();
          break;
        case 'practice':
          main.innerHTML = renderPracticeTab();
          break;
        case 'records':
          main.innerHTML = renderRecordsTab();
          refreshStorageUsageDisplay();
          break;
        default:
          main.innerHTML = renderDashboard();
      }
    }

    window.addEventListener('DOMContentLoaded', async () => {
      // 綁定底部導覽列點擊事件
      document.querySelectorAll('.nav-btn').forEach(btn => {
        btn.addEventListener('click', () => switchTab(btn.dataset.tab));
      });

      // 初始化 IndexedDB 並載入本機資料
      await StorageEngine.init();
      await reloadAllData();
      LocalAIManager.updateHeaderBadge();
      renderApp();
    });
  </script>
</body>
</html>
