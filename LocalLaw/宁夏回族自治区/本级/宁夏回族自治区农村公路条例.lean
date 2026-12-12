import Std

/- 《宁夏回族自治区农村公路条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2017-09-28，施行日 2017-11-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区农村公路条例»

/- 原文
第十一条　新建、改建和扩建农村公路，其相应的公路附属设施应当与公路主体工程同时设计、同时施工、同时交付使用。
农村公路建设项目应当依法进行验收；未经验收或者验收不合格的，不得交付使用。
-/

/- 第二款交付限制。未验收或者验收不合格不得交付。 -/
def deliveryBarred (accepted passed : Bool) : Bool :=
  !accepted || !passed

theorem failedAcceptanceBarsDelivery (accepted : Bool) :
    deliveryBarred accepted false = true := by
  cases accepted <;> rfl

example : deliveryBarred false false = true := by decide
example : deliveryBarred true true = false := by decide

/- 原文
第十四条　农村公路建设项目的建设单位应当建立工程档案，保存工程资料，竣工验收合格后移交农村公路养护单位。
-/

/- 竣工验收后的档案移交。建设单位于竣工验收合格后向养护单位移交工程档案。 -/
def archiveTransferDue (completionInspected passed : Bool) : Bool :=
  completionInspected && passed

theorem noTransferTriggerBeforeCompletedAcceptance (passed : Bool) :
    archiveTransferDue false passed = false := rfl

example : archiveTransferDue true true = true := by decide
example : archiveTransferDue true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区农村公路条例»
