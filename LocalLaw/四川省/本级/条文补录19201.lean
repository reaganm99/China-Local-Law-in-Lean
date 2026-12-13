import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第五条（节选）　见义勇为负伤人员享有被救助的权利。
明文权利的行使记录
-/
def check_4596a561c399_5 : Rule :=
  ⟨"本条适用范围与共同条件", "见义勇为负伤人员", "", "被救助", .right⟩
theorem rule_4596a561c399_5 (e : Evidence) :
    review check_4596a561c399_5 e = outcome check_4596a561c399_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_4596a561c399_5.context = .yes ∧ e.party check_4596a561c399_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4596a561c399_5.action = .yes ∧ qualification check_4596a561c399_5 e = .yes :=
  review_iff check_4596a561c399_5 e
example : tests check_4596a561c399_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第七条（节选）　任何单位和个人依法享有使用符合国家生活饮用水卫生标准的城市供水的权利，
明文权利的行使记录
-/
def check_c9d1e62c7bd2_7 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "使用符合国家生活饮用水卫生标准的城市供水", .right⟩
theorem rule_c9d1e62c7bd2_7 (e : Evidence) :
    review check_c9d1e62c7bd2_7 e = outcome check_c9d1e62c7bd2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9d1e62c7bd2_7.context = .yes ∧ e.party check_c9d1e62c7bd2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9d1e62c7bd2_7.action = .yes ∧ qualification check_c9d1e62c7bd2_7 e = .yes :=
  review_iff check_c9d1e62c7bd2_7 e
example : tests check_c9d1e62c7bd2_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第十二条（节选）　流转期限届满后，原受让方享有以同等条件优先续约的权利。
明文权利的行使记录
-/
def check_bbe9936eb733_12 : Rule :=
  ⟨"流转期限届满后，原受让方", "本分句依上下文确定的适用主体", "", "以同等条件优先续约", .right⟩
theorem rule_bbe9936eb733_12 (e : Evidence) :
    review check_bbe9936eb733_12 e = outcome check_bbe9936eb733_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbe9936eb733_12.context = .yes ∧ e.party check_bbe9936eb733_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbe9936eb733_12.action = .yes ∧ qualification check_bbe9936eb733_12 e = .yes :=
  review_iff check_bbe9936eb733_12 e
example : tests check_bbe9936eb733_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第六条（节选）　消费者依法享有《中华人民共和国消费者权益保护法》规定的人身和财产不受损害权、知情权、自主选择权、公平交易权、受偿权、获得有关消费和消费者权益保护方面的知识权、受尊重权、监督权和依法成立消费者维权组织的权利。
明文权利的行使记录
-/
def check_4ba3cd5029e6_6 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "《中华人民共和国消费者权益保护法》规定的人身和财产不受损害权、知情权、自主选择权、公平交易权、受偿权、获得有关消费和消费者权益保护方面的知识权、受尊重权、监督权和依法成立消费者维权组织", .right⟩
theorem rule_4ba3cd5029e6_6 (e : Evidence) :
    review check_4ba3cd5029e6_6 e = outcome check_4ba3cd5029e6_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ba3cd5029e6_6.context = .yes ∧ e.party check_4ba3cd5029e6_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ba3cd5029e6_6.action = .yes ∧ qualification check_4ba3cd5029e6_6 e = .yes :=
  review_iff check_4ba3cd5029e6_6 e
example : tests check_4ba3cd5029e6_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第二十七条（节选）　用电人享有优质用电、持续用电、明白消费的权利，
明文权利的行使记录
-/
def check_3d0f2a230e2c_27 : Rule :=
  ⟨"用电人", "本分句依上下文确定的适用主体", "", "优质用电、持续用电、明白消费", .right⟩
theorem rule_3d0f2a230e2c_27 (e : Evidence) :
    review check_3d0f2a230e2c_27 e = outcome check_3d0f2a230e2c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d0f2a230e2c_27.context = .yes ∧ e.party check_3d0f2a230e2c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d0f2a230e2c_27.action = .yes ∧ qualification check_3d0f2a230e2c_27 e = .yes :=
  review_iff check_3d0f2a230e2c_27 e
example : tests check_3d0f2a230e2c_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第十三条（节选）　老年人的子女，包括婚生子女、非婚生子女、养子女、形成抚养教育关系的继子女，均有赡养老年人的义务。
明文义务的履行记录
-/
def check_8a406e4094cf_13 : Rule :=
  ⟨"老年人的子女，包括婚生子女、非婚生子女、养子女、形成抚养教育关系的继子女，", "本分句依上下文确定的适用主体", "", "赡养老年人", .duty⟩
theorem rule_8a406e4094cf_13 (e : Evidence) :
    review check_8a406e4094cf_13 e = outcome check_8a406e4094cf_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a406e4094cf_13.context = .yes ∧ e.party check_8a406e4094cf_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a406e4094cf_13.action = .yes ∧ qualification check_8a406e4094cf_13 e = .yes :=
  review_iff check_8a406e4094cf_13 e
example : tests check_8a406e4094cf_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第四十八条（节选）　林业行政主管部门及其工作人员在行使行政职权时违法侵犯当事人的人身权、财产权的，当事人有依法取得行政赔偿的权利。
明文权利的行使记录
-/
def check_e5ac3e7d973e_48 : Rule :=
  ⟨"林业行政主管部门及其工作人员在行使行政职权时违法侵犯当事人的人身权、财产权的", "当事人", "", "依法取得行政赔偿", .right⟩
theorem rule_e5ac3e7d973e_48 (e : Evidence) :
    review check_e5ac3e7d973e_48 e = outcome check_e5ac3e7d973e_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5ac3e7d973e_48.context = .yes ∧ e.party check_e5ac3e7d973e_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5ac3e7d973e_48.action = .yes ∧ qualification check_e5ac3e7d973e_48 e = .yes :=
  review_iff check_e5ac3e7d973e_48 e
example : tests check_e5ac3e7d973e_48 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
