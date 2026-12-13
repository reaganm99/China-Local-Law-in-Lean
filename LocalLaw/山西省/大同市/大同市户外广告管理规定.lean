import Std

/- 《大同市户外广告管理规定》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
-/

namespace LocalLaw.«山西省».«大同市».«大同市户外广告管理规定»

/- 原文
第二十条　在交通工具上设置车身广告，除按规定办理户外广告登记外，应当征得公安机关交通管理部门同意。
-/

/- 车身广告手续。交通工具上的车身广告应按规定办理户外广告登记并取得公安机关交通管理部门同意 -/
def vehicleAdProceduresMet (vehicleBodyAd registered consent : Bool) : Bool :=
  !vehicleBodyAd || (registered && consent)

theorem vehicleAdRequiresRegistrationAndConsent (r c : Bool)
    (h : vehicleAdProceduresMet true r c = true) : r = true ∧ c = true := by
  simpa [vehicleAdProceduresMet] using h

example : vehicleAdProceduresMet true true true = true := by decide
example : vehicleAdProceduresMet true true false = false := by decide

/- 原文
第二十七条　从事户外广告活动违反本规定的，城乡规划主管部门应当责令其改正，并可按下列规定予以处罚：
（一）未取得建设工程规划许可证或未按建设工程规划许可证规定设置户外广告设施，严重影响城市规划的，限期拆除或者没收违法户外广告设施；
（二）未按建设工程规划许可证规定设置户外广告设施，影响城市规划，尚可采取改正措施的，限期改正，并按照国家有关规定予以处罚。
-/

/- 严重影响城市规划时的处理选项。在严重影响城市规划时，无规划许可证或未按证设置均触发限期拆除或者没收的可选处罚情形 -/
def removalOrConfiscationAvailable (hasPermit followsPermit seriousImpact : Bool) : Bool :=
  (!hasPermit || !followsPermit) && seriousImpact

theorem deviationCanTriggerRemovalOrConfiscation (hasPermit : Bool) :
    removalOrConfiscationAvailable hasPermit false true = true := by
  simp [removalOrConfiscationAvailable]

example : removalOrConfiscationAvailable true false true = true := by decide
example : removalOrConfiscationAvailable false false false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市户外广告管理规定»
