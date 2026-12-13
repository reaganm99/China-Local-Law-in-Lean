import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第四十一条（节选）　燃气用户整改后，燃气经营者应当在48小时内对整改情况进行核查，达到整改要求的应当在24小时内恢复供气。
同句分段核对义务与义务
-/
def check_8474f0cee302_41 : Rule :=
  ⟨⟨"燃气用户整改后，燃气经营者", .duty, "在48小时内对整改情况进行核查"⟩, ⟨"达到整改要求的", .duty, "在24小时内恢复供气"⟩⟩
theorem rule_8474f0cee302_41 (a b : Evidence) :
    review check_8474f0cee302_41 a b =
      (interpret check_8474f0cee302_41.first.mode .yes, interpret check_8474f0cee302_41.second.mode .yes) ↔
      (a.applies check_8474f0cee302_41.first = .yes ∧ a.occurrence check_8474f0cee302_41.first = .yes) ∧
      (b.applies check_8474f0cee302_41.second = .yes ∧ b.occurrence check_8474f0cee302_41.second = .yes) :=
  review_iff check_8474f0cee302_41 a b
example : tests check_8474f0cee302_41 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第八条（节选）　风景区内不得建设与风景名胜资源保护无关的其他建（构）筑物，已经建设的应当逐步迁出。
同句分段核对禁止与义务
-/
def check_f9b6e26766b2_8 : Rule :=
  ⟨⟨"风景区内", .ban, "建设与风景名胜资源保护无关的其他建（构）筑物"⟩, ⟨"已经建设的", .duty, "逐步迁出"⟩⟩
theorem rule_f9b6e26766b2_8 (a b : Evidence) :
    review check_f9b6e26766b2_8 a b =
      (interpret check_f9b6e26766b2_8.first.mode .yes, interpret check_f9b6e26766b2_8.second.mode .yes) ↔
      (a.applies check_f9b6e26766b2_8.first = .yes ∧ a.occurrence check_f9b6e26766b2_8.first = .yes) ∧
      (b.applies check_f9b6e26766b2_8.second = .yes ∧ b.occurrence check_f9b6e26766b2_8.second = .yes) :=
  review_iff check_f9b6e26766b2_8 a b
example : tests check_f9b6e26766b2_8 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

end LocalLaw.Supplement
