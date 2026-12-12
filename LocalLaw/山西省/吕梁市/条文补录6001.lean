import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第八条（节选）　任何单位和个人都应当遵守城乡规划或者国土空间规划及其相关法律、法规规定，不得进行违法建设或者从违法建设中获利。
同案履行及禁止核对
-/
def check_100b8614b602_8 : Rule :=
  ⟨"任何单位和个人都应当", "遵守城乡规划或者国土空间规划及其相关法律、法规规定", "不得", "进行违法建设或者从违法建设中获利", .mustNot⟩
theorem rule_100b8614b602_8 (e : Evidence) :
    review check_100b8614b602_8 e = .met ↔ complete check_100b8614b602_8 e :=
  met_iff check_100b8614b602_8 e
example : tests check_100b8614b602_8 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
