import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第三十九条（节选）　县级以上人民代表大会及其常务委员会应当加强生态文明建设的法律监督和工作监督，定期听取审议同级人民政府有关生态文明建设的报告，检查督促生态文明建设实施情况，可以作出相应的决议或者决定。
相邻行为分别核对义务与可选行为
-/
def check_870b444ca203_39 : Rule :=
  ⟨⟨"县级以上人民代表大会及其常务委员会", .duty, "加强生态文明建设的法律监督和工作监督，定期听取审议同级人民政府有关生态文明建设的报告，检查督促生态文明建设实施情况"⟩, ⟨"", .option, "作出相应的决议或者决定"⟩⟩
theorem rule_870b444ca203_39 (a b : Evidence) :
    review check_870b444ca203_39 a b =
      (interpret check_870b444ca203_39.first.mode .yes, interpret check_870b444ca203_39.second.mode .yes) ↔
      (a.applies check_870b444ca203_39.first = .yes ∧ a.occurrence check_870b444ca203_39.first = .yes) ∧
      (b.applies check_870b444ca203_39.second = .yes ∧ b.occurrence check_870b444ca203_39.second = .yes) :=
  review_iff check_870b444ca203_39 a b
example : tests check_870b444ca203_39 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
