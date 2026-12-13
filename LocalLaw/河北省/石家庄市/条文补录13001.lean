import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第十二条（节选）　实行排污许可管理的排污单位，应当依法取得排污许可证，未取得排污许可证的不得排放大气污染物。
同句分段核对义务与禁止
-/
def check_685506ab50f3_12 : Rule :=
  ⟨⟨"实行排污许可管理的排污单位，", .duty, "依法取得排污许可证"⟩, ⟨"未取得排污许可证的", .ban, "排放大气污染物"⟩⟩
theorem rule_685506ab50f3_12 (a b : Evidence) :
    review check_685506ab50f3_12 a b =
      (interpret check_685506ab50f3_12.first.mode .yes, interpret check_685506ab50f3_12.second.mode .yes) ↔
      (a.applies check_685506ab50f3_12.first = .yes ∧ a.occurrence check_685506ab50f3_12.first = .yes) ∧
      (b.applies check_685506ab50f3_12.second = .yes ∧ b.occurrence check_685506ab50f3_12.second = .yes) :=
  review_iff check_685506ab50f3_12 a b
example : tests check_685506ab50f3_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
