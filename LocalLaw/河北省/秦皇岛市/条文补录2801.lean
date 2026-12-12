import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第七条（节选）　市、县级人民政府及其有关部门和新闻媒体应当加强入海河流污染防治的宣传教育，
加强工作力度核对
-/
def check_81b68c1c9d14_7 : Rule := ⟨"市、县级人民政府及其有关部门和新闻媒体", .strengthen, "加强", "入海河流污染防治的宣传教育"⟩
theorem rule_81b68c1c9d14_7 (e : Evidence) :
    review check_81b68c1c9d14_7 e = .met ↔ fulfilled check_81b68c1c9d14_7 e :=
  met_iff check_81b68c1c9d14_7 e
example : tests check_81b68c1c9d14_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第二十七条（节选）　乡镇以上河湖长应当加强对责任河流管理保护工作的组织领导，
加强工作力度核对
-/
def check_81b68c1c9d14_27 : Rule := ⟨"乡镇以上河湖长", .strengthen, "加强", "对责任河流管理保护工作的组织领导"⟩
theorem rule_81b68c1c9d14_27 (e : Evidence) :
    review check_81b68c1c9d14_27 e = .met ↔ fulfilled check_81b68c1c9d14_27 e :=
  met_iff check_81b68c1c9d14_27 e
example : tests check_81b68c1c9d14_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第二十七条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_cc8a510eee99_27 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_cc8a510eee99_27 (e : Evidence) :
    review check_cc8a510eee99_27 e = .met ↔ fulfilled check_cc8a510eee99_27 e :=
  met_iff check_cc8a510eee99_27 e
example : tests check_cc8a510eee99_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第三十九条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_cc8a510eee99_39 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_cc8a510eee99_39 (e : Evidence) :
    review check_cc8a510eee99_39 e = .met ↔ fulfilled check_cc8a510eee99_39 e :=
  met_iff check_cc8a510eee99_39 e
example : tests check_cc8a510eee99_39 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第十七条（节选）　市、县（区）人民政府应当强化桃林口水库、洋河水库、石河水库等水源地保护，
加强工作力度核对
-/
def check_c2c9a1e27bee_17 : Rule := ⟨"市、县（区）人民政府", .strengthen, "强化", "桃林口水库、洋河水库、石河水库等水源地保护"⟩
theorem rule_c2c9a1e27bee_17 (e : Evidence) :
    review check_c2c9a1e27bee_17 e = .met ↔ fulfilled check_c2c9a1e27bee_17 e :=
  met_iff check_c2c9a1e27bee_17 e
example : tests check_c2c9a1e27bee_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第十三条（节选）　市、县级人民政府应当组织有关部门和单位开展城镇内涝防治工作，
组织职责核对
-/
def check_fad214dbd945_13 : Rule := ⟨"市、县级人民政府", .coordination, "组织", "有关部门和单位开展城镇内涝防治工作"⟩
theorem rule_fad214dbd945_13 (e : Evidence) :
    review check_fad214dbd945_13 e = .met ↔ fulfilled check_fad214dbd945_13 e :=
  met_iff check_fad214dbd945_13 e
example : tests check_fad214dbd945_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第二十五条（节选）　市精神文明建设委员会办公室应当组织制定不文明行为重点治理清单。
组织职责核对
-/
def check_c340d8a07de7_25 : Rule := ⟨"市精神文明建设委员会办公室", .coordination, "组织", "制定不文明行为重点治理清单"⟩
theorem rule_c340d8a07de7_25 (e : Evidence) :
    review check_c340d8a07de7_25 e = .met ↔ fulfilled check_c340d8a07de7_25 e :=
  met_iff check_c340d8a07de7_25 e
example : tests check_c340d8a07de7_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第十四条（节选）　建设单位对建设项目的海绵设施建设负责，应当组织勘察、设计、施工、监理、施工图审查机构等参与方全面落实海绵城市建设的具体内容、标准、规范。
组织职责核对
-/
def check_0b9e448314bf_14 : Rule := ⟨"建设单位对建设项目的海绵设施建设负责，", .coordination, "组织", "勘察、设计、施工、监理、施工图审查机构等参与方全面落实海绵城市建设的具体内容、标准、规范"⟩
theorem rule_0b9e448314bf_14 (e : Evidence) :
    review check_0b9e448314bf_14 e = .met ↔ fulfilled check_0b9e448314bf_14 e :=
  met_iff check_0b9e448314bf_14 e
example : tests check_0b9e448314bf_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第十五条（节选）　市、县（区）人民政府、有关部门和单位，应当加强公共卫生基础设施的规划、建设和改造，
加强工作力度核对
-/
def check_56ab34e53f30_15 : Rule := ⟨"市、县（区）人民政府、有关部门和单位，", .strengthen, "加强", "公共卫生基础设施的规划、建设和改造"⟩
theorem rule_56ab34e53f30_15 (e : Evidence) :
    review check_56ab34e53f30_15 e = .met ↔ fulfilled check_56ab34e53f30_15 e :=
  met_iff check_56ab34e53f30_15 e
example : tests check_56ab34e53f30_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第七条（节选）　街道办事处、乡（镇）人民政府应当强化属地管理责任，
加强工作力度核对
-/
def check_a896823fe225_7 : Rule := ⟨"街道办事处、乡（镇）人民政府", .strengthen, "强化", "属地管理责任"⟩
theorem rule_a896823fe225_7 (e : Evidence) :
    review check_a896823fe225_7 e = .met ↔ fulfilled check_a896823fe225_7 e :=
  met_iff check_a896823fe225_7 e
example : tests check_a896823fe225_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第五十三条（节选）　市、县（区）人民政府组织老旧住宅小区改造提升，应当统筹规划、合理布局物业管理设施，
统筹职责核对
-/
def check_a896823fe225_53 : Rule := ⟨"市、县（区）人民政府组织老旧住宅小区改造提升，", .coordination, "统筹", "规划、合理布局物业管理设施"⟩
theorem rule_a896823fe225_53 (e : Evidence) :
    review check_a896823fe225_53 e = .met ↔ fulfilled check_a896823fe225_53 e :=
  met_iff check_a896823fe225_53 e
example : tests check_a896823fe225_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第十九条（节选）　市、县（区）人民政府应当推进国家地理标志证明商标和集体商标的申请、推广和管理工作。
推进职责核对
-/
def check_f0eaa9326ff2_19 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "国家地理标志证明商标和集体商标的申请、推广和管理工作"⟩
theorem rule_f0eaa9326ff2_19 (e : Evidence) :
    review check_f0eaa9326ff2_19 e = .met ↔ fulfilled check_f0eaa9326ff2_19 e :=
  met_iff check_f0eaa9326ff2_19 e
example : tests check_f0eaa9326ff2_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
