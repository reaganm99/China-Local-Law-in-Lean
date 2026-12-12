import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第十六条（节选）　政府投资的城市绿化工程竣工后，城市绿化行政主管部门应当按照管理权限组织验收，
明示办理依据核对
-/
def check_c00ed16539d1_16 : Rule :=
  ⟨"政府投资的城市绿化工程竣工后，城市绿化行政主管部门应当", false, "按照管理权限", "组织验收", .power, false⟩
theorem rule_c00ed16539d1_16 (e : Evidence) :
    review check_c00ed16539d1_16 e = .met ↔ observed check_c00ed16539d1_16 e :=
  met_iff check_c00ed16539d1_16 e
example : tests check_c00ed16539d1_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

end LocalLaw.Supplement
