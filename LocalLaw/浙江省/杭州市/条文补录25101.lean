import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《杭州市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d
原文节选
第十条（节选）　本规定第三条规定区域外烟花爆竹零售经营网点的布设，由区、县（市）安全生产监督管理部门按照总量控制、保障安全、合理布局的原则，征求乡（镇）人民政府、街道办事处的意见后确定。
明示工作方针与并列要求
-/
def check_77609b694217_10 : Rule :=
  ⟨"本规定第三条规定区域外烟花爆竹零售经营网点的布设，由区、县（市）安全生产监督管理部门按照总量控制、保障安全、合理布局的原则，征求乡（镇）人民政府、街道办事处的意见后确定。", ["总量控制", "保障安全", "合理布局"], .plain⟩
theorem rule_77609b694217_10 (e : Evidence) :
    review check_77609b694217_10 e = .recorded ↔ e.scope check_77609b694217_10.passage = .yes ∧ e.sameCase = .yes ∧
      check_77609b694217_10.items ≠ [] ∧ (∀ x ∈ check_77609b694217_10.items, e.item x = .yes) ∧
      relationFact check_77609b694217_10 e = .yes :=
  recorded_iff check_77609b694217_10 e
example : tests check_77609b694217_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第三条（节选）　西湖文化景观保护管理应当以真实、全面地保存并延续遗产历史信息及全部价值为目的，坚持保护为主、抢救第一、合理利用、加强管理的方针，按照《保护世界文化和自然遗产公约》、《奈良真实性文件》和《中国文物古迹保护准则》的要求，确保遗产的真实性和完整性。
明示工作方针与并列要求
-/
def check_e0a9b96423fb_3 : Rule :=
  ⟨"西湖文化景观保护管理应当以真实、全面地保存并延续遗产历史信息及全部价值为目的，坚持保护为主、抢救第一、合理利用、加强管理的方针，按照《保护世界文化和自然遗产公约》、《奈良真实性文件》和《中国文物古迹保护准则》的要求，确保遗产的真实性和完整性。", ["保护为主", "抢救第一", "合理利用", "加强管理"], .plain⟩
theorem rule_e0a9b96423fb_3 (e : Evidence) :
    review check_e0a9b96423fb_3 e = .recorded ↔ e.scope check_e0a9b96423fb_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_e0a9b96423fb_3.items ≠ [] ∧ (∀ x ∈ check_e0a9b96423fb_3.items, e.item x = .yes) ∧
      relationFact check_e0a9b96423fb_3 e = .yes :=
  recorded_iff check_e0a9b96423fb_3 e
example : tests check_e0a9b96423fb_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
