import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文节选
第二十一条（节选）　县级以上人民政府住房城乡建设主管部门、农业农村主管部门和开发区管理委员会应当按照各自职责，结合农村生活垃圾管理责任目标和任务要求，对本行政区域内农村生活垃圾源头减量、清扫、投放、收集、运输、处置单位进行监督检查，可以定期委托第三方机构对相关服务单位进行评估。
相邻行为分别核对义务与可选行为
-/
def check_aa080c3b1eb4_21 : Rule :=
  ⟨⟨"县级以上人民政府住房城乡建设主管部门、农业农村主管部门和开发区管理委员会", .duty, "按照各自职责，结合农村生活垃圾管理责任目标和任务要求，对本行政区域内农村生活垃圾源头减量、清扫、投放、收集、运输、处置单位进行监督检查"⟩, ⟨"", .option, "定期委托第三方机构对相关服务单位进行评估"⟩⟩
theorem rule_aa080c3b1eb4_21 (a b : Evidence) :
    review check_aa080c3b1eb4_21 a b =
      (interpret check_aa080c3b1eb4_21.first.mode .yes, interpret check_aa080c3b1eb4_21.second.mode .yes) ↔
      (a.applies check_aa080c3b1eb4_21.first = .yes ∧ a.occurrence check_aa080c3b1eb4_21.first = .yes) ∧
      (b.applies check_aa080c3b1eb4_21.second = .yes ∧ b.occurrence check_aa080c3b1eb4_21.second = .yes) :=
  review_iff check_aa080c3b1eb4_21 a b
example : tests check_aa080c3b1eb4_21 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
