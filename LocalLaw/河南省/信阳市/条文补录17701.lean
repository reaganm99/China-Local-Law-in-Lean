import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第十六条（节选）　因施工或者其他活动可能影响城市道路交通安全设施使用的，应当事先告知公安机关交通管理部门并采取临时性保障交通安全的措施，事后应当立即恢复交通安全设施原状。
相邻行为分别核对义务与义务
-/
def check_946462194ae8_16 : Rule :=
  ⟨⟨"因施工或者其他活动可能影响城市道路交通安全设施使用的，", .duty, "事先告知公安机关交通管理部门并采取临时性保障交通安全的措施"⟩, ⟨"事后", .duty, "立即恢复交通安全设施原状"⟩⟩
theorem rule_946462194ae8_16 (a b : Evidence) :
    review check_946462194ae8_16 a b =
      (interpret check_946462194ae8_16.first.mode .yes, interpret check_946462194ae8_16.second.mode .yes) ↔
      (a.applies check_946462194ae8_16.first = .yes ∧ a.occurrence check_946462194ae8_16.first = .yes) ∧
      (b.applies check_946462194ae8_16.second = .yes ∧ b.occurrence check_946462194ae8_16.second = .yes) :=
  review_iff check_946462194ae8_16 a b
example : tests check_946462194ae8_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
