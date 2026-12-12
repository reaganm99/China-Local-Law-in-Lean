import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第十六条（节选）　资江流域污水处理运营单位、污泥处理处置单位应当按照国家规定和标准，对污泥进行减量化、资源化、无害化处理处置，建立污泥管理台账，不得随意倾倒、堆放、丢弃或者遗撒。
先义务后禁止分句核对
-/
def check_3903067399c5_16 : Rule :=
  ⟨⟨"资江流域污水处理运营单位、污泥处理处置单位", .must, "按照国家规定和标准，对污泥进行减量化、资源化、无害化处理处置，建立污泥管理台账"⟩, ⟨"资江流域污水处理运营单位、污泥处理处置单位", .mustNot, "随意倾倒、堆放、丢弃或者遗撒"⟩⟩
theorem rule_3903067399c5_16 (e : Evidence) :
    review check_3903067399c5_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3903067399c5_16.first = .yes ∧ e.happened true check_3903067399c5_16.first = desired .must) ∧
      (e.applies false check_3903067399c5_16.second = .yes ∧ e.happened false check_3903067399c5_16.second = desired .mustNot) :=
  both_iff check_3903067399c5_16 e
example : tests check_3903067399c5_16 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第二十条（节选）　市、资江流域县（区）人民政府应当落实河道保洁责任制，科学划定河道保洁范围，保障河道保洁经费，建立河道保洁考评制度，组织有关单位对资江流域河道垃圾、漂浮物、有害藻类等进行清理打捞。资江流域航道枢纽、水电站、水库、大坝等水利水电工程管理经营单位应当做好其管理范围内河道垃圾、漂浮物、有害藻类等的清理打捞工作。
两项义务分句核对
-/
def check_3903067399c5_20 : Rule :=
  ⟨⟨"市、资江流域县（区）人民政府", .must, "落实河道保洁责任制，科学划定河道保洁范围，保障河道保洁经费，建立河道保洁考评制度，组织有关单位对资江流域河道垃圾、漂浮物、有害藻类等进行清理打捞"⟩, ⟨"资江流域航道枢纽、水电站、水库、大坝等水利水电工程管理经营单位", .must, "做好其管理范围内河道垃圾、漂浮物、有害藻类等的清理打捞工作"⟩⟩
theorem rule_3903067399c5_20 (e : Evidence) :
    review check_3903067399c5_20 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3903067399c5_20.first = .yes ∧ e.happened true check_3903067399c5_20.first = desired .must) ∧
      (e.applies false check_3903067399c5_20.second = .yes ∧ e.happened false check_3903067399c5_20.second = desired .must) :=
  both_iff check_3903067399c5_20 e
example : tests check_3903067399c5_20 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
