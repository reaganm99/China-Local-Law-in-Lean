import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第三十三条（节选）　市、县级人民政府应当组织建设、自然资源和规划、文物等相关部门建立历史文化名城、名镇、名村和传统村落的动态监测信息系统，
组织活动
-/
def check_35a9ae37604f_33 : Rule := ⟨"市、县级人民政府", .organize, "建设、自然资源和规划、文物等相关部门建立历史文化名城、名镇、名村和传统村落的动态监测信息系统"⟩
theorem rule_35a9ae37604f_33 (e : Evidence) :
    review check_35a9ae37604f_33 e = .missing ↔ gap check_35a9ae37604f_33 e :=
  gap_iff check_35a9ae37604f_33 e
example : tests check_35a9ae37604f_33 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第十二条（节选）　独立工矿区、农场、林场等单位应当组织编制所在地总体规划、控制性详细规划，
组织活动
-/
def check_9bed9089730c_12 : Rule := ⟨"独立工矿区、农场、林场等单位", .organize, "编制所在地总体规划、控制性详细规划"⟩
theorem rule_9bed9089730c_12 (e : Evidence) :
    review check_9bed9089730c_12 e = .missing ↔ gap check_9bed9089730c_12 e :=
  gap_iff check_9bed9089730c_12 e
example : tests check_9bed9089730c_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当加强雨水管网、泵站、河渠水系、新开河道以及雨水调蓄、超标雨水径流排放等设施的建设和改造，
加强工作
-/
def check_b6fa0ff1c522_23 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "雨水管网、泵站、河渠水系、新开河道以及雨水调蓄、超标雨水径流排放等设施的建设和改造"⟩
theorem rule_b6fa0ff1c522_23 (e : Evidence) :
    review check_b6fa0ff1c522_23 e = .missing ↔ gap check_b6fa0ff1c522_23 e :=
  gap_iff check_b6fa0ff1c522_23 e
example : tests check_b6fa0ff1c522_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第四十一条（节选）　市、县级人民政府应当加强有关财政资金的统筹利用，
加强工作
-/
def check_6e7ba13f4f1d_41 : Rule := ⟨"市、县级人民政府", .strengthen, "有关财政资金的统筹利用"⟩
theorem rule_6e7ba13f4f1d_41 (e : Evidence) :
    review check_6e7ba13f4f1d_41 e = .missing ↔ gap check_6e7ba13f4f1d_41 e :=
  gap_iff check_6e7ba13f4f1d_41 e
example : tests check_6e7ba13f4f1d_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第十八条（节选）　乡（镇）人民政府应当加强对村庄建设的监督管理，
加强工作
-/
def check_77217e2e99d3_18 : Rule := ⟨"乡（镇）人民政府", .strengthen, "对村庄建设的监督管理"⟩
theorem rule_77217e2e99d3_18 (e : Evidence) :
    review check_77217e2e99d3_18 e = .missing ↔ gap check_77217e2e99d3_18 e :=
  gap_iff check_77217e2e99d3_18 e
example : tests check_77217e2e99d3_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第五条（节选）　市、县级人民政府应当加强对燃气工作的领导，
加强工作
-/
def check_d2e797ab5d2c_5 : Rule := ⟨"市、县级人民政府", .strengthen, "对燃气工作的领导"⟩
theorem rule_d2e797ab5d2c_5 (e : Evidence) :
    review check_d2e797ab5d2c_5 e = .missing ↔ gap check_d2e797ab5d2c_5 e :=
  gap_iff check_d2e797ab5d2c_5 e
example : tests check_d2e797ab5d2c_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第五十一条（节选）　市、县级人民政府及相关部门应当加强对破坏燃气设施和盗窃燃气等违法行为的监管，
加强工作
-/
def check_d2e797ab5d2c_51 : Rule := ⟨"市、县级人民政府及相关部门", .strengthen, "对破坏燃气设施和盗窃燃气等违法行为的监管"⟩
theorem rule_d2e797ab5d2c_51 (e : Evidence) :
    review check_d2e797ab5d2c_51 e = .missing ↔ gap check_d2e797ab5d2c_51 e :=
  gap_iff check_d2e797ab5d2c_51 e
example : tests check_d2e797ab5d2c_51 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第四条（节选）　市、县级人民政府应当加强爱国卫生信息化建设，
加强工作
-/
def check_6106e8ddad70_4 : Rule := ⟨"市、县级人民政府", .strengthen, "爱国卫生信息化建设"⟩
theorem rule_6106e8ddad70_4 (e : Evidence) :
    review check_6106e8ddad70_4 e = .missing ↔ gap check_6106e8ddad70_4 e :=
  gap_iff check_6106e8ddad70_4 e
example : tests check_6106e8ddad70_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第十三条（节选）　市、县、乡级人民政府应当组织开展卫生创建工作，
组织开展活动
-/
def check_6106e8ddad70_13 : Rule := ⟨"市、县、乡级人民政府", .organizeConduct, "卫生创建工作"⟩
theorem rule_6106e8ddad70_13 (e : Evidence) :
    review check_6106e8ddad70_13 e = .missing ↔ gap check_6106e8ddad70_13 e :=
  gap_iff check_6106e8ddad70_13 e
example : tests check_6106e8ddad70_13 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第十七条（节选）　市、县、乡级人民政府及相关部门应当加强城乡生活垃圾和污水处理设施建设，
加强工作
-/
def check_6106e8ddad70_17 : Rule := ⟨"市、县、乡级人民政府及相关部门", .strengthen, "城乡生活垃圾和污水处理设施建设"⟩
theorem rule_6106e8ddad70_17 (e : Evidence) :
    review check_6106e8ddad70_17 e = .missing ↔ gap check_6106e8ddad70_17 e :=
  gap_iff check_6106e8ddad70_17 e
example : tests check_6106e8ddad70_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第二十七条（节选）　市、县级人民政府及相关部门应当加强见义勇为英雄模范事迹宣传，
加强工作
-/
def check_4c1e339b97ca_27 : Rule := ⟨"市、县级人民政府及相关部门", .strengthen, "见义勇为英雄模范事迹宣传"⟩
theorem rule_4c1e339b97ca_27 (e : Evidence) :
    review check_4c1e339b97ca_27 e = .missing ↔ gap check_4c1e339b97ca_27 e :=
  gap_iff check_4c1e339b97ca_27 e
example : tests check_4c1e339b97ca_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第二十条（节选）　市和县（市）、区人民政府应当组织水行政主管部门和其他有关部门根据防洪规划，
组织活动
-/
def check_2870ed6439a8_20 : Rule := ⟨"市和县（市）、区人民政府", .organize, "水行政主管部门和其他有关部门根据防洪规划"⟩
theorem rule_2870ed6439a8_20 (e : Evidence) :
    review check_2870ed6439a8_20 e = .missing ↔ gap check_2870ed6439a8_20 e :=
  gap_iff check_2870ed6439a8_20 e
example : tests check_2870ed6439a8_20 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
