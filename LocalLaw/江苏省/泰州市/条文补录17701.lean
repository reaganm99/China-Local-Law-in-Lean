import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第四十六条（节选）　专门委员会、常务委员会工作机构审议或者审查地方性法规案时，应当召开全体会议进行审议或者审查，根据需要，可以要求有关机关、组织派有关负责人说明情况。
相邻行为分别核对义务与可选行为
-/
def check_d069e9d7b926_46 : Rule :=
  ⟨⟨"专门委员会、常务委员会工作机构审议或者审查地方性法规案时，", .duty, "召开全体会议进行审议或者审查，根据需要"⟩, ⟨"", .option, "要求有关机关、组织派有关负责人说明情况"⟩⟩
theorem rule_d069e9d7b926_46 (a b : Evidence) :
    review check_d069e9d7b926_46 a b =
      (interpret check_d069e9d7b926_46.first.mode .yes, interpret check_d069e9d7b926_46.second.mode .yes) ↔
      (a.applies check_d069e9d7b926_46.first = .yes ∧ a.occurrence check_d069e9d7b926_46.first = .yes) ∧
      (b.applies check_d069e9d7b926_46.second = .yes ∧ b.occurrence check_d069e9d7b926_46.second = .yes) :=
  review_iff check_d069e9d7b926_46 a b
example : tests check_d069e9d7b926_46 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
