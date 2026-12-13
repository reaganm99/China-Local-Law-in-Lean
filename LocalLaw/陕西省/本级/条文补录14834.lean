import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第十七条（节选）　县级以上地方各级人民代表大会代表十分之一以上联名，有权提议组织关于特定问题的调查委员会，提议应当写明调查的对象、问题、内容和要求。
同句分段核对权利与义务
-/
def check_b2b4f1052571_17 : Rule :=
  ⟨⟨"县级以上地方各级人民代表大会代表十分之一以上联名，", .right, "提议组织关于特定问题的调查委员会"⟩, ⟨"提议", .duty, "写明调查的对象、问题、内容和要求"⟩⟩
theorem rule_b2b4f1052571_17 (a b : Evidence) :
    review check_b2b4f1052571_17 a b =
      (interpret check_b2b4f1052571_17.first.mode .yes, interpret check_b2b4f1052571_17.second.mode .yes) ↔
      (a.applies check_b2b4f1052571_17.first = .yes ∧ a.occurrence check_b2b4f1052571_17.first = .yes) ∧
      (b.applies check_b2b4f1052571_17.second = .yes ∧ b.occurrence check_b2b4f1052571_17.second = .yes) :=
  review_iff check_b2b4f1052571_17 a b
example : tests check_b2b4f1052571_17 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第四十三条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干涉具体司法案件或者招标投标等经济活动牟取个人利益。
同句分段核对义务与禁止
-/
def check_b2b4f1052571_43 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干涉具体司法案件或者招标投标等经济活动牟取个人利益"⟩⟩
theorem rule_b2b4f1052571_43 (a b : Evidence) :
    review check_b2b4f1052571_43 a b =
      (interpret check_b2b4f1052571_43.first.mode .yes, interpret check_b2b4f1052571_43.second.mode .yes) ↔
      (a.applies check_b2b4f1052571_43.first = .yes ∧ a.occurrence check_b2b4f1052571_43.first = .yes) ∧
      (b.applies check_b2b4f1052571_43.second = .yes ∧ b.occurrence check_b2b4f1052571_43.second = .yes) :=
  review_iff check_b2b4f1052571_43 a b
example : tests check_b2b4f1052571_43 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第二十四条（节选）　未成年人的父母或者其他监护人应当配合矫治教育措施的实施，不得妨碍阻挠或者放任不管。
同句分段核对义务与禁止
-/
def check_77f92a76a749_24 : Rule :=
  ⟨⟨"未成年人的父母或者其他监护人", .duty, "配合矫治教育措施的实施"⟩, ⟨"", .ban, "妨碍阻挠或者放任不管"⟩⟩
theorem rule_77f92a76a749_24 (a b : Evidence) :
    review check_77f92a76a749_24 a b =
      (interpret check_77f92a76a749_24.first.mode .yes, interpret check_77f92a76a749_24.second.mode .yes) ↔
      (a.applies check_77f92a76a749_24.first = .yes ∧ a.occurrence check_77f92a76a749_24.first = .yes) ∧
      (b.applies check_77f92a76a749_24.second = .yes ∧ b.occurrence check_77f92a76a749_24.second = .yes) :=
  review_iff check_77f92a76a749_24 a b
example : tests check_77f92a76a749_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第四十一条（节选）　志愿服务组织、志愿者、志愿服务对象在志愿服务中发生争议的，当事人可以协商解决，也可以依法申请仲裁或者向人民法院提起诉讼。
同句分段核对可选行为与可选行为
-/
def check_9a8640773da2_41 : Rule :=
  ⟨⟨"志愿服务组织、志愿者、志愿服务对象在志愿服务中发生争议的，当事人", .option, "协商解决"⟩, ⟨"也", .option, "依法申请仲裁或者向人民法院提起诉讼"⟩⟩
theorem rule_9a8640773da2_41 (a b : Evidence) :
    review check_9a8640773da2_41 a b =
      (interpret check_9a8640773da2_41.first.mode .yes, interpret check_9a8640773da2_41.second.mode .yes) ↔
      (a.applies check_9a8640773da2_41.first = .yes ∧ a.occurrence check_9a8640773da2_41.first = .yes) ∧
      (b.applies check_9a8640773da2_41.second = .yes ∧ b.occurrence check_9a8640773da2_41.second = .yes) :=
  review_iff check_9a8640773da2_41 a b
example : tests check_9a8640773da2_41 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第三十五条（节选）　实施高新技术产业化项目和高新技术企业对高新技术产业人才可以实行期权等激励政策，对高新技术产业人才可以实行年薪工资、协议工资、项目工资等工资制度。
同句分段核对可选行为与可选行为
-/
def check_28b65dc24aef_35 : Rule :=
  ⟨⟨"实施高新技术产业化项目和高新技术企业对高新技术产业人才", .option, "实行期权等激励政策"⟩, ⟨"对高新技术产业人才", .option, "实行年薪工资、协议工资、项目工资等工资制度"⟩⟩
theorem rule_28b65dc24aef_35 (a b : Evidence) :
    review check_28b65dc24aef_35 a b =
      (interpret check_28b65dc24aef_35.first.mode .yes, interpret check_28b65dc24aef_35.second.mode .yes) ↔
      (a.applies check_28b65dc24aef_35.first = .yes ∧ a.occurrence check_28b65dc24aef_35.first = .yes) ∧
      (b.applies check_28b65dc24aef_35.second = .yes ∧ b.occurrence check_28b65dc24aef_35.second = .yes) :=
  review_iff check_28b65dc24aef_35 a b
example : tests check_28b65dc24aef_35 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
