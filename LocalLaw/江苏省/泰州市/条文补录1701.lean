import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第三十八条（节选）　市、县级市（区）人民政府应当加强建设生态环境优美、城市文明有序、社会平安稳定、公共服务完善，
加强工作
-/
def check_b18b82cdcd80_38 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "建设生态环境优美、城市文明有序、社会平安稳定、公共服务完善"⟩
theorem rule_b18b82cdcd80_38 (e : Evidence) :
    review check_b18b82cdcd80_38 e = .missing ↔ gap check_b18b82cdcd80_38 e :=
  gap_iff check_b18b82cdcd80_38 e
example : tests check_b18b82cdcd80_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第二十六条（节选）　市、县级市（区）人民政府及其有关部门应当加强全民健身文化建设，
加强工作
-/
def check_213cdfb1590b_26 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", .strengthen, "全民健身文化建设"⟩
theorem rule_213cdfb1590b_26 (e : Evidence) :
    review check_213cdfb1590b_26 e = .missing ↔ gap check_213cdfb1590b_26 e :=
  gap_iff check_213cdfb1590b_26 e
example : tests check_213cdfb1590b_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第六十八条（节选）　常务委员会应当加强基层立法联系点建设，
加强工作
-/
def check_d069e9d7b926_68 : Rule := ⟨"常务委员会", .strengthen, "基层立法联系点建设"⟩
theorem rule_d069e9d7b926_68 (e : Evidence) :
    review check_d069e9d7b926_68 e = .missing ↔ gap check_d069e9d7b926_68 e :=
  gap_iff check_d069e9d7b926_68 e
example : tests check_d069e9d7b926_68 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第五条（节选）　市和兴化市、海陵区、姜堰区人民政府应当加强对垛田保护工作的领导和统筹协调，
加强工作
-/
def check_3da8cfe813da_5 : Rule := ⟨"市和兴化市、海陵区、姜堰区人民政府", .strengthen, "对垛田保护工作的领导和统筹协调"⟩
theorem rule_3da8cfe813da_5 (e : Evidence) :
    review check_3da8cfe813da_5 e = .missing ↔ gap check_3da8cfe813da_5 e :=
  gap_iff check_3da8cfe813da_5 e
example : tests check_3da8cfe813da_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第九条（节选）　市标准化行政主管部门应当组织开展立项论证，
组织开展活动
-/
def check_8b345bf64c37_9 : Rule := ⟨"市标准化行政主管部门", .organizeConduct, "立项论证"⟩
theorem rule_8b345bf64c37_9 (e : Evidence) :
    review check_8b345bf64c37_9 e = .missing ↔ gap check_8b345bf64c37_9 e :=
  gap_iff check_8b345bf64c37_9 e
example : tests check_8b345bf64c37_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第九条（节选）　市、县级市（区）人民政府应当加强饮（备）用水源地的水质保护工作，
加强工作
-/
def check_91529792f64c_9 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "饮（备）用水源地的水质保护工作"⟩
theorem rule_91529792f64c_9 (e : Evidence) :
    review check_91529792f64c_9 e = .missing ↔ gap check_91529792f64c_9 e :=
  gap_iff check_91529792f64c_9 e
example : tests check_91529792f64c_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第二十七条（节选）　县级市（区）人民政府应当加强乡级以上河道的护坡、护岸管理工作，
加强工作
-/
def check_91529792f64c_27 : Rule := ⟨"县级市（区）人民政府", .strengthen, "乡级以上河道的护坡、护岸管理工作"⟩
theorem rule_91529792f64c_27 (e : Evidence) :
    review check_91529792f64c_27 e = .missing ↔ gap check_91529792f64c_27 e :=
  gap_iff check_91529792f64c_27 e
example : tests check_91529792f64c_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第十五条（节选）　公共交通的运营单位应当加强对员工的消防安全培训，
加强工作
-/
def check_4aaa91f4290a_15 : Rule := ⟨"公共交通的运营单位", .strengthen, "对员工的消防安全培训"⟩
theorem rule_4aaa91f4290a_15 (e : Evidence) :
    review check_4aaa91f4290a_15 e = .missing ↔ gap check_4aaa91f4290a_15 e :=
  gap_iff check_4aaa91f4290a_15 e
example : tests check_4aaa91f4290a_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对献血工作的领导，
加强工作
-/
def check_75d69d44958f_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对献血工作的领导"⟩
theorem rule_75d69d44958f_4 (e : Evidence) :
    review check_75d69d44958f_4 e = .missing ↔ gap check_75d69d44958f_4 e :=
  gap_iff check_75d69d44958f_4 e
example : tests check_75d69d44958f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第十四条（节选）　电力企业应当加强电力设施保护工作，
加强工作
-/
def check_60f694c8ea35_14 : Rule := ⟨"电力企业", .strengthen, "电力设施保护工作"⟩
theorem rule_60f694c8ea35_14 (e : Evidence) :
    review check_60f694c8ea35_14 e = .missing ↔ gap check_60f694c8ea35_14 e :=
  gap_iff check_60f694c8ea35_14 e
example : tests check_60f694c8ea35_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第三条（节选）　市、县级市（区）人民政府应当加强对电梯安全管理工作的领导，
加强工作
-/
def check_1fbe2c8d7213_3 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对电梯安全管理工作的领导"⟩
theorem rule_1fbe2c8d7213_3 (e : Evidence) :
    review check_1fbe2c8d7213_3 e = .missing ↔ gap check_1fbe2c8d7213_3 e :=
  gap_iff check_1fbe2c8d7213_3 e
example : tests check_1fbe2c8d7213_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第五条（节选）　市场监督管理部门和相关部门、单位应当加强电梯安全法律、法规宣传教育，
加强工作
-/
def check_1fbe2c8d7213_5 : Rule := ⟨"市场监督管理部门和相关部门、单位", .strengthen, "电梯安全法律、法规宣传教育"⟩
theorem rule_1fbe2c8d7213_5 (e : Evidence) :
    review check_1fbe2c8d7213_5 e = .missing ↔ gap check_1fbe2c8d7213_5 e :=
  gap_iff check_1fbe2c8d7213_5 e
example : tests check_1fbe2c8d7213_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对知识产权促进和保护工作的领导，
加强工作
-/
def check_d96ca45a26fa_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对知识产权促进和保护工作的领导"⟩
theorem rule_d96ca45a26fa_4 (e : Evidence) :
    review check_d96ca45a26fa_4 e = .missing ↔ gap check_d96ca45a26fa_4 e :=
  gap_iff check_d96ca45a26fa_4 e
example : tests check_d96ca45a26fa_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第十五条（节选）　市、县级市（区）人民政府及其有关部门应当加强知识产权转化运用信息调查和状况分析，
加强工作
-/
def check_d96ca45a26fa_15 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", .strengthen, "知识产权转化运用信息调查和状况分析"⟩
theorem rule_d96ca45a26fa_15 (e : Evidence) :
    review check_d96ca45a26fa_15 e = .missing ↔ gap check_d96ca45a26fa_15 e :=
  gap_iff check_d96ca45a26fa_15 e
example : tests check_d96ca45a26fa_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对绿化工作的领导，
加强工作
-/
def check_737f61e9ffd7_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对绿化工作的领导"⟩
theorem rule_737f61e9ffd7_4 (e : Evidence) :
    review check_737f61e9ffd7_4 e = .missing ↔ gap check_737f61e9ffd7_4 e :=
  gap_iff check_737f61e9ffd7_4 e
example : tests check_737f61e9ffd7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
