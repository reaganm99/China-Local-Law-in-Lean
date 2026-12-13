import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第十五条（节选）　学生不得携带与教育教学活动无关的、可能危及自身或者他人人身安全的物品进入校园，不得从事危及自身或者他人人身安全的活动。
禁令和禁令分句分别核对
-/
def check_328fb01f80c8_15 : Rule :=
  ⟨⟨"学生", .ban, "携带与教育教学活动无关的、可能危及自身或者他人人身安全的物品进入校园"⟩, ⟨"", .ban, "从事危及自身或者他人人身安全的活动"⟩⟩
theorem rule_328fb01f80c8_15 (a b : Evidence) :
    verified check_328fb01f80c8_15.first a (review check_328fb01f80c8_15 a b).1 ∧
    verified check_328fb01f80c8_15.second b (review check_328fb01f80c8_15 a b).2 :=
  verified_pair check_328fb01f80c8_15 a b
example : tests check_328fb01f80c8_15 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第二十条（节选）　市、县地名主管部门应当会同交通、建设、水利、林业等专业主管部门，编纂本行政区域或者本系统的标准地名出版物，及时向社会提供标准地名，其他部门不得编纂标准化地名工具图书。
义务和禁令分句分别核对
-/
def check_d817c29c4d9b_20 : Rule :=
  ⟨⟨"市、县地名主管部门", .duty, "会同交通、建设、水利、林业等专业主管部门，编纂本行政区域或者本系统的标准地名出版物，及时向社会提供标准地名"⟩, ⟨"其他部门", .ban, "编纂标准化地名工具图书"⟩⟩
theorem rule_d817c29c4d9b_20 (a b : Evidence) :
    verified check_d817c29c4d9b_20.first a (review check_d817c29c4d9b_20 a b).1 ∧
    verified check_d817c29c4d9b_20.second b (review check_d817c29c4d9b_20 a b).2 :=
  verified_pair check_d817c29c4d9b_20 a b
example : tests check_d817c29c4d9b_20 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第二十一条（节选）　任何单位和个人不得拆挖、攀爬寿州古城墙，禁止实施打桩、挂线、取土、种植、焚烧、涂写、刻划、张贴悬挂等破坏、损毁古城墙墙体的行为。
禁令和禁令分句分别核对
-/
def check_946d9b13395d_21 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "拆挖、攀爬寿州古城墙"⟩, ⟨"", .ban, "实施打桩、挂线、取土、种植、焚烧、涂写、刻划、张贴悬挂等破坏、损毁古城墙墙体的行为"⟩⟩
theorem rule_946d9b13395d_21 (a b : Evidence) :
    verified check_946d9b13395d_21.first a (review check_946d9b13395d_21 a b).1 ∧
    verified check_946d9b13395d_21.second b (review check_946d9b13395d_21 a b).2 :=
  verified_pair check_946d9b13395d_21 a b
example : tests check_946d9b13395d_21 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第七条（节选）　任何单位和个人都应当依法使用、保护市政设施，并有权对损坏市政设施的行为进行劝阻、制止和检举。
义务和权利分句分别核对
-/
def check_060a05c4725d_7 : Rule :=
  ⟨⟨"任何单位和个人都", .duty, "依法使用、保护市政设施"⟩, ⟨"并", .right, "对损坏市政设施的行为进行劝阻、制止和检举"⟩⟩
theorem rule_060a05c4725d_7 (a b : Evidence) :
    verified check_060a05c4725d_7.first a (review check_060a05c4725d_7 a b).1 ∧
    verified check_060a05c4725d_7.second b (review check_060a05c4725d_7 a b).2 :=
  verified_pair check_060a05c4725d_7 a b
example : tests check_060a05c4725d_7 =
    [.fulfilled, .exercised, .fulfilled, .unexercised, .missing, .exercised, .missing, .unexercised, .outside, .exercised,
     .missing, .outside, .pending, .exercised, .missing, .pending] := by rfl

end LocalLaw.Supplement
