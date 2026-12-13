import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第二十九条（节选）　生态环境主管部门应当会同公安机关交通管理部门、交通运输主管部门建立机动车排气污染防治监督信息管理系统，生态环境、公安机关交通管理、交通运输等部门和机动车排放检验机构应当联网运行，实现信息共享。
并列分句核对义务与义务
-/
def check_68710c08cc61_29 : Rule :=
  ⟨⟨"生态环境主管部门", .duty, "会同公安机关交通管理部门、交通运输主管部门建立机动车排气污染防治监督信息管理系统"⟩, ⟨"生态环境、公安机关交通管理、交通运输等部门和机动车排放检验机构", .duty, "联网运行，实现信息共享"⟩⟩
theorem rule_68710c08cc61_29 (a b : Evidence) :
    review check_68710c08cc61_29 a b =
      (interpret check_68710c08cc61_29.first.mode .yes, interpret check_68710c08cc61_29.second.mode .yes) ↔
      (a.applies check_68710c08cc61_29.first = .yes ∧ a.occurrence check_68710c08cc61_29.first = .yes) ∧
      (b.applies check_68710c08cc61_29.second = .yes ∧ b.occurrence check_68710c08cc61_29.second = .yes) :=
  review_iff check_68710c08cc61_29 a b
example : tests check_68710c08cc61_29 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
