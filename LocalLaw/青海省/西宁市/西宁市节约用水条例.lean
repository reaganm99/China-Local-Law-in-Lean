import Std

/-!
《西宁市节约用水条例》 · 2023年1月10日修订，2023年6月2日批准，国家库索引公布日2023年6月15日
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c

第15条　列入规定的重点监控名录且达到规定取水规模的用水单位，应依规定和规范安装用水计量在线监测设备、保存原始监测记录并保证设备正常运行。

列名和取水规模是否达到规定标准由外部核定。安装参数表示是否依国家有关规定和监测计量规范安装在线监测设备。
-/

namespace LocalLaw.«青海省».«西宁市».«节约用水»

/- 原文 · 第十五条（全文）
第十五条　列入国家、省、市级重点监控用水单位名录的取水量达到取水规模以上的用水单位应当按照国家有关规定和监测计量规范，安装用水计量在线监测设备，保存原始监测记录，并保证监测设备正常运行。
-/
def meetsMonitoringRequirement (listed scaleReached installed recordsRetained operating : Bool) : Prop :=
  (listed = true ∧ scaleReached = true) →
    installed = true ∧ recordsRetained = true ∧ operating = true

theorem missing_records_preclude_compliance (installed operating : Bool) :
    ¬ meetsMonitoringRequirement true true installed false operating := by
  intro meets
  cases (meets ⟨rfl, rfl⟩).2.1

example : meetsMonitoringRequirement true true true true true := by unfold meetsMonitoringRequirement; decide
example : ¬ meetsMonitoringRequirement true true true false true := by unfold meetsMonitoringRequirement; decide
example : ¬ meetsMonitoringRequirement true true true true false := by unfold meetsMonitoringRequirement; decide
example : meetsMonitoringRequirement false true false false false := by unfold meetsMonitoringRequirement; decide
example : meetsMonitoringRequirement true false false false false := by unfold meetsMonitoringRequirement; decide

end LocalLaw.«青海省».«西宁市».«节约用水»
