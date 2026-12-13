import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第八条（节选）　健全城乡统一的建设用地市场，推动以市场化方式盘活存量用地，鼓励优化产业用地供应方式，依法保障市场主体用地需求。
地方行动与政策成效分开记录
-/
def check_86e46b5115c1_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "城乡统一的建设用地市场，推动以市场化方式盘活存量用地，鼓励优化产业用地供应方式，依法保障市场主体用地需求"⟩
theorem rule_86e46b5115c1_8 (e : Evidence) (f : String → Fact) :
    ((review check_86e46b5115c1_8 e).1 = .recorded ↔
      check_86e46b5115c1_8.verbs ≠ [] ∧ e.scope check_86e46b5115c1_8.context = .yes ∧
      e.sameSubject check_86e46b5115c1_8.subject = .yes ∧
      ∀ v ∈ check_86e46b5115c1_8.verbs, e.measure v check_86e46b5115c1_8.subject = .yes) ∧
    review check_86e46b5115c1_8 {e with outcome := f} = ((review check_86e46b5115c1_8 e).1, f check_86e46b5115c1_8.subject) :=
  ⟨recorded_iff check_86e46b5115c1_8 e, outcome_independent check_86e46b5115c1_8 e f⟩
example : tests check_86e46b5115c1_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第十二条（节选）　建立统一开放、竞争有序的人力资源市场，培育专业化人力资源服务机构，支持人力资源合理流动和优化配置；
地方行动与政策成效分开记录
-/
def check_86e46b5115c1_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "统一开放、竞争有序的人力资源市场，培育专业化人力资源服务机构，支持人力资源合理流动和优化配置"⟩
theorem rule_86e46b5115c1_12 (e : Evidence) (f : String → Fact) :
    ((review check_86e46b5115c1_12 e).1 = .recorded ↔
      check_86e46b5115c1_12.verbs ≠ [] ∧ e.scope check_86e46b5115c1_12.context = .yes ∧
      e.sameSubject check_86e46b5115c1_12.subject = .yes ∧
      ∀ v ∈ check_86e46b5115c1_12.verbs, e.measure v check_86e46b5115c1_12.subject = .yes) ∧
    review check_86e46b5115c1_12 {e with outcome := f} = ((review check_86e46b5115c1_12 e).1, f check_86e46b5115c1_12.subject) :=
  ⟨recorded_iff check_86e46b5115c1_12 e, outcome_independent check_86e46b5115c1_12 e f⟩
example : tests check_86e46b5115c1_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第十三条（节选）　建立健全知识产权公共服务和知识产权转化运用体系。
地方行动与政策成效分开记录
-/
def check_86e46b5115c1_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "知识产权公共服务和知识产权转化运用体系"⟩
theorem rule_86e46b5115c1_13 (e : Evidence) (f : String → Fact) :
    ((review check_86e46b5115c1_13 e).1 = .recorded ↔
      check_86e46b5115c1_13.verbs ≠ [] ∧ e.scope check_86e46b5115c1_13.context = .yes ∧
      e.sameSubject check_86e46b5115c1_13.subject = .yes ∧
      ∀ v ∈ check_86e46b5115c1_13.verbs, e.measure v check_86e46b5115c1_13.subject = .yes) ∧
    review check_86e46b5115c1_13 {e with outcome := f} = ((review check_86e46b5115c1_13 e).1, f check_86e46b5115c1_13.subject) :=
  ⟨recorded_iff check_86e46b5115c1_13 e, outcome_independent check_86e46b5115c1_13 e f⟩
example : tests check_86e46b5115c1_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第三十二条（节选）　建立常态化政务服务评价评估机制。
地方行动与政策成效分开记录
-/
def check_86e46b5115c1_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "常态化政务服务评价评估机制"⟩
theorem rule_86e46b5115c1_32 (e : Evidence) (f : String → Fact) :
    ((review check_86e46b5115c1_32 e).1 = .recorded ↔
      check_86e46b5115c1_32.verbs ≠ [] ∧ e.scope check_86e46b5115c1_32.context = .yes ∧
      e.sameSubject check_86e46b5115c1_32.subject = .yes ∧
      ∀ v ∈ check_86e46b5115c1_32.verbs, e.measure v check_86e46b5115c1_32.subject = .yes) ∧
    review check_86e46b5115c1_32 {e with outcome := f} = ((review check_86e46b5115c1_32 e).1, f check_86e46b5115c1_32.subject) :=
  ⟨recorded_iff check_86e46b5115c1_32 e, outcome_independent check_86e46b5115c1_32 e f⟩
example : tests check_86e46b5115c1_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第三十四条（节选）　加强数字化监管系统建设，推行以远程监管、移动监管、预警防控为特征的非现场监管，提升监管的精准化、智能化水平。
地方行动与政策成效分开记录
-/
def check_86e46b5115c1_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "数字化监管系统建设，推行以远程监管、移动监管、预警防控为特征的非现场监管，提升监管的精准化、智能化水平"⟩
theorem rule_86e46b5115c1_34 (e : Evidence) (f : String → Fact) :
    ((review check_86e46b5115c1_34 e).1 = .recorded ↔
      check_86e46b5115c1_34.verbs ≠ [] ∧ e.scope check_86e46b5115c1_34.context = .yes ∧
      e.sameSubject check_86e46b5115c1_34.subject = .yes ∧
      ∀ v ∈ check_86e46b5115c1_34.verbs, e.measure v check_86e46b5115c1_34.subject = .yes) ∧
    review check_86e46b5115c1_34 {e with outcome := f} = ((review check_86e46b5115c1_34 e).1, f check_86e46b5115c1_34.subject) :=
  ⟨recorded_iff check_86e46b5115c1_34 e, outcome_independent check_86e46b5115c1_34 e f⟩
example : tests check_86e46b5115c1_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第四十三条（节选）　建立畅通有效的政企沟通机制和常态高效的市场主体意见征集机制，通过各种方式听取市场主体的反映和诉求，了解市场主体在生产经营活动中遇到的困难和问题，及时帮助市场主体纾困解难。
地方行动与政策成效分开记录
-/
def check_86e46b5115c1_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "畅通有效的政企沟通机制和常态高效的市场主体意见征集机制，通过各种方式听取市场主体的反映和诉求，了解市场主体在生产经营活动中遇到的困难和问题，及时帮助市场主体纾困解难"⟩
theorem rule_86e46b5115c1_43 (e : Evidence) (f : String → Fact) :
    ((review check_86e46b5115c1_43 e).1 = .recorded ↔
      check_86e46b5115c1_43.verbs ≠ [] ∧ e.scope check_86e46b5115c1_43.context = .yes ∧
      e.sameSubject check_86e46b5115c1_43.subject = .yes ∧
      ∀ v ∈ check_86e46b5115c1_43.verbs, e.measure v check_86e46b5115c1_43.subject = .yes) ∧
    review check_86e46b5115c1_43 {e with outcome := f} = ((review check_86e46b5115c1_43 e).1, f check_86e46b5115c1_43.subject) :=
  ⟨recorded_iff check_86e46b5115c1_43 e, outcome_independent check_86e46b5115c1_43 e f⟩
example : tests check_86e46b5115c1_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第四十五条（节选）　完善综合交通基础设施布局，加快构建现代开放综合立体交通运输体系，推动绿色交通发展，提升交通运输质量、效率、安全度、便捷度。
地方行动与政策成效分开记录
-/
def check_86e46b5115c1_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "综合交通基础设施布局，加快构建现代开放综合立体交通运输体系，推动绿色交通发展，提升交通运输质量、效率、安全度、便捷度"⟩
theorem rule_86e46b5115c1_45 (e : Evidence) (f : String → Fact) :
    ((review check_86e46b5115c1_45 e).1 = .recorded ↔
      check_86e46b5115c1_45.verbs ≠ [] ∧ e.scope check_86e46b5115c1_45.context = .yes ∧
      e.sameSubject check_86e46b5115c1_45.subject = .yes ∧
      ∀ v ∈ check_86e46b5115c1_45.verbs, e.measure v check_86e46b5115c1_45.subject = .yes) ∧
    review check_86e46b5115c1_45 {e with outcome := f} = ((review check_86e46b5115c1_45 e).1, f check_86e46b5115c1_45.subject) :=
  ⟨recorded_iff check_86e46b5115c1_45 e, outcome_independent check_86e46b5115c1_45 e f⟩
example : tests check_86e46b5115c1_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
原文节选
第七条（节选）　推动地理标志与大运河文化传承、江淮生态经济区建设等有机融合，促进特色经济与生态文明协调发展。
地方行动与政策成效分开记录
-/
def check_c37894ddbe51_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "地理标志与大运河文化传承、江淮生态经济区建设等有机融合，促进特色经济与生态文明协调发展"⟩
theorem rule_c37894ddbe51_7 (e : Evidence) (f : String → Fact) :
    ((review check_c37894ddbe51_7 e).1 = .recorded ↔
      check_c37894ddbe51_7.verbs ≠ [] ∧ e.scope check_c37894ddbe51_7.context = .yes ∧
      e.sameSubject check_c37894ddbe51_7.subject = .yes ∧
      ∀ v ∈ check_c37894ddbe51_7.verbs, e.measure v check_c37894ddbe51_7.subject = .yes) ∧
    review check_c37894ddbe51_7 {e with outcome := f} = ((review check_c37894ddbe51_7 e).1, f check_c37894ddbe51_7.subject) :=
  ⟨recorded_iff check_c37894ddbe51_7 e, outcome_independent check_c37894ddbe51_7 e f⟩
example : tests check_c37894ddbe51_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第二十二条（节选）　建立大运河文化遗产保护的行政监督、监察监督、司法监督和社会监督相结合的机制，形成大运河文化遗产保护的监督合力，提升监督质效。
地方行动与政策成效分开记录
-/
def check_6d9eb4f7537e_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "大运河文化遗产保护的行政监督、监察监督、司法监督和社会监督相结合的机制，形成大运河文化遗产保护的监督合力，提升监督质效"⟩
theorem rule_6d9eb4f7537e_22 (e : Evidence) (f : String → Fact) :
    ((review check_6d9eb4f7537e_22 e).1 = .recorded ↔
      check_6d9eb4f7537e_22.verbs ≠ [] ∧ e.scope check_6d9eb4f7537e_22.context = .yes ∧
      e.sameSubject check_6d9eb4f7537e_22.subject = .yes ∧
      ∀ v ∈ check_6d9eb4f7537e_22.verbs, e.measure v check_6d9eb4f7537e_22.subject = .yes) ∧
    review check_6d9eb4f7537e_22 {e with outcome := f} = ((review check_6d9eb4f7537e_22 e).1, f check_6d9eb4f7537e_22.subject) :=
  ⟨recorded_iff check_6d9eb4f7537e_22 e, outcome_independent check_6d9eb4f7537e_22 e f⟩
example : tests check_6d9eb4f7537e_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第五条（节选）　市、县（区）精神文明建设指导委员会统筹推进本区域内的文明行为促进工作。
地方行动与政策成效分开记录
-/
def check_da58e444018b_5 : Rule :=
  ⟨"市、县（区）精神文明建设指导委员会", ["统筹"], "推进本区域内的文明行为促进工作"⟩
theorem rule_da58e444018b_5 (e : Evidence) (f : String → Fact) :
    ((review check_da58e444018b_5 e).1 = .recorded ↔
      check_da58e444018b_5.verbs ≠ [] ∧ e.scope check_da58e444018b_5.context = .yes ∧
      e.sameSubject check_da58e444018b_5.subject = .yes ∧
      ∀ v ∈ check_da58e444018b_5.verbs, e.measure v check_da58e444018b_5.subject = .yes) ∧
    review check_da58e444018b_5 {e with outcome := f} = ((review check_da58e444018b_5 e).1, f check_da58e444018b_5.subject) :=
  ⟨recorded_iff check_da58e444018b_5 e, outcome_independent check_da58e444018b_5 e f⟩
example : tests check_da58e444018b_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
