import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第八条（节选）　任何单位和个人都应爱护树木、花草，珍惜和保护绿化成果，对破坏绿化的行为，有权制止和举报。
单位及个人监督权核对
-/
def check_79391f39f5c7_8 : Rule := ⟨.unit, "任何单位和个人都应爱护树木、花草，珍惜和保护绿化成果，对破坏绿化的行为，", "制止和举报",
    .stop, [.report], none⟩
theorem rule_79391f39f5c7_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_79391f39f5c7_8 e h a = .listed ↔ covered check_79391f39f5c7_8 e h a :=
  covered_iff check_79391f39f5c7_8 e h a
example : tests check_79391f39f5c7_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第八条（节选）　任何单位和个人都有保护农业生态环境的义务，有权对污染和破坏农业生态环境的行为进行检举。
单位及个人监督权核对
-/
def check_41386f0ad75b_8 : Rule := ⟨.unit, "任何单位和个人都有保护农业生态环境的义务，", "对污染和破坏农业生态环境的行为进行检举",
    .denounce, [], none⟩
theorem rule_41386f0ad75b_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_41386f0ad75b_8 e h a = .listed ↔ covered check_41386f0ad75b_8 e h a :=
  covered_iff check_41386f0ad75b_8 e h a
example : tests check_41386f0ad75b_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第七条（节选）　任何单位和个人都有爱护农村公路、公路用地以及公路附属设施的义务，有权制止、检举和控告破坏、损坏或者非法占用农村公路、公路用地、公路附属设施以及其他影响农村公路安全的违法行为。
单位及个人监督权核对
-/
def check_77511b143c63_7 : Rule := ⟨.unit, "任何单位和个人都有爱护农村公路、公路用地以及公路附属设施的义务，", "制止、检举和控告破坏、损坏或者非法占用农村公路、公路用地、公路附属设施以及其他影响农村公路安全的违法行为",
    .stop, [.denounce, .accuse], none⟩
theorem rule_77511b143c63_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_77511b143c63_7 e h a = .listed ↔ covered check_77511b143c63_7 e h a :=
  covered_iff check_77511b143c63_7 e h a
example : tests check_77511b143c63_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第八条（节选）　任何单位和个人都有享受良好的城市市容和环境卫生的权利，同时负有维护市容整洁、保持环境卫生的义务，对破坏市容和环境卫生与损坏环境卫生设施的行为有权制止或者举报。
单位及个人监督权核对
-/
def check_1c86b9f9bc44_8 : Rule := ⟨.unit, "任何单位和个人都有享受良好的城市市容和环境卫生的权利，同时负有维护市容整洁、保持环境卫生的义务，对破坏市容和环境卫生与损坏环境卫生设施的行为", "制止或者举报",
    .stop, [.report], none⟩
theorem rule_1c86b9f9bc44_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_1c86b9f9bc44_8 e h a = .listed ↔ covered check_1c86b9f9bc44_8 e h a :=
  covered_iff check_1c86b9f9bc44_8 e h a
example : tests check_1c86b9f9bc44_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第六条（节选）　任何单位和个人都有依法保护水资源、水工程和节约用水的义务，并有权制止、控告和检举违反本办法的行为。
单位及个人监督权核对
-/
def check_d947b7882b46_6 : Rule := ⟨.unit, "任何单位和个人都有依法保护水资源、水工程和节约用水的义务，并", "制止、控告和检举违反本办法的行为",
    .stop, [.accuse, .denounce], none⟩
theorem rule_d947b7882b46_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_d947b7882b46_6 e h a = .listed ↔ covered check_d947b7882b46_6 e h a :=
  covered_iff check_d947b7882b46_6 e h a
example : tests check_d947b7882b46_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第六条（节选）　任何单位和个人都有保护防洪工程设施和依法参加防汛抗洪的义务，并有权对破坏防洪工程设施的行为进行检举。
单位及个人监督权核对
-/
def check_e15fc4cfeab0_6 : Rule := ⟨.unit, "任何单位和个人都有保护防洪工程设施和依法参加防汛抗洪的义务，并", "对破坏防洪工程设施的行为进行检举",
    .denounce, [], none⟩
theorem rule_e15fc4cfeab0_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_e15fc4cfeab0_6 e h a = .listed ↔ covered check_e15fc4cfeab0_6 e h a :=
  covered_iff check_e15fc4cfeab0_6 e h a
example : tests check_e15fc4cfeab0_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第二十九条（节选）　任何单位和个人对建设、设计、施工、招标代理、工程监理、工程造价咨询等企业和从业人员，违反建设工程造价管理规定的行为，有权向建设主管部门和有关部门投诉、举报；
单位及个人监督权核对
-/
def check_49976b2cb930_29 : Rule := ⟨.unit, "任何单位和个人对建设、设计、施工、招标代理、工程监理、工程造价咨询等企业和从业人员，违反建设工程造价管理规定的行为，", "向建设主管部门和有关部门投诉、举报",
    .complain, [.report], some "建设主管部门和有关部门"⟩
theorem rule_49976b2cb930_29 (e : Evidence) (h : Holder) (a : Act) :
    review check_49976b2cb930_29 e h a = .listed ↔ covered check_49976b2cb930_29 e h a :=
  covered_iff check_49976b2cb930_29 e h a
example : tests check_49976b2cb930_29 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第十一条（节选）　任何单位和个人都有权对损害引江济淮工程设施以及危及工程运行、航运、水环境安全等行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_69948308459d_11 : Rule := ⟨.unit, "任何单位和个人都", "对损害引江济淮工程设施以及危及工程运行、航运、水环境安全等行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_69948308459d_11 (e : Evidence) (h : Holder) (a : Act) :
    review check_69948308459d_11 e h a = .listed ↔ covered check_69948308459d_11 e h a :=
  covered_iff check_69948308459d_11 e h a
example : tests check_69948308459d_11 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第八条（节选）　任何单位和个人都有保护抗旱水源和抗旱设施的义务，并有权对污染抗旱用水、破坏抗旱设施的行为进行监督、检举和控告。
单位及个人监督权核对
-/
def check_38276d6bed22_8 : Rule := ⟨.unit, "任何单位和个人都有保护抗旱水源和抗旱设施的义务，并", "对污染抗旱用水、破坏抗旱设施的行为进行监督、检举和控告",
    .oversee, [.denounce, .accuse], none⟩
theorem rule_38276d6bed22_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_38276d6bed22_8 e h a = .listed ↔ covered check_38276d6bed22_8 e h a :=
  covered_iff check_38276d6bed22_8 e h a
example : tests check_38276d6bed22_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第六条（节选）　任何单位和个人都有权对破坏、侵占森林风景资源的行为提出控告或者检举。
单位及个人监督权核对
-/
def check_e7ee7db05ead_6 : Rule := ⟨.unit, "任何单位和个人都", "对破坏、侵占森林风景资源的行为提出控告或者检举",
    .accuse, [.denounce], none⟩
theorem rule_e7ee7db05ead_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_e7ee7db05ead_6 e h a = .listed ↔ covered check_e7ee7db05ead_6 e h a :=
  covered_iff check_e7ee7db05ead_6 e h a
example : tests check_e7ee7db05ead_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第六条（节选）　任何单位和个人都有权对侵占、损坏水工程的行为进行制止、控告和检举。
单位及个人监督权核对
-/
def check_8c4a1da34f05_6 : Rule := ⟨.unit, "任何单位和个人都", "对侵占、损坏水工程的行为进行制止、控告和检举",
    .stop, [.accuse, .denounce], none⟩
theorem rule_8c4a1da34f05_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_8c4a1da34f05_6 e h a = .listed ↔ covered check_8c4a1da34f05_6 e h a :=
  covered_iff check_8c4a1da34f05_6 e h a
example : tests check_8c4a1da34f05_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第七条（节选）　任何单位和个人均有保护饮用水水源环境的义务，并有权对污染和破坏饮用水水源环境的行为进行检举和投诉。
单位及个人监督权核对
-/
def check_18b619e11c8a_7 : Rule := ⟨.unit, "任何单位和个人均有保护饮用水水源环境的义务，并", "对污染和破坏饮用水水源环境的行为进行检举和投诉",
    .denounce, [.complain], none⟩
theorem rule_18b619e11c8a_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_18b619e11c8a_7 e h a = .listed ↔ covered check_18b619e11c8a_7 e h a :=
  covered_iff check_18b619e11c8a_7 e h a
example : tests check_18b619e11c8a_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第八条（节选）　任何单位和个人都有义务保护巢湖流域水环境，并有权对污染损害水环境的行为进行检举。
单位及个人监督权核对
-/
def check_f2a9deaf6849_8 : Rule := ⟨.unit, "任何单位和个人都有义务保护巢湖流域水环境，并", "对污染损害水环境的行为进行检举",
    .denounce, [], none⟩
theorem rule_f2a9deaf6849_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_f2a9deaf6849_8 e h a = .listed ↔ covered check_f2a9deaf6849_8 e h a :=
  covered_iff check_f2a9deaf6849_8 e h a
example : tests check_f2a9deaf6849_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
