import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第五十三条（节选）　市、县（区）人民政府应当加强国际一流旅游城市建设专业技术人才引进和服务保障工作，
加强工作
-/
def check_c2c9a1e27bee_53 : Rule := ⟨"市、县（区）人民政府", .strengthen, "国际一流旅游城市建设专业技术人才引进和服务保障工作"⟩
theorem rule_c2c9a1e27bee_53 (e : Evidence) :
    review check_c2c9a1e27bee_53 e = .missing ↔ gap check_c2c9a1e27bee_53 e :=
  gap_iff check_c2c9a1e27bee_53 e
example : tests check_c2c9a1e27bee_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第三条（节选）　市、县级人民政府应当加强对城镇排水与污水处理工作的领导，
加强工作
-/
def check_fad214dbd945_3 : Rule := ⟨"市、县级人民政府", .strengthen, "对城镇排水与污水处理工作的领导"⟩
theorem rule_fad214dbd945_3 (e : Evidence) :
    review check_fad214dbd945_3 e = .missing ↔ gap check_fad214dbd945_3 e :=
  gap_iff check_fad214dbd945_3 e
example : tests check_fad214dbd945_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第六条（节选）　市、县级人民政府城镇排水与污水处理主管部门应当加强城镇排水与污水处理、内涝防治知识宣传，
加强工作
-/
def check_fad214dbd945_6 : Rule := ⟨"市、县级人民政府城镇排水与污水处理主管部门", .strengthen, "城镇排水与污水处理、内涝防治知识宣传"⟩
theorem rule_fad214dbd945_6 (e : Evidence) :
    review check_fad214dbd945_6 e = .missing ↔ gap check_fad214dbd945_6 e :=
  gap_iff check_fad214dbd945_6 e
example : tests check_fad214dbd945_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第十九条（节选）　市和县、区人民政府海水浴场主管部门和有关部门应当加强海水浴场开放期间的日常监督管理工作。
加强工作
-/
def check_89e5066661fc_19 : Rule := ⟨"市和县、区人民政府海水浴场主管部门和有关部门", .strengthen, "海水浴场开放期间的日常监督管理工作"⟩
theorem rule_89e5066661fc_19 (e : Evidence) :
    review check_89e5066661fc_19 e = .missing ↔ gap check_89e5066661fc_19 e :=
  gap_iff check_89e5066661fc_19 e
example : tests check_89e5066661fc_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第四条（节选）　市、县（区）人民政府应当加强对爱国卫生工作的领导，
加强工作
-/
def check_56ab34e53f30_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对爱国卫生工作的领导"⟩
theorem rule_56ab34e53f30_4 (e : Evidence) :
    review check_56ab34e53f30_4 e = .missing ↔ gap check_56ab34e53f30_4 e :=
  gap_iff check_56ab34e53f30_4 e
example : tests check_56ab34e53f30_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第六条（节选）　文物主管部门以及新闻出版、广播电视、教育等部门应当开展长城保护宣传教育活动，
开展活动
-/
def check_c9e49466a76d_6 : Rule := ⟨"文物主管部门以及新闻出版、广播电视、教育等部门", .conduct, "长城保护宣传教育活动"⟩
theorem rule_c9e49466a76d_6 (e : Evidence) :
    review check_c9e49466a76d_6 e = .missing ↔ gap check_c9e49466a76d_6 e :=
  gap_iff check_c9e49466a76d_6 e
example : tests check_c9e49466a76d_6 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第十条（节选）　市、县级人民政府应当组织开展餐厨废弃物相关知识宣传教育。
组织开展活动
-/
def check_20ee58507ca0_10 : Rule := ⟨"市、县级人民政府", .organizeConduct, "餐厨废弃物相关知识宣传教育"⟩
theorem rule_20ee58507ca0_10 (e : Evidence) :
    review check_20ee58507ca0_10 e = .missing ↔ gap check_20ee58507ca0_10 e :=
  gap_iff check_20ee58507ca0_10 e
example : tests check_20ee58507ca0_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
