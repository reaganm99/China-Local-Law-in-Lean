import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第四十九条（节选）　违法行为未经处理完毕，有关部门不得作出准予建筑工程施工许可、商品房预售许可的决定，不得进行规划核实及竣工验收。
同句分段核对禁止与禁止
-/
def check_afed4ad3c930_49 : Rule :=
  ⟨⟨"违法行为未经处理完毕，有关部门", .ban, "作出准予建筑工程施工许可、商品房预售许可的决定"⟩, ⟨"", .ban, "进行规划核实及竣工验收"⟩⟩
theorem rule_afed4ad3c930_49 (a b : Evidence) :
    review check_afed4ad3c930_49 a b =
      (interpret check_afed4ad3c930_49.first.mode .yes, interpret check_afed4ad3c930_49.second.mode .yes) ↔
      (a.applies check_afed4ad3c930_49.first = .yes ∧ a.occurrence check_afed4ad3c930_49.first = .yes) ∧
      (b.applies check_afed4ad3c930_49.second = .yes ∧ b.occurrence check_afed4ad3c930_49.second = .yes) :=
  review_iff check_afed4ad3c930_49 a b
example : tests check_afed4ad3c930_49 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
