import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第十四条（节选）　停车场的出入口和道闸应当符合相关标准、规范，不得影响道路交通秩序和车辆通行安全。
同句分段核对义务与禁止
-/
def check_613df14624c2_14 : Rule :=
  ⟨⟨"停车场的出入口和道闸", .duty, "符合相关标准、规范"⟩, ⟨"", .ban, "影响道路交通秩序和车辆通行安全"⟩⟩
theorem rule_613df14624c2_14 (a b : Evidence) :
    review check_613df14624c2_14 a b =
      (interpret check_613df14624c2_14.first.mode .yes, interpret check_613df14624c2_14.second.mode .yes) ↔
      (a.applies check_613df14624c2_14.first = .yes ∧ a.occurrence check_613df14624c2_14.first = .yes) ∧
      (b.applies check_613df14624c2_14.second = .yes ∧ b.occurrence check_613df14624c2_14.second = .yes) :=
  review_iff check_613df14624c2_14 a b
example : tests check_613df14624c2_14 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
