import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第五条（节选）　发展改革、科技、工业和信息化、公安、财政、民政、自然资源、住房城乡建设、商务、国有资产监督管理、政务和数据、地方金融管理、税务等有关部门和人民银行分支机构等有关单位按照各自职责，做好促进港澳青年就业创业的相关工作。
按分工核对各方职责与具体任务
-/
def check_7f7d8a5744a6_5 : Rule :=
  ⟨"发展改革、科技、工业和信息化、公安、财政、民政、自然资源、住房城乡建设、商务、国有资产监督管理、政务和数据、地方金融管理、税务等有关部门和人民银行分支机构等有关单位", "按照各自职责，", "做好促进港澳青年就业创业的相关工作", .separate⟩
theorem rule_7f7d8a5744a6_5 (e : Record) :
    confirmed check_7f7d8a5744a6_5 e = true ↔ e.sameCase = true ∧
      e.scope check_7f7d8a5744a6_5.bodies check_7f7d8a5744a6_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_7f7d8a5744a6_5 e a = true :=
  confirmed_iff check_7f7d8a5744a6_5 e
example : tests check_7f7d8a5744a6_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
