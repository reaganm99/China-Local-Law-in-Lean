import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第十五条（节选）　市、县（市、区）人民政府应当组织公安交管、城市管理等部门，
组织活动
-/
def check_566527715ce2_15 : Rule := ⟨"市、县（市、区）人民政府", .organize, "公安交管、城市管理等部门"⟩
theorem rule_566527715ce2_15 (e : Evidence) :
    review check_566527715ce2_15 e = .missing ↔ gap check_566527715ce2_15 e :=
  gap_iff check_566527715ce2_15 e
example : tests check_566527715ce2_15 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第二十五条（节选）　市场监管部门应当加强监督管理。
加强工作
-/
def check_566527715ce2_25 : Rule := ⟨"市场监管部门", .strengthen, "监督管理"⟩
theorem rule_566527715ce2_25 (e : Evidence) :
    review check_566527715ce2_25 e = .missing ↔ gap check_566527715ce2_25 e :=
  gap_iff check_566527715ce2_25 e
example : tests check_566527715ce2_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第七条（节选）　国家机关、社会团体、企事业单位和其他组织应当加强城乡容貌和环境卫生治理宣传教育，
加强工作
-/
def check_0ed34c737008_7 : Rule := ⟨"国家机关、社会团体、企事业单位和其他组织", .strengthen, "城乡容貌和环境卫生治理宣传教育"⟩
theorem rule_0ed34c737008_7 (e : Evidence) :
    review check_0ed34c737008_7 e = .missing ↔ gap check_0ed34c737008_7 e :=
  gap_iff check_0ed34c737008_7 e
example : tests check_0ed34c737008_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第二十条（节选）　市、县级人民政府城市绿化、市政管理部门应当加强城市园林绿地、景观湖泊、花坛树坑等设施及城市绿道的管护，
加强工作
-/
def check_0ed34c737008_20 : Rule := ⟨"市、县级人民政府城市绿化、市政管理部门", .strengthen, "城市园林绿地、景观湖泊、花坛树坑等设施及城市绿道的管护"⟩
theorem rule_0ed34c737008_20 (e : Evidence) :
    review check_0ed34c737008_20 e = .missing ↔ gap check_0ed34c737008_20 e :=
  gap_iff check_0ed34c737008_20 e
example : tests check_0ed34c737008_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第九条（节选）　国家机关、企事业单位、社会组织应当开展文明行为公益宣传。
开展活动
-/
def check_04fb399c6b68_9 : Rule := ⟨"国家机关、企事业单位、社会组织", .conduct, "文明行为公益宣传"⟩
theorem rule_04fb399c6b68_9 (e : Evidence) :
    review check_04fb399c6b68_9 e = .missing ↔ gap check_04fb399c6b68_9 e :=
  gap_iff check_04fb399c6b68_9 e
example : tests check_04fb399c6b68_9 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第二十三条（节选）　市、县级人民政府应当加强城乡基础设施、公共服务设施和无障碍设施的规划建设和改造，
加强工作
-/
def check_04fb399c6b68_23 : Rule := ⟨"市、县级人民政府", .strengthen, "城乡基础设施、公共服务设施和无障碍设施的规划建设和改造"⟩
theorem rule_04fb399c6b68_23 (e : Evidence) :
    review check_04fb399c6b68_23 e = .missing ↔ gap check_04fb399c6b68_23 e :=
  gap_iff check_04fb399c6b68_23 e
example : tests check_04fb399c6b68_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第五十五条（节选）　乡镇人民政府应当加强村庄建设日常检查，
加强工作
-/
def check_d03d68c0bed9_55 : Rule := ⟨"乡镇人民政府", .strengthen, "村庄建设日常检查"⟩
theorem rule_d03d68c0bed9_55 (e : Evidence) :
    review check_d03d68c0bed9_55 e = .missing ↔ gap check_d03d68c0bed9_55 e :=
  gap_iff check_d03d68c0bed9_55 e
example : tests check_d03d68c0bed9_55 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第七条（节选）　市、县级人民政府及其有关部门应当加强对海绵城市建设管理工作的宣传，
加强工作
-/
def check_437c84a13893_7 : Rule := ⟨"市、县级人民政府及其有关部门", .strengthen, "对海绵城市建设管理工作的宣传"⟩
theorem rule_437c84a13893_7 (e : Evidence) :
    review check_437c84a13893_7 e = .missing ↔ gap check_437c84a13893_7 e :=
  gap_iff check_437c84a13893_7 e
example : tests check_437c84a13893_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第五条（节选）　市、清水河流域县（区）人民政府应当加强对清水河流域保护工作的组织领导，
加强工作
-/
def check_53c37b4b4f46_5 : Rule := ⟨"市、清水河流域县（区）人民政府", .strengthen, "对清水河流域保护工作的组织领导"⟩
theorem rule_53c37b4b4f46_5 (e : Evidence) :
    review check_53c37b4b4f46_5 e = .missing ↔ gap check_53c37b4b4f46_5 e :=
  gap_iff check_53c37b4b4f46_5 e
example : tests check_53c37b4b4f46_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第十五条（节选）　市、清水河流域县（区）人民政府及其有关部门应当加强农业面源污染防治，
加强工作
-/
def check_53c37b4b4f46_15 : Rule := ⟨"市、清水河流域县（区）人民政府及其有关部门", .strengthen, "农业面源污染防治"⟩
theorem rule_53c37b4b4f46_15 (e : Evidence) :
    review check_53c37b4b4f46_15 e = .missing ↔ gap check_53c37b4b4f46_15 e :=
  gap_iff check_53c37b4b4f46_15 e
example : tests check_53c37b4b4f46_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第十七条（节选）　市、清水河流域县（区）人民政府应当加强城乡污水集中处理设施、固体废物处置设施的建设和运行维护，
加强工作
-/
def check_53c37b4b4f46_17 : Rule := ⟨"市、清水河流域县（区）人民政府", .strengthen, "城乡污水集中处理设施、固体废物处置设施的建设和运行维护"⟩
theorem rule_53c37b4b4f46_17 (e : Evidence) :
    review check_53c37b4b4f46_17 e = .missing ↔ gap check_53c37b4b4f46_17 e :=
  gap_iff check_53c37b4b4f46_17 e
example : tests check_53c37b4b4f46_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第三十三条（节选）　市、县级人民政府应当加强红色文化宣传教育，
加强工作
-/
def check_7dbe70dc532a_33 : Rule := ⟨"市、县级人民政府", .strengthen, "红色文化宣传教育"⟩
theorem rule_7dbe70dc532a_33 (e : Evidence) :
    review check_7dbe70dc532a_33 e = .missing ↔ gap check_7dbe70dc532a_33 e :=
  gap_iff check_7dbe70dc532a_33 e
example : tests check_7dbe70dc532a_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
