import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第四十四条（节选）　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理，不得直接排入公共水域、厕所、市政管道或者混入其他生活垃圾。
同案履行及禁止核对
-/
def check_e4f9fb83b21e_44 : Rule :=
  ⟨"产生、收集厨余垃圾的单位和其他生产经营者，应当", "将厨余垃圾交由具备相应资质条件的单位进行无害化处理", "不得", "直接排入公共水域、厕所、市政管道或者混入其他生活垃圾", .mustNot⟩
theorem rule_e4f9fb83b21e_44 (e : Evidence) :
    review check_e4f9fb83b21e_44 e = .met ↔ complete check_e4f9fb83b21e_44 e :=
  met_iff check_e4f9fb83b21e_44 e
example : tests check_e4f9fb83b21e_44 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
