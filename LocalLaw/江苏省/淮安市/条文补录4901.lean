import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第四十七条（节选）　市容环卫责任人应当在确定的责任区内履行市容环卫责任。市、县（区）城市管理部门应当对市容环卫责任人履行市容环卫责任开展指导和监督检查。
两项义务分句核对
-/
def check_3abed9de5f4e_47 : Rule :=
  ⟨⟨"市容环卫责任人", .must, "在确定的责任区内履行市容环卫责任"⟩, ⟨"市、县（区）城市管理部门", .must, "对市容环卫责任人履行市容环卫责任开展指导和监督检查"⟩⟩
theorem rule_3abed9de5f4e_47 (e : Evidence) :
    review check_3abed9de5f4e_47 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3abed9de5f4e_47.first = .yes ∧ e.happened true check_3abed9de5f4e_47.first = desired .must) ∧
      (e.applies false check_3abed9de5f4e_47.second = .yes ∧ e.happened false check_3abed9de5f4e_47.second = desired .must) :=
  both_iff check_3abed9de5f4e_47 e
example : tests check_3abed9de5f4e_47 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第十九条（节选）　公民应当爱护公用设施，合理使用公用设施，不得损坏、改装以及擅自占用园林绿化、文化体育、交通出行、环卫市政、消防安全等公用设施。
先义务后禁止分句核对
-/
def check_da58e444018b_19 : Rule :=
  ⟨⟨"公民", .must, "爱护公用设施，合理使用公用设施"⟩, ⟨"公民", .mustNot, "损坏、改装以及擅自占用园林绿化、文化体育、交通出行、环卫市政、消防安全等公用设施"⟩⟩
theorem rule_da58e444018b_19 (e : Evidence) :
    review check_da58e444018b_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_da58e444018b_19.first = .yes ∧ e.happened true check_da58e444018b_19.first = desired .must) ∧
      (e.applies false check_da58e444018b_19.second = .yes ∧ e.happened false check_da58e444018b_19.second = desired .mustNot) :=
  both_iff check_da58e444018b_19 e
example : tests check_da58e444018b_19 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第四十二条（节选）　有关部门和单位应当在各自职责范围内对不文明行为予以曝光和批评。市、县（区）精神文明建设指导委员会应当对未履行文明行为促进工作职责或者履行职责不力的部门和单位，予以通报、曝光、批评。
两项义务分句核对
-/
def check_da58e444018b_42 : Rule :=
  ⟨⟨"有关部门和单位", .must, "在各自职责范围内对不文明行为予以曝光和批评"⟩, ⟨"市、县（区）精神文明建设指导委员会", .must, "对未履行文明行为促进工作职责或者履行职责不力的部门和单位，予以通报、曝光、批评"⟩⟩
theorem rule_da58e444018b_42 (e : Evidence) :
    review check_da58e444018b_42 e = (.satisfied, .satisfied) ↔
      (e.applies true check_da58e444018b_42.first = .yes ∧ e.happened true check_da58e444018b_42.first = desired .must) ∧
      (e.applies false check_da58e444018b_42.second = .yes ∧ e.happened false check_da58e444018b_42.second = desired .must) :=
  both_iff check_da58e444018b_42 e
example : tests check_da58e444018b_42 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
