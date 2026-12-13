import Std

/- 《石家庄市城市市政工程设施管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市城市市政工程设施管理条例»

/- 原文
第五条　市政工程设施建设应当纳入国土空间规划。以市政工程设施为载体建设的各类管线、建筑物、构筑物，应当与市政工程设施统一规划、同步建设。
-/

/- 以市政工程设施为载体的管线、建筑物及构筑物建设。市政工程设施纳入国土空间规划，依附项目须统一规划且同步建设。 -/
def associatedProjectConforms (inSpatialPlan plannedTogether builtTogether : Bool) : Bool :=
  inSpatialPlan && plannedTogether && builtTogether

theorem synchronizedConstructionRequired (builtTogether : Bool) :
    associatedProjectConforms true true builtTogether = builtTogether := by
  rfl

example : associatedProjectConforms true true true = true := by decide
example : associatedProjectConforms true false true = false := by decide

/- 原文
第八条　新建、改建、扩建市政工程设施，应当严格执行技术标准，注重工程经济性，未经验收或者验收不合格的，不得交付使用，并实行保修制度。
-/

/- 新建、改建或扩建市政工程设施的交付验收。未经验收或验收不合格均不得交付使用。 -/
def meetsDeliveryInspection (inspectionCompleted inspectionPassed : Bool) : Bool :=
  inspectionCompleted && inspectionPassed

theorem deliveryRequiresCompletedAndPassingInspection (completed passed : Bool)
    (h : meetsDeliveryInspection completed passed = true) :
    completed = true ∧ passed = true := by
  exact Bool.and_eq_true_iff.mp h

example : meetsDeliveryInspection true true = true := by decide
example : meetsDeliveryInspection false false = false := by decide
example : meetsDeliveryInspection true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市城市市政工程设施管理条例»
