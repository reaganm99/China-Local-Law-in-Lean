import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第三十二条（节选）　有关个人和单位应当支持、配合依法进行的监督检查，不得拒绝或者阻碍。
同句分段核对义务与禁止
-/
def check_b7005fb61a04_32 : Rule :=
  ⟨⟨"有关个人和单位", .duty, "支持、配合依法进行的监督检查"⟩, ⟨"", .ban, "拒绝或者阻碍"⟩⟩
theorem rule_b7005fb61a04_32 (a b : Evidence) :
    review check_b7005fb61a04_32 a b =
      (interpret check_b7005fb61a04_32.first.mode .yes, interpret check_b7005fb61a04_32.second.mode .yes) ↔
      (a.applies check_b7005fb61a04_32.first = .yes ∧ a.occurrence check_b7005fb61a04_32.first = .yes) ∧
      (b.applies check_b7005fb61a04_32.second = .yes ∧ b.occurrence check_b7005fb61a04_32.second = .yes) :=
  review_iff check_b7005fb61a04_32 a b
example : tests check_b7005fb61a04_32 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
