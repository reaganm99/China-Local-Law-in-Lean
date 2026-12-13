import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第三十四条（节选）　机关、团体、企业事业单位和其他组织以及个人应当加强责任区范围内的环境卫生治理，定期组织人员开展环境卫生大扫除和清理病媒生物孳生地，保持室内外环境卫生整洁，不得随意倾倒、堆放生活垃圾，并及时清除积水、废弃容器、堆积杂物等，清除鼠蝇蚊蟑等病媒生物及其孳生条件。
相邻行为分别核对义务与禁止
-/
def check_fa0e74f8f417_34 : Rule :=
  ⟨⟨"机关、团体、企业事业单位和其他组织以及个人", .duty, "加强责任区范围内的环境卫生治理，定期组织人员开展环境卫生大扫除和清理病媒生物孳生地，保持室内外环境卫生整洁"⟩, ⟨"", .ban, "随意倾倒、堆放生活垃圾，并及时清除积水、废弃容器、堆积杂物等，清除鼠蝇蚊蟑等病媒生物及其孳生条件"⟩⟩
theorem rule_fa0e74f8f417_34 (a b : Evidence) :
    review check_fa0e74f8f417_34 a b =
      (interpret check_fa0e74f8f417_34.first.mode .yes, interpret check_fa0e74f8f417_34.second.mode .yes) ↔
      (a.applies check_fa0e74f8f417_34.first = .yes ∧ a.occurrence check_fa0e74f8f417_34.first = .yes) ∧
      (b.applies check_fa0e74f8f417_34.second = .yes ∧ b.occurrence check_fa0e74f8f417_34.second = .yes) :=
  review_iff check_fa0e74f8f417_34 a b
example : tests check_fa0e74f8f417_34 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
