import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第六条（节选）　县级以上地方人民政府应当对水域、滩涂利用进行统一规划，确定可以用于发展渔业养殖的水域、滩涂。
同句分段核对义务与可选行为
-/
def check_8d566647e2ed_6 : Rule :=
  ⟨⟨"县级以上地方人民政府", .duty, "对水域、滩涂利用进行统一规划"⟩, ⟨"确定", .option, "用于发展渔业养殖的水域、滩涂"⟩⟩
theorem rule_8d566647e2ed_6 (a b : Evidence) :
    review check_8d566647e2ed_6 a b =
      (interpret check_8d566647e2ed_6.first.mode .yes, interpret check_8d566647e2ed_6.second.mode .yes) ↔
      (a.applies check_8d566647e2ed_6.first = .yes ∧ a.occurrence check_8d566647e2ed_6.first = .yes) ∧
      (b.applies check_8d566647e2ed_6.second = .yes ∧ b.occurrence check_8d566647e2ed_6.second = .yes) :=
  review_iff check_8d566647e2ed_6 a b
example : tests check_8d566647e2ed_6 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
