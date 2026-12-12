import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第二十一条（节选）　工作流转单应当全面记录服务对象基本信息和事项内容以及事项的受理、办理、回访、督办情况等信息，并作为热线工作管理和监督考核的依据。
同案两步履行核对
-/
def check_7cec47f9997d_21 : Rule :=
  ⟨"工作流转单应当", "全面记录服务对象基本信息和事项内容以及事项的受理、办理、回访、督办情况等信息", "并", "作为热线工作管理和监督考核的依据", .must⟩
theorem rule_7cec47f9997d_21 (e : Evidence) :
    review check_7cec47f9997d_21 e = .met ↔ complete check_7cec47f9997d_21 e :=
  met_iff check_7cec47f9997d_21 e
example : tests check_7cec47f9997d_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第三十四条（节选）　公园内配套商业服务设施应当面向大众提供服务，不得设立私人会所、实行会员制管理、设置最低消费。
同案履行及禁止核对
-/
def check_d3134a3c0314_34 : Rule :=
  ⟨"公园内配套商业服务设施应当", "面向大众提供服务", "不得", "设立私人会所、实行会员制管理、设置最低消费", .mustNot⟩
theorem rule_d3134a3c0314_34 (e : Evidence) :
    review check_d3134a3c0314_34 e = .met ↔ complete check_d3134a3c0314_34 e :=
  met_iff check_d3134a3c0314_34 e
example : tests check_d3134a3c0314_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第三十六条（节选）　市、县（区）人民政府民政部门定期组织有关方面专家或者委托相关社会组织、第三方专业机构等，对养老服务组织的人员配备、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等事项进行综合评估，评估结果应当向社会公开，并作为政府购买服务、发放建设和运营补贴等的参考依据。
同案两步履行核对
-/
def check_3d1a6aedcaf1_36 : Rule :=
  ⟨"市、县（区）人民政府民政部门定期组织有关方面专家或者委托相关社会组织、第三方专业机构等，对养老服务组织的人员配备、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等事项进行综合评估，评估结果应当", "向社会公开", "并", "作为政府购买服务、发放建设和运营补贴等的参考依据", .must⟩
theorem rule_3d1a6aedcaf1_36 (e : Evidence) :
    review check_3d1a6aedcaf1_36 e = .met ↔ complete check_3d1a6aedcaf1_36 e :=
  met_iff check_3d1a6aedcaf1_36 e
example : tests check_3d1a6aedcaf1_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第十条（节选）　海洋牧场建设应当符合海洋牧场规划、海洋环境保护规划和环境保护标准，不得影响海洋环境质量或者损害相邻海域的功能。
同案履行及禁止核对
-/
def check_8be92b1744b7_10 : Rule :=
  ⟨"海洋牧场建设应当", "符合海洋牧场规划、海洋环境保护规划和环境保护标准", "不得", "影响海洋环境质量或者损害相邻海域的功能", .mustNot⟩
theorem rule_8be92b1744b7_10 (e : Evidence) :
    review check_8be92b1744b7_10 e = .met ↔ complete check_8be92b1744b7_10 e :=
  met_iff check_8be92b1744b7_10 e
example : tests check_8be92b1744b7_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
