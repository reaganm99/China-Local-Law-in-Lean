import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第二十三条（节选）　承担公共服务职能的企业事业单位应当建立完善公共服务保障和应急处置等工作机制，
建立与健全事项
-/
def check_59eb8441898c_23 : Rule := ⟨.both, "承担公共服务职能的企业事业单位", "公共服务保障和应急处置等工作机制"⟩
theorem rule_59eb8441898c_23 (e : Evidence) :
    review check_59eb8441898c_23 e = .missing ↔ gap check_59eb8441898c_23 e :=
  gap_iff check_59eb8441898c_23 e
example : tests check_59eb8441898c_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第三十二条（节选）　12345热线管理机构应当建立诉求事项办理研判分析制度，
建立或设立事项
-/
def check_59eb8441898c_32 : Rule := ⟨.establish, "12345热线管理机构", "诉求事项办理研判分析制度"⟩
theorem rule_59eb8441898c_32 (e : Evidence) :
    review check_59eb8441898c_32 e = .missing ↔ gap check_59eb8441898c_32 e :=
  gap_iff check_59eb8441898c_32 e
example : tests check_59eb8441898c_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第三十四条（节选）　市、县（市、区）和中小学校教研机构应当健全中小学劳动教育教研体系，
健全或完善事项
-/
def check_5861900f2674_34 : Rule := ⟨.improve, "市、县（市、区）和中小学校教研机构", "中小学劳动教育教研体系"⟩
theorem rule_5861900f2674_34 (e : Evidence) :
    review check_5861900f2674_34 e = .missing ↔ gap check_5861900f2674_34 e :=
  gap_iff check_5861900f2674_34 e
example : tests check_5861900f2674_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第三十五条（节选）　市、县（市、区）教育行政主管部门应当将劳动教育纳入中小学校发展水平和教育质量评价体系，
纳入或列入事项
-/
def check_5861900f2674_35 : Rule := ⟨.includeIn "中小学校发展水平和教育质量评价体系", "市、县（市、区）教育行政主管部门", "劳动教育"⟩
theorem rule_5861900f2674_35 (e : Evidence) :
    review check_5861900f2674_35 e = .missing ↔ gap check_5861900f2674_35 e :=
  gap_iff check_5861900f2674_35 e
example : tests check_5861900f2674_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当将中小学劳动教育纳入教育督导体系，
纳入或列入事项
-/
def check_5861900f2674_37 : Rule := ⟨.includeIn "教育督导体系", "市、县（市、区）人民政府", "中小学劳动教育"⟩
theorem rule_5861900f2674_37 (e : Evidence) :
    review check_5861900f2674_37 e = .missing ↔ gap check_5861900f2674_37 e :=
  gap_iff check_5861900f2674_37 e
example : tests check_5861900f2674_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第二十条（节选）　化龙山保护区管理机构应当建立日常巡护制度，
建立或设立事项
-/
def check_bc198767c740_20 : Rule := ⟨.establish, "化龙山保护区管理机构", "日常巡护制度"⟩
theorem rule_bc198767c740_20 (e : Evidence) :
    review check_bc198767c740_20 e = .missing ↔ gap check_bc198767c740_20 e :=
  gap_iff check_bc198767c740_20 e
example : tests check_bc198767c740_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第十七条（节选）　旅游行业组织应当将反餐饮浪费工作情况纳入行业质量标准等级评定指标体系。
纳入或列入事项
-/
def check_c455d5cc0af8_17 : Rule := ⟨.includeIn "行业质量标准等级评定指标体系", "旅游行业组织", "反餐饮浪费工作情况"⟩
theorem rule_c455d5cc0af8_17 (e : Evidence) :
    review check_c455d5cc0af8_17 e = .missing ↔ gap check_c455d5cc0af8_17 e :=
  gap_iff check_c455d5cc0af8_17 e
example : tests check_c455d5cc0af8_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第二十八条（节选）　市、县（市、区）民政部门应当建立健全老年人养老服务需求评估制度，
建立与健全事项
-/
def check_7b9186209e1a_28 : Rule := ⟨.both, "市、县（市、区）民政部门", "老年人养老服务需求评估制度"⟩
theorem rule_7b9186209e1a_28 (e : Evidence) :
    review check_7b9186209e1a_28 e = .missing ↔ gap check_7b9186209e1a_28 e :=
  gap_iff check_7b9186209e1a_28 e
example : tests check_7b9186209e1a_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当将居家养老服务经费纳入本级财政一般公共预算，
纳入或列入事项
-/
def check_7b9186209e1a_29 : Rule := ⟨.includeIn "本级财政一般公共预算", "市、县（市、区）人民政府", "居家养老服务经费"⟩
theorem rule_7b9186209e1a_29 (e : Evidence) :
    review check_7b9186209e1a_29 e = .missing ↔ gap check_7b9186209e1a_29 e :=
  gap_iff check_7b9186209e1a_29 e
example : tests check_7b9186209e1a_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当建立健全非营利性养老服务机构运营补贴制度，
建立与健全事项
-/
def check_7b9186209e1a_32 : Rule := ⟨.both, "市、县（市、区）人民政府", "非营利性养老服务机构运营补贴制度"⟩
theorem rule_7b9186209e1a_32 (e : Evidence) :
    review check_7b9186209e1a_32 e = .missing ↔ gap check_7b9186209e1a_32 e :=
  gap_iff check_7b9186209e1a_32 e
example : tests check_7b9186209e1a_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第三十六条（节选）　县（市、区）、镇人民政府、街道办事处应当建立健全镇（街道）区域养老服务中心、小区养老服务站、邻里互助养老服务点三级服务网络。
建立与健全事项
-/
def check_7b9186209e1a_36 : Rule := ⟨.both, "县（市、区）、镇人民政府、街道办事处", "镇（街道）区域养老服务中心、小区养老服务站、邻里互助养老服务点三级服务网络"⟩
theorem rule_7b9186209e1a_36 (e : Evidence) :
    review check_7b9186209e1a_36 e = .missing ↔ gap check_7b9186209e1a_36 e :=
  gap_iff check_7b9186209e1a_36 e
example : tests check_7b9186209e1a_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第四十二条（节选）　民政、卫生健康、医疗保障、市场监督管理、司法行政等部门应当建立健全居家养老服务举报投诉机制，
建立与健全事项
-/
def check_7b9186209e1a_42 : Rule := ⟨.both, "民政、卫生健康、医疗保障、市场监督管理、司法行政等部门", "居家养老服务举报投诉机制"⟩
theorem rule_7b9186209e1a_42 (e : Evidence) :
    review check_7b9186209e1a_42 e = .missing ↔ gap check_7b9186209e1a_42 e :=
  gap_iff check_7b9186209e1a_42 e
example : tests check_7b9186209e1a_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第四条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_a08ed858e78d_4 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_a08ed858e78d_4 (e : Evidence) :
    review check_a08ed858e78d_4 e = .missing ↔ gap check_a08ed858e78d_4 e :=
  gap_iff check_a08ed858e78d_4 e
example : tests check_a08ed858e78d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第二十条（节选）　市、县（市、区）人民政府及其有关部门以及承担行政管理职能的开发区管理机构应当健全应急预警通信保障体系，
健全或完善事项
-/
def check_4936727d4114_20 : Rule := ⟨.improve, "市、县（市、区）人民政府及其有关部门以及承担行政管理职能的开发区管理机构", "应急预警通信保障体系"⟩
theorem rule_4936727d4114_20 (e : Evidence) :
    review check_4936727d4114_20 e = .missing ↔ gap check_4936727d4114_20 e :=
  gap_iff check_4936727d4114_20 e
example : tests check_4936727d4114_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第五条（节选）　市、县（市、区）人民政府应当将汉江流域水质保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_cd8b0bce80e4_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "汉江流域水质保护工作"⟩
theorem rule_cd8b0bce80e4_5 (e : Evidence) :
    review check_cd8b0bce80e4_5 e = .missing ↔ gap check_cd8b0bce80e4_5 e :=
  gap_iff check_cd8b0bce80e4_5 e
example : tests check_cd8b0bce80e4_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第六条（节选）　市、县（市、区）、镇人民政府应当建立汉江流域水环境保护目标责任制和考核评价制度，
建立或设立事项
-/
def check_cd8b0bce80e4_6 : Rule := ⟨.establish, "市、县（市、区）、镇人民政府", "汉江流域水环境保护目标责任制和考核评价制度"⟩
theorem rule_cd8b0bce80e4_6 (e : Evidence) :
    review check_cd8b0bce80e4_6 e = .missing ↔ gap check_cd8b0bce80e4_6 e :=
  gap_iff check_cd8b0bce80e4_6 e
example : tests check_cd8b0bce80e4_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当建立汉江流域漂浮物打捞责任机制。
建立或设立事项
-/
def check_cd8b0bce80e4_23 : Rule := ⟨.establish, "市、县（市、区）人民政府", "汉江流域漂浮物打捞责任机制"⟩
theorem rule_cd8b0bce80e4_23 (e : Evidence) :
    review check_cd8b0bce80e4_23 e = .missing ↔ gap check_cd8b0bce80e4_23 e :=
  gap_iff check_cd8b0bce80e4_23 e
example : tests check_cd8b0bce80e4_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立完善汉江流域水质监测网络体系，
建立与健全事项
-/
def check_cd8b0bce80e4_25 : Rule := ⟨.both, "市、县（市、区）人民政府", "汉江流域水质监测网络体系"⟩
theorem rule_cd8b0bce80e4_25 (e : Evidence) :
    review check_cd8b0bce80e4_25 e = .missing ↔ gap check_cd8b0bce80e4_25 e :=
  gap_iff check_cd8b0bce80e4_25 e
example : tests check_cd8b0bce80e4_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第二十七条（节选）　矿产资源开发企业应当编制矿山地质环境保护与土地复垦方案、生态环境恢复治理方案、水土保持方案，
编制文件
-/
def check_cd8b0bce80e4_27 : Rule := ⟨.compile, "矿产资源开发企业", "矿山地质环境保护与土地复垦方案、生态环境恢复治理方案、水土保持方案"⟩
theorem rule_cd8b0bce80e4_27 (e : Evidence) :
    review check_cd8b0bce80e4_27 e = .missing ↔ gap check_cd8b0bce80e4_27 e :=
  gap_iff check_cd8b0bce80e4_27 e
example : tests check_cd8b0bce80e4_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当建立城镇污水集中处理设施建设运行和保障机制，
建立或设立事项
-/
def check_cd8b0bce80e4_28 : Rule := ⟨.establish, "市、县（市、区）人民政府", "城镇污水集中处理设施建设运行和保障机制"⟩
theorem rule_cd8b0bce80e4_28 (e : Evidence) :
    review check_cd8b0bce80e4_28 e = .missing ↔ gap check_cd8b0bce80e4_28 e :=
  gap_iff check_cd8b0bce80e4_28 e
example : tests check_cd8b0bce80e4_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第三十三条（节选）　认为确有必要开展清淤疏浚的，应当编制清淤疏浚方案，
编制文件
-/
def check_37668a2b39dc_33 : Rule := ⟨.compile, "认为确有必要开展清淤疏浚的，", "清淤疏浚方案"⟩
theorem rule_37668a2b39dc_33 (e : Evidence) :
    review check_37668a2b39dc_33 e = .missing ↔ gap check_37668a2b39dc_33 e :=
  gap_iff check_37668a2b39dc_33 e
example : tests check_37668a2b39dc_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第八十条（节选）　市、县（市、区）人民政府应当建立和完善物业监管工作综合考核制度，
建立与健全事项
-/
def check_653562bb8a03_80 : Rule := ⟨.both, "市、县（市、区）人民政府", "物业监管工作综合考核制度"⟩
theorem rule_653562bb8a03_80 (e : Evidence) :
    review check_653562bb8a03_80 e = .missing ↔ gap check_653562bb8a03_80 e :=
  gap_iff check_653562bb8a03_80 e
example : tests check_653562bb8a03_80 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第八十一条（节选）　市、县（市、区）人民政府应当建立健全物业服务与管理协调机制，
建立与健全事项
-/
def check_653562bb8a03_81 : Rule := ⟨.both, "市、县（市、区）人民政府", "物业服务与管理协调机制"⟩
theorem rule_653562bb8a03_81 (e : Evidence) :
    review check_653562bb8a03_81 e = .missing ↔ gap check_653562bb8a03_81 e :=
  gap_iff check_653562bb8a03_81 e
example : tests check_653562bb8a03_81 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立矿产资源开发利用水平调查评估制度，
建立或设立事项
-/
def check_5d7e0c0b3893_26 : Rule := ⟨.establish, "市、县（市、区）人民政府", "矿产资源开发利用水平调查评估制度"⟩
theorem rule_5d7e0c0b3893_26 (e : Evidence) :
    review check_5d7e0c0b3893_26 e = .missing ↔ gap check_5d7e0c0b3893_26 e :=
  gap_iff check_5d7e0c0b3893_26 e
example : tests check_5d7e0c0b3893_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立健全利益共享机制，
建立与健全事项
-/
def check_4bfbf97d6eb8_9 : Rule := ⟨.both, "市、县（市、区）人民政府", "利益共享机制"⟩
theorem rule_4bfbf97d6eb8_9 (e : Evidence) :
    review check_4bfbf97d6eb8_9 e = .missing ↔ gap check_4bfbf97d6eb8_9 e :=
  gap_iff check_4bfbf97d6eb8_9 e
example : tests check_4bfbf97d6eb8_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立健全促进生态旅游发展财政投入保障机制，
建立与健全事项
-/
def check_4bfbf97d6eb8_19 : Rule := ⟨.both, "市、县（市、区）人民政府", "促进生态旅游发展财政投入保障机制"⟩
theorem rule_4bfbf97d6eb8_19 (e : Evidence) :
    review check_4bfbf97d6eb8_19 e = .missing ↔ gap check_4bfbf97d6eb8_19 e :=
  gap_iff check_4bfbf97d6eb8_19 e
example : tests check_4bfbf97d6eb8_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立硒资源保护和监测体系，
建立或设立事项
-/
def check_cb192b0190a6_9 : Rule := ⟨.establish, "市、县（市、区）人民政府", "硒资源保护和监测体系"⟩
theorem rule_cb192b0190a6_9 (e : Evidence) :
    review check_cb192b0190a6_9 e = .missing ↔ gap check_cb192b0190a6_9 e :=
  gap_iff check_cb192b0190a6_9 e
example : tests check_cb192b0190a6_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第五条（节选）　市、县（市、区）人民政府应当将红色文化遗存保护利用纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_279066df337a_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市、区）人民政府", "红色文化遗存保护利用"⟩
theorem rule_279066df337a_5 (e : Evidence) :
    review check_279066df337a_5 e = .missing ↔ gap check_279066df337a_5 e :=
  gap_iff check_279066df337a_5 e
example : tests check_279066df337a_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
