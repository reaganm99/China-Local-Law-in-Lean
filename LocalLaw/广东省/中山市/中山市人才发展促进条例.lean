import Std

/- 《中山市人才发展促进条例》
中山市人民代表大会常务委员会 · 索引公布日 2023-11-28，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
-/

namespace LocalLaw.«广东省».«中山市».«中山市人才发展促进条例»

/- 原文
第十九条　市人民政府应当加强众创空间、项目孵化器、加速器、公共实验室、新型研发机构、留学人员创业园、海外人才离岸创新创业服务平台等载体建设，为人才创新创业提供平台，畅通人才创新创业渠道。
-/

/- 市人民政府的创新创业载体建设。择取众创空间、项目孵化器、公共实验室三类载体，核验市人民政府是否均落实加强建设的要求。 -/
def platformDutiesMet (makerSpace incubator publicLab : Bool) : Bool :=
  makerSpace && incubator && publicLab

theorem allThreePlatformDutiesMet :
    platformDutiesMet true true true = true := by decide

example : platformDutiesMet true true true = true := by decide
example : platformDutiesMet true false true = false := by decide

/- 原文
第二十八条　注重柔性引才用才，破除户籍、地域、身份、学历、人事关系等制约。企业、社会组织、高等院校、科研院所、卫生医疗机构、社会服务机构、技术研发和公共服务平台等单位和机构，可以通过顾问指导、项目合作、短期兼职等柔性方式引进人才，符合条件的，可以按照规定给予财政资金补贴。
-/

/- 柔性引进人才的财政资金补贴条件。能够按照规定给予补贴，以柔性引进人才并符合规定条件为前提。 -/
def mayReceiveFlexibleRecruitmentSubsidy
    (flexibleRecruitment meetsSubsidyRequirements : Bool) : Bool :=
  flexibleRecruitment && meetsSubsidyRequirements

theorem eligibleFlexibleRecruitmentMayReceiveSubsidy :
    mayReceiveFlexibleRecruitmentSubsidy true true = true := by decide

example : mayReceiveFlexibleRecruitmentSubsidy true true = true := by decide
example : mayReceiveFlexibleRecruitmentSubsidy true false = false := by decide

end LocalLaw.«广东省».«中山市».«中山市人才发展促进条例»
