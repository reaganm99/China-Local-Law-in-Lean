import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第七条（节选）　中小企业应当履行法律、法规规定的义务，承担社会责任，诚实守信，依法经营，不得损害社会公共利益和职工的合法权益。
先义务后禁止分句核对
-/
def check_47043b4c55d2_7 : Rule :=
  ⟨⟨"中小企业", .must, "履行法律、法规规定的义务，承担社会责任，诚实守信，依法经营"⟩, ⟨"中小企业", .mustNot, "损害社会公共利益和职工的合法权益"⟩⟩
theorem rule_47043b4c55d2_7 (e : Evidence) :
    review check_47043b4c55d2_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_47043b4c55d2_7.first = .yes ∧ e.happened true check_47043b4c55d2_7.first = desired .must) ∧
      (e.applies false check_47043b4c55d2_7.second = .yes ∧ e.happened false check_47043b4c55d2_7.second = desired .mustNot) :=
  both_iff check_47043b4c55d2_7 e
example : tests check_47043b4c55d2_7 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第四条（节选）　市和区、县（市）工会应当成立工会劳动法律监督委员会。基层工会应当设立劳动法律监督委员会或者监督小组。
两项义务分句核对
-/
def check_fe5935cf430c_4 : Rule :=
  ⟨⟨"市和区、县（市）工会", .must, "成立工会劳动法律监督委员会"⟩, ⟨"基层工会", .must, "设立劳动法律监督委员会或者监督小组"⟩⟩
theorem rule_fe5935cf430c_4 (e : Evidence) :
    review check_fe5935cf430c_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fe5935cf430c_4.first = .yes ∧ e.happened true check_fe5935cf430c_4.first = desired .must) ∧
      (e.applies false check_fe5935cf430c_4.second = .yes ∧ e.happened false check_fe5935cf430c_4.second = desired .must) :=
  both_iff check_fe5935cf430c_4 e
example : tests check_fe5935cf430c_4 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第二十二条（节选）　市和区、县（市）发展改革主管部门应当会同有关部门和单位建立以社会信用为基础，贯穿社会信用主体全生命周期，衔接事前、事中、事后全监管环节的新型监管机制，提升监管能力和水平。市和区、县（市）发展改革主管部门应当会同有关部门和单位建立健全守信激励和失信惩戒机制，依据社会信用主体信用状况实施奖惩措施。
两项义务分句核对
-/
def check_7964b1f8de6f_22 : Rule :=
  ⟨⟨"市和区、县（市）发展改革主管部门", .must, "会同有关部门和单位建立以社会信用为基础，贯穿社会信用主体全生命周期，衔接事前、事中、事后全监管环节的新型监管机制，提升监管能力和水平"⟩, ⟨"市和区、县（市）发展改革主管部门", .must, "会同有关部门和单位建立健全守信激励和失信惩戒机制，依据社会信用主体信用状况实施奖惩措施"⟩⟩
theorem rule_7964b1f8de6f_22 (e : Evidence) :
    review check_7964b1f8de6f_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7964b1f8de6f_22.first = .yes ∧ e.happened true check_7964b1f8de6f_22.first = desired .must) ∧
      (e.applies false check_7964b1f8de6f_22.second = .yes ∧ e.happened false check_7964b1f8de6f_22.second = desired .must) :=
  both_iff check_7964b1f8de6f_22 e
example : tests check_7964b1f8de6f_22 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
