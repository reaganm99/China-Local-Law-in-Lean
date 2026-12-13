import Std

/- 《漯河市扬尘污染防治条例》
漯河市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
-/

namespace LocalLaw.«河南省».«漯河市».«漯河市扬尘污染防治条例»

/- 原文
第十六条　建（构）筑物拆除施工除执行本条例第十三条第一项至第四项、第七项的规定之外，还应当采取以下措施：
（一）对拟拆除物体先喷淋、后拆除，拆除过程持续喷淋覆盖；整理破碎构件、翻渣和收储废料作业采取有效抑尘措施；
（二）气象部门发布四级以上大风天气时，停止作业，并保持喷淋覆盖；
（三）拆除工程已完工的，及时移交拆除工程委托人接管场地。
-/

/- 建（构）筑物拆除施工的大风停工条件。气象部门发布四级以上大风天气时，应停止作业并保持喷淋覆盖。 -/
def demolitionWindMeasuresMet (weatherAuthorityIssued : Bool) (windScale : Nat)
    (workStopped sprayMaintained : Bool) : Prop :=
  (weatherAuthorityIssued = true ∧ 4 ≤ windScale) →
    workStopped = true ∧ sprayMaintained = true

theorem issuedLevelFourRequiresBothMeasures (stopped maintained : Bool) :
    demolitionWindMeasuresMet true 4 stopped maintained ↔
      stopped = true ∧ maintained = true := by
  simp [demolitionWindMeasuresMet]

example : demolitionWindMeasuresMet true 4 true true := by
  unfold demolitionWindMeasuresMet
  decide

example : ¬ demolitionWindMeasuresMet true 5 true false := by
  unfold demolitionWindMeasuresMet
  decide

/- 原文
第二十条　生态环境、住房城乡建设主管部门和其他负有扬尘污染防治监督管理职责的部门根据各自监管职责，分别依法制定建设工程、堆场、裸地、城市道路清扫、公路清扫、园林绿化等扬尘污染防治操作细则，并向社会公布，建设单位、施工单位、堆场企业事业单位、裸露土地管理责任人、清扫单位等应当遵照执行。
-/

/- 各监管部门依职责制定并公布扬尘污染防治操作细则。有监管职责的部门应在其职责内依法制定相应操作细则并向社会公布。 -/
def dustRulesDepartmentDutyMet (withinRemit lawfullyMade publiclyReleased : Bool) : Prop :=
  withinRemit = true → lawfullyMade = true ∧ publiclyReleased = true

theorem publicationRequiredWithinRemit (released : Bool) :
    dustRulesDepartmentDutyMet true true released ↔ released = true := by
  simp [dustRulesDepartmentDutyMet]

example : dustRulesDepartmentDutyMet true true true := by
  simp [dustRulesDepartmentDutyMet]

example : ¬ dustRulesDepartmentDutyMet true true false := by
  simp [dustRulesDepartmentDutyMet]

end LocalLaw.«河南省».«漯河市».«漯河市扬尘污染防治条例»
