import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第三十条（节选）　证据应当查证属实，交通运输主管部门应当对证据材料进行审核。
同句分段核对义务与义务
-/
def check_d1053381eeca_30 : Rule :=
  ⟨⟨"证据", .duty, "查证属实"⟩, ⟨"交通运输主管部门", .duty, "对证据材料进行审核"⟩⟩
theorem rule_d1053381eeca_30 (a b : Evidence) :
    review check_d1053381eeca_30 a b =
      (interpret check_d1053381eeca_30.first.mode .yes, interpret check_d1053381eeca_30.second.mode .yes) ↔
      (a.applies check_d1053381eeca_30.first = .yes ∧ a.occurrence check_d1053381eeca_30.first = .yes) ∧
      (b.applies check_d1053381eeca_30.second = .yes ∧ b.occurrence check_d1053381eeca_30.second = .yes) :=
  review_iff check_d1053381eeca_30 a b
example : tests check_d1053381eeca_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第四十条（节选）　台湾同胞在本省从事有关活动，可以使用居住证证明身份，有关单位及其工作人员不得拒绝。
同句分段核对可选行为与禁止
-/
def check_d012392b9e7c_40 : Rule :=
  ⟨⟨"台湾同胞在本省从事有关活动，", .option, "使用居住证证明身份"⟩, ⟨"有关单位及其工作人员", .ban, "拒绝"⟩⟩
theorem rule_d012392b9e7c_40 (a b : Evidence) :
    review check_d012392b9e7c_40 a b =
      (interpret check_d012392b9e7c_40.first.mode .yes, interpret check_d012392b9e7c_40.second.mode .yes) ↔
      (a.applies check_d012392b9e7c_40.first = .yes ∧ a.occurrence check_d012392b9e7c_40.first = .yes) ∧
      (b.applies check_d012392b9e7c_40.second = .yes ∧ b.occurrence check_d012392b9e7c_40.second = .yes) :=
  review_iff check_d012392b9e7c_40 a b
example : tests check_d012392b9e7c_40 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第四十七条（节选）　有关行政部门应当加强对经营者保护消费者权益工作的监督检查，有权向其收集、调取消费者权益保护相关的数据、资料。
同句分段核对义务与权利
-/
def check_5105daa0642a_47 : Rule :=
  ⟨⟨"有关行政部门", .duty, "加强对经营者保护消费者权益工作的监督检查"⟩, ⟨"", .right, "向其收集、调取消费者权益保护相关的数据、资料"⟩⟩
theorem rule_5105daa0642a_47 (a b : Evidence) :
    review check_5105daa0642a_47 a b =
      (interpret check_5105daa0642a_47.first.mode .yes, interpret check_5105daa0642a_47.second.mode .yes) ↔
      (a.applies check_5105daa0642a_47.first = .yes ∧ a.occurrence check_5105daa0642a_47.first = .yes) ∧
      (b.applies check_5105daa0642a_47.second = .yes ∧ b.occurrence check_5105daa0642a_47.second = .yes) :=
  review_iff check_5105daa0642a_47 a b
example : tests check_5105daa0642a_47 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第二十六条（节选）　未成年人的父母或者其他监护人应当配合矫治教育措施的实施，不得妨碍阻挠或者放任不管。
同句分段核对义务与禁止
-/
def check_e484e80ff537_26 : Rule :=
  ⟨⟨"未成年人的父母或者其他监护人", .duty, "配合矫治教育措施的实施"⟩, ⟨"", .ban, "妨碍阻挠或者放任不管"⟩⟩
theorem rule_e484e80ff537_26 (a b : Evidence) :
    review check_e484e80ff537_26 a b =
      (interpret check_e484e80ff537_26.first.mode .yes, interpret check_e484e80ff537_26.second.mode .yes) ↔
      (a.applies check_e484e80ff537_26.first = .yes ∧ a.occurrence check_e484e80ff537_26.first = .yes) ∧
      (b.applies check_e484e80ff537_26.second = .yes ∧ b.occurrence check_e484e80ff537_26.second = .yes) :=
  review_iff check_e484e80ff537_26 a b
example : tests check_e484e80ff537_26 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第五十三条（节选）　在高速公路服务区内提供商品或者服务，应当明码标价，价格不得明显高于本地区同类商品和服务的市场价格。
同句分段核对义务与禁止
-/
def check_c88e4faede7c_53 : Rule :=
  ⟨⟨"在高速公路服务区内提供商品或者服务，", .duty, "明码标价"⟩, ⟨"价格", .ban, "明显高于本地区同类商品和服务的市场价格"⟩⟩
theorem rule_c88e4faede7c_53 (a b : Evidence) :
    review check_c88e4faede7c_53 a b =
      (interpret check_c88e4faede7c_53.first.mode .yes, interpret check_c88e4faede7c_53.second.mode .yes) ↔
      (a.applies check_c88e4faede7c_53.first = .yes ∧ a.occurrence check_c88e4faede7c_53.first = .yes) ∧
      (b.applies check_c88e4faede7c_53.second = .yes ∧ b.occurrence check_c88e4faede7c_53.second = .yes) :=
  review_iff check_c88e4faede7c_53 a b
example : tests check_c88e4faede7c_53 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
