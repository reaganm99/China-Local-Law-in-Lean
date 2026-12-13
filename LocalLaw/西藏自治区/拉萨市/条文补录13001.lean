import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第四十七条（节选）　建设工程竣工验收后六个月内，建设单位应当依法向城市建设档案馆移交完整准确的建设工程竣工档案，竣工档案中应当附有测绘单位的测量报告。
同句分段核对义务与义务
-/
def check_e7117aa80d4e_47 : Rule :=
  ⟨⟨"建设工程竣工验收后六个月内，建设单位", .duty, "依法向城市建设档案馆移交完整准确的建设工程竣工档案"⟩, ⟨"竣工档案中", .duty, "附有测绘单位的测量报告"⟩⟩
theorem rule_e7117aa80d4e_47 (a b : Evidence) :
    review check_e7117aa80d4e_47 a b =
      (interpret check_e7117aa80d4e_47.first.mode .yes, interpret check_e7117aa80d4e_47.second.mode .yes) ↔
      (a.applies check_e7117aa80d4e_47.first = .yes ∧ a.occurrence check_e7117aa80d4e_47.first = .yes) ∧
      (b.applies check_e7117aa80d4e_47.second = .yes ∧ b.occurrence check_e7117aa80d4e_47.second = .yes) :=
  review_iff check_e7117aa80d4e_47 a b
example : tests check_e7117aa80d4e_47 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
