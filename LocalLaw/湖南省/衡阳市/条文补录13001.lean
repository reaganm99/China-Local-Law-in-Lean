import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第十八条（节选）　查处部门、乡（镇）人民政府对违法建设防控与查处中的专门性问题难以认定的，可以书面征询相关单位的意见，相关单位应当及时出具意见并附依据。
同句分段核对可选行为与义务
-/
def check_bb257f50462f_18 : Rule :=
  ⟨⟨"查处部门、乡（镇）人民政府对违法建设防控与查处中的专门性问题难以认定的，", .option, "书面征询相关单位的意见"⟩, ⟨"相关单位", .duty, "及时出具意见并附依据"⟩⟩
theorem rule_bb257f50462f_18 (a b : Evidence) :
    review check_bb257f50462f_18 a b =
      (interpret check_bb257f50462f_18.first.mode .yes, interpret check_bb257f50462f_18.second.mode .yes) ↔
      (a.applies check_bb257f50462f_18.first = .yes ∧ a.occurrence check_bb257f50462f_18.first = .yes) ∧
      (b.applies check_bb257f50462f_18.second = .yes ∧ b.occurrence check_bb257f50462f_18.second = .yes) :=
  review_iff check_bb257f50462f_18 a b
example : tests check_bb257f50462f_18 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
