import Std

/- 《长沙市城市桥梁隧道安全管理条例》
长沙市人民代表大会常务委员会 · 索引公布日 2014-04-15
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市城市桥梁隧道安全管理条例»

/- 原文
第十二条　禁止在城市桥梁下的陆域空间从事妨碍桥梁检测与维护的活动。
城市桥梁下的陆域空间除作为临时公共停车场使用外，不得用于其他经营活动；作为临时公共停车场使用的，该公共停车场建设单位或者经营管理者应当按照规定向公安机关交通管理部门报送相关信息，并对桥体及其附属设施采取安全防护措施。
-/

/- 桥下陆域空间经营限制。除用作临时公共停车场外，桥下陆域空间不得用于其他经营活动 -/
def underBridgeBusinessProhibited (underBridgeLand commercial temporaryPublicParking : Bool) :
    Bool :=
  underBridgeLand && commercial && !temporaryPublicParking

theorem nonParkingBusinessUnderBridgeProhibited :
    underBridgeBusinessProhibited true true false = true := by decide

example : underBridgeBusinessProhibited true true true = false := by decide
example : underBridgeBusinessProhibited false true false = false := by decide

/- 原文
第二十三条　城市桥梁、隧道遭遇自然灾害或者人为事故造成损坏时，城市桥梁隧道管理机构和城市桥梁、隧道养护人等应当采取措施，迅速组织抢修，防止损失扩大。
4.  法律责任
-/

/- 损坏后的抢修义务。自然灾害或者人为事故造成损坏时，有关管理和养护主体应当迅速组织抢修 -/
def urgentRepairRequired (responsible damage naturalDisaster humanAccident : Bool) : Bool :=
  responsible && damage && (naturalDisaster || humanAccident)

theorem disasterWithoutDamageDoesNotTriggerRepair (responsible humanAccident : Bool) :
    urgentRepairRequired responsible false true humanAccident = false := by
  simp [urgentRepairRequired]

example : urgentRepairRequired true true false true = true := by decide
example : urgentRepairRequired true true false false = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市城市桥梁隧道安全管理条例»
