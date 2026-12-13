import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第七十六条（节选）　市人民代表大会常务委员会法制工作机构可以对有关地方性法规具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_77da23ff9927_76 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究"⟩
theorem rule_77da23ff9927_76 (e : Evidence) :
    review check_77da23ff9927_76 e = .matched ↔ confirmed check_77da23ff9927_76 e :=
  matched_iff check_77da23ff9927_76 e
example : tests check_77da23ff9927_76 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第八十一条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_77da23ff9927_81 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "其他设区的市人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_77da23ff9927_81 (e : Evidence) :
    review check_77da23ff9927_81 e = .matched ↔ confirmed check_77da23ff9927_81 e :=
  matched_iff check_77da23ff9927_81 e
example : tests check_77da23ff9927_81 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第二十七条（节选）　市人民政府、镇人民政府应当对城中村改造项目范围内产业情况、人居环境、生态资源开展调查，
对字限定与同案行为核对
-/
def check_6f9e7ad19338_27 : Rule :=
  ⟨"市人民政府、镇人民政府", false, .regarding, "城中村改造项目范围内产业情况、人居环境、生态资源", "开展", "调查"⟩
theorem rule_6f9e7ad19338_27 (e : Evidence) :
    review check_6f9e7ad19338_27 e = .matched ↔ confirmed check_6f9e7ad19338_27 e :=
  matched_iff check_6f9e7ad19338_27 e
example : tests check_6f9e7ad19338_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第十条（节选）　施工现场的建筑垃圾管理纳入文明施工管理范围，有关主管部门应当对其监督管理的工程项目施工现场的建筑垃圾源头减量、现场分类、回收利用、污染防治等工作进行监督检查。
对字限定与同案行为核对
-/
def check_cc5fd54fd3b5_10 : Rule :=
  ⟨"施工现场的建筑垃圾管理纳入文明施工管理范围，有关主管部门", false, .regarding, "其监督管理的工程项目施工现场的建筑垃圾源头减量、现场分类、回收利用、污染防治等工作", "进行", "监督检查"⟩
theorem rule_cc5fd54fd3b5_10 (e : Evidence) :
    review check_cc5fd54fd3b5_10 e = .matched ↔ confirmed check_cc5fd54fd3b5_10 e :=
  matched_iff check_cc5fd54fd3b5_10 e
example : tests check_cc5fd54fd3b5_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第十五条（节选）　学校应当将文明行为规范纳入学校法治教育和德育教育范围，
将字限定与同案行为核对
-/
def check_c6ed0a405891_15 : Rule :=
  ⟨"学校", false, .object, "文明行为规范", "纳入", "学校法治教育和德育教育范围"⟩
theorem rule_c6ed0a405891_15 (e : Evidence) :
    review check_c6ed0a405891_15 e = .matched ↔ confirmed check_c6ed0a405891_15 e :=
  matched_iff check_c6ed0a405891_15 e
example : tests check_c6ed0a405891_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《东莞市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
原文节选
第十八条（节选）　市人民政府、镇人民政府（街道办事处）应当将人口密集区、易涝点、交通和通信干线、农作物主产区、重要江河流域、森林、渔场、港口、码头、旅游景区（点）作为气象灾害监测的重点区域，
将字限定与同案行为核对
-/
def check_5b537ffb3585_18 : Rule :=
  ⟨"市人民政府、镇人民政府（街道办事处）", false, .object, "人口密集区、易涝点、交通和通信干线、农作物主产区、重要江河流域、森林、渔场、港口、码头、旅游景区（点）", "作为", "气象灾害监测的重点区域"⟩
theorem rule_5b537ffb3585_18 (e : Evidence) :
    review check_5b537ffb3585_18 e = .matched ↔ confirmed check_5b537ffb3585_18 e :=
  matched_iff check_5b537ffb3585_18 e
example : tests check_5b537ffb3585_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《东莞市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
原文节选
第十四条（节选）　长安镇、黄江镇人民政府应当与深圳市相关区人民政府加强沟通，
与字限定与同案行为核对
-/
def check_5f2ea196e95c_14 : Rule :=
  ⟨"长安镇、黄江镇人民政府", false, .withParty, "深圳市相关区人民政府", "加强", "沟通"⟩
theorem rule_5f2ea196e95c_14 (e : Evidence) :
    review check_5f2ea196e95c_14 e = .matched ↔ confirmed check_5f2ea196e95c_14 e :=
  matched_iff check_5f2ea196e95c_14 e
example : tests check_5f2ea196e95c_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第二十四条（节选）　零散工业废水处理单位应当对收集的零散工业废水进行集中处理，
对字限定与同案行为核对
-/
def check_5075cc15ef91_24 : Rule :=
  ⟨"零散工业废水处理单位", false, .regarding, "收集的零散工业废水", "进行", "集中处理"⟩
theorem rule_5075cc15ef91_24 (e : Evidence) :
    review check_5075cc15ef91_24 e = .matched ↔ confirmed check_5075cc15ef91_24 e :=
  matched_iff check_5075cc15ef91_24 e
example : tests check_5075cc15ef91_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
