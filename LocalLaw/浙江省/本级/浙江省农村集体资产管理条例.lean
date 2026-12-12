import Std

/- 《浙江省农村集体资产管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
-/

namespace LocalLaw.«浙江省».«本级».«浙江省农村集体资产管理条例»

/- 原文
第三十二条　农村集体资产当年的净收益应当在提取公积金、公益金后实行按股分红。公积金、公益金合计提取的比例不得低于净收益的百分之三十。公积金主要用于村集体经济组织发展生产、转增资本、弥补亏损等，公益金主要用于村级公共开支。
-/

/- 当年净收益的公积金和公益金提取比例。两项资金合计提取额至少为净收益的百分之三十。 -/
def meetsCombinedReserveMinimum (netIncome reserve publicWelfare : Nat) : Bool :=
  decide (30 * netIncome ≤ 100 * (reserve + publicWelfare))

theorem belowMinimumCombinedReserveRejected (netIncome reserve publicWelfare : Nat)
    (below : 100 * (reserve + publicWelfare) < 30 * netIncome) :
    meetsCombinedReserveMinimum netIncome reserve publicWelfare = false := by
  simp [meetsCombinedReserveMinimum, Nat.not_le_of_gt below]

example : meetsCombinedReserveMinimum 100 20 10 = true := by decide
example : meetsCombinedReserveMinimum 100 20 9 = false := by decide

/- 原文
第三十三条　已撤村建居且符合下列条件的，村集体经济组织可以依照《浙江省村经济合作社组织条例》规定的程序予以终止：
（一）本集体经济组织成员集体所有的土地全部被征收；
（二）本集体经济组织成员全部纳入城乡居民社会保障体系；
（三）农村社区全部划入城镇建成区；
（四）社区基本公共服务实现城乡一体化和均等化。
村集体经济组织依照本条例规定终止的，可以改制为有限责任公司或者股份有限公司。
-/

/- 撤村建居后的村集体经济组织终止。须已撤村建居并同时满足土地征收、社会保障、建成区纳入和公共服务四项条件，且按规定程序办理。 -/
def mayTerminateAfterVillageConversion (converted allLandTaken allMembersCovered
    wholeCommunityUrban servicesIntegratedAndEqual statutoryProcedure : Bool) : Bool :=
  converted && allLandTaken && allMembersCovered && wholeCommunityUrban &&
    servicesIntegratedAndEqual && statutoryProcedure

theorem incompleteSocialProtectionPreventsTermination
    (converted allLandTaken wholeCommunityUrban servicesIntegratedAndEqual
      statutoryProcedure : Bool) :
    mayTerminateAfterVillageConversion converted allLandTaken false wholeCommunityUrban
      servicesIntegratedAndEqual statutoryProcedure = false := by
  simp [mayTerminateAfterVillageConversion]

example : mayTerminateAfterVillageConversion true true true true true true = true := by decide
example : mayTerminateAfterVillageConversion true true false true true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省农村集体资产管理条例»
