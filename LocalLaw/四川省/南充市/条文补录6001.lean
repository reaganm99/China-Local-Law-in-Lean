import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第五条（节选）　市、县（市、区）人民政府编制生态环境保护规划，应当落实长江流域国土空间规划、省人民政府批准的嘉陵江流域生态环境保护规划的要求，健全生态环境分区管控体系。
并列行动分别核对
-/
def check_ca9bca9bef45_5 : Rule :=
  ⟨"市、县（市、区）人民政府编制生态环境保护规划，应当", "落实长江流域国土空间规划、省人民政府批准的嘉陵江流域生态环境保护规划的要求", "", "健全生态环境分区管控体系", .must⟩
theorem rule_ca9bca9bef45_5 (e : Evidence) :
    review check_ca9bca9bef45_5 e = .met ↔ complete check_ca9bca9bef45_5 e :=
  met_iff check_ca9bca9bef45_5 e
example : tests check_ca9bca9bef45_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第二十五条（节选）　生活垃圾的运输应当按照规定的时间和路线进行，不得沿途丢弃、遗撒、随意倾倒。
同案履行及禁止核对
-/
def check_421bb1e539e8_25 : Rule :=
  ⟨"生活垃圾的运输应当", "按照规定的时间和路线进行", "不得", "沿途丢弃、遗撒、随意倾倒", .mustNot⟩
theorem rule_421bb1e539e8_25 (e : Evidence) :
    review check_421bb1e539e8_25 e = .met ↔ complete check_421bb1e539e8_25 e :=
  met_iff check_421bb1e539e8_25 e
example : tests check_421bb1e539e8_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
