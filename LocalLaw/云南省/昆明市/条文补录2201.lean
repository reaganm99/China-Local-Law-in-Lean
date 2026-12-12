import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第十条（节选）　义务教育阶段公办学校的建设主要由县（市、区）人民政府组织实施，
组织实施主体
-/
def check_2bcc2f292a39_10 : Rule := ⟨"义务教育阶段公办学校的建设主要", "县（市、区）人民政府", .organize, "组织实施", false, false⟩
theorem rule_2bcc2f292a39_10 (e : Evidence) :
    review check_2bcc2f292a39_10 e = .missing ↔ gap check_2bcc2f292a39_10 e :=
  gap_iff check_2bcc2f292a39_10 e
example : tests check_2bcc2f292a39_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第二十二条（节选）　擅自更改经批准的中小学、幼儿园建设布点、布局专项规划的，由市、县（市、区）人民政府责令限期改正，
责令改正主体
-/
def check_2bcc2f292a39_22 : Rule := ⟨"擅自更改经批准的中小学、幼儿园建设布点、布局专项规划的，", "市、县（市、区）人民政府", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_2bcc2f292a39_22 (e : Evidence) :
    review check_2bcc2f292a39_22 e = .missing ↔ gap check_2bcc2f292a39_22 e :=
  gap_iff check_2bcc2f292a39_22 e
example : tests check_2bcc2f292a39_22 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第十条（节选）　立法规划、年度立法计划审议通过后，由常务委员会办公室向社会公布，
公告发布主体
-/
def check_ad2f08168a05_10 : Rule := ⟨"立法规划、年度立法计划审议通过后，", "常务委员会办公室", .publish, "向社会公布", false, false⟩
theorem rule_ad2f08168a05_10 (e : Evidence) :
    review check_ad2f08168a05_10 e = .missing ↔ gap check_ad2f08168a05_10 e :=
  gap_iff check_ad2f08168a05_10 e
example : tests check_ad2f08168a05_10 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第六条（节选）　会议召开的日期由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_2a43a59234a9_6 : Rule := ⟨"会议召开的日期", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_2a43a59234a9_6 (e : Evidence) :
    review check_2a43a59234a9_6 e = .missing ↔ gap check_2a43a59234a9_6 e :=
  gap_iff check_2a43a59234a9_6 e
example : tests check_2a43a59234a9_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第二十七条（节选）　举行秘密会议，须经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_2a43a59234a9_27 : Rule := ⟨"举行秘密会议，须经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_2a43a59234a9_27 (e : Evidence) :
    review check_2a43a59234a9_27 e = .missing ↔ gap check_2a43a59234a9_27 e :=
  gap_iff check_2a43a59234a9_27 e
example : tests check_2a43a59234a9_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第五十二条（节选）　表决的方式由大会全体会议决定。
决定审批主体
-/
def check_2a43a59234a9_52 : Rule := ⟨"表决的方式", "大会全体会议", .decide, "决定", false, false⟩
theorem rule_2a43a59234a9_52 (e : Evidence) :
    review check_2a43a59234a9_52 e = .missing ↔ gap check_2a43a59234a9_52 e :=
  gap_iff check_2a43a59234a9_52 e
example : tests check_2a43a59234a9_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第五十八条（节选）　宣誓仪式由市人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_2a43a59234a9_58 : Rule := ⟨"宣誓仪式", "市人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_2a43a59234a9_58 (e : Evidence) :
    review check_2a43a59234a9_58 e = .missing ↔ gap check_2a43a59234a9_58 e :=
  gap_iff check_2a43a59234a9_58 e
example : tests check_2a43a59234a9_58 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第七十七条（节选）　市人民代表大会通过的报告、决议、决定，由市人民代表大会公布。
公告发布主体
-/
def check_2a43a59234a9_77 : Rule := ⟨"市人民代表大会通过的报告、决议、决定，", "市人民代表大会", .publish, "公布", false, false⟩
theorem rule_2a43a59234a9_77 (e : Evidence) :
    review check_2a43a59234a9_77 e = .missing ↔ gap check_2a43a59234a9_77 e :=
  gap_iff check_2a43a59234a9_77 e
example : tests check_2a43a59234a9_77 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第十一条（节选）　总体发展规划以及年度计划由市、县（市、区）人民政府组织编制。
组织实施主体
-/
def check_849a9b82c6da_11 : Rule := ⟨"总体发展规划以及年度计划", "市、县（市、区）人民政府", .organize, "组织编制", false, false⟩
theorem rule_849a9b82c6da_11 (e : Evidence) :
    review check_849a9b82c6da_11 e = .missing ↔ gap check_849a9b82c6da_11 e :=
  gap_iff check_849a9b82c6da_11 e
example : tests check_849a9b82c6da_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第十八条（节选）　未在总体发展规划中确定的其他专项发展规划由编制责任单位向发展和改革部门提出立项申请，
制定编制主体
-/
def check_849a9b82c6da_18 : Rule := ⟨"未在总体发展规划中确定的其他专项发展规划", "编制责任单位向发展和改革部门", .prepare, "提出立项申请", false, false⟩
theorem rule_849a9b82c6da_18 (e : Evidence) :
    review check_849a9b82c6da_18 e = .missing ↔ gap check_849a9b82c6da_18 e :=
  gap_iff check_849a9b82c6da_18 e
example : tests check_849a9b82c6da_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第二十二条（节选）　总体发展规划及年度计划由各级人民政府组织实施，
组织实施主体
-/
def check_849a9b82c6da_22 : Rule := ⟨"总体发展规划及年度计划", "各级人民政府", .organize, "组织实施", false, false⟩
theorem rule_849a9b82c6da_22 (e : Evidence) :
    review check_849a9b82c6da_22 e = .missing ↔ gap check_849a9b82c6da_22 e :=
  gap_iff check_849a9b82c6da_22 e
example : tests check_849a9b82c6da_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第十一条（节选）　县、东川区人民政府所在地的镇总体规划由县、区人民政府组织编制，
组织实施主体
-/
def check_56aa018d56cd_11 : Rule := ⟨"县、东川区人民政府所在地的镇总体规划", "县、区人民政府", .organize, "组织编制", false, false⟩
theorem rule_56aa018d56cd_11 (e : Evidence) :
    review check_56aa018d56cd_11 e = .missing ↔ gap check_56aa018d56cd_11 e :=
  gap_iff check_56aa018d56cd_11 e
example : tests check_56aa018d56cd_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第十二条（节选）　产业园区规划由各产业园区管理部门组织编制。
组织实施主体
-/
def check_56aa018d56cd_12 : Rule := ⟨"产业园区规划", "各产业园区管理部门", .organize, "组织编制", false, false⟩
theorem rule_56aa018d56cd_12 (e : Evidence) :
    review check_56aa018d56cd_12 e = .missing ↔ gap check_56aa018d56cd_12 e :=
  gap_iff check_56aa018d56cd_12 e
example : tests check_56aa018d56cd_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第十四条（节选）　其他镇的控制性详细规划，由镇人民政府组织编制，
组织实施主体
-/
def check_56aa018d56cd_14 : Rule := ⟨"其他镇的控制性详细规划，", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_56aa018d56cd_14 (e : Evidence) :
    review check_56aa018d56cd_14 e = .missing ↔ gap check_56aa018d56cd_14 e :=
  gap_iff check_56aa018d56cd_14 e
example : tests check_56aa018d56cd_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第三十七条（节选）　在昆明中心城区范围内的，由乡、镇人民政府报市城乡规划主管部门核发乡村建设规划许可证。
办理管理主体
-/
def check_56aa018d56cd_37 : Rule := ⟨"在昆明中心城区范围内的，", "乡、镇人民政府报市城乡规划主管部门", .administer, "核发乡村建设规划许可证", false, false⟩
theorem rule_56aa018d56cd_37 (e : Evidence) :
    review check_56aa018d56cd_37 e = .missing ↔ gap check_56aa018d56cd_37 e :=
  gap_iff check_56aa018d56cd_37 e
example : tests check_56aa018d56cd_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第二十条（节选）　地下管线保护方案和应急预案由工程建设单位报管线权属、使用单位备案。
办理管理主体
-/
def check_7ada2b8e38d2_20 : Rule := ⟨"地下管线保护方案和应急预案", "工程建设单位报管线权属、使用单位", .administer, "备案", false, false⟩
theorem rule_7ada2b8e38d2_20 (e : Evidence) :
    review check_7ada2b8e38d2_20 e = .missing ↔ gap check_7ada2b8e38d2_20 e :=
  gap_iff check_7ada2b8e38d2_20 e
example : tests check_7ada2b8e38d2_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第三十八条（节选）　大中型垃圾中转站、废弃物处置场由城市管理部门统一管理。
办理管理主体
-/
def check_b2c1eed80d09_38 : Rule := ⟨"大中型垃圾中转站、废弃物处置场", "城市管理部门", .administer, "统一管理", false, false⟩
theorem rule_b2c1eed80d09_38 (e : Evidence) :
    review check_b2c1eed80d09_38 e = .missing ↔ gap check_b2c1eed80d09_38 e :=
  gap_iff check_b2c1eed80d09_38 e
example : tests check_b2c1eed80d09_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第十五条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_07a174633bef_15 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_07a174633bef_15 (e : Evidence) :
    review check_07a174633bef_15 e = .missing ↔ gap check_07a174633bef_15 e :=
  gap_iff check_07a174633bef_15 e
example : tests check_07a174633bef_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第四十一条（节选）　再生水的价格应与自来水价格保持适当差价，按低于自来水价格的一定比例确定，具体的价格标准由价格主管部门制定。
制定编制主体
-/
def check_07a174633bef_41 : Rule := ⟨"再生水的价格应与自来水价格保持适当差价，按低于自来水价格的一定比例确定，具体的价格标准", "价格主管部门", .prepare, "制定", false, false⟩
theorem rule_07a174633bef_41 (e : Evidence) :
    review check_07a174633bef_41 e = .missing ↔ gap check_07a174633bef_41 e :=
  gap_iff check_07a174633bef_41 e
example : tests check_07a174633bef_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第三十条（节选）　乘客守则由市交通运输行政管理部门制定并公布。
制定编制主体
-/
def check_9fe057337e06_30 : Rule := ⟨"乘客守则", "市交通运输行政管理部门", .prepare, "制定并公布", false, false⟩
theorem rule_9fe057337e06_30 (e : Evidence) :
    review check_9fe057337e06_30 e = .missing ↔ gap check_9fe057337e06_30 e :=
  gap_iff check_9fe057337e06_30 e
example : tests check_9fe057337e06_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第十二条（节选）　保修期内出现的工程质量问题，由建设单位负责保修。
办理管理主体
-/
def check_683f3652a228_12 : Rule := ⟨"保修期内出现的工程质量问题，", "建设单位", .administer, "负责保修", false, false⟩
theorem rule_683f3652a228_12 (e : Evidence) :
    review check_683f3652a228_12 e = .missing ↔ gap check_683f3652a228_12 e :=
  gap_iff check_683f3652a228_12 e
example : tests check_683f3652a228_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第十七条（节选）　政府投资建设的城市道路，按照分级管理的原则，由城市道路行政主管部门负责组织实施养护和维修。
办理管理主体
-/
def check_683f3652a228_17 : Rule := ⟨"政府投资建设的城市道路，按照分级管理的原则，", "城市道路行政主管部门", .administer, "负责组织实施养护和维修", false, false⟩
theorem rule_683f3652a228_17 (e : Evidence) :
    review check_683f3652a228_17 e = .missing ↔ gap check_683f3652a228_17 e :=
  gap_iff check_683f3652a228_17 e
example : tests check_683f3652a228_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第三十条（节选）　城镇绿地因市政建设和重大基础建设需改变绿地性质的，由县（市、区）绿化行政管理部门审批。
决定审批主体
-/
def check_9068056a7dfd_30 : Rule := ⟨"城镇绿地因市政建设和重大基础建设需改变绿地性质的，", "县（市、区）绿化行政管理部门", .decide, "审批", false, false⟩
theorem rule_9068056a7dfd_30 (e : Evidence) :
    review check_9068056a7dfd_30 e = .missing ↔ gap check_9068056a7dfd_30 e :=
  gap_iff check_9068056a7dfd_30 e
example : tests check_9068056a7dfd_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第四十八条（节选）　客运出租汽车经营者年度服务质量信誉考核结果为B级的，由客运出租汽车管理机构责令限期整改；
责令改正主体
-/
def check_b8e5cba23f30_48 : Rule := ⟨"客运出租汽车经营者年度服务质量信誉考核结果为B级的，", "客运出租汽车管理机构", .orderCorrection, "责令限期整改", false, false⟩
theorem rule_b8e5cba23f30_48 (e : Evidence) :
    review check_b8e5cba23f30_48 e = .missing ↔ gap check_b8e5cba23f30_48 e :=
  gap_iff check_b8e5cba23f30_48 e
example : tests check_b8e5cba23f30_48 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第二十条（节选）　具体实施办法由昆明市人民政府制定。
制定编制主体
-/
def check_9ba129a496f0_20 : Rule := ⟨"具体实施办法", "昆明市人民政府", .prepare, "制定", false, false⟩
theorem rule_9ba129a496f0_20 (e : Evidence) :
    review check_9ba129a496f0_20 e = .missing ↔ gap check_9ba129a496f0_20 e :=
  gap_iff check_9ba129a496f0_20 e
example : tests check_9ba129a496f0_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第三十三条（节选）　因户外广告设施倒塌、坠落等造成他人财产损失、人身伤亡安全事故的，由安全生产监督管理部门依法处理；
办理管理主体
-/
def check_9ba129a496f0_33 : Rule := ⟨"因户外广告设施倒塌、坠落等造成他人财产损失、人身伤亡安全事故的，", "安全生产监督管理部门", .administer, "处理", true, false⟩
theorem rule_9ba129a496f0_33 (e : Evidence) :
    review check_9ba129a496f0_33 e = .missing ↔ gap check_9ba129a496f0_33 e :=
  gap_iff check_9ba129a496f0_33 e
example : tests check_9ba129a496f0_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第八条（节选）　本市保存文物特别丰富并且具有重大历史价值和革命纪念意义的城镇、街道、村庄，由市人民政府报经省人民政府核定公布为历史文化街区、村镇。
决定审批主体
-/
def check_1205c19a06f3_8 : Rule := ⟨"本市保存文物特别丰富并且具有重大历史价值和革命纪念意义的城镇、街道、村庄，", "市人民政府报经省人民政府", .decide, "核定公布为历史文化街区、村镇", false, false⟩
theorem rule_1205c19a06f3_8 (e : Evidence) :
    review check_1205c19a06f3_8 e = .missing ↔ gap check_1205c19a06f3_8 e :=
  gap_iff check_1205c19a06f3_8 e
example : tests check_1205c19a06f3_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第十二条（节选）　无名、无主遗体的DNA检材提取、火化等处理费用，由发现地的县（市、区）民政行政主管部门承担，
办理管理主体
-/
def check_966939bbf22f_12 : Rule := ⟨"无名、无主遗体的DNA检材提取、火化等处理费用，", "发现地的县（市、区）民政行政主管部门", .administer, "承担", false, false⟩
theorem rule_966939bbf22f_12 (e : Evidence) :
    review check_966939bbf22f_12 e = .missing ↔ gap check_966939bbf22f_12 e :=
  gap_iff check_966939bbf22f_12 e
example : tests check_966939bbf22f_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第五条（节选）　民办的幼儿园、义务教育学校、普通高中学校、中等职业学校、技工学校、职业资格（技能）培训机构的设置按照国家、省、市相关标准执行，其他文化教育学校的设置标准由县级教育行政部门制定，
制定编制主体
-/
def check_21dfa473474e_5 : Rule := ⟨"民办的幼儿园、义务教育学校、普通高中学校、中等职业学校、技工学校、职业资格（技能）培训机构的设置按照国家、省、市相关标准执行，其他文化教育学校的设置标准", "县级教育行政部门", .prepare, "制定", false, false⟩
theorem rule_21dfa473474e_5 (e : Evidence) :
    review check_21dfa473474e_5 e = .missing ↔ gap check_21dfa473474e_5 e :=
  gap_iff check_21dfa473474e_5 e
example : tests check_21dfa473474e_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第四十六条（节选）　单位的消防队伍参加扑救外单位火灾所损耗的燃料、灭火剂和器材、装备等，由火灾发生地的人民政府给予补偿。
办理管理主体
-/
def check_30b2145e9465_46 : Rule := ⟨"单位的消防队伍参加扑救外单位火灾所损耗的燃料、灭火剂和器材、装备等，", "火灾发生地的人民政府", .administer, "给予补偿", false, false⟩
theorem rule_30b2145e9465_46 (e : Evidence) :
    review check_30b2145e9465_46 e = .missing ↔ gap check_30b2145e9465_46 e :=
  gap_iff check_30b2145e9465_46 e
example : tests check_30b2145e9465_46 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第十三条（节选）　清水海水源保护区的划定，由寻甸县人民政府提出划定方案，
制定编制主体
-/
def check_09c65fb6cccb_13 : Rule := ⟨"清水海水源保护区的划定，", "寻甸县人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_09c65fb6cccb_13 (e : Evidence) :
    review check_09c65fb6cccb_13 e = .missing ↔ gap check_09c65fb6cccb_13 e :=
  gap_iff check_09c65fb6cccb_13 e
example : tests check_09c65fb6cccb_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第二十二条（节选）　具体实施方案由市移民管理机构制定，
制定编制主体
-/
def check_09c65fb6cccb_22 : Rule := ⟨"具体实施方案", "市移民管理机构", .prepare, "制定", false, false⟩
theorem rule_09c65fb6cccb_22 (e : Evidence) :
    review check_09c65fb6cccb_22 e = .missing ↔ gap check_09c65fb6cccb_22 e :=
  gap_iff check_09c65fb6cccb_22 e
example : tests check_09c65fb6cccb_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第三十三条（节选）　前期物业服务合同生效之日至出售房屋交付之日的当月发生的物业服务费用，由建设单位承担。
办理管理主体
-/
def check_d9b6de488bcc_33 : Rule := ⟨"前期物业服务合同生效之日至出售房屋交付之日的当月发生的物业服务费用，", "建设单位", .administer, "承担", false, false⟩
theorem rule_d9b6de488bcc_33 (e : Evidence) :
    review check_d9b6de488bcc_33 e = .missing ↔ gap check_d9b6de488bcc_33 e :=
  gap_iff check_d9b6de488bcc_33 e
example : tests check_d9b6de488bcc_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文节选
第十条（节选）　其他无偿献血月由市人民政府确定。
决定审批主体
-/
def check_3ec540925055_10 : Rule := ⟨"其他无偿献血月", "市人民政府", .decide, "确定", false, false⟩
theorem rule_3ec540925055_10 (e : Evidence) :
    review check_3ec540925055_10 e = .missing ↔ gap check_3ec540925055_10 e :=
  gap_iff check_3ec540925055_10 e
example : tests check_3ec540925055_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
