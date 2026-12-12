import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第四条（节选）　市、区（市）人民政府应当加强对企业技术改造促进工作的组织领导，
加强工作
-/
def check_0d83127593f6_4 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对企业技术改造促进工作的组织领导"⟩
theorem rule_0d83127593f6_4 (e : Evidence) :
    review check_0d83127593f6_4 e = .missing ↔ gap check_0d83127593f6_4 e :=
  gap_iff check_0d83127593f6_4 e
example : tests check_0d83127593f6_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第五条（节选）　市、区（市）人民政府应当加强对停车管理工作的领导，
加强工作
-/
def check_69a74300a38c_5 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对停车管理工作的领导"⟩
theorem rule_69a74300a38c_5 (e : Evidence) :
    review check_69a74300a38c_5 e = .missing ↔ gap check_69a74300a38c_5 e :=
  gap_iff check_69a74300a38c_5 e
example : tests check_69a74300a38c_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第十八条（节选）　市、区（市）交通运输主管部门应当加强对农村公路建设质量和施工安全的监督，
加强工作
-/
def check_896bd4a8338d_18 : Rule := ⟨"市、区（市）交通运输主管部门", .strengthen, "对农村公路建设质量和施工安全的监督"⟩
theorem rule_896bd4a8338d_18 (e : Evidence) :
    review check_896bd4a8338d_18 e = .missing ↔ gap check_896bd4a8338d_18 e :=
  gap_iff check_896bd4a8338d_18 e
example : tests check_896bd4a8338d_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第四十一条（节选）　区（市）人民政府应当组织交通运输、公安、应急管理等部门建立农村客运通行条件联合审核机制，
组织活动
-/
def check_896bd4a8338d_41 : Rule := ⟨"区（市）人民政府", .organize, "交通运输、公安、应急管理等部门建立农村客运通行条件联合审核机制"⟩
theorem rule_896bd4a8338d_41 (e : Evidence) :
    review check_896bd4a8338d_41 e = .missing ↔ gap check_896bd4a8338d_41 e :=
  gap_iff check_896bd4a8338d_41 e
example : tests check_896bd4a8338d_41 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第十九条（节选）　市、区（市）人民政府应当加强大运河河道综合整治，
加强工作
-/
def check_fbddfb168f8a_19 : Rule := ⟨"市、区（市）人民政府", .strengthen, "大运河河道综合整治"⟩
theorem rule_fbddfb168f8a_19 (e : Evidence) :
    review check_fbddfb168f8a_19 e = .missing ↔ gap check_fbddfb168f8a_19 e :=
  gap_iff check_fbddfb168f8a_19 e
example : tests check_fbddfb168f8a_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第二十八条（节选）　市、区（市）人民政府及有关部门应当加强大运河文化保护、传承和利用的宣传工作，
加强工作
-/
def check_fbddfb168f8a_28 : Rule := ⟨"市、区（市）人民政府及有关部门", .strengthen, "大运河文化保护、传承和利用的宣传工作"⟩
theorem rule_fbddfb168f8a_28 (e : Evidence) :
    review check_fbddfb168f8a_28 e = .missing ↔ gap check_fbddfb168f8a_28 e :=
  gap_iff check_fbddfb168f8a_28 e
example : tests check_fbddfb168f8a_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第三十条（节选）　市、区（市）人民政府应当加强大运河沿线旅游道路、景观步道、驿站等基础设施建设，
加强工作
-/
def check_fbddfb168f8a_30 : Rule := ⟨"市、区（市）人民政府", .strengthen, "大运河沿线旅游道路、景观步道、驿站等基础设施建设"⟩
theorem rule_fbddfb168f8a_30 (e : Evidence) :
    review check_fbddfb168f8a_30 e = .missing ↔ gap check_fbddfb168f8a_30 e :=
  gap_iff check_fbddfb168f8a_30 e
example : tests check_fbddfb168f8a_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第七条（节选）　国家机关、人民团体、企事业单位应当加强山体保护的宣传教育工作。
加强工作
-/
def check_0970d1bafc92_7 : Rule := ⟨"国家机关、人民团体、企事业单位", .strengthen, "山体保护的宣传教育工作"⟩
theorem rule_0970d1bafc92_7 (e : Evidence) :
    review check_0970d1bafc92_7 e = .missing ↔ gap check_0970d1bafc92_7 e :=
  gap_iff check_0970d1bafc92_7 e
example : tests check_0970d1bafc92_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第二十四条（节选）　市、区（市）人民政府应当加强文明行为促进工作基础设施的规划、建设和管理。
加强工作
-/
def check_47f0f1481999_24 : Rule := ⟨"市、区（市）人民政府", .strengthen, "文明行为促进工作基础设施的规划、建设和管理"⟩
theorem rule_47f0f1481999_24 (e : Evidence) :
    review check_47f0f1481999_24 e = .missing ↔ gap check_47f0f1481999_24 e :=
  gap_iff check_47f0f1481999_24 e
example : tests check_47f0f1481999_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第二十六条（节选）　卫生健康部门、医疗机构应当加强文明行医、文明就医宣传，
加强工作
-/
def check_47f0f1481999_26 : Rule := ⟨"卫生健康部门、医疗机构", .strengthen, "文明行医、文明就医宣传"⟩
theorem rule_47f0f1481999_26 (e : Evidence) :
    review check_47f0f1481999_26 e = .missing ↔ gap check_47f0f1481999_26 e :=
  gap_iff check_47f0f1481999_26 e
example : tests check_47f0f1481999_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第四条（节选）　市、区（市）人民政府应当加强对燃气工作的领导，
加强工作
-/
def check_82a418a2be96_4 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对燃气工作的领导"⟩
theorem rule_82a418a2be96_4 (e : Evidence) :
    review check_82a418a2be96_4 e = .missing ↔ gap check_82a418a2be96_4 e :=
  gap_iff check_82a418a2be96_4 e
example : tests check_82a418a2be96_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第八条（节选）　特种设备安全监督管理部门、电梯使用单位、维护保养单位、检验检测机构、新闻媒体和学校应当开展电梯安全知识宣传教育，
开展活动
-/
def check_89b9dfa76827_8 : Rule := ⟨"特种设备安全监督管理部门、电梯使用单位、维护保养单位、检验检测机构、新闻媒体和学校", .conduct, "电梯安全知识宣传教育"⟩
theorem rule_89b9dfa76827_8 (e : Evidence) :
    review check_89b9dfa76827_8 e = .missing ↔ gap check_89b9dfa76827_8 e :=
  gap_iff check_89b9dfa76827_8 e
example : tests check_89b9dfa76827_8 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第四十四条（节选）　市、区（市）人民政府应当加强石榴产业人才队伍建设，
加强工作
-/
def check_48e95e2d42da_44 : Rule := ⟨"市、区（市）人民政府", .strengthen, "石榴产业人才队伍建设"⟩
theorem rule_48e95e2d42da_44 (e : Evidence) :
    review check_48e95e2d42da_44 e = .missing ↔ gap check_48e95e2d42da_44 e :=
  gap_iff check_48e95e2d42da_44 e
example : tests check_48e95e2d42da_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第四条（节选）　市、区（市）人民政府应当加强对锂电产业发展促进工作的组织领导，
加强工作
-/
def check_b0b9e1d36b95_4 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对锂电产业发展促进工作的组织领导"⟩
theorem rule_b0b9e1d36b95_4 (e : Evidence) :
    review check_b0b9e1d36b95_4 e = .missing ↔ gap check_b0b9e1d36b95_4 e :=
  gap_iff check_b0b9e1d36b95_4 e
example : tests check_b0b9e1d36b95_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第三十三条（节选）　农业、畜牧部门应当加强对饮用水水源保护区内种植业和畜禽养殖业的监督管理；
加强工作
-/
def check_c4070f56d359_33 : Rule := ⟨"农业、畜牧部门", .strengthen, "对饮用水水源保护区内种植业和畜禽养殖业的监督管理"⟩
theorem rule_c4070f56d359_33 (e : Evidence) :
    review check_c4070f56d359_33 e = .missing ↔ gap check_c4070f56d359_33 e :=
  gap_iff check_c4070f56d359_33 e
example : tests check_c4070f56d359_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第三十四条（节选）　林业部门应当组织对饮用水水源保护区内的林木、花卉苗木等农药化肥施用情况进行监督管理；
组织活动
-/
def check_c4070f56d359_34 : Rule := ⟨"林业部门", .organize, "对饮用水水源保护区内的林木、花卉苗木等农药化肥施用情况进行监督管理"⟩
theorem rule_c4070f56d359_34 (e : Evidence) :
    review check_c4070f56d359_34 e = .missing ↔ gap check_c4070f56d359_34 e :=
  gap_iff check_c4070f56d359_34 e
example : tests check_c4070f56d359_34 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
