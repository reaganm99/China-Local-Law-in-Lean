import Std

/- 《邯郸市电梯安全管理条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市电梯安全管理条例»

/- 原文
第十七条　电梯使用管理单位履行电梯安全管理责任，对电梯日常使用安全负责。未明确使用管理单位的电梯不得投入使用。电梯使用管理单位按照下列规定确定：
（一）电梯安装后，建设单位尚未移交给电梯所有权人的，建设单位为电梯使用管理单位；
（二）出租配有电梯的场所，租赁合同中应当约定电梯使用管理单位；未约定或者约定不明的，电梯所有权人为电梯使用管理单位；
（三）政府出资建设的保障性住房，由项目建设单位负责落实电梯使用管理单位；
（四）委托物业服务企业管理的电梯，受委托的物业服务企业为电梯使用管理单位；
（五）未委托物业服务企业管理的电梯，只有一个所有权人的，该所有权人为电梯使用管理单位；有多个所有权人的，应当共同协商确定电梯使用管理单位。协商不成，经过所在地乡（镇）人民政府、街道办事处调解仍然不能确定的，提请县级人民政府确定。
-/

/- 第二项租赁合同的补位规则。出租配有电梯的场所且合同未明确约定管理单位时，由所有权人担任 -/
def ownerFallback (leased : Bool) (contract : Option Bool) : Bool :=
  leased && (contract.isNone || contract == some false)

theorem leasedElevatorOwnerFallback (contract : Option Bool)
    (h : contract = none ∨ contract = some false) :
    ownerFallback true contract = true := by
  rcases h with h | h <;> subst contract <;> rfl

example : ownerFallback true none = true := rfl
example : ownerFallback true (some true) = false := rfl
example : ownerFallback false none = false := rfl

/- 原文
第二十条　物业服务企业作为住宅小区电梯使用管理单位的，还应当履行下列安全管理义务:
（一）物业服务合同中应当明确约定电梯安全使用管理方面的权利、义务和责任，接受业主、业主大会、业主委员会对电梯安全使用管理工作的监督；
（二）公开电梯安全管理的相关记录，每年公布一次电梯运行维护费用收支情况；
（三）电梯发生故障影响正常使用或者经检验存在事故隐患的，需要及时告知业主；
（四）退出电梯管理前，向业主委员会移交完整的电梯安全技术档案，未成立业主委员会的，向所在地乡（镇）人民政府或者街道办事处移交。
-/

/- 第四项退出电梯管理前的档案移交。住宅小区物业服务企业退出电梯管理前，按业主委员会是否成立确定完整档案的移交对象 -/
inductive FileRecipient where
  | ownersCommittee
  | localTownshipGovernmentOrSubdistrictOffice
  deriving DecidableEq

def exitFileRecipient (residentialPropertyManager beforeExit committeeFormed : Bool) :
    Option FileRecipient :=
  if residentialPropertyManager && beforeExit then
    if committeeFormed then some .ownersCommittee
    else some .localTownshipGovernmentOrSubdistrictOffice
  else none

theorem filingWithoutOwnersCommittee (residentialPropertyManager beforeExit : Bool)
    (hManager : residentialPropertyManager = true) (hExit : beforeExit = true) :
    exitFileRecipient residentialPropertyManager beforeExit false =
      some .localTownshipGovernmentOrSubdistrictOffice := by
  subst residentialPropertyManager
  subst beforeExit
  rfl

example : exitFileRecipient true true true = some .ownersCommittee := rfl
example : exitFileRecipient true true false =
    some .localTownshipGovernmentOrSubdistrictOffice := rfl
example : exitFileRecipient true false false = none := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市电梯安全管理条例»
