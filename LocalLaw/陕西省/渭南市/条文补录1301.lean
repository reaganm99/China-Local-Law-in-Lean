import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第三十六条（节选）　禁止在核心保护区、重点保护区勘探、开发矿产资源和开山采石。
直接禁止行为
-/
def check_0373655375c3_36 : Rule := ⟨.direct, "", "", "在核心保护区、重点保护区勘探、开发矿产资源和开山采石"⟩
theorem rule_0373655375c3_36 (e : Evidence) :
    review check_0373655375c3_36 e = .conflict ↔ conflictFacts check_0373655375c3_36 e :=
  conflict_iff check_0373655375c3_36 e
example : tests check_0373655375c3_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第四十五条（节选）　在核心保护区、重点保护区不得新建、扩建、异地重建宗教活动场所。
直接禁止行为
-/
def check_0373655375c3_45 : Rule := ⟨.direct, "在核心保护区、重点保护区", "", "新建、扩建、异地重建宗教活动场所"⟩
theorem rule_0373655375c3_45 (e : Evidence) :
    review check_0373655375c3_45 e = .conflict ↔ conflictFacts check_0373655375c3_45 e :=
  conflict_iff check_0373655375c3_45 e
example : tests check_0373655375c3_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第六十六条（节选）　市人民政府规章不得设定行政强制措施和行政许可。
直接禁止行为
-/
def check_c2820e8b8453_66 : Rule := ⟨.direct, "市人民政府规章", "", "设定行政强制措施和行政许可"⟩
theorem rule_c2820e8b8453_66 (e : Evidence) :
    review check_c2820e8b8453_66 e = .conflict ↔ conflictFacts check_c2820e8b8453_66 e :=
  conflict_iff check_c2820e8b8453_66 e
example : tests check_c2820e8b8453_66 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第三十七条（节选）　从事餐饮服务、食品生产加工等活动的单位产生的餐饮垃圾，不得直接排入公共水域、厕所、市政管道或者混入其他生活垃圾。
直接禁止行为
-/
def check_b8fd2ca845e3_37 : Rule := ⟨.direct, "从事餐饮服务、食品生产加工等活动的单位产生的餐饮垃圾，", "", "直接排入公共水域、厕所、市政管道或者混入其他生活垃圾"⟩
theorem rule_b8fd2ca845e3_37 (e : Evidence) :
    review check_b8fd2ca845e3_37 e = .conflict ↔ conflictFacts check_b8fd2ca845e3_37 e :=
  conflict_iff check_b8fd2ca845e3_37 e
example : tests check_b8fd2ca845e3_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第十六条（节选）　在集中供热管网覆盖的区域，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_baec4ad0fda2_16 : Rule := ⟨.direct, "在集中供热管网覆盖的区域，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_baec4ad0fda2_16 (e : Evidence) :
    review check_baec4ad0fda2_16 e = .conflict ↔ conflictFacts check_baec4ad0fda2_16 e :=
  conflict_iff check_baec4ad0fda2_16 e
example : tests check_baec4ad0fda2_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第三十三条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_baec4ad0fda2_33 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_baec4ad0fda2_33 (e : Evidence) :
    review check_baec4ad0fda2_33 e = .conflict ↔ conflictFacts check_baec4ad0fda2_33 e :=
  conflict_iff check_baec4ad0fda2_33 e
example : tests check_baec4ad0fda2_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第三十六条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_baec4ad0fda2_36 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_baec4ad0fda2_36 (e : Evidence) :
    review check_baec4ad0fda2_36 e = .conflict ↔ conflictFacts check_baec4ad0fda2_36 e :=
  conflict_iff check_baec4ad0fda2_36 e
example : tests check_baec4ad0fda2_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《渭南市潼关肉夹馍产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc
原文节选
第十九条（节选）　不得向食品生产经营者收取检验费和其他费用。
直接禁止行为
-/
def check_8836b28851b8_19 : Rule := ⟨.direct, "", "", "向食品生产经营者收取检验费和其他费用"⟩
theorem rule_8836b28851b8_19 (e : Evidence) :
    review check_8836b28851b8_19 e = .conflict ↔ conflictFacts check_8836b28851b8_19 e :=
  conflict_iff check_8836b28851b8_19 e
example : tests check_8836b28851b8_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第十二条（节选）　在魏长城建设控制地带内进行建设工程，不得破坏魏长城的历史风貌；
直接禁止行为
-/
def check_96824477e22c_12 : Rule := ⟨.direct, "在魏长城建设控制地带内进行建设工程，", "", "破坏魏长城的历史风貌"⟩
theorem rule_96824477e22c_12 (e : Evidence) :
    review check_96824477e22c_12 e = .conflict ↔ conflictFacts check_96824477e22c_12 e :=
  conflict_iff check_96824477e22c_12 e
example : tests check_96824477e22c_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
