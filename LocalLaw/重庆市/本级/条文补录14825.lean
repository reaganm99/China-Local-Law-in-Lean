import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第六条（节选）　组织劳务输出的单位，必须向外出务工的妇女如实介绍有关情况，不得采取欺骗手段组织劳务输出。
同句分段核对义务与禁止
-/
def check_bf225a005086_6 : Rule :=
  ⟨⟨"组织劳务输出的单位，", .duty, "向外出务工的妇女如实介绍有关情况"⟩, ⟨"", .ban, "采取欺骗手段组织劳务输出"⟩⟩
theorem rule_bf225a005086_6 (a b : Evidence) :
    review check_bf225a005086_6 a b =
      (interpret check_bf225a005086_6.first.mode .yes, interpret check_bf225a005086_6.second.mode .yes) ↔
      (a.applies check_bf225a005086_6.first = .yes ∧ a.occurrence check_bf225a005086_6.first = .yes) ∧
      (b.applies check_bf225a005086_6.second = .yes ∧ b.occurrence check_bf225a005086_6.second = .yes) :=
  review_iff check_bf225a005086_6 a b
example : tests check_bf225a005086_6 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第三十四条（节选）　市、区县（自治县）人民政府统计机构负责人的任免，应当征求上一级人民政府统计机构的意见；其中，主要负责人的任免应当征得上一级人民政府统计机构的同意。
同句分段核对义务与义务
-/
def check_842985b7e795_34 : Rule :=
  ⟨⟨"市、区县（自治县）人民政府统计机构负责人的任免，", .duty, "征求上一级人民政府统计机构的意见"⟩, ⟨"其中，主要负责人的任免", .duty, "征得上一级人民政府统计机构的同意"⟩⟩
theorem rule_842985b7e795_34 (a b : Evidence) :
    review check_842985b7e795_34 a b =
      (interpret check_842985b7e795_34.first.mode .yes, interpret check_842985b7e795_34.second.mode .yes) ↔
      (a.applies check_842985b7e795_34.first = .yes ∧ a.occurrence check_842985b7e795_34.first = .yes) ∧
      (b.applies check_842985b7e795_34.second = .yes ∧ b.occurrence check_842985b7e795_34.second = .yes) :=
  review_iff check_842985b7e795_34 a b
example : tests check_842985b7e795_34 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
