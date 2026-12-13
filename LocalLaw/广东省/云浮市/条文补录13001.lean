import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第三十七条（节选）　村民易地建房的，应当在申请时与农村集体经济组织或者村民委员会等签订对原有宅基地及地上建筑物的处置协议，协议应当明确村民在新住宅建成后六个月内拆除原有建筑物并依法交还原宅基地。
同句分段核对义务与义务
-/
def check_598401ebae92_37 : Rule :=
  ⟨⟨"村民易地建房的，", .duty, "在申请时与农村集体经济组织或者村民委员会等签订对原有宅基地及地上建筑物的处置协议"⟩, ⟨"协议", .duty, "明确村民在新住宅建成后六个月内拆除原有建筑物并依法交还原宅基地"⟩⟩
theorem rule_598401ebae92_37 (a b : Evidence) :
    review check_598401ebae92_37 a b =
      (interpret check_598401ebae92_37.first.mode .yes, interpret check_598401ebae92_37.second.mode .yes) ↔
      (a.applies check_598401ebae92_37.first = .yes ∧ a.occurrence check_598401ebae92_37.first = .yes) ∧
      (b.applies check_598401ebae92_37.second = .yes ∧ b.occurrence check_598401ebae92_37.second = .yes) :=
  review_iff check_598401ebae92_37 a b
example : tests check_598401ebae92_37 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
