import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第十九条（节选）　托修方有权自行选择维修厂点，任何单位和个人不得强制或者变相强制指定维修厂点。
同句分段核对权利与禁止
-/
def check_cb80a7714523_19 : Rule :=
  ⟨⟨"托修方", .right, "自行选择维修厂点"⟩, ⟨"任何单位和个人", .ban, "强制或者变相强制指定维修厂点"⟩⟩
theorem rule_cb80a7714523_19 (a b : Evidence) :
    review check_cb80a7714523_19 a b =
      (interpret check_cb80a7714523_19.first.mode .yes, interpret check_cb80a7714523_19.second.mode .yes) ↔
      (a.applies check_cb80a7714523_19.first = .yes ∧ a.occurrence check_cb80a7714523_19.first = .yes) ∧
      (b.applies check_cb80a7714523_19.second = .yes ∧ b.occurrence check_cb80a7714523_19.second = .yes) :=
  review_iff check_cb80a7714523_19 a b
example : tests check_cb80a7714523_19 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

end LocalLaw.Supplement
