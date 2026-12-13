import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当与人民法院建立常态化联动机制，
与字限定与同案行为核对
-/
def check_51c0390a6eaf_24 : Rule :=
  ⟨"市、县（市、区）人民政府", false, .withParty, "人民法院", "建立", "常态化联动机制"⟩
theorem rule_51c0390a6eaf_24 (e : Evidence) :
    review check_51c0390a6eaf_24 e = .matched ↔ confirmed check_51c0390a6eaf_24 e :=
  matched_iff check_51c0390a6eaf_24 e
example : tests check_51c0390a6eaf_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第六十一条（节选）　常务委员会工作机构可以对有关地方性法规的具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_0d01e7fd8e81_61 : Rule :=
  ⟨"常务委员会工作机构", true, .regarding, "有关地方性法规的具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_0d01e7fd8e81_61 (e : Evidence) :
    review check_0d01e7fd8e81_61 e = .matched ↔ confirmed check_0d01e7fd8e81_61 e :=
  matched_iff check_0d01e7fd8e81_61 e
example : tests check_0d01e7fd8e81_61 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第二十八条（节选）　街道办事处、镇人民政府应当与沿路单位、商户、住户签订道路绿化门前包保责任协议。
与字限定与同案行为核对
-/
def check_ff61b9dc1ac9_28 : Rule :=
  ⟨"街道办事处、镇人民政府", false, .withParty, "沿路单位、商户、住户", "签订", "道路绿化门前包保责任协议"⟩
theorem rule_ff61b9dc1ac9_28 (e : Evidence) :
    review check_ff61b9dc1ac9_28 e = .matched ↔ confirmed check_ff61b9dc1ac9_28 e :=
  matched_iff check_ff61b9dc1ac9_28 e
example : tests check_ff61b9dc1ac9_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第二十条（节选）　已有建筑物驻地网的新建、改建，应当对通信、互联网、广播电视等业务经营者和其他驻地网建设单位实行平等接入、公平竞争。
对字限定与同案行为核对
-/
def check_9749cb09df81_20 : Rule :=
  ⟨"已有建筑物驻地网的新建、改建，", false, .regarding, "通信、互联网、广播电视等业务经营者和其他驻地网建设单位", "实行", "平等接入、公平竞争"⟩
theorem rule_9749cb09df81_20 (e : Evidence) :
    review check_9749cb09df81_20 e = .matched ↔ confirmed check_9749cb09df81_20 e :=
  matched_iff check_9749cb09df81_20 e
example : tests check_9749cb09df81_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第二十三条（节选）　市人民政府生态环境部门和流域生态环境监督管理机构应当对水功能区的水生态环境质量状况进行监测，
对字限定与同案行为核对
-/
def check_e4bb4907277a_23 : Rule :=
  ⟨"市人民政府生态环境部门和流域生态环境监督管理机构", false, .regarding, "水功能区的水生态环境质量状况", "进行", "监测"⟩
theorem rule_e4bb4907277a_23 (e : Evidence) :
    review check_e4bb4907277a_23 e = .matched ↔ confirmed check_e4bb4907277a_23 e :=
  matched_iff check_e4bb4907277a_23 e
example : tests check_e4bb4907277a_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
