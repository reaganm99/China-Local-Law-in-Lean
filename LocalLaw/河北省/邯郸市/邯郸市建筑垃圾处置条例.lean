import Std

/- 《邯郸市建筑垃圾处置条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市建筑垃圾处置条例»

/- 原文
第十六条　任何单位和个人不得随意倾倒、抛撒或者堆放建筑垃圾，不得将建筑垃圾混入生活垃圾，不得将危险废物混入建筑垃圾。
-/

/- 建筑垃圾禁止混入规定。单位和个人均不得将建筑垃圾混入生活垃圾，也不得将危险废物混入建筑垃圾。 -/
def meetsWasteSeparationRule (constructionInHousehold hazardousInConstruction : Bool) :
    Bool :=
  !constructionInHousehold && !hazardousInConstruction

theorem hazardousMixingSeparatelyBarred (constructionInHousehold : Bool) :
    meetsWasteSeparationRule constructionInHousehold true = false := by
  cases constructionInHousehold <;> decide

example : meetsWasteSeparationRule false false = true := by decide
example : meetsWasteSeparationRule true false = false := by decide
example : meetsWasteSeparationRule false true = false := by decide

/- 原文
第二十条　建筑垃圾运输单位运输建筑垃圾时应当随车携带建筑垃圾处置核准文件，并遵守下列规定：
（一）按照建筑垃圾处置核准文件规定的时间、地点、路线运输和倾倒建筑垃圾，在限行区域内运输的，还需取得公安机关交通管理部门核发的通行证；
（二）不得带泥、挂泥上路行驶，保持密闭运输，不得沿途丢弃、遗撒建筑垃圾；
（三）应当确保卫星定位装置正常使用，保持所属车辆运行实时在线。卫星定位装置出现故障时不能保持在线的运输车辆，不得安排其从事建筑垃圾运输经营活动。
-/

/- 建筑垃圾运输随车核准文件及限行通行证。建筑垃圾运输时须随车携带处置核准文件，在限行区域运输还须取得公安机关交通管理部门核发的通行证。 -/
def meetsTransportDocumentRule (approvalOnBoard restrictedArea trafficPermit : Bool) :
    Bool :=
  approvalOnBoard && (!restrictedArea || trafficPermit)

theorem restrictedTransportNeedsBothDocuments (approvalOnBoard trafficPermit : Bool) :
    meetsTransportDocumentRule approvalOnBoard true trafficPermit = true ↔
      approvalOnBoard = true ∧ trafficPermit = true := by
  cases approvalOnBoard <;> cases trafficPermit <;> decide

example : meetsTransportDocumentRule true false false = true := by decide
example : meetsTransportDocumentRule true true false = false := by decide
example : meetsTransportDocumentRule false true true = false := by decide
example : meetsTransportDocumentRule true true true = true := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市建筑垃圾处置条例»
