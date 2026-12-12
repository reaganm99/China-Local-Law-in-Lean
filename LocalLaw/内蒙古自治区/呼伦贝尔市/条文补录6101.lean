import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第四条（节选）　市、旗（市、区）精神文明建设委员会统一领导本行政区域内的文明行为促进工作，其工作机构负责本行政区域内文明行为促进工作的规划计划、指导协调、督促检查、评估考核等，履行以下职责：（一）制定文明行为促进工作相关规划和计划；（二）指导、协调相关单位开展文明行为促进工作；
列举前两项归类核对
-/
def check_f609c299a580_4 : Rule :=
  ⟨"市、旗（市、区）精神文明建设委员会统一领导本行政区域内的文明行为促进工作，其工作机构负责本行政区域内文明行为促进工作的规划计划、指导协调、督促检查、评估考核等，履行以下职责", .member, "制定文明行为促进工作相关规划和计划", "指导、协调相关单位开展文明行为促进工作"⟩
theorem rule_f609c299a580_4 (e : Evidence) (i : Position) :
    review check_f609c299a580_4 e i = .listed ↔
    e.applies check_f609c299a580_4 i (words check_f609c299a580_4 i) = .yes ∧
    e.fact check_f609c299a580_4 i (words check_f609c299a580_4 i) = .yes :=
  positive_iff check_f609c299a580_4 e i
example : tests check_f609c299a580_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第三十条（节选）　市、旗（市、区）人民政府市场监督管理部门应当对下列电梯实施重点安全监督检查：（一）公众聚集场所使用的；（二）整机使用年限超过十五年或者主要零部件达到设计使用年限的；
列举前两项分别核对
-/
def check_cfd7fc1dd184_30 : Rule :=
  ⟨"市、旗（市、区）人民政府市场监督管理部门应当对下列电梯实施重点安全监督检查", .must, "公众聚集场所使用的", "整机使用年限超过十五年或者主要零部件达到设计使用年限的"⟩
theorem rule_cfd7fc1dd184_30 (e : Evidence) (i : Position) :
    review check_cfd7fc1dd184_30 e i = .fulfilled ↔
    e.applies check_cfd7fc1dd184_30 i (words check_cfd7fc1dd184_30 i) = .yes ∧
    e.fact check_cfd7fc1dd184_30 i (words check_cfd7fc1dd184_30 i) = .yes :=
  positive_iff check_cfd7fc1dd184_30 e i
example : tests check_cfd7fc1dd184_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
