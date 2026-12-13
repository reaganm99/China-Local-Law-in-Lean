import Std

/- 《安康市物业服务与管理条例》
安康市人民代表大会常务委员会 · 索引公布日 2023-01-19，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
-/

namespace LocalLaw.«陕西省».«安康市».«安康市物业服务与管理条例»

/- 原文
第二十一条　房屋的所有权人为业主。
基于买卖、赠与、继承、拆迁补偿或者其他符合法律、法规规定的形式，已经合法占有建筑物专有部分，但尚未依法办理所有权登记的个人或者单位，视为业主。
业主转让建筑物内的专有部分，其对共有部分、共用设施设备享有的共有和共同管理的权利一并转让。
-/

/- 业主资格与随专有部分转让的权利。房屋所有权人系业主，个人或者单位依合规形式合法占有专有部分且未依法登记时视为业主，业主转让专有部分时共有与共同管理权利随同转让 -/
def qualifiesAsOwner (ownsDwelling lawfulBasis lawfulPossession registered : Bool) : Bool :=
  ownsDwelling || (lawfulBasis && lawfulPossession && !registered)

def accompanyingRights (owner transfersExclusivePart : Bool) : Bool × Bool :=
  (owner && transfersExclusivePart, owner && transfersExclusivePart)

theorem deemedOwnerAndTransfer :
    qualifiesAsOwner false true true false = true ∧
      accompanyingRights true true = (true, true) := by decide

example : qualifiesAsOwner true false false true = true := by decide
example : qualifiesAsOwner false true false false = false := by decide
example : accompanyingRights true false = (false, false) := by decide

/- 原文
第七十四条　业主缴存的维修资金属于全体业主所有；从公有住房售房款中提取的维修资金属于公有住房售房单位所有。
-/

/- 两种来源的维修资金归属。业主缴存资金由全体业主所有，从公房售房款提取的资金由公房售房单位所有 -/
inductive MaintenanceFundSource where
  | ownerDeposit
  | publicHousingSaleProceeds
  deriving DecidableEq

inductive MaintenanceFundHolder where
  | allOwners
  | publicHousingSeller
  deriving DecidableEq

def maintenanceFundHolder : MaintenanceFundSource → MaintenanceFundHolder
  | .ownerDeposit => .allOwners
  | .publicHousingSaleProceeds => .publicHousingSeller

theorem maintenanceFundTitleBySource (source : MaintenanceFundSource) :
    maintenanceFundHolder source = .allOwners ↔ source = .ownerDeposit := by
  cases source <;> decide

example : maintenanceFundHolder .publicHousingSaleProceeds = .publicHousingSeller := by decide
example : maintenanceFundHolder .publicHousingSaleProceeds ≠ .allOwners := by decide

end LocalLaw.«陕西省».«安康市».«安康市物业服务与管理条例»
