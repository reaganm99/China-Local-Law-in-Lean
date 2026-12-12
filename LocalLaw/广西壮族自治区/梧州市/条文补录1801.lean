import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第十六条（节选）　从事宝石加工的单位和个人应当根据污染防治需要，建设相应污水处理池和应急储存池，
根据实际情况办理
-/
def check_eced47e0f1b6_16 : Rule := ⟨"从事宝石加工的单位和个人", .circumstance, "根据污染防治需要", "建设相应污水处理池和应急储存池"⟩
theorem rule_eced47e0f1b6_16 (e : Evidence) :
    review check_eced47e0f1b6_16 e = .missing ↔ gap check_eced47e0f1b6_16 e :=
  gap_iff check_eced47e0f1b6_16 e
example : tests check_eced47e0f1b6_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第七条（节选）　新闻媒体应当根据文明城市建设工作需要，制定宣传工作计划，
根据实际情况办理
-/
def check_1e87e22ea954_7 : Rule := ⟨"新闻媒体", .circumstance, "根据文明城市建设工作需要", "制定宣传工作计划"⟩
theorem rule_1e87e22ea954_7 (e : Evidence) :
    review check_1e87e22ea954_7 e = .missing ↔ gap check_1e87e22ea954_7 e :=
  gap_iff check_1e87e22ea954_7 e
example : tests check_1e87e22ea954_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《梧州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2bd9a874f7a
原文节选
第五条（节选）　发展和改革、教育、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、商务、文化和旅游、卫生健康、市场监督管理、行政审批等部门应当按照各自职责，做好餐厨垃圾的监督管理工作。
依明示要求办理
-/
def check_5656dd855527_5 : Rule := ⟨"发展和改革、教育、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、商务、文化和旅游、卫生健康、市场监督管理、行政审批等部门", .instruction, "按照各自职责", "做好餐厨垃圾的监督管理工作"⟩
theorem rule_5656dd855527_5 (e : Evidence) :
    review check_5656dd855527_5 e = .missing ↔ gap check_5656dd855527_5 e :=
  gap_iff check_5656dd855527_5 e
example : tests check_5656dd855527_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
