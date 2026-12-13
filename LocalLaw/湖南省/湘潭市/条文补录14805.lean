import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第四十一条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；综合性、全局性、基础性的重要法规草案，可以由有关的专门委员会、常务委员会工作机构组织起草。
同句分段核对义务与可选行为
-/
def check_465b776b4f52_41 : Rule :=
  ⟨⟨"有关的专门委员会、常务委员会工作机构", .duty, "提前参与有关方面的法规草案起草工作"⟩, ⟨"综合性、全局性、基础性的重要法规草案，", .option, "由有关的专门委员会、常务委员会工作机构组织起草"⟩⟩
theorem rule_465b776b4f52_41 (a b : Evidence) :
    review check_465b776b4f52_41 a b =
      (interpret check_465b776b4f52_41.first.mode .yes, interpret check_465b776b4f52_41.second.mode .yes) ↔
      (a.applies check_465b776b4f52_41.first = .yes ∧ a.occurrence check_465b776b4f52_41.first = .yes) ∧
      (b.applies check_465b776b4f52_41.second = .yes ∧ b.occurrence check_465b776b4f52_41.second = .yes) :=
  review_iff check_465b776b4f52_41 a b
example : tests check_465b776b4f52_41 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
