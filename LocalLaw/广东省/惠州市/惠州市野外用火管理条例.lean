import Std

/- 《惠州市野外用火管理条例》
惠州市人民代表大会常务委员会 · 索引公布日 2023-08-18，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
-/

namespace LocalLaw.«广东省».«惠州市».«惠州市野外用火管理条例»

/- 原文
第五条　乡镇人民政府、街道办事处应当加强野外用火的日常监督管理，制定并落实本辖区野外用火管理措施，及时排查野外火灾隐患并落实整改。
乡镇人民政府、街道办事处应当指导、支持和帮助村民委员会、居民委员会开展群众性的防火工作。村民委员会、居民委员会应当组织制定防火安全公约，进行野外用火安全检查。
-/

/- 对村民委员会、居民委员会的工作支持。乡镇人民政府、街道办事处应当指导、支持和帮助相关委员会开展群众性防火工作。 -/
def requiresCommunityPreventionSupport (isVillageOrResidentsCommittee isTownshipOrSubdistrict : Bool) : Bool :=
  isVillageOrResidentsCommittee && isTownshipOrSubdistrict

theorem requiresCommunityPreventionSupport_requires_isVillageOrResidentsCommittee (isTownshipOrSubdistrict : Bool) : requiresCommunityPreventionSupport false isTownshipOrSubdistrict = false := rfl

example : requiresCommunityPreventionSupport true true = true := rfl
example : requiresCommunityPreventionSupport true false = false := rfl

/- 原文
第十一条　依照第十条规定开展野外用火的，用火单位或者个人应当指定专人负责，事先采取防火隔离措施，组织扑救人员，在三级以下森林火险和二级风以下天气条件用火；用火结束后，检查清理火场，确保火种彻底熄灭，严防失火。
-/

/- 结束后的责任主体和检查清理义务。依第十条用火结束后，用火单位或个人应检查并清理火场。 -/
def postUseInspectionRequired (useFinished usedFireUnderArticleTen : Bool) : Bool :=
  useFinished && usedFireUnderArticleTen

theorem postUseInspectionRequired_requires_useFinished (usedFireUnderArticleTen : Bool) : postUseInspectionRequired false usedFireUnderArticleTen = false := rfl

example : postUseInspectionRequired true true = true := rfl
example : postUseInspectionRequired true false = false := rfl

end LocalLaw.«广东省».«惠州市».«惠州市野外用火管理条例»
