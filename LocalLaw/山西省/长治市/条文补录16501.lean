import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第四十条（节选）　患者应当文明就医，尊重医务人员，配合诊疗，通过合法途径解决医疗纠纷，不得辱骂、威胁、殴打医务人员或者以其他方式扰乱正常诊疗秩序。
并列分句核对义务与禁止
-/
def check_44829883b391_40 : Rule :=
  ⟨⟨"患者", .duty, "文明就医，尊重医务人员，配合诊疗，通过合法途径解决医疗纠纷"⟩, ⟨"", .ban, "辱骂、威胁、殴打医务人员或者以其他方式扰乱正常诊疗秩序"⟩⟩
theorem rule_44829883b391_40 (a b : Evidence) :
    review check_44829883b391_40 a b =
      (interpret check_44829883b391_40.first.mode .yes, interpret check_44829883b391_40.second.mode .yes) ↔
      (a.applies check_44829883b391_40.first = .yes ∧ a.occurrence check_44829883b391_40.first = .yes) ∧
      (b.applies check_44829883b391_40.second = .yes ∧ b.occurrence check_44829883b391_40.second = .yes) :=
  review_iff check_44829883b391_40 a b
example : tests check_44829883b391_40 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
