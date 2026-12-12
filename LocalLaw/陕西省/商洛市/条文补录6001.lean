import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第十条（节选）　城市排水防涝专项规划应当符合国土空间总体规划，并与水污染防治、防洪、环境保护、海绵城市、地下空间开发利用、人防工程建设等专项规划相衔接。
同案两步履行核对
-/
def check_25738959af5e_10 : Rule :=
  ⟨"城市排水防涝专项规划应当", "符合国土空间总体规划", "并", "与水污染防治、防洪、环境保护、海绵城市、地下空间开发利用、人防工程建设等专项规划相衔接", .must⟩
theorem rule_25738959af5e_10 (e : Evidence) :
    review check_25738959af5e_10 e = .met ↔ complete check_25738959af5e_10 e :=
  met_iff check_25738959af5e_10 e
example : tests check_25738959af5e_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
