import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第三十八条（节选）　车辆应当规范装载，装载物不得触地拖行。
同句分段核对义务与禁止
-/
def check_d41770e9370c_38 : Rule :=
  ⟨⟨"车辆", .duty, "规范装载"⟩, ⟨"装载物", .ban, "触地拖行"⟩⟩
theorem rule_d41770e9370c_38 (a b : Evidence) :
    review check_d41770e9370c_38 a b =
      (interpret check_d41770e9370c_38.first.mode .yes, interpret check_d41770e9370c_38.second.mode .yes) ↔
      (a.applies check_d41770e9370c_38.first = .yes ∧ a.occurrence check_d41770e9370c_38.first = .yes) ∧
      (b.applies check_d41770e9370c_38.second = .yes ∧ b.occurrence check_d41770e9370c_38.second = .yes) :=
  review_iff check_d41770e9370c_38 a b
example : tests check_d41770e9370c_38 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第三十七条（节选）　客运车辆应当在客运站场统一发班，不得在站场外上下客。
同句分段核对义务与禁止
-/
def check_e83476478a4d_37 : Rule :=
  ⟨⟨"客运车辆", .duty, "在客运站场统一发班"⟩, ⟨"", .ban, "在站场外上下客"⟩⟩
theorem rule_e83476478a4d_37 (a b : Evidence) :
    review check_e83476478a4d_37 a b =
      (interpret check_e83476478a4d_37.first.mode .yes, interpret check_e83476478a4d_37.second.mode .yes) ↔
      (a.applies check_e83476478a4d_37.first = .yes ∧ a.occurrence check_e83476478a4d_37.first = .yes) ∧
      (b.applies check_e83476478a4d_37.second = .yes ∧ b.occurrence check_e83476478a4d_37.second = .yes) :=
  review_iff check_e83476478a4d_37 a b
example : tests check_e83476478a4d_37 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
