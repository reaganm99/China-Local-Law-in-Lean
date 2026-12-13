import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第十一条（节选）　实施专业性、技术性较强或者复杂、疑难行政执法事项时，有关行政执法机关可以向其他行政执法机关提出执法协作请求，其他行政执法机关应当予以支持。
并列分句核对可选行为与义务
-/
def check_e4b13ef22c8d_11 : Rule :=
  ⟨⟨"实施专业性、技术性较强或者复杂、疑难行政执法事项时，有关行政执法机关", .option, "向其他行政执法机关提出执法协作请求"⟩, ⟨"其他行政执法机关", .duty, "予以支持"⟩⟩
theorem rule_e4b13ef22c8d_11 (a b : Evidence) :
    review check_e4b13ef22c8d_11 a b =
      (interpret check_e4b13ef22c8d_11.first.mode .yes, interpret check_e4b13ef22c8d_11.second.mode .yes) ↔
      (a.applies check_e4b13ef22c8d_11.first = .yes ∧ a.occurrence check_e4b13ef22c8d_11.first = .yes) ∧
      (b.applies check_e4b13ef22c8d_11.second = .yes ∧ b.occurrence check_e4b13ef22c8d_11.second = .yes) :=
  review_iff check_e4b13ef22c8d_11 a b
example : tests check_e4b13ef22c8d_11 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第二十一条（节选）　居住地不在本市的公民，不得在本市发动、组织当地居民集会、游行、示威，违者，主管机关有权予以拘留或者强行遣送回原住地。
并列分句核对禁止与权利
-/
def check_bdcd4dad9c90_21 : Rule :=
  ⟨⟨"居住地不在本市的公民，", .ban, "在本市发动、组织当地居民集会、游行、示威，违者"⟩, ⟨"主管机关", .right, "予以拘留或者强行遣送回原住地"⟩⟩
theorem rule_bdcd4dad9c90_21 (a b : Evidence) :
    review check_bdcd4dad9c90_21 a b =
      (interpret check_bdcd4dad9c90_21.first.mode .yes, interpret check_bdcd4dad9c90_21.second.mode .yes) ↔
      (a.applies check_bdcd4dad9c90_21.first = .yes ∧ a.occurrence check_bdcd4dad9c90_21.first = .yes) ∧
      (b.applies check_bdcd4dad9c90_21.second = .yes ∧ b.occurrence check_bdcd4dad9c90_21.second = .yes) :=
  review_iff check_bdcd4dad9c90_21 a b
example : tests check_bdcd4dad9c90_21 =
    [.breach, .notExercised, .notSeen, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .breach] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第二十二条（节选）　船舶航行、停泊、作业应当遵守《中华人民共和国内河避碰规则》、交通管制区的特殊规定和海事管理机构发布的有关航行通告、警告，正确使用声、光信号和其他信号，不得妨碍或者危及其他船舶航行、停泊或者作业的安全。
并列分句核对义务与禁止
-/
def check_9ab1719119f5_22 : Rule :=
  ⟨⟨"船舶航行、停泊、作业", .duty, "遵守《中华人民共和国内河避碰规则》、交通管制区的特殊规定和海事管理机构发布的有关航行通告、警告，正确使用声、光信号和其他信号"⟩, ⟨"", .ban, "妨碍或者危及其他船舶航行、停泊或者作业的安全"⟩⟩
theorem rule_9ab1719119f5_22 (a b : Evidence) :
    review check_9ab1719119f5_22 a b =
      (interpret check_9ab1719119f5_22.first.mode .yes, interpret check_9ab1719119f5_22.second.mode .yes) ↔
      (a.applies check_9ab1719119f5_22.first = .yes ∧ a.occurrence check_9ab1719119f5_22.first = .yes) ∧
      (b.applies check_9ab1719119f5_22.second = .yes ∧ b.occurrence check_9ab1719119f5_22.second = .yes) :=
  review_iff check_9ab1719119f5_22 a b
example : tests check_9ab1719119f5_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第二十四条（节选）　从事香桂油生产、经营活动的企业或者个人应当向公安机关备案，相关企业应当建立相应的生产、储存、运输、销售等制度。
并列分句核对义务与义务
-/
def check_ed1e06f43f4a_24 : Rule :=
  ⟨⟨"从事香桂油生产、经营活动的企业或者个人", .duty, "向公安机关备案"⟩, ⟨"相关企业", .duty, "建立相应的生产、储存、运输、销售等制度"⟩⟩
theorem rule_ed1e06f43f4a_24 (a b : Evidence) :
    review check_ed1e06f43f4a_24 a b =
      (interpret check_ed1e06f43f4a_24.first.mode .yes, interpret check_ed1e06f43f4a_24.second.mode .yes) ↔
      (a.applies check_ed1e06f43f4a_24.first = .yes ∧ a.occurrence check_ed1e06f43f4a_24.first = .yes) ∧
      (b.applies check_ed1e06f43f4a_24.second = .yes ∧ b.occurrence check_ed1e06f43f4a_24.second = .yes) :=
  review_iff check_ed1e06f43f4a_24 a b
example : tests check_ed1e06f43f4a_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
