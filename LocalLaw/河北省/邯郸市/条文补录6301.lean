import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第五条（节选）　爱卫会各成员单位应当按照职责分工做好本部门承担的爱国卫生工作，
明示办理依据核对
-/
def check_6106e8ddad70_5 : Rule :=
  ⟨"爱卫会各成员单位应当", false, "按照职责分工", "做好本部门承担的爱国卫生工作", .division, false⟩
theorem rule_6106e8ddad70_5 (e : Evidence) :
    review check_6106e8ddad70_5 e = .met ↔ observed check_6106e8ddad70_5 e :=
  met_iff check_6106e8ddad70_5 e
example : tests check_6106e8ddad70_5 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
