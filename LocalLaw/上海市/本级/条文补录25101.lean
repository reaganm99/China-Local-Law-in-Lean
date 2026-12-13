import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第二十八条（节选）　本市按照整体谋划、系统重塑、全面提升的要求，建立完善以疾病预防控制机构（以下简称疾控机构）为核心、医疗机构为支撑、社区卫生服务中心为依托的疾病预防控制体系，加强市、区两级疾控机构和社区卫生服务中心能力建设，强化医疗机构和社区卫生服务中心疾病预防控制职责，健全医防协同、疾控机构与社区联动工作机制。
明示工作方针与并列要求
-/
def check_ebc060a6c84f_28 : Rule :=
  ⟨"本市按照整体谋划、系统重塑、全面提升的要求，建立完善以疾病预防控制机构（以下简称疾控机构）为核心、医疗机构为支撑、社区卫生服务中心为依托的疾病预防控制体系，加强市、区两级疾控机构和社区卫生服务中心能力建设，强化医疗机构和社区卫生服务中心疾病预防控制职责，健全医防协同、疾控机构与社区联动工作机制。", ["整体谋划", "系统重塑", "全面提升"], .plain⟩
theorem rule_ebc060a6c84f_28 (e : Evidence) :
    review check_ebc060a6c84f_28 e = .recorded ↔ e.scope check_ebc060a6c84f_28.passage = .yes ∧ e.sameCase = .yes ∧
      check_ebc060a6c84f_28.items ≠ [] ∧ (∀ x ∈ check_ebc060a6c84f_28.items, e.item x = .yes) ∧
      relationFact check_ebc060a6c84f_28 e = .yes :=
  recorded_iff check_ebc060a6c84f_28 e
example : tests check_ebc060a6c84f_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第三条（节选）　文物工作坚持保护为主、抢救第一、合理利用、加强管理的方针。
明示工作方针与并列要求
-/
def check_016c7267f7f9_3 : Rule :=
  ⟨"文物工作坚持保护为主、抢救第一、合理利用、加强管理的方针。", ["保护为主", "抢救第一", "合理利用", "加强管理"], .plain⟩
theorem rule_016c7267f7f9_3 (e : Evidence) :
    review check_016c7267f7f9_3 e = .recorded ↔ e.scope check_016c7267f7f9_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_016c7267f7f9_3.items ≠ [] ∧ (∀ x ∈ check_016c7267f7f9_3.items, e.item x = .yes) ∧
      relationFact check_016c7267f7f9_3 e = .yes :=
  recorded_iff check_016c7267f7f9_3 e
example : tests check_016c7267f7f9_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第十四条（节选）　烟花爆竹经营单位的布点，应当遵循合理布局、总量控制、逐步减少的原则。
明示工作方针与并列要求
-/
def check_0ff6f9b14ffd_14 : Rule :=
  ⟨"烟花爆竹经营单位的布点，应当遵循合理布局、总量控制、逐步减少的原则。", ["合理布局", "总量控制", "逐步减少"], .plain⟩
theorem rule_0ff6f9b14ffd_14 (e : Evidence) :
    review check_0ff6f9b14ffd_14 e = .recorded ↔ e.scope check_0ff6f9b14ffd_14.passage = .yes ∧ e.sameCase = .yes ∧
      check_0ff6f9b14ffd_14.items ≠ [] ∧ (∀ x ∈ check_0ff6f9b14ffd_14.items, e.item x = .yes) ∧
      relationFact check_0ff6f9b14ffd_14 e = .yes :=
  recorded_iff check_0ff6f9b14ffd_14 e
example : tests check_0ff6f9b14ffd_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
