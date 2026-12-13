import Std

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
天津市人民代表大会常务委员会 · 索引公布日 1990-04-18
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
-/

namespace LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国集会游行示威法》办法»

/- 原文
第七条　本市集会、游行、示威的主管机关，是集会、游行、示威举行地的公安分局、县公安局；游行、示威路线和集会地点跨越两个以上区、县的，主管机关为市公安局。
-/

/- 跨区县游行示威路线及集会地点的主管机关。一般由举行地公安分局或县公安局主管，跨两个以上区县由市公安局主管 -/
def cityPublicSecurityJurisdiction (coveredAssemblyMarchOrDemonstration crossesAtLeastTwoDistrictsOrCounties : Bool) : Bool :=
  coveredAssemblyMarchOrDemonstration && crossesAtLeastTwoDistrictsOrCounties

theorem cityPublicSecurityJurisdictionBoundary :
    cityPublicSecurityJurisdiction true true = true ∧ cityPublicSecurityJurisdiction true false = false := by decide

example : cityPublicSecurityJurisdiction true true = true := by decide
example : cityPublicSecurityJurisdiction true false = false := by decide

/- 原文
第八条　在本市举行集会、游行、示威，除《中华人民共和国集会游行示威法》第七条第二款规定不需要申请的以外，必须依法向主管机关提出书面申请并获得许可。
-/

/- 集会游行示威书面申请许可与例外。在天津举行且不属于国家法规定免申请情形的须书面申请并获许可 -/
def assemblyWrittenPermitRequired (insideTianjin assemblyMarchOrDemonstration nationalStatutoryExemption : Bool) : Bool :=
  insideTianjin && assemblyMarchOrDemonstration && !nationalStatutoryExemption

theorem assemblyWrittenPermitRequiredBoundary :
    assemblyWrittenPermitRequired true true false = true ∧ assemblyWrittenPermitRequired true true true = false := by decide

example : assemblyWrittenPermitRequired true true false = true := by decide
example : assemblyWrittenPermitRequired true true true = false := by decide

/- 原文
第二十二条　集会、游行、示威在国家机关、军事机关、广播电台、电视台等单位所在地附近举行或者经过的，公安机关可以在国家机关、军事机关、广播电台、电视台等单位附近设置临时警戒线，未经人民警察许可，任何人不得逾越。
临时警戒线为有金黄色标志的警戒柱、警戒带、警戒栏，以及警戒标兵线等。
-/

/- 依法设置临时警戒线的行政权限。公安机关可在所列单位附近有活动时依法设置临时警戒线，逾越须获许可 -/
def publicAssemblyTemporaryBoundaryPermission (coveredEventNearListedInstitution publicSecurityAuthority lawfulTemporaryBoundary : Bool) : Bool :=
  coveredEventNearListedInstitution && publicSecurityAuthority && lawfulTemporaryBoundary

theorem publicAssemblyTemporaryBoundaryPermissionBoundary :
    publicAssemblyTemporaryBoundaryPermission true true true = true ∧ publicAssemblyTemporaryBoundaryPermission true true false = false := by decide

example : publicAssemblyTemporaryBoundaryPermission true true true = true := by decide
example : publicAssemblyTemporaryBoundaryPermission true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国集会游行示威法》办法»
