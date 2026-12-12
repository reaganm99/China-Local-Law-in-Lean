import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第二十五条（节选）　实行排污许可管理的企业事业单位和其他生产经营者应当按照规定取得排污许可证，
明示办理依据核对
-/
def check_0dfddc58cb18_25 : Rule :=
  ⟨"实行排污许可管理的企业事业单位和其他生产经营者应当", false, "按照规定", "取得排污许可证", .rules, false⟩
theorem rule_0dfddc58cb18_25 (e : Evidence) :
    review check_0dfddc58cb18_25 e = .met ↔ observed check_0dfddc58cb18_25 e :=
  met_iff check_0dfddc58cb18_25 e
example : tests check_0dfddc58cb18_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
