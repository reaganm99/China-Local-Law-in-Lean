import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第二十四条（节选）　备案审查机构应当加强与提出审查要求、审查建议的国家机关、社会组织、企业事业单位以及公民的沟通，及时向其反馈审查情况，并可以向社会公开。
同句分段核对义务与可选行为
-/
def check_f87f02e04862_24 : Rule :=
  ⟨⟨"备案审查机构", .duty, "加强与提出审查要求、审查建议的国家机关、社会组织、企业事业单位以及公民的沟通，及时向其反馈审查情况"⟩, ⟨"并", .option, "向社会公开"⟩⟩
theorem rule_f87f02e04862_24 (a b : Evidence) :
    review check_f87f02e04862_24 a b =
      (interpret check_f87f02e04862_24.first.mode .yes, interpret check_f87f02e04862_24.second.mode .yes) ↔
      (a.applies check_f87f02e04862_24.first = .yes ∧ a.occurrence check_f87f02e04862_24.first = .yes) ∧
      (b.applies check_f87f02e04862_24.second = .yes ∧ b.occurrence check_f87f02e04862_24.second = .yes) :=
  review_iff check_f87f02e04862_24 a b
example : tests check_f87f02e04862_24 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
