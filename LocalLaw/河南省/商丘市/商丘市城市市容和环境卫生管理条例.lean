import Std

/- 《商丘市城市市容和环境卫生管理条例》
商丘市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
-/

namespace LocalLaw.«河南省».«商丘市».«商丘市城市市容和环境卫生管理条例»

/- 原文
第三条　城市市容和环境卫生管理工作实行统一领导、分级负责、属地管理、部门联动、公众参与、社会监督相结合的原则。
-/

/- 公众参与和社会监督管理原则。城市市容和环境卫生管理结合公众参与和社会监督 -/
def publicInvolvementPrinciples (publicParticipation socialOversight : Bool) : Bool :=
  publicParticipation && socialOversight
theorem publicInvolvementPrinciplesRequiresSecond (publicParticipation socialOversight : Bool)
    (h : publicInvolvementPrinciples publicParticipation socialOversight = true) : socialOversight = true :=
  (Bool.and_eq_true_iff.mp h).2
example : publicInvolvementPrinciples true true = true := by decide
example : publicInvolvementPrinciples true false = false := by decide

/- 原文
第九条　城市市容和环境卫生责任区的责任内容：
（一）保持市容整洁，无出店经营、占道经营、私搭乱建、乱扯乱挂、乱贴乱画、乱堆乱放、违规散发宣传品、违规设置户外广告和门头牌匾等情形；
（二）保持环境卫生清洁，无暴露垃圾、粪便、渣土、油渍、污水污迹、杂草、妨碍交通的积雪（冰）、积水和引发病媒生物孳生的其他污染源，水域无明显漂浮物和污染物；
（三）按照规定设置市容和环境卫生设施，保持整洁、完好；
（四）法律、法规规定的其他市容和环境卫生责任内容。
-/

/- 第三项设施维护。按规定设置市容和环境卫生设施并保持整洁完好 -/
def sanitationFacilityResponsibility (installedAsRequired cleanAndIntact : Bool) : Bool :=
  installedAsRequired && cleanAndIntact
theorem sanitationFacilityResponsibilityRequiresSecond (installedAsRequired cleanAndIntact : Bool)
    (h : sanitationFacilityResponsibility installedAsRequired cleanAndIntact = true) : cleanAndIntact = true :=
  (Bool.and_eq_true_iff.mp h).2
example : sanitationFacilityResponsibility true true = true := by decide
example : sanitationFacilityResponsibility true false = false := by decide

/- 原文
第三十三条　环境卫生专业单位或者产权、管理单位应当对垃圾收集点、转运站、处理场、公共厕所定期消毒灭害并建立台账，垃圾箱（桶）应当加盖（罩），防止污染环境和蚊蝇等虫害孳生。
-/

/- 台账与垃圾箱桶加盖要求。有关责任单位应建立台账，垃圾箱桶应加盖或加罩 -/
def sanitationAdministrativeMeasures (ledgerKept binsCovered : Bool) : Bool :=
  ledgerKept && binsCovered
theorem sanitationAdministrativeMeasuresRequiresSecond (ledgerKept binsCovered : Bool)
    (h : sanitationAdministrativeMeasures ledgerKept binsCovered = true) : binsCovered = true :=
  (Bool.and_eq_true_iff.mp h).2
example : sanitationAdministrativeMeasures true true = true := by decide
example : sanitationAdministrativeMeasures true false = false := by decide

end LocalLaw.«河南省».«商丘市».«商丘市城市市容和环境卫生管理条例»
