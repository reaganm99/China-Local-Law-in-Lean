import Std

/- 《鄂州市现代物流业发展促进条例》
鄂州市人民代表大会常务委员会 · 索引公布日 2025-10-13，施行日 2025-12-20
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
-/

namespace LocalLaw.«湖北省».«鄂州市».«鄂州市现代物流业发展促进条例»

/- 原文
第二十二条　有关部门应当支持物流企业绿色发展：
（一）邮政管理等部门指导物流等企业建立和完善包装物回收再利用体系；
（二）商务部门支持发展共同仓储、共同配送，降低配送成本，提高配送效率；
（三）交通运输部门鼓励企业使用符合标准的低碳环保运输车辆、港口以及船舶设施设备；
（四）科学技术部门支持物流企业开展绿色物流技术的研发与应用。
-/

/- 物流企业绿色发展部门分工。列出邮政管理、商务、交通运输、科技部门在绿色物流支持方面的法定分工。 -/
inductive GreenLogisticsOffice where
  | postal | commerce | transport | science
  deriving DecidableEq

inductive GreenLogisticsMeasure where
  | packagingReuse | jointWarehousing | jointDelivery
  | compliantLowCarbonTransport | greenTechnologyResearch | greenTechnologyUse
  deriving DecidableEq

def leadsListedMeasure (office : GreenLogisticsOffice) (measure : GreenLogisticsMeasure) : Prop :=
  office = match measure with
    | .packagingReuse => .postal
    | .jointWarehousing | .jointDelivery => .commerce
    | .compliantLowCarbonTransport => .transport
    | .greenTechnologyResearch | .greenTechnologyUse => .science

theorem commerce_jointWarehousingAndDelivery :
    leadsListedMeasure .commerce .jointWarehousing ∧ leadsListedMeasure .commerce .jointDelivery :=
  ⟨rfl, rfl⟩

example : leadsListedMeasure .transport .compliantLowCarbonTransport := rfl
example : ¬ leadsListedMeasure .commerce .packagingReuse := by
  unfold leadsListedMeasure
  decide

end LocalLaw.«湖北省».«鄂州市».«鄂州市现代物流业发展促进条例»
