import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第四十四条（节选）　突发公共卫生事件期间，监察机关应当按照管理权限加强对承担应急工作职责公职人员的监督管理，
明示办理依据核对
-/
def check_69ddfbab9c65_44 : Rule :=
  ⟨"突发公共卫生事件期间，监察机关应当", false, "按照管理权限", "加强对承担应急工作职责公职人员的监督管理", .power, false⟩
theorem rule_69ddfbab9c65_44 (e : Evidence) :
    review check_69ddfbab9c65_44 e = .met ↔ observed check_69ddfbab9c65_44 e :=
  met_iff check_69ddfbab9c65_44 e
example : tests check_69ddfbab9c65_44 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

end LocalLaw.Supplement
