import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第二十条（节选）　南岳区人民政府可以根据风景名胜区景观单元保护等级合理设置吸烟处，吸烟应当在指定的地点进行。
相邻行为分别核对可选行为与义务
-/
def check_9713ae27cae4_20 : Rule :=
  ⟨⟨"南岳区人民政府", .option, "根据风景名胜区景观单元保护等级合理设置吸烟处"⟩, ⟨"吸烟", .duty, "在指定的地点进行"⟩⟩
theorem rule_9713ae27cae4_20 (a b : Evidence) :
    review check_9713ae27cae4_20 a b =
      (interpret check_9713ae27cae4_20.first.mode .yes, interpret check_9713ae27cae4_20.second.mode .yes) ↔
      (a.applies check_9713ae27cae4_20.first = .yes ∧ a.occurrence check_9713ae27cae4_20.first = .yes) ∧
      (b.applies check_9713ae27cae4_20.second = .yes ∧ b.occurrence check_9713ae27cae4_20.second = .yes) :=
  review_iff check_9713ae27cae4_20 a b
example : tests check_9713ae27cae4_20 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
