import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第二十一条（节选）　依据本条例第二十条规定履行控制吸烟监督执法职责的部门，应当依法开展控制吸烟监督管理工作，并对违反本条例规定的行为进行调查核实，有关单位和个人应当协助配合并如实反映情况。
相邻行为分别核对义务与义务
-/
def check_5201e509f8de_21 : Rule :=
  ⟨⟨"依据本条例第二十条规定履行控制吸烟监督执法职责的部门，", .duty, "依法开展控制吸烟监督管理工作，并对违反本条例规定的行为进行调查核实"⟩, ⟨"有关单位和个人", .duty, "协助配合并如实反映情况"⟩⟩
theorem rule_5201e509f8de_21 (a b : Evidence) :
    review check_5201e509f8de_21 a b =
      (interpret check_5201e509f8de_21.first.mode .yes, interpret check_5201e509f8de_21.second.mode .yes) ↔
      (a.applies check_5201e509f8de_21.first = .yes ∧ a.occurrence check_5201e509f8de_21.first = .yes) ∧
      (b.applies check_5201e509f8de_21.second = .yes ∧ b.occurrence check_5201e509f8de_21.second = .yes) :=
  review_iff check_5201e509f8de_21 a b
example : tests check_5201e509f8de_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
