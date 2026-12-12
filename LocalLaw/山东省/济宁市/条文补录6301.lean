import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第三十三条（节选）　取用泗河水资源的单位和个人，应当按照规定向有审批权限的部门申请取水许可，
明示办理依据核对
-/
def check_e4bb4907277a_33 : Rule :=
  ⟨"取用泗河水资源的单位和个人，应当", false, "按照规定", "向有审批权限的部门申请取水许可", .rules, false⟩
theorem rule_e4bb4907277a_33 (e : Evidence) :
    review check_e4bb4907277a_33 e = .met ↔ observed check_e4bb4907277a_33 e :=
  met_iff check_e4bb4907277a_33 e
example : tests check_e4bb4907277a_33 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
