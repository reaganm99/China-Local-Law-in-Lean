import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第七条（节选）　每年国际儿童节所在周为本市儿童周，倡导全社会在儿童周期间开展儿童友好文化活动、亲子运动会、校园开放日等有利于儿童身心健康和发展的活动。
制度和政策行动的记录与成效分核
-/
def check_f52c6c48e12c_7 : Rule :=
  ⟨"每年国际儿童节所在周为本市儿童周，", ["倡导"], "全社会在儿童周期间开展儿童友好文化活动、亲子运动会、校园开放日等有利于儿童身心健康和发展的活动"⟩
theorem rule_f52c6c48e12c_7 (e : Evidence) (f : String → Fact) :
    ((review check_f52c6c48e12c_7 e).1 = .recorded ↔
      check_f52c6c48e12c_7.verbs ≠ [] ∧ e.scope check_f52c6c48e12c_7.context = .yes ∧
      e.sameSubject check_f52c6c48e12c_7.subject = .yes ∧
      ∀ v ∈ check_f52c6c48e12c_7.verbs, e.measure v check_f52c6c48e12c_7.subject = .yes) ∧
    review check_f52c6c48e12c_7 {e with outcome := f} = ((review check_f52c6c48e12c_7 e).1, f check_f52c6c48e12c_7.subject) :=
  ⟨recorded_iff check_f52c6c48e12c_7 e, outcome_independent check_f52c6c48e12c_7 e f⟩
example : tests check_f52c6c48e12c_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第四条（节选）　公园事业发展坚持政府主导、社会参与、统一规划、规范建设、科学管理、充分利用的原则。
制度和政策行动的记录与成效分核
-/
def check_8f2a63b7cb35_4 : Rule :=
  ⟨"公园事业发展", ["坚持"], "政府主导、社会参与、统一规划、规范建设、科学管理、充分利用的原则"⟩
theorem rule_8f2a63b7cb35_4 (e : Evidence) (f : String → Fact) :
    ((review check_8f2a63b7cb35_4 e).1 = .recorded ↔
      check_8f2a63b7cb35_4.verbs ≠ [] ∧ e.scope check_8f2a63b7cb35_4.context = .yes ∧
      e.sameSubject check_8f2a63b7cb35_4.subject = .yes ∧
      ∀ v ∈ check_8f2a63b7cb35_4.verbs, e.measure v check_8f2a63b7cb35_4.subject = .yes) ∧
    review check_8f2a63b7cb35_4 {e with outcome := f} = ((review check_8f2a63b7cb35_4 e).1, f check_8f2a63b7cb35_4.subject) :=
  ⟨recorded_iff check_8f2a63b7cb35_4 e, outcome_independent check_8f2a63b7cb35_4 e f⟩
example : tests check_8f2a63b7cb35_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第四条（节选）　生活垃圾分类管理以减量化、资源化、无害化为目标，遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则。
制度和政策行动的记录与成效分核
-/
def check_de53272b50a8_4 : Rule :=
  ⟨"生活垃圾分类管理以减量化、资源化、无害化为目标，", ["遵循"], "政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则"⟩
theorem rule_de53272b50a8_4 (e : Evidence) (f : String → Fact) :
    ((review check_de53272b50a8_4 e).1 = .recorded ↔
      check_de53272b50a8_4.verbs ≠ [] ∧ e.scope check_de53272b50a8_4.context = .yes ∧
      e.sameSubject check_de53272b50a8_4.subject = .yes ∧
      ∀ v ∈ check_de53272b50a8_4.verbs, e.measure v check_de53272b50a8_4.subject = .yes) ∧
    review check_de53272b50a8_4 {e with outcome := f} = ((review check_de53272b50a8_4 e).1, f check_de53272b50a8_4.subject) :=
  ⟨recorded_iff check_de53272b50a8_4 e, outcome_independent check_de53272b50a8_4 e f⟩
example : tests check_de53272b50a8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
原文节选
第十九条（节选）　举办文艺表演、节日庆典、体育比赛等大型社会文体活动时，鼓励主办单位开展非物质文化遗产代表性项目的宣传、展示、传播活动。
制度和政策行动的记录与成效分核
-/
def check_c75f1b44cabf_19 : Rule :=
  ⟨"举办文艺表演、节日庆典、体育比赛等大型社会文体活动时，", ["鼓励"], "主办单位开展非物质文化遗产代表性项目的宣传、展示、传播活动"⟩
theorem rule_c75f1b44cabf_19 (e : Evidence) (f : String → Fact) :
    ((review check_c75f1b44cabf_19 e).1 = .recorded ↔
      check_c75f1b44cabf_19.verbs ≠ [] ∧ e.scope check_c75f1b44cabf_19.context = .yes ∧
      e.sameSubject check_c75f1b44cabf_19.subject = .yes ∧
      ∀ v ∈ check_c75f1b44cabf_19.verbs, e.measure v check_c75f1b44cabf_19.subject = .yes) ∧
    review check_c75f1b44cabf_19 {e with outcome := f} = ((review check_c75f1b44cabf_19 e).1, f check_c75f1b44cabf_19.subject) :=
  ⟨recorded_iff check_c75f1b44cabf_19 e, outcome_independent check_c75f1b44cabf_19 e f⟩
example : tests check_c75f1b44cabf_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第三条（节选）　坚持党管人才、服务发展、改革创新、需求导向原则，建设一支数量充裕、结构合理、技能精湛、素质优良、充满活力的高技能人才队伍。
制度和政策行动的记录与成效分核
-/
def check_e68fea1272ce_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "党管人才、服务发展、改革创新、需求导向原则，建设一支数量充裕、结构合理、技能精湛、素质优良、充满活力的高技能人才队伍"⟩
theorem rule_e68fea1272ce_3 (e : Evidence) (f : String → Fact) :
    ((review check_e68fea1272ce_3 e).1 = .recorded ↔
      check_e68fea1272ce_3.verbs ≠ [] ∧ e.scope check_e68fea1272ce_3.context = .yes ∧
      e.sameSubject check_e68fea1272ce_3.subject = .yes ∧
      ∀ v ∈ check_e68fea1272ce_3.verbs, e.measure v check_e68fea1272ce_3.subject = .yes) ∧
    review check_e68fea1272ce_3 {e with outcome := f} = ((review check_e68fea1272ce_3 e).1, f check_e68fea1272ce_3.subject) :=
  ⟨recorded_iff check_e68fea1272ce_3 e, outcome_independent check_e68fea1272ce_3 e f⟩
example : tests check_e68fea1272ce_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
