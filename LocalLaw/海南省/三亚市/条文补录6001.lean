import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第十八条（节选）　中小学校、幼儿园的校舍、设施和场地应当规范利用、严格管理，不得擅自出租、转让或者改作他用。
同案履行及禁止核对
-/
def check_b5a4d57e07a4_18 : Rule :=
  ⟨"中小学校、幼儿园的校舍、设施和场地应当", "规范利用、严格管理", "不得", "擅自出租、转让或者改作他用", .mustNot⟩
theorem rule_b5a4d57e07a4_18 (e : Evidence) :
    review check_b5a4d57e07a4_18 e = .met ↔ complete check_b5a4d57e07a4_18 e :=
  met_iff check_b5a4d57e07a4_18 e
example : tests check_b5a4d57e07a4_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第二十四条（节选）　配建的中小学校、幼儿园应当与新建居住区项目同时办理规划、土地、建设等审批手续，并与新建居住区项目同步设计、同步施工、同步验收、同步交付。
同案两步履行核对
-/
def check_b5a4d57e07a4_24 : Rule :=
  ⟨"配建的中小学校、幼儿园应当", "与新建居住区项目同时办理规划、土地、建设等审批手续", "并", "与新建居住区项目同步设计、同步施工、同步验收、同步交付", .must⟩
theorem rule_b5a4d57e07a4_24 (e : Evidence) :
    review check_b5a4d57e07a4_24 e = .met ↔ complete check_b5a4d57e07a4_24 e :=
  met_iff check_b5a4d57e07a4_24 e
example : tests check_b5a4d57e07a4_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第二十三条（节选）　乡村民宿经营者向消费者提供的服务信息和广告宣传应当客观真实，不得虚假宣传、误导消费者。
同案履行及禁止核对
-/
def check_c97512fdbe0e_23 : Rule :=
  ⟨"乡村民宿经营者向消费者提供的服务信息和广告宣传应当", "客观真实", "不得", "虚假宣传、误导消费者", .mustNot⟩
theorem rule_c97512fdbe0e_23 (e : Evidence) :
    review check_c97512fdbe0e_23 e = .met ↔ complete check_c97512fdbe0e_23 e :=
  met_iff check_c97512fdbe0e_23 e
example : tests check_c97512fdbe0e_23 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
