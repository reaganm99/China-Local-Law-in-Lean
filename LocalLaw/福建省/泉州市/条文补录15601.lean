import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第六条（节选）　鼓励、支持民营经济组织、基层群众性自治组织、行业协会、商会、高等学校、科研机构和个人等社会力量参与传承弘扬、创新发展“晋江经验”的相关活动。
同一事项的两项地方行动记录
-/
def check_57af5347c9e1_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "民营经济组织、基层群众性自治组织、行业协会、商会、高等学校、科研机构和个人等社会力量参与传承弘扬、创新发展“晋江经验”的相关活动"⟩
theorem rule_57af5347c9e1_6 (e : Evidence) (f : String → Fact) :
    ((review check_57af5347c9e1_6 e).1 = .recorded ↔
      check_57af5347c9e1_6.verbs ≠ [] ∧ e.scope check_57af5347c9e1_6.context = .yes ∧
      e.sameSubject check_57af5347c9e1_6.subject = .yes ∧
      ∀ v ∈ check_57af5347c9e1_6.verbs, e.measure v check_57af5347c9e1_6.subject = .yes) ∧
    review check_57af5347c9e1_6 {e with outcome := f} = ((review check_57af5347c9e1_6 e).1, f check_57af5347c9e1_6.subject) :=
  ⟨recorded_iff check_57af5347c9e1_6 e, outcome_independent check_57af5347c9e1_6 e f⟩
example : tests check_57af5347c9e1_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第二十三条（节选）　市、县（市、区）医疗保障部门推动孤独症儿童依法依规参加基本医保，落实基本医保分类资助参保政策，加强普通门诊、特殊门诊、住院保障，统筹发挥基本医保、大病保险、医疗救助等多层次医疗保障作用；
地方行动与政策成效分开记录
-/
def check_1cb202aeb7f6_23 : Rule :=
  ⟨"市、县（市、区）医疗保障部门", ["推动"], "孤独症儿童依法依规参加基本医保，落实基本医保分类资助参保政策，加强普通门诊、特殊门诊、住院保障，统筹发挥基本医保、大病保险、医疗救助等多层次医疗保障作用"⟩
theorem rule_1cb202aeb7f6_23 (e : Evidence) (f : String → Fact) :
    ((review check_1cb202aeb7f6_23 e).1 = .recorded ↔
      check_1cb202aeb7f6_23.verbs ≠ [] ∧ e.scope check_1cb202aeb7f6_23.context = .yes ∧
      e.sameSubject check_1cb202aeb7f6_23.subject = .yes ∧
      ∀ v ∈ check_1cb202aeb7f6_23.verbs, e.measure v check_1cb202aeb7f6_23.subject = .yes) ∧
    review check_1cb202aeb7f6_23 {e with outcome := f} = ((review check_1cb202aeb7f6_23 e).1, f check_1cb202aeb7f6_23.subject) :=
  ⟨recorded_iff check_1cb202aeb7f6_23 e, outcome_independent check_1cb202aeb7f6_23 e f⟩
example : tests check_1cb202aeb7f6_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第七条（节选）　推进停车服务、管理、执法的信息化和智能化。
地方行动与政策成效分开记录
-/
def check_e27151783690_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "停车服务、管理、执法的信息化和智能化"⟩
theorem rule_e27151783690_7 (e : Evidence) (f : String → Fact) :
    ((review check_e27151783690_7 e).1 = .recorded ↔
      check_e27151783690_7.verbs ≠ [] ∧ e.scope check_e27151783690_7.context = .yes ∧
      e.sameSubject check_e27151783690_7.subject = .yes ∧
      ∀ v ∈ check_e27151783690_7.verbs, e.measure v check_e27151783690_7.subject = .yes) ∧
    review check_e27151783690_7 {e with outcome := f} = ((review check_e27151783690_7 e).1, f check_e27151783690_7.subject) :=
  ⟨recorded_iff check_e27151783690_7 e, outcome_independent check_e27151783690_7 e f⟩
example : tests check_e27151783690_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第八条（节选）　鼓励和支持社会各方参与社会信用体系建设，践行社会主义核心价值观，宣传诚实守信的传统文化和契约精神，挖掘、弘扬“晋江经验”的诚信内核，共同提升全社会诚信水平。
同一事项的两项地方行动记录
-/
def check_c3f7e276aea0_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "社会各方参与社会信用体系建设，践行社会主义核心价值观，宣传诚实守信的传统文化和契约精神，挖掘、弘扬“晋江经验”的诚信内核，共同提升全社会诚信水平"⟩
theorem rule_c3f7e276aea0_8 (e : Evidence) (f : String → Fact) :
    ((review check_c3f7e276aea0_8 e).1 = .recorded ↔
      check_c3f7e276aea0_8.verbs ≠ [] ∧ e.scope check_c3f7e276aea0_8.context = .yes ∧
      e.sameSubject check_c3f7e276aea0_8.subject = .yes ∧
      ∀ v ∈ check_c3f7e276aea0_8.verbs, e.measure v check_c3f7e276aea0_8.subject = .yes) ∧
    review check_c3f7e276aea0_8 {e with outcome := f} = ((review check_c3f7e276aea0_8 e).1, f check_c3f7e276aea0_8.subject) :=
  ⟨recorded_iff check_c3f7e276aea0_8 e, outcome_independent check_c3f7e276aea0_8 e f⟩
example : tests check_c3f7e276aea0_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
