import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第八条（节选）　特许经营期限届满前三个月，市、旗县区人民政府或者其交通运输主管部门应当按照规定重新确定城市公共交通企业。
明示办理依据核对
-/
def check_b15b544c0e05_8 : Rule :=
  ⟨"特许经营期限届满前三个月，市、旗县区人民政府或者其交通运输主管部门应当", false, "按照规定", "重新确定城市公共交通企业", .rules, false⟩
theorem rule_b15b544c0e05_8 (e : Evidence) :
    review check_b15b544c0e05_8 e = .met ↔ observed check_b15b544c0e05_8 e :=
  met_iff check_b15b544c0e05_8 e
example : tests check_b15b544c0e05_8 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
