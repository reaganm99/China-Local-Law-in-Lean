import Std

/- 《荆门市文明行为促进条例》
荆门市人民代表大会常务委员会 · 索引公布日 2021-10-20，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
-/

namespace LocalLaw.«湖北省».«荆门市».«荆门市文明行为促进条例»

/- 原文
第十六条　维护乡村文明，遵守下列行为规范：
（一）保持房前屋后、村庄道路干净、整洁，及时清理畜禽粪便，不随意堆放土石、柴草等杂物。
（二）不违法建造住宅及其附属设施。
（三）不使用国家明令禁止使用的农业投入品，不违法处理秸秆、废弃农用薄膜、农药包装废弃物等农业固体废物。
（四）不组织、参加封建迷信、非法宗教活动，不组织、利用宗族势力破坏农村社会秩序。
（五）其他维护乡村文明的行为规范。
-/

/- 第一项乡村环境行为规范。房前屋后、村庄道路保持整洁，及时清理畜禽粪便，且不得随意堆放杂物。 -/
def ruralCleanliness (homeArea roads timelyCleanup noRandomPiles : Bool) : Prop :=
  homeArea = true ∧ roads = true ∧ timelyCleanup = true ∧ noRandomPiles = true

theorem ruralCleanliness_iff (h r t p : Bool) :
    ruralCleanliness h r t p ↔ h = true ∧ r = true ∧ t = true ∧ p = true := Iff.rfl

example : ruralCleanliness true true true true := by unfold ruralCleanliness; decide
example : ¬ ruralCleanliness true false true true := by unfold ruralCleanliness; decide

/- 原文
第二十四条　政务服务单位、医疗机构、金融机构、公共服务企业等应当合理设置服务网点、服务窗口，张贴服务标识，优化办事流程，健全投诉处理机制，规范服务行为，提供便利、高效的服务。
-/

/- 服务单位的网点、流程和投诉机制。服务单位应合理设置网点和窗口，张贴服务标识，优化办事流程，健全投诉处理机制。 -/
def serviceArrangements (sites windows signs processes complaints : Bool) : Prop :=
  sites = true ∧ windows = true ∧ signs = true ∧ processes = true ∧ complaints = true

theorem missingServiceSigns (s w p c : Bool) : ¬ serviceArrangements s w false p c := by
  intro h
  cases h.2.2.1

example : serviceArrangements true true true true true := by unfold serviceArrangements; decide
example : ¬ serviceArrangements true true true true false := by unfold serviceArrangements; decide

end LocalLaw.«湖北省».«荆门市».«荆门市文明行为促进条例»
