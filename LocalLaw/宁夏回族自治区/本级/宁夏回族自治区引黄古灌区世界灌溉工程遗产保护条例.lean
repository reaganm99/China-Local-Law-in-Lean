import Std

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2020-07-28，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例»

/- 原文
第十六条　引黄古灌区遗产所在地县级以上人民政府水行政主管部门应当按照下列标准划定古灌溉工程及其伴生的历史文化遗存的管理范围：
（一）古渠干渠渠堤外坡脚向外三十米；
（二）古渠支渠渠堤外坡脚向外十五米；
（三）水闸、涵洞、渡槽、水车外沿向外二百米；
（四）由古灌溉工程伴生的桥梁、碑刻等历史文化遗存外沿向外十五米。
-/

/- 古灌溉工程及其伴生历史文化遗存管理范围的向外距离。用法定测量起点至外侧位置的整米距离表示各项划界标准。 -/
inductive HeritageEdge where
  | mainCanal | branchCanal | hydraulicStructure | culturalRelic

def managementExtent : HeritageEdge → Nat
  | .mainCanal => 30
  | .branchCanal => 15
  | .hydraulicStructure => 200
  | .culturalRelic => 15

def withinManagementExtent (edge : HeritageEdge) (outwardMeters : Nat) : Prop :=
  outwardMeters ≤ managementExtent edge

theorem hydraulicStructureWithin200 (distance : Nat) :
    withinManagementExtent .hydraulicStructure distance ↔ distance ≤ 200 :=
  Iff.rfl

example : withinManagementExtent .mainCanal 30 := by
  unfold withinManagementExtent managementExtent
  decide

example : ¬ withinManagementExtent .branchCanal 16 := by
  unfold withinManagementExtent managementExtent
  decide

/- 原文
第二十一条　禁止擅自占用、填堵古渠渠道或者改道。
确需占用、填堵或者改道的，应当报请自治区人民政府批准后实施。
-/

/- 占用、填堵古渠渠道或者改道的实施条件。对本条列举的活动，须确需实施并事先取得自治区人民政府批准。 -/
inductive AncientCanalChange where
  | occupy | block | divert

def canalChangeMeetsConditions (_change : AncientCanalChange)
    (necessary regionalApproval : Bool) : Bool :=
  necessary && regionalApproval

theorem unapprovedDiversionFails :
    canalChangeMeetsConditions .divert true false = false := rfl

example : canalChangeMeetsConditions .occupy true true = true := rfl
example : canalChangeMeetsConditions .block false true = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例»
