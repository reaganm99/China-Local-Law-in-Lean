import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当加强对低碳发展理念的宣传教育。
加强工作
-/
def check_ee196aaff2f9_7 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对低碳发展理念的宣传教育"⟩
theorem rule_ee196aaff2f9_7 (e : Evidence) :
    review check_ee196aaff2f9_7 e = .missing ↔ gap check_ee196aaff2f9_7 e :=
  gap_iff check_ee196aaff2f9_7 e
example : tests check_ee196aaff2f9_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第十五条（节选）　公园经营管理单位应当加强对公园内树木、花坛、绿篱、草地、水体和道路、亭、榭、坐椅等设施的管理和维护，
加强工作
-/
def check_448c2ac7e967_15 : Rule := ⟨"公园经营管理单位", .strengthen, "对公园内树木、花坛、绿篱、草地、水体和道路、亭、榭、坐椅等设施的管理和维护"⟩
theorem rule_448c2ac7e967_15 (e : Evidence) :
    review check_448c2ac7e967_15 e = .missing ↔ gap check_448c2ac7e967_15 e :=
  gap_iff check_448c2ac7e967_15 e
example : tests check_448c2ac7e967_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第二十一条（节选）　公园经营管理单位应当加强对公园大门外游客集散广场的管理，
加强工作
-/
def check_448c2ac7e967_21 : Rule := ⟨"公园经营管理单位", .strengthen, "对公园大门外游客集散广场的管理"⟩
theorem rule_448c2ac7e967_21 (e : Evidence) :
    review check_448c2ac7e967_21 e = .missing ↔ gap check_448c2ac7e967_21 e :=
  gap_iff check_448c2ac7e967_21 e
example : tests check_448c2ac7e967_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第九条（节选）　市、县（区）人民政府以及城乡规划、文化（文物）、司法行政和教育等有关部门应当加强历史文化名城保护的宣传教育，
加强工作
-/
def check_1b54e1fab548_9 : Rule := ⟨"市、县（区）人民政府以及城乡规划、文化（文物）、司法行政和教育等有关部门", .strengthen, "历史文化名城保护的宣传教育"⟩
theorem rule_1b54e1fab548_9 (e : Evidence) :
    review check_1b54e1fab548_9 e = .missing ↔ gap check_1b54e1fab548_9 e :=
  gap_iff check_1b54e1fab548_9 e
example : tests check_1b54e1fab548_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第三十一条（节选）　市、县人民政府及其城乡规划主管部门应当加强对城乡规划编制、审批、实施、修改的监督检查。
加强工作
-/
def check_452da1ed019b_31 : Rule := ⟨"市、县人民政府及其城乡规划主管部门", .strengthen, "对城乡规划编制、审批、实施、修改的监督检查"⟩
theorem rule_452da1ed019b_31 (e : Evidence) :
    review check_452da1ed019b_31 e = .missing ↔ gap check_452da1ed019b_31 e :=
  gap_iff check_452da1ed019b_31 e
example : tests check_452da1ed019b_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第六条（节选）　市、县人民政府及有关行政管理部门应当开展节约用水宣传教育，
开展活动
-/
def check_76fc65901529_6 : Rule := ⟨"市、县人民政府及有关行政管理部门", .conduct, "节约用水宣传教育"⟩
theorem rule_76fc65901529_6 (e : Evidence) :
    review check_76fc65901529_6 e = .missing ↔ gap check_76fc65901529_6 e :=
  gap_iff check_76fc65901529_6 e
example : tests check_76fc65901529_6 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第二十九条（节选）　质量技术监督主管部门应当加强对城市公共供水企业的计量监督。
加强工作
-/
def check_76fc65901529_29 : Rule := ⟨"质量技术监督主管部门", .strengthen, "对城市公共供水企业的计量监督"⟩
theorem rule_76fc65901529_29 (e : Evidence) :
    review check_76fc65901529_29 e = .missing ↔ gap check_76fc65901529_29 e :=
  gap_iff check_76fc65901529_29 e
example : tests check_76fc65901529_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第四条（节选）　市、县（区）人民政府应当加强对地下管线规划设计、建设、运行、档案信息等管理工作的组织领导，
加强工作
-/
def check_34d68d0bc6cb_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对地下管线规划设计、建设、运行、档案信息等管理工作的组织领导"⟩
theorem rule_34d68d0bc6cb_4 (e : Evidence) :
    review check_34d68d0bc6cb_4 e = .missing ↔ gap check_34d68d0bc6cb_4 e :=
  gap_iff check_34d68d0bc6cb_4 e
example : tests check_34d68d0bc6cb_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第二十九条（节选）　市人民政府应当组织城市管理、公安机关交通管理、城市管理行政执法、城乡建设、道路运输管理等部门、机构，
组织活动
-/
def check_d6e0ab594e11_29 : Rule := ⟨"市人民政府", .organize, "城市管理、公安机关交通管理、城市管理行政执法、城乡建设、道路运输管理等部门、机构"⟩
theorem rule_d6e0ab594e11_29 (e : Evidence) :
    review check_d6e0ab594e11_29 e = .missing ↔ gap check_d6e0ab594e11_29 e :=
  gap_iff check_d6e0ab594e11_29 e
example : tests check_d6e0ab594e11_29 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第四条（节选）　市、区人民政府应当加强对城市管理工作的领导和协调，
加强工作
-/
def check_9618c25b6bd6_4 : Rule := ⟨"市、区人民政府", .strengthen, "对城市管理工作的领导和协调"⟩
theorem rule_9618c25b6bd6_4 (e : Evidence) :
    review check_9618c25b6bd6_4 e = .missing ↔ gap check_9618c25b6bd6_4 e :=
  gap_iff check_9618c25b6bd6_4 e
example : tests check_9618c25b6bd6_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第三十六条（节选）　井具、照明等市政设施的产权单位应当加强对市政设施的日常巡查，
加强工作
-/
def check_9618c25b6bd6_36 : Rule := ⟨"井具、照明等市政设施的产权单位", .strengthen, "对市政设施的日常巡查"⟩
theorem rule_9618c25b6bd6_36 (e : Evidence) :
    review check_9618c25b6bd6_36 e = .missing ↔ gap check_9618c25b6bd6_36 e :=
  gap_iff check_9618c25b6bd6_36 e
example : tests check_9618c25b6bd6_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第四条（节选）　市、区（县）人民政府应当加强对本行政区域内房屋使用安全管理工作的领导，
加强工作
-/
def check_b95c3b1f5bf4_4 : Rule := ⟨"市、区（县）人民政府", .strengthen, "对本行政区域内房屋使用安全管理工作的领导"⟩
theorem rule_b95c3b1f5bf4_4 (e : Evidence) :
    review check_b95c3b1f5bf4_4 e = .missing ↔ gap check_b95c3b1f5bf4_4 e :=
  gap_iff check_b95c3b1f5bf4_4 e
example : tests check_b95c3b1f5bf4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第三十条（节选）　市、区（县）人民政府建设主管部门应当加强对房屋维修施工的监督管理。
加强工作
-/
def check_b95c3b1f5bf4_30 : Rule := ⟨"市、区（县）人民政府建设主管部门", .strengthen, "对房屋维修施工的监督管理"⟩
theorem rule_b95c3b1f5bf4_30 (e : Evidence) :
    review check_b95c3b1f5bf4_30 e = .missing ↔ gap check_b95c3b1f5bf4_30 e :=
  gap_iff check_b95c3b1f5bf4_30 e
example : tests check_b95c3b1f5bf4_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第四条（节选）　市、县（区）人民政府应当加强对数字经济发展工作的领导，
加强工作
-/
def check_807617607413_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对数字经济发展工作的领导"⟩
theorem rule_807617607413_4 (e : Evidence) :
    review check_807617607413_4 e = .missing ↔ gap check_807617607413_4 e :=
  gap_iff check_807617607413_4 e
example : tests check_807617607413_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第六十条（节选）　市、县（区）人民政府市场监督管理、版权等部门应当加强对软件著作权、数字商标、算法和数字内容等知识产权保护，
加强工作
-/
def check_807617607413_60 : Rule := ⟨"市、县（区）人民政府市场监督管理、版权等部门", .strengthen, "对软件著作权、数字商标、算法和数字内容等知识产权保护"⟩
theorem rule_807617607413_60 (e : Evidence) :
    review check_807617607413_60 e = .missing ↔ gap check_807617607413_60 e :=
  gap_iff check_807617607413_60 e
example : tests check_807617607413_60 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第二十二条（节选）　市、县（区）人民政府应当加强污水处理回用工程建设，
加强工作
-/
def check_05eb593f5e0d_22 : Rule := ⟨"市、县（区）人民政府", .strengthen, "污水处理回用工程建设"⟩
theorem rule_05eb593f5e0d_22 (e : Evidence) :
    review check_05eb593f5e0d_22 e = .missing ↔ gap check_05eb593f5e0d_22 e :=
  gap_iff check_05eb593f5e0d_22 e
example : tests check_05eb593f5e0d_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第二十三条（节选）　市、县（区）人民政府应当加强蓄水工程和洪水预报预警体系建设，
加强工作
-/
def check_05eb593f5e0d_23 : Rule := ⟨"市、县（区）人民政府", .strengthen, "蓄水工程和洪水预报预警体系建设"⟩
theorem rule_05eb593f5e0d_23 (e : Evidence) :
    review check_05eb593f5e0d_23 e = .missing ↔ gap check_05eb593f5e0d_23 e :=
  gap_iff check_05eb593f5e0d_23 e
example : tests check_05eb593f5e0d_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第三十二条（节选）　市、县（区）人民政府应当加强基层水资源管理队伍建设，
加强工作
-/
def check_05eb593f5e0d_32 : Rule := ⟨"市、县（区）人民政府", .strengthen, "基层水资源管理队伍建设"⟩
theorem rule_05eb593f5e0d_32 (e : Evidence) :
    review check_05eb593f5e0d_32 e = .missing ↔ gap check_05eb593f5e0d_32 e :=
  gap_iff check_05eb593f5e0d_32 e
example : tests check_05eb593f5e0d_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当加强燃气安全和节约用气的宣传，
加强工作
-/
def check_dfc427545f59_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "燃气安全和节约用气的宣传"⟩
theorem rule_dfc427545f59_6 (e : Evidence) :
    review check_dfc427545f59_6 e = .missing ↔ gap check_dfc427545f59_6 e :=
  gap_iff check_dfc427545f59_6 e
example : tests check_dfc427545f59_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第十八条（节选）　市、县（区）人民政府应当组织开展健康教育和健康促进活动，
组织开展活动
-/
def check_467c592e8ec3_18 : Rule := ⟨"市、县（区）人民政府", .organizeConduct, "健康教育和健康促进活动"⟩
theorem rule_467c592e8ec3_18 (e : Evidence) :
    review check_467c592e8ec3_18 e = .missing ↔ gap check_467c592e8ec3_18 e :=
  gap_iff check_467c592e8ec3_18 e
example : tests check_467c592e8ec3_18 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第六条（节选）　市、县（区）人民政府市场监督管理部门和有关部门应当加强电梯安全法律、法规宣传教育，
加强工作
-/
def check_0b990ed5de5e_6 : Rule := ⟨"市、县（区）人民政府市场监督管理部门和有关部门", .strengthen, "电梯安全法律、法规宣传教育"⟩
theorem rule_0b990ed5de5e_6 (e : Evidence) :
    review check_0b990ed5de5e_6 e = .missing ↔ gap check_0b990ed5de5e_6 e :=
  gap_iff check_0b990ed5de5e_6 e
example : tests check_0b990ed5de5e_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第七条（节选）　市以及县、区人民政府应当加强对科学技术投入工作的领导，
加强工作
-/
def check_6314b74d9d4b_7 : Rule := ⟨"市以及县、区人民政府", .strengthen, "对科学技术投入工作的领导"⟩
theorem rule_6314b74d9d4b_7 (e : Evidence) :
    review check_6314b74d9d4b_7 e = .missing ↔ gap check_6314b74d9d4b_7 e :=
  gap_iff check_6314b74d9d4b_7 e
example : tests check_6314b74d9d4b_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第二十六条（节选）　劳动、人事、工商等行政部门应当加强对就业准入制度执行情况的监督检查。
加强工作
-/
def check_d4e08f31507b_26 : Rule := ⟨"劳动、人事、工商等行政部门", .strengthen, "对就业准入制度执行情况的监督检查"⟩
theorem rule_d4e08f31507b_26 (e : Evidence) :
    review check_d4e08f31507b_26 e = .missing ↔ gap check_d4e08f31507b_26 e :=
  gap_iff check_d4e08f31507b_26 e
example : tests check_d4e08f31507b_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
