import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第二十条（节选）　游憩展示区可以开展与国家公园保护目标相协调的游憩活动；传统利用区可以开展游憩服务和传统生产经营活动。
同句分段核对可选行为与可选行为
-/
def check_2a1f5f75a109_20 : Rule :=
  ⟨⟨"游憩展示区", .option, "开展与国家公园保护目标相协调的游憩活动"⟩, ⟨"传统利用区", .option, "开展游憩服务和传统生产经营活动"⟩⟩
theorem rule_2a1f5f75a109_20 (a b : Evidence) :
    review check_2a1f5f75a109_20 a b =
      (interpret check_2a1f5f75a109_20.first.mode .yes, interpret check_2a1f5f75a109_20.second.mode .yes) ↔
      (a.applies check_2a1f5f75a109_20.first = .yes ∧ a.occurrence check_2a1f5f75a109_20.first = .yes) ∧
      (b.applies check_2a1f5f75a109_20.second = .yes ∧ b.occurrence check_2a1f5f75a109_20.second = .yes) :=
  review_iff check_2a1f5f75a109_20 a b
example : tests check_2a1f5f75a109_20 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
