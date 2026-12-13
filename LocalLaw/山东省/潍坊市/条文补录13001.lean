import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第十九条（节选）　对电梯轿厢进行装修时，应当采用不影响电梯安全运行的材料和工艺，电梯轿厢重量的变动应当符合电梯安全技术规范和标准。
同句分段核对义务与义务
-/
def check_fc4a37c559f5_19 : Rule :=
  ⟨⟨"对电梯轿厢进行装修时，", .duty, "采用不影响电梯安全运行的材料和工艺"⟩, ⟨"电梯轿厢重量的变动", .duty, "符合电梯安全技术规范和标准"⟩⟩
theorem rule_fc4a37c559f5_19 (a b : Evidence) :
    review check_fc4a37c559f5_19 a b =
      (interpret check_fc4a37c559f5_19.first.mode .yes, interpret check_fc4a37c559f5_19.second.mode .yes) ↔
      (a.applies check_fc4a37c559f5_19.first = .yes ∧ a.occurrence check_fc4a37c559f5_19.first = .yes) ∧
      (b.applies check_fc4a37c559f5_19.second = .yes ∧ b.occurrence check_fc4a37c559f5_19.second = .yes) :=
  review_iff check_fc4a37c559f5_19 a b
example : tests check_fc4a37c559f5_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
