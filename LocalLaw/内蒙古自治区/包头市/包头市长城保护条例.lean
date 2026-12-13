import Std

/- 《包头市长城保护条例》
包头市人民代表大会常务委员会 · 索引公布日 2017-07-22，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市长城保护条例»

/- 原文
第七条　市和长城所在地旗县区人民政府文物主管部门会同公安、国土资源、规划、城乡建设、环保、农牧业、城市管理行政执法等部门建立长城保护联动机制，建立信息共享平台，及时通报相关信息。
长城所在地旗县区人民政府文物主管部门还应当将苏木乡镇人民政府、街道办事处作为长城保护联动机制成员单位。
-/

/- 长城所在地旗县区文物主管部门的联动机制成员组成。苏木乡镇人民政府和街道办事处均须纳入成员单位。 -/
def localMembership (townshipGovernment subdistrictOffice : Bool) : Bool :=
  townshipGovernment && subdistrictOffice

theorem localMembership_missingTownship (subdistrictOffice : Bool) :
    localMembership false subdistrictOffice = false := by
  simp [localMembership]

example : localMembership true true = true := by decide
example : localMembership true false = false := by decide

/- 原文
第二十三条　将长城段落辟为参观游览区后，出现危及长城安全的情况，其利用者应当暂停使用并采取整改措施；拒不整改、危及长城安全情况严重或者已经对长城造成损坏的，除依法追究利用者的法律责任外，市人民政府文物主管部门可以提请市人民政府责令退出利用。
-/

/- 已辟为参观游览区的长城段落退出利用提请。拒不整改、危及长城安全情况严重、已经造成损坏三项条件中任一出现，文物主管部门可以提请责令退出利用。 -/
def mayRequestExit (refusesRectification seriousDanger causedDamage : Bool) : Bool :=
  refusesRectification || seriousDanger || causedDamage

theorem mayRequestExit_ofDamage (refusesRectification seriousDanger : Bool) :
    mayRequestExit refusesRectification seriousDanger true = true := by
  simp [mayRequestExit]

example : mayRequestExit false true false = true := by decide
example : mayRequestExit false false false = false := by decide
example : mayRequestExit true false false = true := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市长城保护条例»


/- 《包头市长城保护条例》
包头市人民代表大会常务委员会 · 索引公布日 2017-07-22，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市长城保护条例».Extra16

/- 原文
第十六条　禁止在长城保护范围内从事爆破、掘土、开山、采石、采砂、探矿、修建坟墓等活动。
-/

/- 范围与禁令。长城保护范围内禁止规定的开挖、采掘、修坟等行为。 -/
def greatWallProtectionBan16 (withinGreatWallProtection excavation mining burialConstruction otherListedActivity : Bool) : Bool := withinGreatWallProtection && (excavation || mining || burialConstruction || otherListedActivity)
theorem greatWallProtectionBan16Positive : greatWallProtectionBan16 true false false true false = true := rfl
example : greatWallProtectionBan16 true false false true false = true := rfl
example : greatWallProtectionBan16 false false false true false = false := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市长城保护条例».Extra16
