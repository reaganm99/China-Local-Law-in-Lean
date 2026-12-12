import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第三十二条（节选）　公交站亭、公共汽车和建设工地围挡等载体应当按照规定发布公益广告，
明示办理依据核对
-/
def check_dfe6c882ef56_32 : Rule :=
  ⟨"公交站亭、公共汽车和建设工地围挡等载体应当", false, "按照规定", "发布公益广告", .rules, false⟩
theorem rule_dfe6c882ef56_32 (e : Evidence) :
    review check_dfe6c882ef56_32 e = .met ↔ observed check_dfe6c882ef56_32 e :=
  met_iff check_dfe6c882ef56_32 e
example : tests check_dfe6c882ef56_32 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
