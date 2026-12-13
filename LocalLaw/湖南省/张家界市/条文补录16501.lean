import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第十四条（节选）　公民应当文明就医，尊重医务人员和医学规律，配合开展诊疗活动，通过合法途径处理医疗纠纷，不得侮辱、谩骂、威胁、殴打医务人员或者扰乱正常的诊疗秩序。
并列分句核对义务与禁止
-/
def check_6ec67b33b8f9_14 : Rule :=
  ⟨⟨"公民", .duty, "文明就医，尊重医务人员和医学规律，配合开展诊疗活动，通过合法途径处理医疗纠纷"⟩, ⟨"", .ban, "侮辱、谩骂、威胁、殴打医务人员或者扰乱正常的诊疗秩序"⟩⟩
theorem rule_6ec67b33b8f9_14 (a b : Evidence) :
    review check_6ec67b33b8f9_14 a b =
      (interpret check_6ec67b33b8f9_14.first.mode .yes, interpret check_6ec67b33b8f9_14.second.mode .yes) ↔
      (a.applies check_6ec67b33b8f9_14.first = .yes ∧ a.occurrence check_6ec67b33b8f9_14.first = .yes) ∧
      (b.applies check_6ec67b33b8f9_14.second = .yes ∧ b.occurrence check_6ec67b33b8f9_14.second = .yes) :=
  review_iff check_6ec67b33b8f9_14 a b
example : tests check_6ec67b33b8f9_14 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
