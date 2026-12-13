import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第八十六条（节选）　村（居）民委员会应当指导、监督业主大会和业主委员会、物业管理委员会依法履行职责，协助有关行政主管部门和街道办事处或者镇人民政府做好物业服务与管理工作，引导业主参与支持物业服务与管理，调解物业服务与管理纠纷，可以增设环境和物业管理等委员会，协调推进物业工作与社区建设。
相邻行为分别核对义务与可选行为
-/
def check_653562bb8a03_86 : Rule :=
  ⟨⟨"村（居）民委员会", .duty, "指导、监督业主大会和业主委员会、物业管理委员会依法履行职责，协助有关行政主管部门和街道办事处或者镇人民政府做好物业服务与管理工作，引导业主参与支持物业服务与管理，调解物业服务与管理纠纷"⟩, ⟨"", .option, "增设环境和物业管理等委员会，协调推进物业工作与社区建设"⟩⟩
theorem rule_653562bb8a03_86 (a b : Evidence) :
    review check_653562bb8a03_86 a b =
      (interpret check_653562bb8a03_86.first.mode .yes, interpret check_653562bb8a03_86.second.mode .yes) ↔
      (a.applies check_653562bb8a03_86.first = .yes ∧ a.occurrence check_653562bb8a03_86.first = .yes) ∧
      (b.applies check_653562bb8a03_86.second = .yes ∧ b.occurrence check_653562bb8a03_86.second = .yes) :=
  review_iff check_653562bb8a03_86 a b
example : tests check_653562bb8a03_86 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
