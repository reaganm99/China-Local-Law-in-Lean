import Std

/- 《内蒙古自治区革命文物保护利用条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-11-23，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区革命文物保护利用条例»

/- 原文
第二十三条　不可移动革命文物应当按照下列产权归属情况明确保护管理责任人:
（一）国家所有的，其使用人为保护管理责任人;
（二）集体或者个人所有的，其所有人为保护管理责任人;
（三）权属不明确的，由所在地旗县级人民政府指定保护管理责任人。
-/

/- 不可移动革命文物的保护管理责任。按产权归属确定责任人的来源 -/
inductive Ownership where
  | state | collective | individual | unclear

inductive Responsibility where
  | user | owner | localCountyDesignation
  deriving DecidableEq

def protectionResponsibility : Ownership → Responsibility
  | .state => .user
  | .collective | .individual => .owner
  | .unclear => .localCountyDesignation

theorem unclearOwnershipRequiresDesignation (ownership : Ownership)
    (h : protectionResponsibility ownership = .localCountyDesignation) :
    ownership = .unclear := by
  cases ownership <;> simp [protectionResponsibility] at h ⊢

example : protectionResponsibility .unclear = .localCountyDesignation := by decide
example : protectionResponsibility .state ≠ .owner := by decide

/- 原文
第三十二条　不可移动革命文物实施原址保护，任何组织或者个人不得擅自迁移、拆除。无法实施原址保护，必须迁移异地保护或者拆除的，应当经批准后方可实施。
建设工程选址应当避开不可移动革命文物；因特殊情况不能避开的，建设单位应当事先确定保护措施，对核定为文物保护单位的不可移动革命文物根据级别报请相应的文物行政部门批准，未经批准的，不得开工建设。
重要事件和重大战斗遗址、遗迹，不得迁移，具有重要影响的烈士事迹发生地等，不得变更。
-/

/- 建设工程选址的不可移动革命文物保护。特殊情况下无法避开时须事先确定保护措施，属于文物保护单位的还须取得按级别确定的主管部门批准 -/
def meetsSiteProtection (avoids specialCase measures protectedUnit approved : Bool) : Bool :=
  avoids || (specialCase && measures && (!protectedUnit || approved))

theorem unapprovedProtectedSiteBlocksStart (specialCase measures : Bool) :
    meetsSiteProtection false specialCase measures true false = false := by
  cases specialCase <;> cases measures <;> decide

example : meetsSiteProtection false true true true true = true := by decide
example : meetsSiteProtection false true true false false = true := by decide
example : meetsSiteProtection false true false true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区革命文物保护利用条例»
