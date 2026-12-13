import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第十条（节选）　企业事业单位和区域性、行业性组织的人民调解委员会委员，可以由单位和组织内的群众选举产生，也可以由单位和组织聘任。
选项和选项分句分别核对
-/
def check_619a5241e8c3_10 : Rule :=
  ⟨⟨"企业事业单位和区域性、行业性组织的人民调解委员会委员，", .option, "由单位和组织内的群众选举产生"⟩, ⟨"也", .option, "由单位和组织聘任"⟩⟩
theorem rule_619a5241e8c3_10 (a b : Evidence) :
    verified check_619a5241e8c3_10.first a (review check_619a5241e8c3_10 a b).1 ∧
    verified check_619a5241e8c3_10.second b (review check_619a5241e8c3_10 a b).2 :=
  verified_pair check_619a5241e8c3_10 a b
example : tests check_619a5241e8c3_10 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文节选
第十七条（节选）　禁止侵占、损毁人防工程及其设施，禁止覆盖和破坏人防工程水准点、导线点等测量标志。
禁令和禁令分句分别核对
-/
def check_c198bf5948d9_17 : Rule :=
  ⟨⟨"", .ban, "侵占、损毁人防工程及其设施"⟩, ⟨"", .ban, "覆盖和破坏人防工程水准点、导线点等测量标志"⟩⟩
theorem rule_c198bf5948d9_17 (a b : Evidence) :
    verified check_c198bf5948d9_17.first a (review check_c198bf5948d9_17 a b).1 ∧
    verified check_c198bf5948d9_17.second b (review check_c198bf5948d9_17 a b).2 :=
  verified_pair check_c198bf5948d9_17 a b
example : tests check_c198bf5948d9_17 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第五十五条（节选）　有关专门委员会和法制工作机构可以对报送备案的规章进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_01f462d4213f_55 : Rule :=
  ⟨⟨"有关专门委员会和法制工作机构", .option, "对报送备案的规章进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_01f462d4213f_55 (a b : Evidence) :
    verified check_01f462d4213f_55.first a (review check_01f462d4213f_55 a b).1 ∧
    verified check_01f462d4213f_55.second b (review check_01f462d4213f_55 a b).2 :=
  verified_pair check_01f462d4213f_55 a b
example : tests check_01f462d4213f_55 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第二十一条（节选）　建筑施工单位应当保证施工现场有专人负责用水管理，禁止施工现场管网设备跑、冒、滴、漏和长流水。
义务和禁令分句分别核对
-/
def check_09ed195d39de_21 : Rule :=
  ⟨⟨"建筑施工单位", .duty, "保证施工现场有专人负责用水管理"⟩, ⟨"", .ban, "施工现场管网设备跑、冒、滴、漏和长流水"⟩⟩
theorem rule_09ed195d39de_21 (a b : Evidence) :
    verified check_09ed195d39de_21.first a (review check_09ed195d39de_21 a b).1 ∧
    verified check_09ed195d39de_21.second b (review check_09ed195d39de_21 a b).2 :=
  verified_pair check_09ed195d39de_21 a b
example : tests check_09ed195d39de_21 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第十七条（节选）　生态文明建设主管部门应当制定、公布本区域内落后生产技术、工艺、设备和材料的限期淘汰计划，有关单位应当按照计划完成限期淘汰。
义务和义务分句分别核对
-/
def check_870b444ca203_17 : Rule :=
  ⟨⟨"生态文明建设主管部门", .duty, "制定、公布本区域内落后生产技术、工艺、设备和材料的限期淘汰计划"⟩, ⟨"有关单位", .duty, "按照计划完成限期淘汰"⟩⟩
theorem rule_870b444ca203_17 (a b : Evidence) :
    verified check_870b444ca203_17.first a (review check_870b444ca203_17 a b).1 ∧
    verified check_870b444ca203_17.second b (review check_870b444ca203_17 a b).2 :=
  verified_pair check_870b444ca203_17 a b
example : tests check_870b444ca203_17 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文节选
第八条（节选）　变更、撤销捐献遗体或者角膜登记，应当到原登记机构办理手续，登记机构不得拒绝。
义务和禁令分句分别核对
-/
def check_9ac3a00d9317_8 : Rule :=
  ⟨⟨"变更、撤销捐献遗体或者角膜登记，", .duty, "到原登记机构办理手续"⟩, ⟨"登记机构", .ban, "拒绝"⟩⟩
theorem rule_9ac3a00d9317_8 (a b : Evidence) :
    verified check_9ac3a00d9317_8.first a (review check_9ac3a00d9317_8 a b).1 ∧
    verified check_9ac3a00d9317_8.second b (review check_9ac3a00d9317_8 a b).2 :=
  verified_pair check_9ac3a00d9317_8 a b
example : tests check_9ac3a00d9317_8 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第二十四条（节选）　科普经费、科普基金、单位或者个人捐赠用于科普事业的财物，应当用于科普事业，任何单位和个人不得截留、挪用。
义务和禁令分句分别核对
-/
def check_c61c8de13d92_24 : Rule :=
  ⟨⟨"科普经费、科普基金、单位或者个人捐赠用于科普事业的财物，", .duty, "用于科普事业"⟩, ⟨"任何单位和个人", .ban, "截留、挪用"⟩⟩
theorem rule_c61c8de13d92_24 (a b : Evidence) :
    verified check_c61c8de13d92_24.first a (review check_c61c8de13d92_24 a b).1 ∧
    verified check_c61c8de13d92_24.second b (review check_c61c8de13d92_24 a b).2 :=
  verified_pair check_c61c8de13d92_24 a b
example : tests check_c61c8de13d92_24 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文节选
第三条（节选）　上级工会组织领导下级工会组织，上级工会可以派员帮助和指导非公有制经济组织职工组建工会，任何单位和个人不得阻挠。
选项和禁令分句分别核对
-/
def check_ff41234132fb_3 : Rule :=
  ⟨⟨"上级工会组织领导下级工会组织，上级工会", .option, "派员帮助和指导非公有制经济组织职工组建工会"⟩, ⟨"任何单位和个人", .ban, "阻挠"⟩⟩
theorem rule_ff41234132fb_3 (a b : Evidence) :
    verified check_ff41234132fb_3.first a (review check_ff41234132fb_3 a b).1 ∧
    verified check_ff41234132fb_3.second b (review check_ff41234132fb_3 a b).2 :=
  verified_pair check_ff41234132fb_3 a b
example : tests check_ff41234132fb_3 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

end LocalLaw.Supplement
