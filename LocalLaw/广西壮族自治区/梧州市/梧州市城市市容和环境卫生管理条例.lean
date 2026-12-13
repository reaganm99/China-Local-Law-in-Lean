import Std

/- 《梧州市城市市容和环境卫生管理条例》
梧州市人民代表大会常务委员会 · 索引公布日 2024-04-09，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
-/

namespace LocalLaw.«广西壮族自治区».«梧州市».«梧州市城市市容和环境卫生管理条例»

/- 原文
第三条　市容和环境卫生管理工作坚持以人民为中心，遵循统一领导、分级负责、公众参与、社会监督相结合的原则，实行科学化、精细化、智能化管理。
-/

/- 市容和环境卫生管理的组织原则。将统一领导、分级负责、公众参与和社会监督作为组合要求。 -/
def combinesManagementPrinciples (unified tiered participation oversight : Bool) : Bool :=
  unified && tiered && participation && oversight

theorem publicParticipationRequired : combinesManagementPrinciples true true false true = false := by decide

example : combinesManagementPrinciples true true true true = true := by decide
example : combinesManagementPrinciples true true true false = false := by decide

/- 原文
第五十六条　因违反本条例第十七条，第十八条，第二十八条第二款，第二十九条第一项、第二项规定受到罚款处罚的，行为人可以向市容和环境卫生行政主管部门申请参加维护市容和环境卫生社会服务，经市容和环境卫生行政主管部门同意并完成相应社会服务的，可以减免罚款。
-/

/- 完成社会服务后获得罚款减免的条件。适用罚款依据限于所列条款，且须申请、经主管部门同意并完成相应社会服务。 -/
def mayReduceFine (article paragraph item : Nat)
    (fined applied approved completed : Bool) : Bool :=
  (article == 17 || article == 18 || (article == 28 && paragraph == 2) ||
    (article == 29 && (item == 1 || item == 2))) && fined && applied && approved && completed

theorem completedServiceRequired : mayReduceFine 28 2 0 true true true false = false := by decide

example : mayReduceFine 29 0 2 true true true true = true := by decide
example : mayReduceFine 28 1 0 true true true true = false := by decide

end LocalLaw.«广西壮族自治区».«梧州市».«梧州市城市市容和环境卫生管理条例»
