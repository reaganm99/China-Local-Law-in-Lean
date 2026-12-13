import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第四十六条（节选）　逾期未改正的，处一万元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_e4c762e9c138_46 : Rule :=
  ⟨"逾期未改正的", "处一万元罚款", .impose⟩
theorem rule_e4c762e9c138_46 (e : Evidence) :
    inspectCase check_e4c762e9c138_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4c762e9c138_46.situation = .yes ∧ e.responseScope check_e4c762e9c138_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4c762e9c138_46.branch e = .yes ∧
    e.record check_e4c762e9c138_46.branch check_e4c762e9c138_46.response = .yes :=
  documented_iff check_e4c762e9c138_46 e
example : tests check_e4c762e9c138_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第四十八条（节选）　市、旗县区人民政府，市、旗县区房屋使用安全管理行政主管部门，乡镇和街道办事处以及相关职能部门和工作人员，在房屋使用安全管理工作中滥用职权、徇私舞弊或者不履行房屋使用安全监督管理职责的，按照有关规定给予行政处分,构成犯罪的，依法追究刑事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_c6254c05db57_48 : Rule :=
  ⟨"市、旗县区人民政府，市、旗县区房屋使用安全管理行政主管部门，乡镇和街道办事处以及相关职能部门和工作人员，在房屋使用安全管理工作中滥用职权、徇私舞弊或者不履行房屋使用安全监督管理职责的，按照有关规定给予行政处分,构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_c6254c05db57_48 (e : Evidence) :
    inspectCase check_c6254c05db57_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6254c05db57_48.situation = .yes ∧ e.responseScope check_c6254c05db57_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6254c05db57_48.branch e = .yes ∧
    e.record check_c6254c05db57_48.branch check_c6254c05db57_48.response = .yes :=
  documented_iff check_c6254c05db57_48 e
example : tests check_c6254c05db57_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
