import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第三十条（节选）　在市人民代表大会闭会期间，市人民代表大会常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_2b25cd94db11_30 : Rule :=
  ⟨⟨"在市人民代表大会闭会期间，市人民代表大会常务委员会", .option, "对市人民代表大会制定的地方性法规进行部分补充和修改"⟩, ⟨"但是", .ban, "同该地方性法规的基本原则相抵触"⟩⟩
theorem rule_2b25cd94db11_30 (a b : Evidence) :
    review check_2b25cd94db11_30 a b =
      (interpret check_2b25cd94db11_30.first.mode .yes, interpret check_2b25cd94db11_30.second.mode .yes) ↔
      (a.applies check_2b25cd94db11_30.first = .yes ∧ a.occurrence check_2b25cd94db11_30.first = .yes) ∧
      (b.applies check_2b25cd94db11_30.second = .yes ∧ b.occurrence check_2b25cd94db11_30.second = .yes) :=
  review_iff check_2b25cd94db11_30 a b
example : tests check_2b25cd94db11_30 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第五十九条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当加强与提出审查要求、审查建议的国家机关、社会团体、企业事业组织以及公民沟通，增强审查研究的针对性、时效性，按照规定要求，将审查情况向其反馈，并可以向社会公开。
相邻行为分别核对义务与可选行为
-/
def check_2b25cd94db11_59 : Rule :=
  ⟨⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .duty, "加强与提出审查要求、审查建议的国家机关、社会团体、企业事业组织以及公民沟通，增强审查研究的针对性、时效性，按照规定要求，将审查情况向其反馈"⟩, ⟨"并", .option, "向社会公开"⟩⟩
theorem rule_2b25cd94db11_59 (a b : Evidence) :
    review check_2b25cd94db11_59 a b =
      (interpret check_2b25cd94db11_59.first.mode .yes, interpret check_2b25cd94db11_59.second.mode .yes) ↔
      (a.applies check_2b25cd94db11_59.first = .yes ∧ a.occurrence check_2b25cd94db11_59.first = .yes) ∧
      (b.applies check_2b25cd94db11_59.second = .yes ∧ b.occurrence check_2b25cd94db11_59.second = .yes) :=
  review_iff check_2b25cd94db11_59 a b
example : tests check_2b25cd94db11_59 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
