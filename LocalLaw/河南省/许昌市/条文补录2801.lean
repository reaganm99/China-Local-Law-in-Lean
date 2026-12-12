import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第十八条（节选）　新设、改设、扩大可能影响防洪、供水、堤防安全、河势稳定的入河排污口的，审批时应当征求市水行政主管部门的意见。
征求职责核对
-/
def check_27ec65d568d8_18 : Rule := ⟨"新设、改设、扩大可能影响防洪、供水、堤防安全、河势稳定的入河排污口的，审批时", .procedure, "征求", "市水行政主管部门的意见"⟩
theorem rule_27ec65d568d8_18 (e : Evidence) :
    review check_27ec65d568d8_18 e = .met ↔ fulfilled check_27ec65d568d8_18 e :=
  met_iff check_27ec65d568d8_18 e
example : tests check_27ec65d568d8_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第八条（节选）　市、县（市）、区市容环境卫生行政主管部门和教育、水利、文化广电和旅游等有关部门，以及车站、公园、商场、旅游景点等公共场所的经营和管理单位，应当加强对市容和环境卫生科学知识的宣传教育，
加强工作力度核对
-/
def check_9835f3a0e0aa_8 : Rule := ⟨"市、县（市）、区市容环境卫生行政主管部门和教育、水利、文化广电和旅游等有关部门，以及车站、公园、商场、旅游景点等公共场所的经营和管理单位，", .strengthen, "加强", "对市容和环境卫生科学知识的宣传教育"⟩
theorem rule_9835f3a0e0aa_8 (e : Evidence) :
    review check_9835f3a0e0aa_8 e = .met ↔ fulfilled check_9835f3a0e0aa_8 e :=
  met_iff check_9835f3a0e0aa_8 e
example : tests check_9835f3a0e0aa_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第二十一条（节选）　有关单位和个人应当支持配合监督检查。
支持职责核对
-/
def check_00fb21695229_21 : Rule := ⟨"有关单位和个人", .assistance, "支持", "配合监督检查"⟩
theorem rule_00fb21695229_21 (e : Evidence) :
    review check_00fb21695229_21 e = .met ↔ fulfilled check_00fb21695229_21 e :=
  met_iff check_00fb21695229_21 e
example : tests check_00fb21695229_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
