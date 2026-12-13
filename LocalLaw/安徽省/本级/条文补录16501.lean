import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第十二条（节选）　律师会见在押的犯罪嫌疑人、被告人，不得向犯罪嫌疑人、被告人传递信件、钱物，不得将通讯工具提供给犯罪嫌疑人、被告人使用。
并列分句核对禁止与禁止
-/
def check_24e6fb19d3e7_12 : Rule :=
  ⟨⟨"律师会见在押的犯罪嫌疑人、被告人，", .ban, "向犯罪嫌疑人、被告人传递信件、钱物"⟩, ⟨"", .ban, "将通讯工具提供给犯罪嫌疑人、被告人使用"⟩⟩
theorem rule_24e6fb19d3e7_12 (a b : Evidence) :
    review check_24e6fb19d3e7_12 a b =
      (interpret check_24e6fb19d3e7_12.first.mode .yes, interpret check_24e6fb19d3e7_12.second.mode .yes) ↔
      (a.applies check_24e6fb19d3e7_12.first = .yes ∧ a.occurrence check_24e6fb19d3e7_12.first = .yes) ∧
      (b.applies check_24e6fb19d3e7_12.second = .yes ∧ b.occurrence check_24e6fb19d3e7_12.second = .yes) :=
  review_iff check_24e6fb19d3e7_12 a b
example : tests check_24e6fb19d3e7_12 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第四十条（节选）　发生事故的矿山企业人员，有义务如实地向调查组提供与事故有关的情况，协助调查组取证，不得提供伪证，不得隐瞒事实真相。
并列分句核对禁止与禁止
-/
def check_f641ea2e23fc_40 : Rule :=
  ⟨⟨"发生事故的矿山企业人员，有义务如实地向调查组提供与事故有关的情况，协助调查组取证，", .ban, "提供伪证"⟩, ⟨"", .ban, "隐瞒事实真相"⟩⟩
theorem rule_f641ea2e23fc_40 (a b : Evidence) :
    review check_f641ea2e23fc_40 a b =
      (interpret check_f641ea2e23fc_40.first.mode .yes, interpret check_f641ea2e23fc_40.second.mode .yes) ↔
      (a.applies check_f641ea2e23fc_40.first = .yes ∧ a.occurrence check_f641ea2e23fc_40.first = .yes) ∧
      (b.applies check_f641ea2e23fc_40.second = .yes ∧ b.occurrence check_f641ea2e23fc_40.second = .yes) :=
  review_iff check_f641ea2e23fc_40 a b
example : tests check_f641ea2e23fc_40 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第二十二条（节选）　体格检查前，县级以上人民政府征兵办公室应当组织对体检对象的身份、户籍、文化程度、专业技能、病史等相关信息进行现场核对，应征公民应当如实报告。
并列分句核对义务与义务
-/
def check_57076d6f3e8a_22 : Rule :=
  ⟨⟨"体格检查前，县级以上人民政府征兵办公室", .duty, "组织对体检对象的身份、户籍、文化程度、专业技能、病史等相关信息进行现场核对"⟩, ⟨"应征公民", .duty, "如实报告"⟩⟩
theorem rule_57076d6f3e8a_22 (a b : Evidence) :
    review check_57076d6f3e8a_22 a b =
      (interpret check_57076d6f3e8a_22.first.mode .yes, interpret check_57076d6f3e8a_22.second.mode .yes) ↔
      (a.applies check_57076d6f3e8a_22.first = .yes ∧ a.occurrence check_57076d6f3e8a_22.first = .yes) ∧
      (b.applies check_57076d6f3e8a_22.second = .yes ∧ b.occurrence check_57076d6f3e8a_22.second = .yes) :=
  review_iff check_57076d6f3e8a_22 a b
example : tests check_57076d6f3e8a_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第二十四条（节选）　实行承包、租赁或者委托经营的，产权单位提供的建筑物应当符合消防安全要求，承包、承租或者受委托经营的单位应当在其使用、管理范围内履行消防安全责任。
并列分句核对义务与义务
-/
def check_797aea3f5e44_24 : Rule :=
  ⟨⟨"实行承包、租赁或者委托经营的，产权单位提供的建筑物", .duty, "符合消防安全要求"⟩, ⟨"承包、承租或者受委托经营的单位", .duty, "在其使用、管理范围内履行消防安全责任"⟩⟩
theorem rule_797aea3f5e44_24 (a b : Evidence) :
    review check_797aea3f5e44_24 a b =
      (interpret check_797aea3f5e44_24.first.mode .yes, interpret check_797aea3f5e44_24.second.mode .yes) ↔
      (a.applies check_797aea3f5e44_24.first = .yes ∧ a.occurrence check_797aea3f5e44_24.first = .yes) ∧
      (b.applies check_797aea3f5e44_24.second = .yes ∧ b.occurrence check_797aea3f5e44_24.second = .yes) :=
  review_iff check_797aea3f5e44_24 a b
example : tests check_797aea3f5e44_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
