import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第十三条（节选）　业主可以依法联名向乡镇人民政府、街道办事处提出成立业主大会的书面要求，村（居）民委员会也可以指导、协助符合条件的物业管理区域的业主依法提出成立业主大会的书面要求。
同句分段核对可选行为与可选行为
-/
def check_fe565ba2ea69_13 : Rule :=
  ⟨⟨"业主", .option, "依法联名向乡镇人民政府、街道办事处提出成立业主大会的书面要求"⟩, ⟨"村（居）民委员会也", .option, "指导、协助符合条件的物业管理区域的业主依法提出成立业主大会的书面要求"⟩⟩
theorem rule_fe565ba2ea69_13 (a b : Evidence) :
    review check_fe565ba2ea69_13 a b =
      (interpret check_fe565ba2ea69_13.first.mode .yes, interpret check_fe565ba2ea69_13.second.mode .yes) ↔
      (a.applies check_fe565ba2ea69_13.first = .yes ∧ a.occurrence check_fe565ba2ea69_13.first = .yes) ∧
      (b.applies check_fe565ba2ea69_13.second = .yes ∧ b.occurrence check_fe565ba2ea69_13.second = .yes) :=
  review_iff check_fe565ba2ea69_13 a b
example : tests check_fe565ba2ea69_13 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
