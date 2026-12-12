import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第六十一条（节选）　常务委员会应当加强基层立法联系点建设，
加强工作
-/
def check_b1817d99a17d_61 : Rule := ⟨"常务委员会", .strengthen, "基层立法联系点建设"⟩
theorem rule_b1817d99a17d_61 (e : Evidence) :
    review check_b1817d99a17d_61 e = .missing ↔ gap check_b1817d99a17d_61 e :=
  gap_iff check_b1817d99a17d_61 e
example : tests check_b1817d99a17d_61 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第六十四条（节选）　常务委员会、专门委员会和常务委员会工作机构应当加强立法全过程宣传工作，
加强工作
-/
def check_b1817d99a17d_64 : Rule := ⟨"常务委员会、专门委员会和常务委员会工作机构", .strengthen, "立法全过程宣传工作"⟩
theorem rule_b1817d99a17d_64 (e : Evidence) :
    review check_b1817d99a17d_64 e = .missing ↔ gap check_b1817d99a17d_64 e :=
  gap_iff check_b1817d99a17d_64 e
example : tests check_b1817d99a17d_64 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第五条（节选）　市、县（区）人民政府应当组织开展全民义务植树活动和群众性绿化工作。
组织开展活动
-/
def check_31bf17b1427c_5 : Rule := ⟨"市、县（区）人民政府", .organizeConduct, "全民义务植树活动和群众性绿化工作"⟩
theorem rule_31bf17b1427c_5 (e : Evidence) :
    review check_31bf17b1427c_5 e = .missing ↔ gap check_31bf17b1427c_5 e :=
  gap_iff check_31bf17b1427c_5 e
example : tests check_31bf17b1427c_5 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第二十三条（节选）　居民社区、居住小区物业服务企业或其他服务管理者应当加强对物业服务和管理区域的安全巡查、卫生保洁，
加强工作
-/
def check_e4ea37d0610d_23 : Rule := ⟨"居民社区、居住小区物业服务企业或其他服务管理者", .strengthen, "对物业服务和管理区域的安全巡查、卫生保洁"⟩
theorem rule_e4ea37d0610d_23 (e : Evidence) :
    review check_e4ea37d0610d_23 e = .missing ↔ gap check_e4ea37d0610d_23 e :=
  gap_iff check_e4ea37d0610d_23 e
example : tests check_e4ea37d0610d_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第四条（节选）　市、县（区）人民政府应当加强对本行政区域内河道采砂管理工作的领导，
加强工作
-/
def check_0bb8b763f17f_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域内河道采砂管理工作的领导"⟩
theorem rule_0bb8b763f17f_4 (e : Evidence) :
    review check_0bb8b763f17f_4 e = .missing ↔ gap check_0bb8b763f17f_4 e :=
  gap_iff check_0bb8b763f17f_4 e
example : tests check_0bb8b763f17f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第二十六条（节选）　市、县（区）人民政府水行政主管部门应当加强许可采区事中事后监管，
加强工作
-/
def check_0bb8b763f17f_26 : Rule := ⟨"市、县（区）人民政府水行政主管部门", .strengthen, "许可采区事中事后监管"⟩
theorem rule_0bb8b763f17f_26 (e : Evidence) :
    review check_0bb8b763f17f_26 e = .missing ↔ gap check_0bb8b763f17f_26 e :=
  gap_iff check_0bb8b763f17f_26 e
example : tests check_0bb8b763f17f_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第二十八条（节选）　市、县（区）人民政府及其有关部门和单位应当加强红色资源的宣传推广和研究，
加强工作
-/
def check_4524668c2df9_28 : Rule := ⟨"市、县（区）人民政府及其有关部门和单位", .strengthen, "红色资源的宣传推广和研究"⟩
theorem rule_4524668c2df9_28 (e : Evidence) :
    review check_4524668c2df9_28 e = .missing ↔ gap check_4524668c2df9_28 e :=
  gap_iff check_4524668c2df9_28 e
example : tests check_4524668c2df9_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第四条（节选）　市、芒康县人民政府应当加强对芒康盐井古盐田保护工作的组织和领导，
加强工作
-/
def check_32a775fc5d39_4 : Rule := ⟨"市、芒康县人民政府", .strengthen, "对芒康盐井古盐田保护工作的组织和领导"⟩
theorem rule_32a775fc5d39_4 (e : Evidence) :
    review check_32a775fc5d39_4 e = .missing ↔ gap check_32a775fc5d39_4 e :=
  gap_iff check_32a775fc5d39_4 e
example : tests check_32a775fc5d39_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第二十六条（节选）　市、县（区）人民政府应当组织编制饮用水安全突发事件应急预案，
组织活动
-/
def check_a12d7e6b2700_26 : Rule := ⟨"市、县（区）人民政府", .organize, "编制饮用水安全突发事件应急预案"⟩
theorem rule_a12d7e6b2700_26 (e : Evidence) :
    review check_a12d7e6b2700_26 e = .missing ↔ gap check_a12d7e6b2700_26 e :=
  gap_iff check_a12d7e6b2700_26 e
example : tests check_a12d7e6b2700_26 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
