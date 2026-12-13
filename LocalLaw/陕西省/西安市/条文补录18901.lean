import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第四条（节选）　本市严格执行地下水取水总量控制和水位控制制度，坚持地表水、地下水、非常规水统筹配置，优先使用地表水和其他替代水源，因地制宜，科学合理保护和利用地下水。
专门事项的工作原则与地方行动
-/
def check_c565a1d273ee_4 : Rule :=
  ⟨"本市严格", ["执行"], "地下水取水总量控制和水位控制制度，坚持地表水、地下水、非常规水统筹配置，优先使用地表水和其他替代水源，因地制宜，科学合理保护和利用地下水"⟩
theorem rule_c565a1d273ee_4 (e : Evidence) (f : String → Fact) :
    ((review check_c565a1d273ee_4 e).1 = .recorded ↔
      check_c565a1d273ee_4.verbs ≠ [] ∧ e.scope check_c565a1d273ee_4.context = .yes ∧
      e.sameSubject check_c565a1d273ee_4.subject = .yes ∧
      ∀ v ∈ check_c565a1d273ee_4.verbs, e.measure v check_c565a1d273ee_4.subject = .yes) ∧
    review check_c565a1d273ee_4 {e with outcome := f} = ((review check_c565a1d273ee_4 e).1, f check_c565a1d273ee_4.subject) :=
  ⟨recorded_iff check_c565a1d273ee_4 e, outcome_independent check_c565a1d273ee_4 e f⟩
example : tests check_c565a1d273ee_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第二十九条（节选）　推进自驾车营地建设，为旅游者提供停车、加油、加水、取电、露营、餐饮、紧急救援、车辆维修、废弃物收纳处理等配套服务。
专门事项的工作原则与地方行动
-/
def check_14146639e4df_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "自驾车营地建设，为旅游者提供停车、加油、加水、取电、露营、餐饮、紧急救援、车辆维修、废弃物收纳处理等配套服务"⟩
theorem rule_14146639e4df_29 (e : Evidence) (f : String → Fact) :
    ((review check_14146639e4df_29 e).1 = .recorded ↔
      check_14146639e4df_29.verbs ≠ [] ∧ e.scope check_14146639e4df_29.context = .yes ∧
      e.sameSubject check_14146639e4df_29.subject = .yes ∧
      ∀ v ∈ check_14146639e4df_29.verbs, e.measure v check_14146639e4df_29.subject = .yes) ∧
    review check_14146639e4df_29 {e with outcome := f} = ((review check_14146639e4df_29 e).1, f check_14146639e4df_29.subject) :=
  ⟨recorded_iff check_14146639e4df_29 e, outcome_independent check_14146639e4df_29 e f⟩
example : tests check_14146639e4df_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
