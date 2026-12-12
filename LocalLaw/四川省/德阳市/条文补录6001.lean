import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第十七条（节选）　市、县（市、区）人民政府文化主管部门和其他有关部门应当利用报刊、广播、电视和新兴媒体，组织开展孝文化宣传推广。
并列行动分别核对
-/
def check_14dd5fec70dc_17 : Rule :=
  ⟨"市、县（市、区）人民政府文化主管部门和其他有关部门应当", "利用报刊、广播、电视和新兴媒体", "", "组织开展孝文化宣传推广", .must⟩
theorem rule_14dd5fec70dc_17 (e : Evidence) :
    review check_14dd5fec70dc_17 e = .met ↔ complete check_14dd5fec70dc_17 e :=
  met_iff check_14dd5fec70dc_17 e
example : tests check_14dd5fec70dc_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第十条（节选）　对绵竹年画资源丰富、自然生态和人文环境良好、社会广泛认同的村、社区等特定区域，市、县（市、区）人民政府文化主管部门应当划定保护范围，实行区域性整体保护。
并列行动分别核对
-/
def check_2ce8be850ce8_10 : Rule :=
  ⟨"对绵竹年画资源丰富、自然生态和人文环境良好、社会广泛认同的村、社区等特定区域，市、县（市、区）人民政府文化主管部门应当", "划定保护范围", "", "实行区域性整体保护", .must⟩
theorem rule_2ce8be850ce8_10 (e : Evidence) :
    review check_2ce8be850ce8_10 e = .met ↔ complete check_2ce8be850ce8_10 e :=
  met_iff check_2ce8be850ce8_10 e
example : tests check_2ce8be850ce8_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
