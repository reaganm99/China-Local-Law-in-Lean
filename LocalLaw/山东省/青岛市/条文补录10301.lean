import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第四十条（节选）　市、区（市）人民政府、镇人民政府（街道办事处）作出和调整涉及市场主体的行政决策时，其决策草案提交决策机关集体讨论前，应当由负责合法性审查的部门进行合法性审查，不得以征求意见等方式代替合法性审查。
义务和禁令分句分别核对
-/
def check_b9ee649dd88f_40 : Rule :=
  ⟨⟨"市、区（市）人民政府、镇人民政府（街道办事处）作出和调整涉及市场主体的行政决策时，其决策草案提交决策机关集体讨论前，", .duty, "由负责合法性审查的部门进行合法性审查"⟩, ⟨"", .ban, "以征求意见等方式代替合法性审查"⟩⟩
theorem rule_b9ee649dd88f_40 (a b : Evidence) :
    verified check_b9ee649dd88f_40.first a (review check_b9ee649dd88f_40 a b).1 ∧
    verified check_b9ee649dd88f_40.second b (review check_b9ee649dd88f_40 a b).2 :=
  verified_pair check_b9ee649dd88f_40 a b
example : tests check_b9ee649dd88f_40 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第三十条（节选）　禁止擅自改动地下空间建筑结构，禁止擅自改变地下建（构）筑物使用性质或者用途。
禁令和禁令分句分别核对
-/
def check_6ec6308781b3_30 : Rule :=
  ⟨⟨"", .ban, "擅自改动地下空间建筑结构"⟩, ⟨"", .ban, "擅自改变地下建（构）筑物使用性质或者用途"⟩⟩
theorem rule_6ec6308781b3_30 (a b : Evidence) :
    verified check_6ec6308781b3_30.first a (review check_6ec6308781b3_30 a b).1 ∧
    verified check_6ec6308781b3_30.second b (review check_6ec6308781b3_30 a b).2 :=
  verified_pair check_6ec6308781b3_30 a b
example : tests check_6ec6308781b3_30 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第四十四条（节选）　禁止在特色院落内擅自搭建建筑物、构筑物，禁止擅自打通、封堵特色院落。
禁令和禁令分句分别核对
-/
def check_f8e0212388ad_44 : Rule :=
  ⟨⟨"", .ban, "在特色院落内擅自搭建建筑物、构筑物"⟩, ⟨"", .ban, "擅自打通、封堵特色院落"⟩⟩
theorem rule_f8e0212388ad_44 (a b : Evidence) :
    verified check_f8e0212388ad_44.first a (review check_f8e0212388ad_44 a b).1 ∧
    verified check_f8e0212388ad_44.second b (review check_f8e0212388ad_44 a b).2 :=
  verified_pair check_f8e0212388ad_44 a b
example : tests check_f8e0212388ad_44 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第三十五条（节选）　夫妻一方可以持法律规定的申请材料，依法向财产登记机构申请查询另一方管理的共有财产状况，有关登记机构应当如实提供相关信息。
选项和义务分句分别核对
-/
def check_aecad8dee743_35 : Rule :=
  ⟨⟨"夫妻一方", .option, "持法律规定的申请材料，依法向财产登记机构申请查询另一方管理的共有财产状况"⟩, ⟨"有关登记机构", .duty, "如实提供相关信息"⟩⟩
theorem rule_aecad8dee743_35 (a b : Evidence) :
    verified check_aecad8dee743_35.first a (review check_aecad8dee743_35 a b).1 ∧
    verified check_aecad8dee743_35.second b (review check_aecad8dee743_35 a b).2 :=
  verified_pair check_aecad8dee743_35 a b
example : tests check_aecad8dee743_35 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第二十一条（节选）　在严格保护区域，禁止进行与保护无关的工程建设活动，禁止破坏自然地形地貌和损害生态环境的活动。
禁令和禁令分句分别核对
-/
def check_c4af96de9cfd_21 : Rule :=
  ⟨⟨"在严格保护区域，", .ban, "进行与保护无关的工程建设活动"⟩, ⟨"", .ban, "破坏自然地形地貌和损害生态环境的活动"⟩⟩
theorem rule_c4af96de9cfd_21 (a b : Evidence) :
    verified check_c4af96de9cfd_21.first a (review check_c4af96de9cfd_21 a b).1 ∧
    verified check_c4af96de9cfd_21.second b (review check_c4af96de9cfd_21 a b).2 :=
  verified_pair check_c4af96de9cfd_21 a b
example : tests check_c4af96de9cfd_21 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第七十一条（节选）　业主装饰装修房屋的，应当事先告知物业服务人；未实行物业管理的，应当告知房屋所在地居（村）民委员会。
义务和义务分句分别核对
-/
def check_8eaa158c8689_71 : Rule :=
  ⟨⟨"业主装饰装修房屋的，", .duty, "事先告知物业服务人"⟩, ⟨"未实行物业管理的，", .duty, "告知房屋所在地居（村）民委员会"⟩⟩
theorem rule_8eaa158c8689_71 (a b : Evidence) :
    verified check_8eaa158c8689_71.first a (review check_8eaa158c8689_71 a b).1 ∧
    verified check_8eaa158c8689_71.second b (review check_8eaa158c8689_71 a b).2 :=
  verified_pair check_8eaa158c8689_71 a b
example : tests check_8eaa158c8689_71 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第八条（节选）　申请举行集会、游行、示威要求解决具体问题的，主管机关可以通知有关机关或者单位同集会、游行、示威的负责人协商解决问题，并可以将申请举行的时间推迟五日。
选项和选项分句分别核对
-/
def check_17611a428358_8 : Rule :=
  ⟨⟨"申请举行集会、游行、示威要求解决具体问题的，主管机关", .option, "通知有关机关或者单位同集会、游行、示威的负责人协商解决问题"⟩, ⟨"并", .option, "将申请举行的时间推迟五日"⟩⟩
theorem rule_17611a428358_8 (a b : Evidence) :
    verified check_17611a428358_8.first a (review check_17611a428358_8 a b).1 ∧
    verified check_17611a428358_8.second b (review check_17611a428358_8 a b).2 :=
  verified_pair check_17611a428358_8 a b
example : tests check_17611a428358_8 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
