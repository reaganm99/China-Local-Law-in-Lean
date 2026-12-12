import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第五十条（节选）　物业服务人应当依照有关规定在物业服务区域内显著位置公示服务事项、服务质量等级、服务标准、收费项目及明细、收费标准等事项。
明示办理依据核对
-/
def check_6e1c84881818_50 : Rule :=
  ⟨"物业服务人应当", false, "依照有关规定", "在物业服务区域内显著位置公示服务事项、服务质量等级、服务标准、收费项目及明细、收费标准等事项", .rules, false⟩
theorem rule_6e1c84881818_50 (e : Evidence) :
    review check_6e1c84881818_50 e = .met ↔ observed check_6e1c84881818_50 e :=
  met_iff check_6e1c84881818_50 e
example : tests check_6e1c84881818_50 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
