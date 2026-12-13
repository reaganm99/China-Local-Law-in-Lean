import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第三条（节选）　坚持党管人才原则，完善政府宏观管理、市场有效配置、单位自主用人、人才自主择业的人才管理体制，发挥用人单位在人才培养、吸引和使用中的主体作用，促进人才规模、质量和结构与本市经济社会可持续发展相适应。
制度和政策行动的记录与成效分核
-/
def check_cb17a89e187d_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "党管人才原则，完善政府宏观管理、市场有效配置、单位自主用人、人才自主择业的人才管理体制，发挥用人单位在人才培养、吸引和使用中的主体作用，促进人才规模、质量和结构与本市经济社会可持续发展相适应"⟩
theorem rule_cb17a89e187d_3 (e : Evidence) (f : String → Fact) :
    ((review check_cb17a89e187d_3 e).1 = .recorded ↔
      check_cb17a89e187d_3.verbs ≠ [] ∧ e.scope check_cb17a89e187d_3.context = .yes ∧
      e.sameSubject check_cb17a89e187d_3.subject = .yes ∧
      ∀ v ∈ check_cb17a89e187d_3.verbs, e.measure v check_cb17a89e187d_3.subject = .yes) ∧
    review check_cb17a89e187d_3 {e with outcome := f} = ((review check_cb17a89e187d_3 e).1, f check_cb17a89e187d_3.subject) :=
  ⟨recorded_iff check_cb17a89e187d_3 e, outcome_independent check_cb17a89e187d_3 e f⟩
example : tests check_cb17a89e187d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第三条（节选）　养老服务坚持以人民为中心，遵循党委领导、政府主导、家庭尽责、社会参与、市场运作、保障基本、普惠多样的原则，优化居家为基础、社区为依托、机构为专业支撑、医养相结合的养老服务供给格局，进一步激发养老事业和养老产业发展活力，更好满足老年人多层次多样化养老服务需求。
制度和政策行动的记录与成效分核
-/
def check_55da72512b7b_3 : Rule :=
  ⟨"养老服务", ["坚持"], "以人民为中心，遵循党委领导、政府主导、家庭尽责、社会参与、市场运作、保障基本、普惠多样的原则，优化居家为基础、社区为依托、机构为专业支撑、医养相结合的养老服务供给格局，进一步激发养老事业和养老产业发展活力，更好满足老年人多层次多样化养老服务需求"⟩
theorem rule_55da72512b7b_3 (e : Evidence) (f : String → Fact) :
    ((review check_55da72512b7b_3 e).1 = .recorded ↔
      check_55da72512b7b_3.verbs ≠ [] ∧ e.scope check_55da72512b7b_3.context = .yes ∧
      e.sameSubject check_55da72512b7b_3.subject = .yes ∧
      ∀ v ∈ check_55da72512b7b_3.verbs, e.measure v check_55da72512b7b_3.subject = .yes) ∧
    review check_55da72512b7b_3 {e with outcome := f} = ((review check_55da72512b7b_3 e).1, f check_55da72512b7b_3.subject) :=
  ⟨recorded_iff check_55da72512b7b_3 e, outcome_independent check_55da72512b7b_3 e f⟩
example : tests check_55da72512b7b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第五十一条（节选）　城市生活、生产和其他活动用水实行计划用水和节约用水。
制度和政策行动的记录与成效分核
-/
def check_32a51c9df1f8_51 : Rule :=
  ⟨"城市生活、生产和其他活动用水", ["实行"], "计划用水和节约用水"⟩
theorem rule_32a51c9df1f8_51 (e : Evidence) (f : String → Fact) :
    ((review check_32a51c9df1f8_51 e).1 = .recorded ↔
      check_32a51c9df1f8_51.verbs ≠ [] ∧ e.scope check_32a51c9df1f8_51.context = .yes ∧
      e.sameSubject check_32a51c9df1f8_51.subject = .yes ∧
      ∀ v ∈ check_32a51c9df1f8_51.verbs, e.measure v check_32a51c9df1f8_51.subject = .yes) ∧
    review check_32a51c9df1f8_51 {e with outcome := f} = ((review check_32a51c9df1f8_51 e).1, f check_32a51c9df1f8_51.subject) :=
  ⟨recorded_iff check_32a51c9df1f8_51 e, outcome_independent check_32a51c9df1f8_51 e f⟩
example : tests check_32a51c9df1f8_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
