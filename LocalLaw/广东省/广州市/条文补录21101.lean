import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第十三条（节选）　鼓励和支持前款规定的进驻单位实行业务信息共享，优化工作流程，为知识城的单位和个人提供便捷的通关服务。
地方治理明确措施的记录
-/
def check_49c462488d24_13 : Rule :=
  ⟨"鼓励和支持前款规定的进驻单位实行业务信息共享，", ["优化"], "工作流程"⟩
theorem rule_49c462488d24_13 (e : Evidence) (f : String → Fact) :
    ((review check_49c462488d24_13 e).1 = .recorded ↔
      check_49c462488d24_13.verbs ≠ [] ∧ e.scope check_49c462488d24_13.context = .yes ∧
      e.sameSubject check_49c462488d24_13.subject = .yes ∧
      ∀ v ∈ check_49c462488d24_13.verbs, e.measure v check_49c462488d24_13.subject = .yes) ∧
    review check_49c462488d24_13 {e with outcome := f} = ((review check_49c462488d24_13 e).1, f check_49c462488d24_13.subject) :=
  ⟨recorded_iff check_49c462488d24_13 e, outcome_independent check_49c462488d24_13 e f⟩
example : tests check_49c462488d24_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第六条（节选）　尊重当地群众意愿，方便群众生产生活，反映当地历史、地理、文化和地方特色；
地方治理明确措施的记录
-/
def check_0bddd17f4d7f_6 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["尊重"], "当地群众意愿"⟩
theorem rule_0bddd17f4d7f_6 (e : Evidence) (f : String → Fact) :
    ((review check_0bddd17f4d7f_6 e).1 = .recorded ↔
      check_0bddd17f4d7f_6.verbs ≠ [] ∧ e.scope check_0bddd17f4d7f_6.context = .yes ∧
      e.sameSubject check_0bddd17f4d7f_6.subject = .yes ∧
      ∀ v ∈ check_0bddd17f4d7f_6.verbs, e.measure v check_0bddd17f4d7f_6.subject = .yes) ∧
    review check_0bddd17f4d7f_6 {e with outcome := f} = ((review check_0bddd17f4d7f_6 e).1, f check_0bddd17f4d7f_6.subject) :=
  ⟨recorded_iff check_0bddd17f4d7f_6 e, outcome_independent check_0bddd17f4d7f_6 e f⟩
example : tests check_0bddd17f4d7f_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第三条（节选）　平安建设遵循总体国家安全观，坚持党的领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则，坚持系统治理、依法治理、综合治理、源头治理。
方针原则的适用记录
-/
def check_139a36455d9b_3 : Rule :=
  ⟨"平安建设", ["遵循"], "总体国家安全观"⟩
theorem rule_139a36455d9b_3 (e : Evidence) (f : String → Fact) :
    ((review check_139a36455d9b_3 e).1 = .recorded ↔
      check_139a36455d9b_3.verbs ≠ [] ∧ e.scope check_139a36455d9b_3.context = .yes ∧
      e.sameSubject check_139a36455d9b_3.subject = .yes ∧
      ∀ v ∈ check_139a36455d9b_3.verbs, e.measure v check_139a36455d9b_3.subject = .yes) ∧
    review check_139a36455d9b_3 {e with outcome := f} = ((review check_139a36455d9b_3 e).1, f check_139a36455d9b_3.subject) :=
  ⟨recorded_iff check_139a36455d9b_3 e, outcome_independent check_139a36455d9b_3 e f⟩
example : tests check_139a36455d9b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第九条（节选）　本市积极融入全球数字经济体系，加强与“一带一路”沿线国家和地区及其他国际合作平台在数字经济领域的交流合作，推动粤港澳大湾区数字经济协同发展，构建数字经济开放体系。
地方治理明确措施的记录
-/
def check_7fd2a85a6232_9 : Rule :=
  ⟨"本市积极融入全球数字经济体系，加强与“一带一路”沿线国家和地区及其他国际合作平台在数字经济领域的交流合作，", ["推动"], "粤港澳大湾区数字经济协同发展"⟩
theorem rule_7fd2a85a6232_9 (e : Evidence) (f : String → Fact) :
    ((review check_7fd2a85a6232_9 e).1 = .recorded ↔
      check_7fd2a85a6232_9.verbs ≠ [] ∧ e.scope check_7fd2a85a6232_9.context = .yes ∧
      e.sameSubject check_7fd2a85a6232_9.subject = .yes ∧
      ∀ v ∈ check_7fd2a85a6232_9.verbs, e.measure v check_7fd2a85a6232_9.subject = .yes) ∧
    review check_7fd2a85a6232_9 {e with outcome := f} = ((review check_7fd2a85a6232_9 e).1, f check_7fd2a85a6232_9.subject) :=
  ⟨recorded_iff check_7fd2a85a6232_9 e, outcome_independent check_7fd2a85a6232_9 e f⟩
example : tests check_7fd2a85a6232_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
