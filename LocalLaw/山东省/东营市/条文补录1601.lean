import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第六条（节选）　市、县（区）人民政府应当建立优化营商环境工作激励机制，
建立或设立事项
-/
def check_23826127f011_6 : Rule := ⟨.establish, "市、县（区）人民政府", "优化营商环境工作激励机制"⟩
theorem rule_23826127f011_6 (e : Evidence) :
    review check_23826127f011_6 e = .missing ↔ gap check_23826127f011_6 e :=
  gap_iff check_23826127f011_6 e
example : tests check_23826127f011_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第九条（节选）　市场监督管理、行政审批服务、人力资源和社会保障、税务、海关等部门应当建立高效、便利的市场主体退出机制，
建立或设立事项
-/
def check_23826127f011_9 : Rule := ⟨.establish, "市场监督管理、行政审批服务、人力资源和社会保障、税务、海关等部门", "高效、便利的市场主体退出机制"⟩
theorem rule_23826127f011_9 (e : Evidence) :
    review check_23826127f011_9 e = .missing ↔ gap check_23826127f011_9 e :=
  gap_iff check_23826127f011_9 e
example : tests check_23826127f011_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第二十一条（节选）　市、县（区）人民政府有关部门应当建立权责清单制度，
建立或设立事项
-/
def check_23826127f011_21 : Rule := ⟨.establish, "市、县（区）人民政府有关部门", "权责清单制度"⟩
theorem rule_23826127f011_21 (e : Evidence) :
    review check_23826127f011_21 e = .missing ↔ gap check_23826127f011_21 e :=
  gap_iff check_23826127f011_21 e
example : tests check_23826127f011_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第二十四条（节选）　市、县（区）人民政府应当健全政务服务事项容缺受理工作机制，
健全或完善事项
-/
def check_23826127f011_24 : Rule := ⟨.improve, "市、县（区）人民政府", "政务服务事项容缺受理工作机制"⟩
theorem rule_23826127f011_24 (e : Evidence) :
    review check_23826127f011_24 e = .missing ↔ gap check_23826127f011_24 e :=
  gap_iff check_23826127f011_24 e
example : tests check_23826127f011_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第三十一条（节选）　应当编制惠企政策清单，
编制文件
-/
def check_23826127f011_31 : Rule := ⟨.compile, "", "惠企政策清单"⟩
theorem rule_23826127f011_31 (e : Evidence) :
    review check_23826127f011_31 e = .missing ↔ gap check_23826127f011_31 e :=
  gap_iff check_23826127f011_31 e
example : tests check_23826127f011_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第三十三条（节选）　有关部门应当建立本行业、本领域信用分级分类管理制度，
建立或设立事项
-/
def check_23826127f011_33 : Rule := ⟨.establish, "有关部门", "本行业、本领域信用分级分类管理制度"⟩
theorem rule_23826127f011_33 (e : Evidence) :
    review check_23826127f011_33 e = .missing ↔ gap check_23826127f011_33 e :=
  gap_iff check_23826127f011_33 e
example : tests check_23826127f011_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第四十三条（节选）　市、县（区）人民政府应当建立营商环境社会监督员制度，
建立或设立事项
-/
def check_23826127f011_43 : Rule := ⟨.establish, "市、县（区）人民政府", "营商环境社会监督员制度"⟩
theorem rule_23826127f011_43 (e : Evidence) :
    review check_23826127f011_43 e = .missing ↔ gap check_23826127f011_43 e :=
  gap_iff check_23826127f011_43 e
example : tests check_23826127f011_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第十三条（节选）　市、县（区）人民政府应当将体育公园纳入城市绿地系统，
纳入或列入事项
-/
def check_0bd4a23a317b_13 : Rule := ⟨.includeIn "城市绿地系统", "市、县（区）人民政府", "体育公园"⟩
theorem rule_0bd4a23a317b_13 (e : Evidence) :
    review check_0bd4a23a317b_13 e = .missing ↔ gap check_0bd4a23a317b_13 e :=
  gap_iff check_0bd4a23a317b_13 e
example : tests check_0bd4a23a317b_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第二十七条（节选）　市人民政府应当建立重大赛事组织协调机制，
建立或设立事项
-/
def check_0bd4a23a317b_27 : Rule := ⟨.establish, "市人民政府", "重大赛事组织协调机制"⟩
theorem rule_0bd4a23a317b_27 (e : Evidence) :
    review check_0bd4a23a317b_27 e = .missing ↔ gap check_0bd4a23a317b_27 e :=
  gap_iff check_0bd4a23a317b_27 e
example : tests check_0bd4a23a317b_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市危险废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619
原文节选
第十一条（节选）　市、县（区）人民政府应当将涉及危险废物的突发生态环境事件应急处置纳入政府应急响应体系，
纳入或列入事项
-/
def check_5c5dc70739f4_11 : Rule := ⟨.includeIn "政府应急响应体系", "市、县（区）人民政府", "涉及危险废物的突发生态环境事件应急处置"⟩
theorem rule_5c5dc70739f4_11 (e : Evidence) :
    review check_5c5dc70739f4_11 e = .missing ↔ gap check_5c5dc70739f4_11 e :=
  gap_iff check_5c5dc70739f4_11 e
example : tests check_5c5dc70739f4_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第四条（节选）　市、县人民政府应当建立健全城乡规划管理体系，
建立与健全事项
-/
def check_4a91a1a6dd0d_4 : Rule := ⟨.both, "市、县人民政府", "城乡规划管理体系"⟩
theorem rule_4a91a1a6dd0d_4 (e : Evidence) :
    review check_4a91a1a6dd0d_4 e = .missing ↔ gap check_4a91a1a6dd0d_4 e :=
  gap_iff check_4a91a1a6dd0d_4 e
example : tests check_4a91a1a6dd0d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第七条（节选）　市、县人民政府和城乡规划主管部门应当建立健全城乡规划工作的公众参与制度。
建立与健全事项
-/
def check_4a91a1a6dd0d_7 : Rule := ⟨.both, "市、县人民政府和城乡规划主管部门", "城乡规划工作的公众参与制度"⟩
theorem rule_4a91a1a6dd0d_7 (e : Evidence) :
    review check_4a91a1a6dd0d_7 e = .missing ↔ gap check_4a91a1a6dd0d_7 e :=
  gap_iff check_4a91a1a6dd0d_7 e
example : tests check_4a91a1a6dd0d_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第八条（节选）　市、县城乡规划主管部门应当建立统一的城乡规划信息公开平台，
建立或设立事项
-/
def check_4a91a1a6dd0d_8 : Rule := ⟨.establish, "市、县城乡规划主管部门", "统一的城乡规划信息公开平台"⟩
theorem rule_4a91a1a6dd0d_8 (e : Evidence) :
    review check_4a91a1a6dd0d_8 e = .missing ↔ gap check_4a91a1a6dd0d_8 e :=
  gap_iff check_4a91a1a6dd0d_8 e
example : tests check_4a91a1a6dd0d_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第五条（节选）　市、县（区）人民政府应当将城市供水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b2664fadfd5f_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市供水事业"⟩
theorem rule_b2664fadfd5f_5 (e : Evidence) :
    review check_b2664fadfd5f_5 e = .missing ↔ gap check_b2664fadfd5f_5 e :=
  gap_iff check_b2664fadfd5f_5 e
example : tests check_b2664fadfd5f_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第六条（节选）　市、县（区）人民政府应当建立供水用水安全保障体系，
建立或设立事项
-/
def check_b2664fadfd5f_6 : Rule := ⟨.establish, "市、县（区）人民政府", "供水用水安全保障体系"⟩
theorem rule_b2664fadfd5f_6 (e : Evidence) :
    review check_b2664fadfd5f_6 e = .missing ↔ gap check_b2664fadfd5f_6 e :=
  gap_iff check_b2664fadfd5f_6 e
example : tests check_b2664fadfd5f_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第四十三条（节选）　城镇容貌和环境卫生主管部门应当建立健全信息化管理、执法巡查、投诉受理、有奖举报等制度，
建立与健全事项
-/
def check_3d281de1720f_43 : Rule := ⟨.both, "城镇容貌和环境卫生主管部门", "信息化管理、执法巡查、投诉受理、有奖举报等制度"⟩
theorem rule_3d281de1720f_43 (e : Evidence) :
    review check_3d281de1720f_43 e = .missing ↔ gap check_3d281de1720f_43 e :=
  gap_iff check_3d281de1720f_43 e
example : tests check_3d281de1720f_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第十八条（节选）　市、县（区）人民政府应当制定锅炉整治计划，
制定文件
-/
def check_68710c08cc61_18 : Rule := ⟨.formulate, "市、县（区）人民政府", "锅炉整治计划"⟩
theorem rule_68710c08cc61_18 (e : Evidence) :
    review check_68710c08cc61_18 e = .missing ↔ gap check_68710c08cc61_18 e :=
  gap_iff check_68710c08cc61_18 e
example : tests check_68710c08cc61_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第二十三条（节选）　市、县（区）人民政府应当建立健全文明行为奖励制度和文明行为先进人物困难帮扶制度。
建立与健全事项
-/
def check_e77ecc27275b_23 : Rule := ⟨.both, "市、县（区）人民政府", "文明行为奖励制度和文明行为先进人物困难帮扶制度"⟩
theorem rule_e77ecc27275b_23 (e : Evidence) :
    review check_e77ecc27275b_23 e = .missing ↔ gap check_e77ecc27275b_23 e :=
  gap_iff check_e77ecc27275b_23 e
example : tests check_e77ecc27275b_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第二十六条（节选）　市、县（区）精神文明建设工作机构应当制定文明行为促进工作相关规划和计划，
制定文件
-/
def check_e77ecc27275b_26 : Rule := ⟨.formulate, "市、县（区）精神文明建设工作机构", "文明行为促进工作相关规划和计划"⟩
theorem rule_e77ecc27275b_26 (e : Evidence) :
    review check_e77ecc27275b_26 e = .missing ↔ gap check_e77ecc27275b_26 e :=
  gap_iff check_e77ecc27275b_26 e
example : tests check_e77ecc27275b_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第五条（节选）　市、县（区）人民政府应当将海上交通安全管理和搜救应急工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2e3bed6c48d0_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "海上交通安全管理和搜救应急工作"⟩
theorem rule_2e3bed6c48d0_5 (e : Evidence) :
    review check_2e3bed6c48d0_5 e = .missing ↔ gap check_2e3bed6c48d0_5 e :=
  gap_iff check_2e3bed6c48d0_5 e
example : tests check_2e3bed6c48d0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第十三条（节选）　从事危险货物港口作业的经营人，应当建立健全危险货物船岸安全作业制度，
建立与健全事项
-/
def check_2e3bed6c48d0_13 : Rule := ⟨.both, "从事危险货物港口作业的经营人，", "危险货物船岸安全作业制度"⟩
theorem rule_2e3bed6c48d0_13 (e : Evidence) :
    review check_2e3bed6c48d0_13 e = .missing ↔ gap check_2e3bed6c48d0_13 e :=
  gap_iff check_2e3bed6c48d0_13 e
example : tests check_2e3bed6c48d0_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第四十二条（节选）　市、县（区）人民政府应当设立海上搜救中心，
建立或设立事项
-/
def check_2e3bed6c48d0_42 : Rule := ⟨.establish, "市、县（区）人民政府", "海上搜救中心"⟩
theorem rule_2e3bed6c48d0_42 (e : Evidence) :
    review check_2e3bed6c48d0_42 e = .missing ↔ gap check_2e3bed6c48d0_42 e :=
  gap_iff check_2e3bed6c48d0_42 e
example : tests check_2e3bed6c48d0_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第四十四条（节选）　海上搜救中心应当健全海上搜救值班值守制度，
健全或完善事项
-/
def check_2e3bed6c48d0_44 : Rule := ⟨.improve, "海上搜救中心", "海上搜救值班值守制度"⟩
theorem rule_2e3bed6c48d0_44 (e : Evidence) :
    review check_2e3bed6c48d0_44 e = .missing ↔ gap check_2e3bed6c48d0_44 e :=
  gap_iff check_2e3bed6c48d0_44 e
example : tests check_2e3bed6c48d0_44 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第四十五条（节选）　市海上搜救中心应当制定海上搜救应急队伍建设标准，
制定文件
-/
def check_2e3bed6c48d0_45 : Rule := ⟨.formulate, "市海上搜救中心", "海上搜救应急队伍建设标准"⟩
theorem rule_2e3bed6c48d0_45 (e : Evidence) :
    review check_2e3bed6c48d0_45 e = .missing ↔ gap check_2e3bed6c48d0_45 e :=
  gap_iff check_2e3bed6c48d0_45 e
example : tests check_2e3bed6c48d0_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第三十一条（节选）　市、沿海县（区）人民政府应当制定海岸带整治修复计划，
制定文件
-/
def check_1613ce2759a8_31 : Rule := ⟨.formulate, "市、沿海县（区）人民政府", "海岸带整治修复计划"⟩
theorem rule_1613ce2759a8_31 (e : Evidence) :
    review check_1613ce2759a8_31 e = .missing ↔ gap check_1613ce2759a8_31 e :=
  gap_iff check_1613ce2759a8_31 e
example : tests check_1613ce2759a8_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第三十三条（节选）　市、沿海县（区）人民政府应当建立海岸带保护跨区域、跨部门综合执法和日常巡查机制，
建立或设立事项
-/
def check_1613ce2759a8_33 : Rule := ⟨.establish, "市、沿海县（区）人民政府", "海岸带保护跨区域、跨部门综合执法和日常巡查机制"⟩
theorem rule_1613ce2759a8_33 (e : Evidence) :
    review check_1613ce2759a8_33 e = .missing ↔ gap check_1613ce2759a8_33 e :=
  gap_iff check_1613ce2759a8_33 e
example : tests check_1613ce2759a8_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第十二条（节选）　机关、团体、企业事业单位和其他组织应当建立健全卫生管理制度和门前包清扫保洁、包绿化美化、包卫生秩序制度，
建立与健全事项
-/
def check_43baf589ed49_12 : Rule := ⟨.both, "机关、团体、企业事业单位和其他组织", "卫生管理制度和门前包清扫保洁、包绿化美化、包卫生秩序制度"⟩
theorem rule_43baf589ed49_12 (e : Evidence) :
    review check_43baf589ed49_12 e = .missing ↔ gap check_43baf589ed49_12 e :=
  gap_iff check_43baf589ed49_12 e
example : tests check_43baf589ed49_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第十三条（节选）　市、县（区）爱卫会应当建立健全委员会会议、重大事项报告、定期通报、督导检查和社会监督等工作制度。
建立与健全事项
-/
def check_43baf589ed49_13 : Rule := ⟨.both, "市、县（区）爱卫会", "委员会会议、重大事项报告、定期通报、督导检查和社会监督等工作制度"⟩
theorem rule_43baf589ed49_13 (e : Evidence) :
    review check_43baf589ed49_13 e = .missing ↔ gap check_43baf589ed49_13 e :=
  gap_iff check_43baf589ed49_13 e
example : tests check_43baf589ed49_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第三十六条（节选）　各级爱卫会应当建立投诉举报制度，
建立或设立事项
-/
def check_43baf589ed49_36 : Rule := ⟨.establish, "各级爱卫会", "投诉举报制度"⟩
theorem rule_43baf589ed49_36 (e : Evidence) :
    review check_43baf589ed49_36 e = .missing ↔ gap check_43baf589ed49_36 e :=
  gap_iff check_43baf589ed49_36 e
example : tests check_43baf589ed49_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第五条（节选）　市、县（区）人民政府应当将网格化服务管理工作纳入经济社会发展规划，
纳入或列入事项
-/
def check_cec95c5852a0_5 : Rule := ⟨.includeIn "经济社会发展规划", "市、县（区）人民政府", "网格化服务管理工作"⟩
theorem rule_cec95c5852a0_5 (e : Evidence) :
    review check_cec95c5852a0_5 e = .missing ↔ gap check_cec95c5852a0_5 e :=
  gap_iff check_cec95c5852a0_5 e
example : tests check_cec95c5852a0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第二十五条（节选）　市、县（区）人民政府应当将网格化服务管理信息化建设纳入智慧城市建设规划。
纳入或列入事项
-/
def check_cec95c5852a0_25 : Rule := ⟨.includeIn "智慧城市建设规划", "市、县（区）人民政府", "网格化服务管理信息化建设"⟩
theorem rule_cec95c5852a0_25 (e : Evidence) :
    review check_cec95c5852a0_25 e = .missing ↔ gap check_cec95c5852a0_25 e :=
  gap_iff check_cec95c5852a0_25 e
example : tests check_cec95c5852a0_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第四十二条（节选）　开采矿产资源的，采矿权人应当编制矿山地质环境保护与土地复垦方案，
编制文件
-/
def check_5658314f30bb_42 : Rule := ⟨.compile, "开采矿产资源的，采矿权人", "矿山地质环境保护与土地复垦方案"⟩
theorem rule_5658314f30bb_42 (e : Evidence) :
    review check_5658314f30bb_42 e = .missing ↔ gap check_5658314f30bb_42 e :=
  gap_iff check_5658314f30bb_42 e
example : tests check_5658314f30bb_42 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第五十二条（节选）　市、县（区）人民政府应当建立黄河三角洲生态保护与修复联合执法检查机制，
建立或设立事项
-/
def check_5658314f30bb_52 : Rule := ⟨.establish, "市、县（区）人民政府", "黄河三角洲生态保护与修复联合执法检查机制"⟩
theorem rule_5658314f30bb_52 (e : Evidence) :
    review check_5658314f30bb_52 e = .missing ↔ gap check_5658314f30bb_52 e :=
  gap_iff check_5658314f30bb_52 e
example : tests check_5658314f30bb_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第五十五条（节选）　市、县（区）人民政府应当建立和完善生态保护与修复工作责任制和考核评价制度，
建立与健全事项
-/
def check_5658314f30bb_55 : Rule := ⟨.both, "市、县（区）人民政府", "生态保护与修复工作责任制和考核评价制度"⟩
theorem rule_5658314f30bb_55 (e : Evidence) :
    review check_5658314f30bb_55 e = .missing ↔ gap check_5658314f30bb_55 e :=
  gap_iff check_5658314f30bb_55 e
example : tests check_5658314f30bb_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
