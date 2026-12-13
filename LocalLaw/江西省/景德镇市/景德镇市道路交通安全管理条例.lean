import Std

/- 《景德镇市道路交通安全管理条例》
景德镇市人民代表大会常务委员会 · 索引公布日 2025-10-13，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
-/

namespace LocalLaw.«江西省».«景德镇市».«景德镇市道路交通安全管理条例»

/- 原文
第十五条　经国家机动车产品主管部门许可生产的机动车、符合国家标准的电动自行车应当依法注册登记、悬挂正式号牌。禁止任何单位、个人以任何形式对未经国家机动车产品主管部门许可生产的机动车、不符合国家标准的电动自行车进行注册登记。
驾驶未依法注册登记的车辆上道路行驶时，因道路交通违法行为被查获或者发生道路交通事故的，公安机关交通管理部门应当对车辆的类型先行认定，再依法进行处理。
-/

/- 未依法登记的车辆上道路行驶后被查获或发生事故的处理顺序。车辆未依法登记而上道路行驶，且因道路交通违法行为被查获或者发生道路交通事故的，应先认定车辆类型，再依法处理。 -/
def priorClassificationRequired (registered onRoad caughtForViolation crash : Bool) : Bool :=
  !registered && onRoad && (caughtForViolation || crash)

theorem crash_triggers_prior_classification (caughtForViolation : Bool) :
    priorClassificationRequired false true caughtForViolation true = true := by
  cases caughtForViolation <;> decide

example : priorClassificationRequired false true false true = true := by decide
example : priorClassificationRequired true true true true = false := by decide

/- 原文
第二十六条　发生一次死亡一人以上道路交通事故的，公安机关交通管理部门应当依法调查处理，并根据需要组织开展深度调查，分析事故原因，查找安全隐患和管理漏洞，提出针对性的意见和建议；对造成其他严重后果或者存在严重安全问题的道路交通事故，可以组织开展深度调查。深度调查报告应当报同级人民政府。
对深度调查发现的问题，有关地方人民政府和部门应当开展督办整改。
-/

/- 道路交通事故的深度调查。单次死亡至少一人的事故在有需要时应组织深度调查；造成其他严重后果或者存在严重安全问题时，条文允许组织深度调查。 -/
def deepInquiryRequired (deaths : Nat) (needed : Bool) : Prop :=
  1 ≤ deaths ∧ needed = true

theorem fatal_crash_with_need_requires_deep_inquiry (additionalDeaths : Nat) (needed : Bool)
    (h : needed = true) : deepInquiryRequired (additionalDeaths + 1) needed :=
  ⟨Nat.succ_le_succ (Nat.zero_le additionalDeaths), h⟩

example : deepInquiryRequired 1 true := by unfold deepInquiryRequired; decide
example : ¬ deepInquiryRequired 1 false := by unfold deepInquiryRequired; decide

end LocalLaw.«江西省».«景德镇市».«景德镇市道路交通安全管理条例»
