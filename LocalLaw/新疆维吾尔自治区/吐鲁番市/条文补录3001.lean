import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第二十六条（节选）　提案人向市人民代表大会提出的议案，应当写明议案的理由及解决问题的方案。
明示记载内容核对
-/
def check_e0cec71978f7_26 : Rule := ⟨"提案人向市人民代表大会提出的议案，", .record, none, "写明", "议案的理由及解决问题的方案", []⟩
theorem rule_e0cec71978f7_26 (e : Evidence) :
    review check_e0cec71978f7_26 e = .unmet ↔ deficient check_e0cec71978f7_26 e :=
  gap_iff check_e0cec71978f7_26 e
example : tests check_e0cec71978f7_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第四十五条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_e0cec71978f7_45 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_e0cec71978f7_45 (e : Evidence) :
    review check_e0cec71978f7_45 e = .unmet ↔ deficient check_e0cec71978f7_45 e :=
  gap_iff check_e0cec71978f7_45 e
example : tests check_e0cec71978f7_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第五十一条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_e0cec71978f7_51 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_e0cec71978f7_51 (e : Evidence) :
    review check_e0cec71978f7_51 e = .unmet ↔ deficient check_e0cec71978f7_51 e :=
  gap_iff check_e0cec71978f7_51 e
example : tests check_e0cec71978f7_51 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吐鲁番市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64
原文节选
第六条（节选）　应急预案应当明确组织指挥机制、风险管控、监测预警、信息报告、组织自救互救、应急处置措施、现场管控、队伍物资保障等内容。
明确事项核对
-/
def check_7881e297d18d_6 : Rule := ⟨"应急预案", .specify, none, "明确", "组织指挥机制、风险管控、监测预警、信息报告、组织自救互救、应急处置措施、现场管控、队伍物资保障等内容", []⟩
theorem rule_7881e297d18d_6 (e : Evidence) :
    review check_7881e297d18d_6 e = .unmet ↔ deficient check_7881e297d18d_6 e :=
  gap_iff check_7881e297d18d_6 e
example : tests check_7881e297d18d_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
