import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第三十四条（节选）　机关、团体、企业事业单位、个体工商户等应当做好市容环卫责任区内停车秩序的维护工作，有权对违法停车行为予以劝阻、制止。
同句分段核对义务与权利
-/
def check_03b784ddc9c4_34 : Rule :=
  ⟨⟨"机关、团体、企业事业单位、个体工商户等", .duty, "做好市容环卫责任区内停车秩序的维护工作"⟩, ⟨"", .right, "对违法停车行为予以劝阻、制止"⟩⟩
theorem rule_03b784ddc9c4_34 (a b : Evidence) :
    review check_03b784ddc9c4_34 a b =
      (interpret check_03b784ddc9c4_34.first.mode .yes, interpret check_03b784ddc9c4_34.second.mode .yes) ↔
      (a.applies check_03b784ddc9c4_34.first = .yes ∧ a.occurrence check_03b784ddc9c4_34.first = .yes) ∧
      (b.applies check_03b784ddc9c4_34.second = .yes ∧ b.occurrence check_03b784ddc9c4_34.second = .yes) :=
  review_iff check_03b784ddc9c4_34 a b
example : tests check_03b784ddc9c4_34 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

end LocalLaw.Supplement
