import Std

/- 《常州市电梯安全管理条例》
常州市人民代表大会常务委员会 · 索引公布日 2021-04-16，施行日 2021-04-16
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
-/

namespace LocalLaw.«江苏省».«常州市».«常州市电梯安全管理条例»

/- 原文
第二十四条　在用住宅电梯安装刷卡系统，有约定的按照其约定；没有约定或者约定不明的，应当经本幢或者本单元房屋专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
电梯刷卡系统安装工作应当由电梯制造单位或者其委托的取得电梯安装修理许可的单位进行，按照国家规定属于重大修理的，应当经检验合格后方可投入使用。
-/

/- 住宅在用电梯安装刷卡系统的法定表决。没有约定或约定不明时，本幢或者本单元按人数和专有部分面积分别计算，参与比例均至少三分之二，同意比例均须超过参与者的半数。 -/
def meetsCardSystemVotingThreshold
    (totalArea totalOwners participatingArea participatingOwners supportingArea supportingOwners : Nat) : Prop :=
  totalArea > 0 ∧ totalOwners > 0 ∧
    participatingArea ≤ totalArea ∧ participatingOwners ≤ totalOwners ∧
    supportingArea ≤ participatingArea ∧ supportingOwners ≤ participatingOwners ∧
    3 * participatingArea ≥ 2 * totalArea ∧ 3 * participatingOwners ≥ 2 * totalOwners ∧
    2 * supportingArea > participatingArea ∧ 2 * supportingOwners > participatingOwners

theorem exactParticipationThresholdCanPass :
    meetsCardSystemVotingThreshold 300 6 200 4 101 3 := by
  unfold meetsCardSystemVotingThreshold
  decide

example : meetsCardSystemVotingThreshold 300 6 201 5 101 3 := by
  unfold meetsCardSystemVotingThreshold
  decide

example : ¬ meetsCardSystemVotingThreshold 300 6 200 4 100 3 := by
  unfold meetsCardSystemVotingThreshold
  decide

example : ¬ meetsCardSystemVotingThreshold 300 6 200 3 101 3 := by
  unfold meetsCardSystemVotingThreshold
  decide

/- 原文
第二十八条　业主使用电梯运载装修材料、建筑垃圾以及易造成电梯损坏的家具、家用电器等物品，应当遵守电梯使用规范，不得损坏电梯或者影响电梯安全运行。电梯使用单位应当采取有效的安全防护措施或者派员进行现场管理。
-/

/- 业主使用电梯运载可能造成损坏的物品时使用单位的措施。条文所列物品触发使用单位采取有效安全防护措施或派员现场管理的要求。 -/
def meetsTransportMeasuresRequirement
    (coveredTransport effectiveProtection onSiteManagement : Bool) : Bool :=
  !coveredTransport || effectiveProtection || onSiteManagement

theorem onSiteManagementMeetsMeasuresRequirement :
    meetsTransportMeasuresRequirement true false true = true := by decide

example : meetsTransportMeasuresRequirement true true false = true := by decide
example : meetsTransportMeasuresRequirement true false false = false := by decide

end LocalLaw.«江苏省».«常州市».«常州市电梯安全管理条例»
