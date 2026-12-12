import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第二十六条（节选）　自贸试验区应当健全促进过境贸易发展的相关制度，
健全或完善事项
-/
def check_4568229a5cfb_26 : Rule := ⟨.improve, "自贸试验区", "促进过境贸易发展的相关制度"⟩
theorem rule_4568229a5cfb_26 (e : Evidence) :
    review check_4568229a5cfb_26 e = .missing ↔ gap check_4568229a5cfb_26 e :=
  gap_iff check_4568229a5cfb_26 e
example : tests check_4568229a5cfb_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第三十一条（节选）　自贸试验区应当建立统一的内外资融资租赁企业准入标准，
建立或设立事项
-/
def check_4568229a5cfb_31 : Rule := ⟨.establish, "自贸试验区", "统一的内外资融资租赁企业准入标准"⟩
theorem rule_4568229a5cfb_31 (e : Evidence) :
    review check_4568229a5cfb_31 e = .missing ↔ gap check_4568229a5cfb_31 e :=
  gap_iff check_4568229a5cfb_31 e
example : tests check_4568229a5cfb_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第三十六条（节选）　自贸试验区应当建立知识产权运营中心，
建立或设立事项
-/
def check_4568229a5cfb_36 : Rule := ⟨.establish, "自贸试验区", "知识产权运营中心"⟩
theorem rule_4568229a5cfb_36 (e : Evidence) :
    review check_4568229a5cfb_36 e = .missing ↔ gap check_4568229a5cfb_36 e :=
  gap_iff check_4568229a5cfb_36 e
example : tests check_4568229a5cfb_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第七条（节选）　省、设区的市和有条件的县（市、区）人民政府专利行政部门应当建立健全专利公共服务体系，
建立与健全事项
-/
def check_e0c05f06098e_7 : Rule := ⟨.both, "省、设区的市和有条件的县（市、区）人民政府专利行政部门", "专利公共服务体系"⟩
theorem rule_e0c05f06098e_7 (e : Evidence) :
    review check_e0c05f06098e_7 e = .missing ↔ gap check_e0c05f06098e_7 e :=
  gap_iff check_e0c05f06098e_7 e
example : tests check_e0c05f06098e_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第二十六条（节选）　省、设区的市和有条件的县（市、区）人民政府专利行政部门应当建立健全专利预警机制，
建立与健全事项
-/
def check_e0c05f06098e_26 : Rule := ⟨.both, "省、设区的市和有条件的县（市、区）人民政府专利行政部门", "专利预警机制"⟩
theorem rule_e0c05f06098e_26 (e : Evidence) :
    review check_e0c05f06098e_26 e = .missing ↔ gap check_e0c05f06098e_26 e :=
  gap_iff check_e0c05f06098e_26 e
example : tests check_e0c05f06098e_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第四十三条（节选）　县级以上人民政府负责中小企业促进工作的综合管理部门应当建立健全政企沟通交流机制和联系服务制度，
建立与健全事项
-/
def check_6e5a65df1ffb_43 : Rule := ⟨.both, "县级以上人民政府负责中小企业促进工作的综合管理部门", "政企沟通交流机制和联系服务制度"⟩
theorem rule_6e5a65df1ffb_43 (e : Evidence) :
    review check_6e5a65df1ffb_43 e = .missing ↔ gap check_6e5a65df1ffb_43 e :=
  gap_iff check_6e5a65df1ffb_43 e
example : tests check_6e5a65df1ffb_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第五十五条（节选）　县级以上人民政府及其有关部门应当建立健全中小企业投诉举报、维权服务和查处回应制度，
建立与健全事项
-/
def check_6e5a65df1ffb_55 : Rule := ⟨.both, "县级以上人民政府及其有关部门", "中小企业投诉举报、维权服务和查处回应制度"⟩
theorem rule_6e5a65df1ffb_55 (e : Evidence) :
    review check_6e5a65df1ffb_55 e = .missing ↔ gap check_6e5a65df1ffb_55 e :=
  gap_iff check_6e5a65df1ffb_55 e
example : tests check_6e5a65df1ffb_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第三十七条（节选）　县（市、区）人民政府教育行政部门应当建立和完善学生意外伤害保险制度。
建立与健全事项
-/
def check_98ff8c4e68c3_37 : Rule := ⟨.both, "县（市、区）人民政府教育行政部门", "学生意外伤害保险制度"⟩
theorem rule_98ff8c4e68c3_37 (e : Evidence) :
    review check_98ff8c4e68c3_37 e = .missing ↔ gap check_98ff8c4e68c3_37 e :=
  gap_iff check_98ff8c4e68c3_37 e
example : tests check_98ff8c4e68c3_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第四十七条（节选）　县级以上人民政府教育行政部门应当建立符合教育教学规律和教师职业特点的教师评价体系，
建立或设立事项
-/
def check_98ff8c4e68c3_47 : Rule := ⟨.establish, "县级以上人民政府教育行政部门", "符合教育教学规律和教师职业特点的教师评价体系"⟩
theorem rule_98ff8c4e68c3_47 (e : Evidence) :
    review check_98ff8c4e68c3_47 e = .missing ↔ gap check_98ff8c4e68c3_47 e :=
  gap_iff check_98ff8c4e68c3_47 e
example : tests check_98ff8c4e68c3_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第六十条（节选）　县级以上人民政府应当设立义务教育专项资金，
建立或设立事项
-/
def check_98ff8c4e68c3_60 : Rule := ⟨.establish, "县级以上人民政府", "义务教育专项资金"⟩
theorem rule_98ff8c4e68c3_60 (e : Evidence) :
    review check_98ff8c4e68c3_60 e = .missing ↔ gap check_98ff8c4e68c3_60 e :=
  gap_iff check_98ff8c4e68c3_60 e
example : tests check_98ff8c4e68c3_60 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第十四条（节选）　省人民代表大会常务委员会讨论、决定重大事项，应当建立健全意见采纳情况反馈机制。
建立与健全事项
-/
def check_015d39ae1895_14 : Rule := ⟨.both, "省人民代表大会常务委员会讨论、决定重大事项，", "意见采纳情况反馈机制"⟩
theorem rule_015d39ae1895_14 (e : Evidence) :
    review check_015d39ae1895_14 e = .missing ↔ gap check_015d39ae1895_14 e :=
  gap_iff check_015d39ae1895_14 e
example : tests check_015d39ae1895_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第十九条（节选）　职工代表大会应当建立健全工作程序、考核、检查、奖惩以及档案管理制度。
建立与健全事项
-/
def check_fcd91a0acfee_19 : Rule := ⟨.both, "职工代表大会", "工作程序、考核、检查、奖惩以及档案管理制度"⟩
theorem rule_fcd91a0acfee_19 (e : Evidence) :
    review check_fcd91a0acfee_19 e = .missing ↔ gap check_fcd91a0acfee_19 e :=
  gap_iff check_fcd91a0acfee_19 e
example : tests check_fcd91a0acfee_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第二十三条（节选）　海关、商务、交通运输等部门应当建立健全合作机制，
建立与健全事项
-/
def check_6c39065599ce_23 : Rule := ⟨.both, "海关、商务、交通运输等部门", "合作机制"⟩
theorem rule_6c39065599ce_23 (e : Evidence) :
    review check_6c39065599ce_23 e = .missing ↔ gap check_6c39065599ce_23 e :=
  gap_iff check_6c39065599ce_23 e
example : tests check_6c39065599ce_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第三十七条（节选）　县级以上人民政府应当完善公共资源交易制度，
健全或完善事项
-/
def check_6c39065599ce_37 : Rule := ⟨.improve, "县级以上人民政府", "公共资源交易制度"⟩
theorem rule_6c39065599ce_37 (e : Evidence) :
    review check_6c39065599ce_37 e = .missing ↔ gap check_6c39065599ce_37 e :=
  gap_iff check_6c39065599ce_37 e
example : tests check_6c39065599ce_37 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第四十六条（节选）　省人民政府有关部门应当建立健全本省统一监管工作平台，
建立与健全事项
-/
def check_6c39065599ce_46 : Rule := ⟨.both, "省人民政府有关部门", "本省统一监管工作平台"⟩
theorem rule_6c39065599ce_46 (e : Evidence) :
    review check_6c39065599ce_46 e = .missing ↔ gap check_6c39065599ce_46 e :=
  gap_iff check_6c39065599ce_46 e
example : tests check_6c39065599ce_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第二十八条（节选）　科学技术研究开发机构、高等学校的主管部门以及科学技术、教育、财政等部门应当建立有利于促进科技成果转化的绩效考核评价体系，
建立或设立事项
-/
def check_e048484a5eee_28 : Rule := ⟨.establish, "科学技术研究开发机构、高等学校的主管部门以及科学技术、教育、财政等部门", "有利于促进科技成果转化的绩效考核评价体系"⟩
theorem rule_e048484a5eee_28 (e : Evidence) :
    review check_e048484a5eee_28 e = .missing ↔ gap check_e048484a5eee_28 e :=
  gap_iff check_e048484a5eee_28 e
example : tests check_e048484a5eee_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc5d94812728
原文节选
第四条（节选）　省、设区的市人民政府应当建立健全先进制造业发展专家咨询机制，
建立与健全事项
-/
def check_a2d56ebfc1c5_4 : Rule := ⟨.both, "省、设区的市人民政府", "先进制造业发展专家咨询机制"⟩
theorem rule_a2d56ebfc1c5_4 (e : Evidence) :
    review check_a2d56ebfc1c5_4 e = .missing ↔ gap check_a2d56ebfc1c5_4 e :=
  gap_iff check_a2d56ebfc1c5_4 e
example : tests check_a2d56ebfc1c5_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第二十四条（节选）　人民法院、人民检察院、公安机关以及其他行政执法部门应当建立健全以案释法工作制度，
建立与健全事项
-/
def check_ff516fa19743_24 : Rule := ⟨.both, "人民法院、人民检察院、公安机关以及其他行政执法部门", "以案释法工作制度"⟩
theorem rule_ff516fa19743_24 (e : Evidence) :
    review check_ff516fa19743_24 e = .missing ↔ gap check_ff516fa19743_24 e :=
  gap_iff check_ff516fa19743_24 e
example : tests check_ff516fa19743_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第二十三条（节选）　从事居家社区养老服务的组织，应当建立健全规章制度，
建立与健全事项
-/
def check_04240c5e77a3_23 : Rule := ⟨.both, "从事居家社区养老服务的组织，", "规章制度"⟩
theorem rule_04240c5e77a3_23 (e : Evidence) :
    review check_04240c5e77a3_23 e = .missing ↔ gap check_04240c5e77a3_23 e :=
  gap_iff check_04240c5e77a3_23 e
example : tests check_04240c5e77a3_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第六十一条（节选）　省人民政府人力资源社会保障、民政部门应当将养老护理员纳入专项职业能力目录，
纳入或列入事项
-/
def check_04240c5e77a3_61 : Rule := ⟨.includeIn "专项职业能力目录", "省人民政府人力资源社会保障、民政部门", "养老护理员"⟩
theorem rule_04240c5e77a3_61 (e : Evidence) :
    review check_04240c5e77a3_61 e = .missing ↔ gap check_04240c5e77a3_61 e :=
  gap_iff check_04240c5e77a3_61 e
example : tests check_04240c5e77a3_61 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第四十三条（节选）　各级人民政府应当建立农民专业合作社贷款担保和风险补偿机制，
建立或设立事项
-/
def check_902dd3cdc014_43 : Rule := ⟨.establish, "各级人民政府", "农民专业合作社贷款担保和风险补偿机制"⟩
theorem rule_902dd3cdc014_43 (e : Evidence) :
    review check_902dd3cdc014_43 e = .missing ↔ gap check_902dd3cdc014_43 e :=
  gap_iff check_902dd3cdc014_43 e
example : tests check_902dd3cdc014_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省南四湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a546a72250f
原文节选
第四条（节选）　南四湖流域所在地设区的市、县（市、区）人民政府应当将生态保护和高质量发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_00050e7e710a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "南四湖流域所在地设区的市、县（市、区）人民政府", "生态保护和高质量发展"⟩
theorem rule_00050e7e710a_4 (e : Evidence) :
    review check_00050e7e710a_4 e = .missing ↔ gap check_00050e7e710a_4 e :=
  gap_iff check_00050e7e710a_4 e
example : tests check_00050e7e710a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第三十八条（节选）　南水北调工程受水区以及相关区域县级以上人民政府应当将水质保护目标情况纳入对有关部门和下级人民政府的考核内容，
纳入或列入事项
-/
def check_fc34e37477a7_38 : Rule := ⟨.includeIn "对有关部门和下级人民政府的考核内容", "南水北调工程受水区以及相关区域县级以上人民政府", "水质保护目标情况"⟩
theorem rule_fc34e37477a7_38 (e : Evidence) :
    review check_fc34e37477a7_38 e = .missing ↔ gap check_fc34e37477a7_38 e :=
  gap_iff check_fc34e37477a7_38 e
example : tests check_fc34e37477a7_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第十三条（节选）　单位实行厂务公开，应当设立意见箱、监督电话和其他信息平台，
建立或设立事项
-/
def check_fedf9fe73e64_13 : Rule := ⟨.establish, "单位实行厂务公开，", "意见箱、监督电话和其他信息平台"⟩
theorem rule_fedf9fe73e64_13 (e : Evidence) :
    review check_fedf9fe73e64_13 e = .missing ↔ gap check_fedf9fe73e64_13 e :=
  gap_iff check_fedf9fe73e64_13 e
example : tests check_fedf9fe73e64_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第十七条（节选）　人民法院、人民检察院和公安、民政等部门以及妇女联合会应当将预防和制止家庭暴力纳入业务培训和统计工作，
纳入或列入事项
-/
def check_056e36bc6b07_17 : Rule := ⟨.includeIn "业务培训和统计工作", "人民法院、人民检察院和公安、民政等部门以及妇女联合会", "预防和制止家庭暴力"⟩
theorem rule_056e36bc6b07_17 (e : Evidence) :
    review check_056e36bc6b07_17 e = .missing ↔ gap check_056e36bc6b07_17 e :=
  gap_iff check_056e36bc6b07_17 e
example : tests check_056e36bc6b07_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第二十二条（节选）　县（市、区）、乡镇、街道、城乡社区网格化服务管理中心应当将反家庭暴力工作纳入信息管理平台。
纳入或列入事项
-/
def check_056e36bc6b07_22 : Rule := ⟨.includeIn "信息管理平台", "县（市、区）、乡镇、街道、城乡社区网格化服务管理中心", "反家庭暴力工作"⟩
theorem rule_056e36bc6b07_22 (e : Evidence) :
    review check_056e36bc6b07_22 e = .missing ↔ gap check_056e36bc6b07_22 e :=
  gap_iff check_056e36bc6b07_22 e
example : tests check_056e36bc6b07_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第三十八条（节选）　司法鉴定机构应当建立鉴定复核制度，
建立或设立事项
-/
def check_980f8451f170_38 : Rule := ⟨.establish, "司法鉴定机构", "鉴定复核制度"⟩
theorem rule_980f8451f170_38 (e : Evidence) :
    review check_980f8451f170_38 e = .missing ↔ gap check_980f8451f170_38 e :=
  gap_iff check_980f8451f170_38 e
example : tests check_980f8451f170_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第二十条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者，应当建立健全固体废物污染防治责任制度，
建立与健全事项
-/
def check_0655d78b77ae_20 : Rule := ⟨.both, "产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者，", "固体废物污染防治责任制度"⟩
theorem rule_0655d78b77ae_20 (e : Evidence) :
    review check_0655d78b77ae_20 e = .missing ↔ gap check_0655d78b77ae_20 e :=
  gap_iff check_0655d78b77ae_20 e
example : tests check_0655d78b77ae_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第二十四条（节选）　赤泥、钛石膏、磷石膏、碱渣、氰化尾渣等工业固体废物历史存量较大的区域，设区的市、县（市、区）人民政府应当制定存量消减计划，
制定文件
-/
def check_0655d78b77ae_24 : Rule := ⟨.formulate, "赤泥、钛石膏、磷石膏、碱渣、氰化尾渣等工业固体废物历史存量较大的区域，设区的市、县（市、区）人民政府", "存量消减计划"⟩
theorem rule_0655d78b77ae_24 (e : Evidence) :
    review check_0655d78b77ae_24 e = .missing ↔ gap check_0655d78b77ae_24 e :=
  gap_iff check_0655d78b77ae_24 e
example : tests check_0655d78b77ae_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第六条（节选）　市、县级人民政府应当将房屋征收与补偿工作经费纳入本级财政预算。
纳入或列入事项
-/
def check_344b89e5164a_6 : Rule := ⟨.includeIn "本级财政预算", "市、县级人民政府", "房屋征收与补偿工作经费"⟩
theorem rule_344b89e5164a_6 (e : Evidence) :
    review check_344b89e5164a_6 e = .missing ↔ gap check_344b89e5164a_6 e :=
  gap_iff check_344b89e5164a_6 e
example : tests check_344b89e5164a_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第十八条（节选）　市、县级人民政府应当制定补助和奖励办法，
制定文件
-/
def check_344b89e5164a_18 : Rule := ⟨.formulate, "市、县级人民政府", "补助和奖励办法"⟩
theorem rule_344b89e5164a_18 (e : Evidence) :
    review check_344b89e5164a_18 e = .missing ↔ gap check_344b89e5164a_18 e :=
  gap_iff check_344b89e5164a_18 e
example : tests check_344b89e5164a_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第二十九条（节选）　工程设施管护主体应当制定管护方案，
制定文件
-/
def check_e93f5c3223c4_29 : Rule := ⟨.formulate, "工程设施管护主体", "管护方案"⟩
theorem rule_e93f5c3223c4_29 (e : Evidence) :
    review check_e93f5c3223c4_29 e = .missing ↔ gap check_e93f5c3223c4_29 e :=
  gap_iff check_e93f5c3223c4_29 e
example : tests check_e93f5c3223c4_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第四十条（节选）　县级以上人民政府国土资源主管部门应当建立健全土地整治从业单位评价制度，
建立与健全事项
-/
def check_e93f5c3223c4_40 : Rule := ⟨.both, "县级以上人民政府国土资源主管部门", "土地整治从业单位评价制度"⟩
theorem rule_e93f5c3223c4_40 (e : Evidence) :
    review check_e93f5c3223c4_40 e = .missing ↔ gap check_e93f5c3223c4_40 e :=
  gap_iff check_e93f5c3223c4_40 e
example : tests check_e93f5c3223c4_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第四十八条（节选）　对产出的农产品污染物含量超标，需要实施修复的农用地地块，土壤污染责任人应当编制修复方案，
编制文件
-/
def check_3bab600ae07f_48 : Rule := ⟨.compile, "对产出的农产品污染物含量超标，需要实施修复的农用地地块，土壤污染责任人", "修复方案"⟩
theorem rule_3bab600ae07f_48 (e : Evidence) :
    review check_3bab600ae07f_48 e = .missing ↔ gap check_3bab600ae07f_48 e :=
  gap_iff check_3bab600ae07f_48 e
example : tests check_3bab600ae07f_48 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第十二条（节选）　权益类交易市场、区域性股权市场、介于现货与期货之间的大宗商品交易市场等地方交易场所，应当健全完善业务规则和管理制度，
健全或完善事项
-/
def check_071ecaa0feff_12 : Rule := ⟨.improve, "权益类交易市场、区域性股权市场、介于现货与期货之间的大宗商品交易市场等地方交易场所，", "完善业务规则和管理制度"⟩
theorem rule_071ecaa0feff_12 (e : Evidence) :
    review check_071ecaa0feff_12 e = .missing ↔ gap check_071ecaa0feff_12 e :=
  gap_iff check_071ecaa0feff_12 e
example : tests check_071ecaa0feff_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第二十一条（节选）　省、设区的市人民政府地方金融监管机构应当编制本行政区域的金融发展规划，
编制文件
-/
def check_071ecaa0feff_21 : Rule := ⟨.compile, "省、设区的市人民政府地方金融监管机构", "本行政区域的金融发展规划"⟩
theorem rule_071ecaa0feff_21 (e : Evidence) :
    review check_071ecaa0feff_21 e = .missing ↔ gap check_071ecaa0feff_21 e :=
  gap_iff check_071ecaa0feff_21 e
example : tests check_071ecaa0feff_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第二十八条（节选）　城乡规划编制行业应当建立健全自律组织，
建立与健全事项
-/
def check_7633544400d9_28 : Rule := ⟨.both, "城乡规划编制行业", "自律组织"⟩
theorem rule_7633544400d9_28 (e : Evidence) :
    review check_7633544400d9_28 e = .missing ↔ gap check_7633544400d9_28 e :=
  gap_iff check_7633544400d9_28 e
example : tests check_7633544400d9_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第六十条（节选）　省、城市、县人民政府及其城乡规划主管部门应当建立健全城乡规划监管制度，
建立与健全事项
-/
def check_7633544400d9_60 : Rule := ⟨.both, "省、城市、县人民政府及其城乡规划主管部门", "城乡规划监管制度"⟩
theorem rule_7633544400d9_60 (e : Evidence) :
    review check_7633544400d9_60 e = .missing ↔ gap check_7633544400d9_60 e :=
  gap_iff check_7633544400d9_60 e
example : tests check_7633544400d9_60 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第十五条（节选）　城市新区开发和旧区改造，应当把市政公用基础设施配套建设项目纳入建设和改造计划，
纳入或列入事项
-/
def check_64e2ab4459f9_15 : Rule := ⟨.includeIn "建设和改造计划", "城市新区开发和旧区改造，", "市政公用基础设施配套建设项目"⟩
theorem rule_64e2ab4459f9_15 (e : Evidence) :
    review check_64e2ab4459f9_15 e = .missing ↔ gap check_64e2ab4459f9_15 e :=
  gap_iff check_64e2ab4459f9_15 e
example : tests check_64e2ab4459f9_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第二十二条（节选）　公共数据提供单位应当建立数据开放范围动态调整机制，
建立或设立事项
-/
def check_039a7bf182e0_22 : Rule := ⟨.establish, "公共数据提供单位", "数据开放范围动态调整机制"⟩
theorem rule_039a7bf182e0_22 (e : Evidence) :
    review check_039a7bf182e0_22 e = .missing ↔ gap check_039a7bf182e0_22 e :=
  gap_iff check_039a7bf182e0_22 e
example : tests check_039a7bf182e0_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第四十五条（节选）　数据交易平台运营者应当制定数据交易、信息披露、自律监管等规则，
制定文件
-/
def check_039a7bf182e0_45 : Rule := ⟨.formulate, "数据交易平台运营者", "数据交易、信息披露、自律监管等规则"⟩
theorem rule_039a7bf182e0_45 (e : Evidence) :
    review check_039a7bf182e0_45 e = .missing ↔ gap check_039a7bf182e0_45 e :=
  gap_iff check_039a7bf182e0_45 e
example : tests check_039a7bf182e0_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第二十五条（节选）　设区的市、县（市、区）人民政府应当制定本行政区域锅炉整治计划，
制定文件
-/
def check_3a96df763123_25 : Rule := ⟨.formulate, "设区的市、县（市、区）人民政府", "本行政区域锅炉整治计划"⟩
theorem rule_3a96df763123_25 (e : Evidence) :
    review check_3a96df763123_25 e = .missing ↔ gap check_3a96df763123_25 e :=
  gap_iff check_3a96df763123_25 e
example : tests check_3a96df763123_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第三十一条（节选）　石化、重点有机化工等工业企业应当建立泄漏检测与修复体系，
建立或设立事项
-/
def check_3a96df763123_31 : Rule := ⟨.establish, "石化、重点有机化工等工业企业", "泄漏检测与修复体系"⟩
theorem rule_3a96df763123_31 (e : Evidence) :
    review check_3a96df763123_31 e = .missing ↔ gap check_3a96df763123_31 e :=
  gap_iff check_3a96df763123_31 e
example : tests check_3a96df763123_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第五十九条（节选）　县级以上人民政府司法行政部门应当将婚姻家庭纠纷人民调解工作纳入基层公共法律服务体系，
纳入或列入事项
-/
def check_4a21d4f72ac0_59 : Rule := ⟨.includeIn "基层公共法律服务体系", "县级以上人民政府司法行政部门", "婚姻家庭纠纷人民调解工作"⟩
theorem rule_4a21d4f72ac0_59 (e : Evidence) :
    review check_4a21d4f72ac0_59 e = .missing ↔ gap check_4a21d4f72ac0_59 e :=
  gap_iff check_4a21d4f72ac0_59 e
example : tests check_4a21d4f72ac0_59 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第三十二条（节选）　幼儿园应当建立完善教职工绩效考核制度，
建立与健全事项
-/
def check_1aa457435d95_32 : Rule := ⟨.both, "幼儿园", "教职工绩效考核制度"⟩
theorem rule_1aa457435d95_32 (e : Evidence) :
    review check_1aa457435d95_32 e = .missing ↔ gap check_1aa457435d95_32 e :=
  gap_iff check_1aa457435d95_32 e
example : tests check_1aa457435d95_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第三十三条（节选）　幼儿园应当建立儿童交接、登记等制度。
建立或设立事项
-/
def check_1aa457435d95_33 : Rule := ⟨.establish, "幼儿园", "儿童交接、登记等制度"⟩
theorem rule_1aa457435d95_33 (e : Evidence) :
    review check_1aa457435d95_33 e = .missing ↔ gap check_1aa457435d95_33 e :=
  gap_iff check_1aa457435d95_33 e
example : tests check_1aa457435d95_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第三十四条（节选）　为学生提供住宿的学校应当建立健全宿舍安全管理制度，
建立与健全事项
-/
def check_a9a199b748f7_34 : Rule := ⟨.both, "为学生提供住宿的学校", "宿舍安全管理制度"⟩
theorem rule_a9a199b748f7_34 (e : Evidence) :
    review check_a9a199b748f7_34 e = .missing ↔ gap check_a9a199b748f7_34 e :=
  gap_iff check_a9a199b748f7_34 e
example : tests check_a9a199b748f7_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第二十二条（节选）　从业人员三百人以上的高危生产经营单位和从业人员一千人以上的其他生产经营单位，应当建立安全生产委员会。
建立或设立事项
-/
def check_f2944509df6c_22 : Rule := ⟨.establish, "从业人员三百人以上的高危生产经营单位和从业人员一千人以上的其他生产经营单位，", "安全生产委员会"⟩
theorem rule_f2944509df6c_22 (e : Evidence) :
    review check_f2944509df6c_22 e = .missing ↔ gap check_f2944509df6c_22 e :=
  gap_iff check_f2944509df6c_22 e
example : tests check_f2944509df6c_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第五十六条（节选）　负有安全生产监督管理职责的部门应当建立安全生产违法行为信息库，
建立或设立事项
-/
def check_f2944509df6c_56 : Rule := ⟨.establish, "负有安全生产监督管理职责的部门", "安全生产违法行为信息库"⟩
theorem rule_f2944509df6c_56 (e : Evidence) :
    review check_f2944509df6c_56 e = .missing ↔ gap check_f2944509df6c_56 e :=
  gap_iff check_f2944509df6c_56 e
example : tests check_f2944509df6c_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第二十九条（节选）　县级人民政府农业农村、林业等主管部门和不动产登记机构，应当建立并完善土地承包经营信息查询机制，
建立与健全事项
-/
def check_8d42223c7d3d_29 : Rule := ⟨.both, "县级人民政府农业农村、林业等主管部门和不动产登记机构，", "土地承包经营信息查询机制"⟩
theorem rule_8d42223c7d3d_29 (e : Evidence) :
    review check_8d42223c7d3d_29 e = .missing ↔ gap check_8d42223c7d3d_29 e :=
  gap_iff check_8d42223c7d3d_29 e
example : tests check_8d42223c7d3d_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第二十三条（节选）　县级以上人民政府应当建立完善残疾人医疗救助制度，
建立与健全事项
-/
def check_e6aa27b1e2a6_23 : Rule := ⟨.both, "县级以上人民政府", "残疾人医疗救助制度"⟩
theorem rule_e6aa27b1e2a6_23 (e : Evidence) :
    review check_e6aa27b1e2a6_23 e = .missing ↔ gap check_e6aa27b1e2a6_23 e :=
  gap_iff check_e6aa27b1e2a6_23 e
example : tests check_e6aa27b1e2a6_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第四十二条（节选）　有条件的县级以上人民政府应当建立残疾人文化活动中心和体育训练中心。
建立或设立事项
-/
def check_e6aa27b1e2a6_42 : Rule := ⟨.establish, "有条件的县级以上人民政府", "残疾人文化活动中心和体育训练中心"⟩
theorem rule_e6aa27b1e2a6_42 (e : Evidence) :
    review check_e6aa27b1e2a6_42 e = .missing ↔ gap check_e6aa27b1e2a6_42 e :=
  gap_iff check_e6aa27b1e2a6_42 e
example : tests check_e6aa27b1e2a6_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第五十三条（节选）　各级应当建立残疾人法律救助工作协调机制，
建立或设立事项
-/
def check_e6aa27b1e2a6_53 : Rule := ⟨.establish, "各级", "残疾人法律救助工作协调机制"⟩
theorem rule_e6aa27b1e2a6_53 (e : Evidence) :
    review check_e6aa27b1e2a6_53 e = .missing ↔ gap check_e6aa27b1e2a6_53 e :=
  gap_iff check_e6aa27b1e2a6_53 e
example : tests check_e6aa27b1e2a6_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第五十六条（节选）　县级以上人民政府有关部门应当将配套建设无障碍设施的内容列入建设项目审查范围；
纳入或列入事项
-/
def check_e6aa27b1e2a6_56 : Rule := ⟨.includeIn "建设项目审查范围", "县级以上人民政府有关部门", "配套建设无障碍设施的内容"⟩
theorem rule_e6aa27b1e2a6_56 (e : Evidence) :
    review check_e6aa27b1e2a6_56 e = .missing ↔ gap check_e6aa27b1e2a6_56 e :=
  gap_iff check_e6aa27b1e2a6_56 e
example : tests check_e6aa27b1e2a6_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第五十八条（节选）　工业和信息化、广播电视等部门，移动通信等信息化服务企业应当将无障碍信息交流纳入信息化建设规划，
纳入或列入事项
-/
def check_e6aa27b1e2a6_58 : Rule := ⟨.includeIn "信息化建设规划", "工业和信息化、广播电视等部门，移动通信等信息化服务企业", "无障碍信息交流"⟩
theorem rule_e6aa27b1e2a6_58 (e : Evidence) :
    review check_e6aa27b1e2a6_58 e = .missing ↔ gap check_e6aa27b1e2a6_58 e :=
  gap_iff check_e6aa27b1e2a6_58 e
example : tests check_e6aa27b1e2a6_58 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第十七条（节选）　矿山企业每年应当编制灾害和事故预防措施计划，
编制文件
-/
def check_79f283f17670_17 : Rule := ⟨.compile, "矿山企业每年", "灾害和事故预防措施计划"⟩
theorem rule_79f283f17670_17 (e : Evidence) :
    review check_79f283f17670_17 e = .missing ↔ gap check_79f283f17670_17 e :=
  gap_iff check_79f283f17670_17 e
example : tests check_79f283f17670_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第二十八条（节选）　学校、幼儿园应当建立健全家庭教育指导服务工作制度，
建立与健全事项
-/
def check_472da91e071c_28 : Rule := ⟨.both, "学校、幼儿园", "家庭教育指导服务工作制度"⟩
theorem rule_472da91e071c_28 (e : Evidence) :
    review check_472da91e071c_28 e = .missing ↔ gap check_472da91e071c_28 e :=
  gap_iff check_472da91e071c_28 e
example : tests check_472da91e071c_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第四条（节选）　各级人民政府应当将扩大就业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b44000a27e24_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "各级人民政府", "扩大就业"⟩
theorem rule_b44000a27e24_4 (e : Evidence) :
    review check_b44000a27e24_4 e = .missing ↔ gap check_b44000a27e24_4 e :=
  gap_iff check_b44000a27e24_4 e
example : tests check_b44000a27e24_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第八条（节选）　地方总工会、地方产业工会、基层工会应当设立工会劳动法律监督委员会。
建立或设立事项
-/
def check_6d6846166020_8 : Rule := ⟨.establish, "地方总工会、地方产业工会、基层工会", "工会劳动法律监督委员会"⟩
theorem rule_6d6846166020_8 (e : Evidence) :
    review check_6d6846166020_8 e = .missing ↔ gap check_6d6846166020_8 e :=
  gap_iff check_6d6846166020_8 e
example : tests check_6d6846166020_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第四十一条（节选）　建设工程勘察、设计企业应当建立健全质量保证制度和责任追究制度。
建立与健全事项
-/
def check_a1f0a083c243_41 : Rule := ⟨.both, "建设工程勘察、设计企业", "质量保证制度和责任追究制度"⟩
theorem rule_a1f0a083c243_41 (e : Evidence) :
    review check_a1f0a083c243_41 e = .missing ↔ gap check_a1f0a083c243_41 e :=
  gap_iff check_a1f0a083c243_41 e
example : tests check_a1f0a083c243_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第四十八条（节选）　住房城乡建设、交通运输、水利等主管部门应当建立和完善勘察设计质量管理体系、监督检查机制和质量事故报告制度，
建立与健全事项
-/
def check_a1f0a083c243_48 : Rule := ⟨.both, "住房城乡建设、交通运输、水利等主管部门", "勘察设计质量管理体系、监督检查机制和质量事故报告制度"⟩
theorem rule_a1f0a083c243_48 (e : Evidence) :
    review check_a1f0a083c243_48 e = .missing ↔ gap check_a1f0a083c243_48 e :=
  gap_iff check_a1f0a083c243_48 e
example : tests check_a1f0a083c243_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第十九条（节选）　位于地震动峰值加速度分区值0.20g以上地区的大型工矿、电力企业和易发生严重次生灾害的生产企业，应当编制本企业的抗震防灾规划方案。
编制文件
-/
def check_6d8e39b17234_19 : Rule := ⟨.compile, "位于地震动峰值加速度分区值0.20g以上地区的大型工矿、电力企业和易发生严重次生灾害的生产企业，", "本企业的抗震防灾规划方案"⟩
theorem rule_6d8e39b17234_19 (e : Evidence) :
    review check_6d8e39b17234_19 e = .missing ↔ gap check_6d8e39b17234_19 e :=
  gap_iff check_6d8e39b17234_19 e
example : tests check_6d8e39b17234_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第十六条（节选）　邮政管理机构、发展改革、交通运输、商务、海关等部门，应当建立快件跨境协作机制，
建立或设立事项
-/
def check_95a1acd2776b_16 : Rule := ⟨.establish, "邮政管理机构、发展改革、交通运输、商务、海关等部门，", "快件跨境协作机制"⟩
theorem rule_95a1acd2776b_16 (e : Evidence) :
    review check_95a1acd2776b_16 e = .missing ↔ gap check_95a1acd2776b_16 e :=
  gap_iff check_95a1acd2776b_16 e
example : tests check_95a1acd2776b_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第十九条（节选）　快递经营企业应当建立信息化管理系统，
建立或设立事项
-/
def check_95a1acd2776b_19 : Rule := ⟨.establish, "快递经营企业", "信息化管理系统"⟩
theorem rule_95a1acd2776b_19 (e : Evidence) :
    review check_95a1acd2776b_19 e = .missing ↔ gap check_95a1acd2776b_19 e :=
  gap_iff check_95a1acd2776b_19 e
example : tests check_95a1acd2776b_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第二十四条（节选）　发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展慈善募捐时，有关人民政府应当建立协调机制，
建立或设立事项
-/
def check_5f75e283cdf8_24 : Rule := ⟨.establish, "发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展慈善募捐时，有关人民政府", "协调机制"⟩
theorem rule_5f75e283cdf8_24 (e : Evidence) :
    review check_5f75e283cdf8_24 e = .missing ↔ gap check_5f75e283cdf8_24 e :=
  gap_iff check_5f75e283cdf8_24 e
example : tests check_5f75e283cdf8_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第二十七条（节选）　求助人通过广播、电视、报刊以及互联网信息服务提供者、电信运营商等信息发布平台向社会发布求助信息的，信息发布平台应当健全审核机制，
健全或完善事项
-/
def check_5f75e283cdf8_27 : Rule := ⟨.improve, "求助人通过广播、电视、报刊以及互联网信息服务提供者、电信运营商等信息发布平台向社会发布求助信息的，信息发布平台", "审核机制"⟩
theorem rule_5f75e283cdf8_27 (e : Evidence) :
    review check_5f75e283cdf8_27 e = .missing ↔ gap check_5f75e283cdf8_27 e :=
  gap_iff check_5f75e283cdf8_27 e
example : tests check_5f75e283cdf8_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第七条（节选）　省人民政府工业和信息化、数据管理、市场监督管理等部门应当建立健全数字经济标准体系。
建立与健全事项
-/
def check_81e5af9cff7a_7 : Rule := ⟨.both, "省人民政府工业和信息化、数据管理、市场监督管理等部门", "数字经济标准体系"⟩
theorem rule_81e5af9cff7a_7 (e : Evidence) :
    review check_81e5af9cff7a_7 e = .missing ↔ gap check_81e5af9cff7a_7 e :=
  gap_iff check_81e5af9cff7a_7 e
example : tests check_81e5af9cff7a_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第六条（节选）　县级以上人民政府应当将文物保护事业纳入国民经济和社会发展规划以及国土空间规划，
纳入或列入事项
-/
def check_bf4fbe9dcf81_6 : Rule := ⟨.includeIn "国民经济和社会发展规划以及国土空间规划", "县级以上人民政府", "文物保护事业"⟩
theorem rule_bf4fbe9dcf81_6 (e : Evidence) :
    review check_bf4fbe9dcf81_6 e = .missing ↔ gap check_bf4fbe9dcf81_6 e :=
  gap_iff check_bf4fbe9dcf81_6 e
example : tests check_bf4fbe9dcf81_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第六十一条（节选）　县级以上人民政府文物行政部门和依法承担文物行政执法职能的机构，应当建立健全文物保护监督检查制度，
建立与健全事项
-/
def check_bf4fbe9dcf81_61 : Rule := ⟨.both, "县级以上人民政府文物行政部门和依法承担文物行政执法职能的机构，", "文物保护监督检查制度"⟩
theorem rule_bf4fbe9dcf81_61 (e : Evidence) :
    review check_bf4fbe9dcf81_61 e = .missing ↔ gap check_bf4fbe9dcf81_61 e :=
  gap_iff check_bf4fbe9dcf81_61 e
example : tests check_bf4fbe9dcf81_61 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第十九条（节选）　学校应当完善未成年学生心理健康筛查和早期干预机制，
健全或完善事项
-/
def check_bb709dcc5de3_19 : Rule := ⟨.improve, "学校", "未成年学生心理健康筛查和早期干预机制"⟩
theorem rule_bb709dcc5de3_19 (e : Evidence) :
    review check_bb709dcc5de3_19 e = .missing ↔ gap check_bb709dcc5de3_19 e :=
  gap_iff check_bb709dcc5de3_19 e
example : tests check_bb709dcc5de3_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第六十三条（节选）　县级人民政府、乡镇人民政府、街道办事处应当建立帮扶联系留守未成年人制度，
建立或设立事项
-/
def check_bb709dcc5de3_63 : Rule := ⟨.establish, "县级人民政府、乡镇人民政府、街道办事处", "帮扶联系留守未成年人制度"⟩
theorem rule_bb709dcc5de3_63 (e : Evidence) :
    review check_bb709dcc5de3_63 e = .missing ↔ gap check_bb709dcc5de3_63 e :=
  gap_iff check_bb709dcc5de3_63 e
example : tests check_bb709dcc5de3_63 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第六十四条（节选）　县级以上人民政府应当完善控辍保学工作机制，
健全或完善事项
-/
def check_bb709dcc5de3_64 : Rule := ⟨.improve, "县级以上人民政府", "控辍保学工作机制"⟩
theorem rule_bb709dcc5de3_64 (e : Evidence) :
    review check_bb709dcc5de3_64 e = .missing ↔ gap check_bb709dcc5de3_64 e :=
  gap_iff check_bb709dcc5de3_64 e
example : tests check_bb709dcc5de3_64 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第十三条（节选）　使用重型柴油车、重型燃气车等重型货车数量较多的重点用车单位应当建立机动车排气污染防治责任制度和环保达标保障体系，
建立或设立事项
-/
def check_8020718a9deb_13 : Rule := ⟨.establish, "使用重型柴油车、重型燃气车等重型货车数量较多的重点用车单位", "机动车排气污染防治责任制度和环保达标保障体系"⟩
theorem rule_8020718a9deb_13 (e : Evidence) :
    review check_8020718a9deb_13 e = .missing ↔ gap check_8020718a9deb_13 e :=
  gap_iff check_8020718a9deb_13 e
example : tests check_8020718a9deb_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第四条（节选）　村应当建立村务监督委员会，
建立或设立事项
-/
def check_73c4da83116c_4 : Rule := ⟨.establish, "村", "村务监督委员会"⟩
theorem rule_73c4da83116c_4 (e : Evidence) :
    review check_73c4da83116c_4 e = .missing ↔ gap check_73c4da83116c_4 e :=
  gap_iff check_73c4da83116c_4 e
example : tests check_73c4da83116c_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第七条（节选）　省人民政府及其有关部门应当将经济社会效益明显、具有创新性和引领示范作用的技术标准纳入科学技术奖励范围。
纳入或列入事项
-/
def check_9a2c971c9263_7 : Rule := ⟨.includeIn "科学技术奖励范围", "省人民政府及其有关部门", "经济社会效益明显、具有创新性和引领示范作用的技术标准"⟩
theorem rule_9a2c971c9263_7 (e : Evidence) :
    review check_9a2c971c9263_7 e = .missing ↔ gap check_9a2c971c9263_7 e :=
  gap_iff check_9a2c971c9263_7 e
example : tests check_9a2c971c9263_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第六十条（节选）　对承担残疾儿童、孤独症儿童康复救助基本服务项目的残疾人康复机构，县级以上人民政府有关部门和残疾人联合会应当建立定期检查、综合评估机制和科学合理的康复服务定价机制，
建立或设立事项
-/
def check_3fb46c567450_60 : Rule := ⟨.establish, "对承担残疾儿童、孤独症儿童康复救助基本服务项目的残疾人康复机构，县级以上人民政府有关部门和残疾人联合会", "定期检查、综合评估机制和科学合理的康复服务定价机制"⟩
theorem rule_3fb46c567450_60 (e : Evidence) :
    review check_3fb46c567450_60 e = .missing ↔ gap check_3fb46c567450_60 e :=
  gap_iff check_3fb46c567450_60 e
example : tests check_3fb46c567450_60 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第四十三条（节选）　市场监督管理部门应当健全知识产权保护体系，
健全或完善事项
-/
def check_84990a8038d7_43 : Rule := ⟨.improve, "市场监督管理部门", "知识产权保护体系"⟩
theorem rule_84990a8038d7_43 (e : Evidence) :
    review check_84990a8038d7_43 e = .missing ↔ gap check_84990a8038d7_43 e :=
  gap_iff check_84990a8038d7_43 e
example : tests check_84990a8038d7_43 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文节选
第十条（节选）　省气象主管机构应当建立、完善气候资源数据库和共享目录，
建立与健全事项
-/
def check_a4432ed75afa_10 : Rule := ⟨.both, "省气象主管机构", "气候资源数据库和共享目录"⟩
theorem rule_a4432ed75afa_10 (e : Evidence) :
    review check_a4432ed75afa_10 e = .missing ↔ gap check_a4432ed75afa_10 e :=
  gap_iff check_a4432ed75afa_10 e
example : tests check_a4432ed75afa_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第十九条（节选）　在林区采伐林木的，应当制定含有水土保持措施的采伐方案，
制定文件
-/
def check_30cb59a90895_19 : Rule := ⟨.formulate, "在林区采伐林木的，", "含有水土保持措施的采伐方案"⟩
theorem rule_30cb59a90895_19 (e : Evidence) :
    review check_30cb59a90895_19 e = .missing ↔ gap check_30cb59a90895_19 e :=
  gap_iff check_30cb59a90895_19 e
example : tests check_30cb59a90895_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第五十一条（节选）　县级以上人民政府水行政主管部门应当建立投诉、举报受理制度，
建立或设立事项
-/
def check_30cb59a90895_51 : Rule := ⟨.establish, "县级以上人民政府水行政主管部门", "投诉、举报受理制度"⟩
theorem rule_30cb59a90895_51 (e : Evidence) :
    review check_30cb59a90895_51 e = .missing ↔ gap check_30cb59a90895_51 e :=
  gap_iff check_30cb59a90895_51 e
example : tests check_30cb59a90895_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第四条（节选）　县级以上人民政府应当将水环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8979e7549857_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "水环境保护工作"⟩
theorem rule_8979e7549857_4 (e : Evidence) :
    review check_8979e7549857_4 e = .missing ↔ gap check_8979e7549857_4 e :=
  gap_iff check_8979e7549857_4 e
example : tests check_8979e7549857_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第三十四条（节选）　省交通运输主管部门应当制定浮桥检验技术规范，
制定文件
-/
def check_be691cf34257_34 : Rule := ⟨.formulate, "省交通运输主管部门", "浮桥检验技术规范"⟩
theorem rule_be691cf34257_34 (e : Evidence) :
    review check_be691cf34257_34 e = .missing ↔ gap check_be691cf34257_34 e :=
  gap_iff check_be691cf34257_34 e
example : tests check_be691cf34257_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第二十一条（节选）　公路超限检测站应当建立健全工作制度，
建立与健全事项
-/
def check_766ff4c17d8e_21 : Rule := ⟨.both, "公路超限检测站", "工作制度"⟩
theorem rule_766ff4c17d8e_21 (e : Evidence) :
    review check_766ff4c17d8e_21 e = .missing ↔ gap check_766ff4c17d8e_21 e :=
  gap_iff check_766ff4c17d8e_21 e
example : tests check_766ff4c17d8e_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第二十九条（节选）　省人民政府交通运输、公安等部门应当建立健全治理货物运输车辆超限超载信息互联互通机制，
建立与健全事项
-/
def check_766ff4c17d8e_29 : Rule := ⟨.both, "省人民政府交通运输、公安等部门", "治理货物运输车辆超限超载信息互联互通机制"⟩
theorem rule_766ff4c17d8e_29 (e : Evidence) :
    review check_766ff4c17d8e_29 e = .missing ↔ gap check_766ff4c17d8e_29 e :=
  gap_iff check_766ff4c17d8e_29 e
example : tests check_766ff4c17d8e_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第七条（节选）　县级以上人民政府应当将法治宣传教育纳入国民经济和社会发展规划以及政府公共服务体系，
纳入或列入事项
-/
def check_4a81bc7ce7e2_7 : Rule := ⟨.includeIn "国民经济和社会发展规划以及政府公共服务体系", "县级以上人民政府", "法治宣传教育"⟩
theorem rule_4a81bc7ce7e2_7 (e : Evidence) :
    review check_4a81bc7ce7e2_7 e = .missing ↔ gap check_4a81bc7ce7e2_7 e :=
  gap_iff check_4a81bc7ce7e2_7 e
example : tests check_4a81bc7ce7e2_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第六条（节选）　省和沿海设区的市、县（市、区）人民政府应当将海上搜寻救助事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b778c354ebb3_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省和沿海设区的市、县（市、区）人民政府", "海上搜寻救助事业"⟩
theorem rule_b778c354ebb3_6 (e : Evidence) :
    review check_b778c354ebb3_6 e = .missing ↔ gap check_b778c354ebb3_6 e :=
  gap_iff check_b778c354ebb3_6 e
example : tests check_b778c354ebb3_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第八条（节选）　省和沿海设区的市、县（市、区）人民政府应当建立健全海上搜寻救助补偿和奖励制度，
建立与健全事项
-/
def check_b778c354ebb3_8 : Rule := ⟨.both, "省和沿海设区的市、县（市、区）人民政府", "海上搜寻救助补偿和奖励制度"⟩
theorem rule_b778c354ebb3_8 (e : Evidence) :
    review check_b778c354ebb3_8 e = .missing ↔ gap check_b778c354ebb3_8 e :=
  gap_iff check_b778c354ebb3_8 e
example : tests check_b778c354ebb3_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第十条（节选）　沿海设区的市、县（市、区）人民政府应当设立海上搜救中心，
建立或设立事项
-/
def check_b778c354ebb3_10 : Rule := ⟨.establish, "沿海设区的市、县（市、区）人民政府", "海上搜救中心"⟩
theorem rule_b778c354ebb3_10 (e : Evidence) :
    review check_b778c354ebb3_10 e = .missing ↔ gap check_b778c354ebb3_10 e :=
  gap_iff check_b778c354ebb3_10 e
example : tests check_b778c354ebb3_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第四十五条（节选）　从事专业搜寻救助和被确定为搜寻救助力量的单位，应当建立健全应急值班和通信联络制度，
建立与健全事项
-/
def check_b778c354ebb3_45 : Rule := ⟨.both, "从事专业搜寻救助和被确定为搜寻救助力量的单位，", "应急值班和通信联络制度"⟩
theorem rule_b778c354ebb3_45 (e : Evidence) :
    review check_b778c354ebb3_45 e = .missing ↔ gap check_b778c354ebb3_45 e :=
  gap_iff check_b778c354ebb3_45 e
example : tests check_b778c354ebb3_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第三十八条（节选）　修复重要湿地应当编制湿地修复方案。
编制文件
-/
def check_e416b85a7b66_38 : Rule := ⟨.compile, "修复重要湿地", "湿地修复方案"⟩
theorem rule_e416b85a7b66_38 (e : Evidence) :
    review check_e416b85a7b66_38 e = .missing ↔ gap check_e416b85a7b66_38 e :=
  gap_iff check_e416b85a7b66_38 e
example : tests check_e416b85a7b66_38 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第七十三条（节选）　物业管理、综合执法、公安、自然资源、生态环境等部门应当建立违法行为投诉登记制度，
建立或设立事项
-/
def check_4a45af942e52_73 : Rule := ⟨.establish, "物业管理、综合执法、公安、自然资源、生态环境等部门", "违法行为投诉登记制度"⟩
theorem rule_4a45af942e52_73 (e : Evidence) :
    review check_4a45af942e52_73 e = .missing ↔ gap check_4a45af942e52_73 e :=
  gap_iff check_4a45af942e52_73 e
example : tests check_4a45af942e52_73 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第二十九条（节选）　对特殊需要学生实施职业教育的学校，应当建立特殊需要学生职业能力档案，
建立或设立事项
-/
def check_8055cd1bac91_29 : Rule := ⟨.establish, "对特殊需要学生实施职业教育的学校，", "特殊需要学生职业能力档案"⟩
theorem rule_8055cd1bac91_29 (e : Evidence) :
    review check_8055cd1bac91_29 e = .missing ↔ gap check_8055cd1bac91_29 e :=
  gap_iff check_8055cd1bac91_29 e
example : tests check_8055cd1bac91_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第三十七条（节选）　县级以上人民政府教育行政部门应当将特殊教育教师的培训纳入教师培训计划，
纳入或列入事项
-/
def check_8055cd1bac91_37 : Rule := ⟨.includeIn "教师培训计划", "县级以上人民政府教育行政部门", "特殊教育教师的培训"⟩
theorem rule_8055cd1bac91_37 (e : Evidence) :
    review check_8055cd1bac91_37 e = .missing ↔ gap check_8055cd1bac91_37 e :=
  gap_iff check_8055cd1bac91_37 e
example : tests check_8055cd1bac91_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第二十条（节选）　在省级预算执行中，需要动用超预算收入追加支出时，省政府应当编制超预算收入使用方案，
编制文件
-/
def check_effea198ecce_20 : Rule := ⟨.compile, "在省级预算执行中，需要动用超预算收入追加支出时，省政府", "超预算收入使用方案"⟩
theorem rule_effea198ecce_20 (e : Evidence) :
    review check_effea198ecce_20 e = .missing ↔ gap check_effea198ecce_20 e :=
  gap_iff check_effea198ecce_20 e
example : tests check_effea198ecce_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第十五条（节选）　企业、高等学校、科研机构应当建立健全知识产权管理制度，
建立与健全事项
-/
def check_b7e696fad17c_15 : Rule := ⟨.both, "企业、高等学校、科研机构", "知识产权管理制度"⟩
theorem rule_b7e696fad17c_15 (e : Evidence) :
    review check_b7e696fad17c_15 e = .missing ↔ gap check_b7e696fad17c_15 e :=
  gap_iff check_b7e696fad17c_15 e
example : tests check_b7e696fad17c_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第二十三条（节选）　县级以上人民政府负责知识产权保护的部门应当完善知识产权投诉、举报处理机制，
健全或完善事项
-/
def check_b7e696fad17c_23 : Rule := ⟨.improve, "县级以上人民政府负责知识产权保护的部门", "知识产权投诉、举报处理机制"⟩
theorem rule_b7e696fad17c_23 (e : Evidence) :
    review check_b7e696fad17c_23 e = .missing ↔ gap check_b7e696fad17c_23 e :=
  gap_iff check_b7e696fad17c_23 e
example : tests check_b7e696fad17c_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第三十三条（节选）　专业市场主办方应当健全知识产权保护机制，
健全或完善事项
-/
def check_b7e696fad17c_33 : Rule := ⟨.improve, "专业市场主办方", "知识产权保护机制"⟩
theorem rule_b7e696fad17c_33 (e : Evidence) :
    review check_b7e696fad17c_33 e = .missing ↔ gap check_b7e696fad17c_33 e :=
  gap_iff check_b7e696fad17c_33 e
example : tests check_b7e696fad17c_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第七条（节选）　文化、新闻出版广电主管部门应当将社会科学普及纳入公共文化服务体系，
纳入或列入事项
-/
def check_43925676c8d7_7 : Rule := ⟨.includeIn "公共文化服务体系", "文化、新闻出版广电主管部门", "社会科学普及"⟩
theorem rule_43925676c8d7_7 (e : Evidence) :
    review check_43925676c8d7_7 e = .missing ↔ gap check_43925676c8d7_7 e :=
  gap_iff check_43925676c8d7_7 e
example : tests check_43925676c8d7_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第二十条（节选）　图书出版、发行单位应当将社会科学普及作品纳入出版、发行计划，
纳入或列入事项
-/
def check_43925676c8d7_20 : Rule := ⟨.includeIn "出版、发行计划", "图书出版、发行单位", "社会科学普及作品"⟩
theorem rule_43925676c8d7_20 (e : Evidence) :
    review check_43925676c8d7_20 e = .missing ↔ gap check_43925676c8d7_20 e :=
  gap_iff check_43925676c8d7_20 e
example : tests check_43925676c8d7_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第三十三条（节选）　县级以上社会科学界联合会应当建立和完善社会科学普及示范体系，
建立与健全事项
-/
def check_43925676c8d7_33 : Rule := ⟨.both, "县级以上社会科学界联合会", "社会科学普及示范体系"⟩
theorem rule_43925676c8d7_33 (e : Evidence) :
    review check_43925676c8d7_33 e = .missing ↔ gap check_43925676c8d7_33 e :=
  gap_iff check_43925676c8d7_33 e
example : tests check_43925676c8d7_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第三十四条（节选）　省、设区的市社会科学界联合会应当建立社会科学普及指导员制度，
建立或设立事项
-/
def check_43925676c8d7_34 : Rule := ⟨.establish, "省、设区的市社会科学界联合会", "社会科学普及指导员制度"⟩
theorem rule_43925676c8d7_34 (e : Evidence) :
    review check_43925676c8d7_34 e = .missing ↔ gap check_43925676c8d7_34 e :=
  gap_iff check_43925676c8d7_34 e
example : tests check_43925676c8d7_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第十九条（节选）　品种审定委员会应当建立审定档案，
建立或设立事项
-/
def check_d9e5e12fe0d8_19 : Rule := ⟨.establish, "品种审定委员会", "审定档案"⟩
theorem rule_d9e5e12fe0d8_19 (e : Evidence) :
    review check_d9e5e12fe0d8_19 e = .missing ↔ gap check_d9e5e12fe0d8_19 e :=
  gap_iff check_d9e5e12fe0d8_19 e
example : tests check_d9e5e12fe0d8_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第三十五条（节选）　各级人民政府、企业事业单位和社会组织应当完善体现知识、技术等创新要素价值的收益分配机制，
健全或完善事项
-/
def check_4b91f803c4ce_35 : Rule := ⟨.improve, "各级人民政府、企业事业单位和社会组织", "体现知识、技术等创新要素价值的收益分配机制"⟩
theorem rule_4b91f803c4ce_35 (e : Evidence) :
    review check_4b91f803c4ce_35 e = .missing ↔ gap check_4b91f803c4ce_35 e :=
  gap_iff check_4b91f803c4ce_35 e
example : tests check_4b91f803c4ce_35 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第六十三条（节选）　县级以上人民政府应急、生态环境、卫生健康等部门应当建立以突发事件信息分析和预测评估为重点的风险预警监测体系，
建立或设立事项
-/
def check_b3e14f148fa0_63 : Rule := ⟨.establish, "县级以上人民政府应急、生态环境、卫生健康等部门", "以突发事件信息分析和预测评估为重点的风险预警监测体系"⟩
theorem rule_b3e14f148fa0_63 (e : Evidence) :
    review check_b3e14f148fa0_63 e = .missing ↔ gap check_b3e14f148fa0_63 e :=
  gap_iff check_b3e14f148fa0_63 e
example : tests check_b3e14f148fa0_63 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第七十九条（节选）　县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处、居民委员会、村民委员会，应当建立矛盾纠纷排查调解处理制度，
建立或设立事项
-/
def check_b3e14f148fa0_79 : Rule := ⟨.establish, "县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处、居民委员会、村民委员会，", "矛盾纠纷排查调解处理制度"⟩
theorem rule_b3e14f148fa0_79 (e : Evidence) :
    review check_b3e14f148fa0_79 e = .missing ↔ gap check_b3e14f148fa0_79 e :=
  gap_iff check_b3e14f148fa0_79 e
example : tests check_b3e14f148fa0_79 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第二十九条（节选）　县级以上人民政府应当建立健全政府粮食储备检查制度，
建立与健全事项
-/
def check_3d89f5a2f877_29 : Rule := ⟨.both, "县级以上人民政府", "政府粮食储备检查制度"⟩
theorem rule_3d89f5a2f877_29 (e : Evidence) :
    review check_3d89f5a2f877_29 e = .missing ↔ gap check_3d89f5a2f877_29 e :=
  gap_iff check_3d89f5a2f877_29 e
example : tests check_3d89f5a2f877_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第三十七条（节选）　县级以上人民政府卫生健康、公安等部门和乡镇人民政府、街道办事处应当建立信息共享机制，
建立或设立事项
-/
def check_2ea357cf28ea_37 : Rule := ⟨.establish, "县级以上人民政府卫生健康、公安等部门和乡镇人民政府、街道办事处", "信息共享机制"⟩
theorem rule_2ea357cf28ea_37 (e : Evidence) :
    review check_2ea357cf28ea_37 e = .missing ↔ gap check_2ea357cf28ea_37 e :=
  gap_iff check_2ea357cf28ea_37 e
example : tests check_2ea357cf28ea_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第十三条（节选）　各级红十字会应当建立红十字应急救援体系，
建立或设立事项
-/
def check_4a2b9f1a077d_13 : Rule := ⟨.establish, "各级红十字会", "红十字应急救援体系"⟩
theorem rule_4a2b9f1a077d_13 (e : Evidence) :
    review check_4a2b9f1a077d_13 e = .missing ↔ gap check_4a2b9f1a077d_13 e :=
  gap_iff check_4a2b9f1a077d_13 e
example : tests check_4a2b9f1a077d_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第十五条（节选）　各级红十字会应当建立红十字应急救护培训体系，
建立或设立事项
-/
def check_4a2b9f1a077d_15 : Rule := ⟨.establish, "各级红十字会", "红十字应急救护培训体系"⟩
theorem rule_4a2b9f1a077d_15 (e : Evidence) :
    review check_4a2b9f1a077d_15 e = .missing ↔ gap check_4a2b9f1a077d_15 e :=
  gap_iff check_4a2b9f1a077d_15 e
example : tests check_4a2b9f1a077d_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第十七条（节选）　各级红十字会应当设立红十字志愿服务组织，
建立或设立事项
-/
def check_4a2b9f1a077d_17 : Rule := ⟨.establish, "各级红十字会", "红十字志愿服务组织"⟩
theorem rule_4a2b9f1a077d_17 (e : Evidence) :
    review check_4a2b9f1a077d_17 e = .missing ↔ gap check_4a2b9f1a077d_17 e :=
  gap_iff check_4a2b9f1a077d_17 e
example : tests check_4a2b9f1a077d_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第三十八条（节选）　各级红十字会应当建立财务管理、内部控制、审计公开、监督检查、发放管理和专项审查等制度，
建立或设立事项
-/
def check_4a2b9f1a077d_38 : Rule := ⟨.establish, "各级红十字会", "财务管理、内部控制、审计公开、监督检查、发放管理和专项审查等制度"⟩
theorem rule_4a2b9f1a077d_38 (e : Evidence) :
    review check_4a2b9f1a077d_38 e = .missing ↔ gap check_4a2b9f1a077d_38 e :=
  gap_iff check_4a2b9f1a077d_38 e
example : tests check_4a2b9f1a077d_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第三十四条（节选）　干部教育培训机构应当将红色文化教育纳入教学必修课程，
纳入或列入事项
-/
def check_da4d6a09815e_34 : Rule := ⟨.includeIn "教学必修课程", "干部教育培训机构", "红色文化教育"⟩
theorem rule_da4d6a09815e_34 (e : Evidence) :
    review check_da4d6a09815e_34 e = .missing ↔ gap check_da4d6a09815e_34 e :=
  gap_iff check_da4d6a09815e_34 e
example : tests check_da4d6a09815e_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第十九条（节选）　县（市、区）人民政府应当建立健全社区老年教育网络，
建立与健全事项
-/
def check_eee2441a15a0_19 : Rule := ⟨.both, "县（市、区）人民政府", "社区老年教育网络"⟩
theorem rule_eee2441a15a0_19 (e : Evidence) :
    review check_eee2441a15a0_19 e = .missing ↔ gap check_eee2441a15a0_19 e :=
  gap_iff check_eee2441a15a0_19 e
example : tests check_eee2441a15a0_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第二十九条（节选）　老年教育机构应当建立受教育者学习档案，
建立或设立事项
-/
def check_eee2441a15a0_29 : Rule := ⟨.establish, "老年教育机构", "受教育者学习档案"⟩
theorem rule_eee2441a15a0_29 (e : Evidence) :
    review check_eee2441a15a0_29 e = .missing ↔ gap check_eee2441a15a0_29 e :=
  gap_iff check_eee2441a15a0_29 e
example : tests check_eee2441a15a0_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第四十三条（节选）　职业学校、职业培训机构应当建立健全教育质量评价制度，
建立与健全事项
-/
def check_e10d17b81038_43 : Rule := ⟨.both, "职业学校、职业培训机构", "教育质量评价制度"⟩
theorem rule_e10d17b81038_43 (e : Evidence) :
    review check_e10d17b81038_43 e = .missing ↔ gap check_e10d17b81038_43 e :=
  gap_iff check_e10d17b81038_43 e
example : tests check_e10d17b81038_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第五十二条（节选）　县级以上人民政府有关部门应当建立健全职业教育产教融合型企业认定制度，
建立与健全事项
-/
def check_e10d17b81038_52 : Rule := ⟨.both, "县级以上人民政府有关部门", "职业教育产教融合型企业认定制度"⟩
theorem rule_e10d17b81038_52 (e : Evidence) :
    review check_e10d17b81038_52 e = .missing ↔ gap check_e10d17b81038_52 e :=
  gap_iff check_e10d17b81038_52 e
example : tests check_e10d17b81038_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第十条（节选）　设区的市、县（市）人民政府自然资源主管部门编制详细规划时，应当将通信基础设施专项规划确定的设施空间布局等主要内容纳入详细规划，
纳入或列入事项
-/
def check_4df7a8190f50_10 : Rule := ⟨.includeIn "详细规划", "设区的市、县（市）人民政府自然资源主管部门编制详细规划时，", "通信基础设施专项规划确定的设施空间布局等主要内容"⟩
theorem rule_4df7a8190f50_10 (e : Evidence) :
    review check_4df7a8190f50_10 e = .missing ↔ gap check_4df7a8190f50_10 e :=
  gap_iff check_4df7a8190f50_10 e
example : tests check_4df7a8190f50_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第十一条（节选）　县级以上人民政府应急管理部门和铁路监管部门、铁路运输企业应当建立信息通报制度和安全生产协调机制。
建立或设立事项
-/
def check_643007594580_11 : Rule := ⟨.establish, "县级以上人民政府应急管理部门和铁路监管部门、铁路运输企业", "信息通报制度和安全生产协调机制"⟩
theorem rule_643007594580_11 (e : Evidence) :
    review check_643007594580_11 e = .missing ↔ gap check_643007594580_11 e :=
  gap_iff check_643007594580_11 e
example : tests check_643007594580_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第十四条（节选）　长岛试验区管理机构应当制定海岛城乡建设管理规范，
制定文件
-/
def check_14f0b1457cd0_14 : Rule := ⟨.formulate, "长岛试验区管理机构", "海岛城乡建设管理规范"⟩
theorem rule_14f0b1457cd0_14 (e : Evidence) :
    review check_14f0b1457cd0_14 e = .missing ↔ gap check_14f0b1457cd0_14 e :=
  gap_iff check_14f0b1457cd0_14 e
example : tests check_14f0b1457cd0_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第二十五条（节选）　长岛试验区管理机构应当制定实施循环经济、清洁生产、环境综合治理、废弃物资源化等政策措施，
制定文件
-/
def check_14f0b1457cd0_25 : Rule := ⟨.formulate, "长岛试验区管理机构", "实施循环经济、清洁生产、环境综合治理、废弃物资源化等政策措施"⟩
theorem rule_14f0b1457cd0_25 (e : Evidence) :
    review check_14f0b1457cd0_25 e = .missing ↔ gap check_14f0b1457cd0_25 e :=
  gap_iff check_14f0b1457cd0_25 e
example : tests check_14f0b1457cd0_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第五十五条（节选）　省、设区的市人民政府及其发展改革、科技等部门应当将防震减灾重大科研项目列入科学发展规划，
纳入或列入事项
-/
def check_b9015641e74c_55 : Rule := ⟨.includeIn "科学发展规划", "省、设区的市人民政府及其发展改革、科技等部门", "防震减灾重大科研项目"⟩
theorem rule_b9015641e74c_55 (e : Evidence) :
    review check_b9015641e74c_55 e = .missing ↔ gap check_b9015641e74c_55 e :=
  gap_iff check_b9015641e74c_55 e
example : tests check_b9015641e74c_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第三十二条（节选）　保税港区管委会应当制定保税港区统一的行政管理工作规范和服务标准，
制定文件
-/
def check_39e54b726faf_32 : Rule := ⟨.formulate, "保税港区管委会", "保税港区统一的行政管理工作规范和服务标准"⟩
theorem rule_39e54b726faf_32 (e : Evidence) :
    review check_39e54b726faf_32 e = .missing ↔ gap check_39e54b726faf_32 e :=
  gap_iff check_39e54b726faf_32 e
example : tests check_39e54b726faf_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第十六条（节选）　西海岸新区管理委员会应当建立健全农民宅基地换房、农村土地实物和指标交易机制。
建立与健全事项
-/
def check_6408202c07ad_16 : Rule := ⟨.both, "西海岸新区管理委员会", "农民宅基地换房、农村土地实物和指标交易机制"⟩
theorem rule_6408202c07ad_16 (e : Evidence) :
    review check_6408202c07ad_16 e = .missing ↔ gap check_6408202c07ad_16 e :=
  gap_iff check_6408202c07ad_16 e
example : tests check_6408202c07ad_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第三十三条（节选）　西海岸新区应当建立军地合力培育人才机制，
建立或设立事项
-/
def check_6408202c07ad_33 : Rule := ⟨.establish, "西海岸新区", "军地合力培育人才机制"⟩
theorem rule_6408202c07ad_33 (e : Evidence) :
    review check_6408202c07ad_33 e = .missing ↔ gap check_6408202c07ad_33 e :=
  gap_iff check_6408202c07ad_33 e
example : tests check_6408202c07ad_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第三十六条（节选）　西海岸新区应当制定湿地保护规划，
制定文件
-/
def check_6408202c07ad_36 : Rule := ⟨.formulate, "西海岸新区", "湿地保护规划"⟩
theorem rule_6408202c07ad_36 (e : Evidence) :
    review check_6408202c07ad_36 e = .missing ↔ gap check_6408202c07ad_36 e :=
  gap_iff check_6408202c07ad_36 e
example : tests check_6408202c07ad_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第四十一条（节选）　西海岸新区应当建立和完善环境风险防控体系，
建立与健全事项
-/
def check_6408202c07ad_41 : Rule := ⟨.both, "西海岸新区", "环境风险防控体系"⟩
theorem rule_6408202c07ad_41 (e : Evidence) :
    review check_6408202c07ad_41 e = .missing ↔ gap check_6408202c07ad_41 e :=
  gap_iff check_6408202c07ad_41 e
example : tests check_6408202c07ad_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第五十条（节选）　西海岸新区应当建立健全人才引进、培养、使用、评价、激励机制，
建立与健全事项
-/
def check_6408202c07ad_50 : Rule := ⟨.both, "西海岸新区", "人才引进、培养、使用、评价、激励机制"⟩
theorem rule_6408202c07ad_50 (e : Evidence) :
    review check_6408202c07ad_50 e = .missing ↔ gap check_6408202c07ad_50 e :=
  gap_iff check_6408202c07ad_50 e
example : tests check_6408202c07ad_50 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第五十七条（节选）　县级以上人民政府食品安全监督管理、公安、农业农村、卫生健康等部门应当建立健全信息通报、执法协作等工作机制，
建立与健全事项
-/
def check_715ec9a2c2e1_57 : Rule := ⟨.both, "县级以上人民政府食品安全监督管理、公安、农业农村、卫生健康等部门", "信息通报、执法协作等工作机制"⟩
theorem rule_715ec9a2c2e1_57 (e : Evidence) :
    review check_715ec9a2c2e1_57 e = .missing ↔ gap check_715ec9a2c2e1_57 e :=
  gap_iff check_715ec9a2c2e1_57 e
example : tests check_715ec9a2c2e1_57 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第三十八条（节选）　县（市、区）人民政府食品药品监督管理部门应当建立食品小作坊、小餐饮和食品摊点食品安全信用档案，
建立或设立事项
-/
def check_9ca261700e48_38 : Rule := ⟨.establish, "县（市、区）人民政府食品药品监督管理部门", "食品小作坊、小餐饮和食品摊点食品安全信用档案"⟩
theorem rule_9ca261700e48_38 (e : Evidence) :
    review check_9ca261700e48_38 e = .missing ↔ gap check_9ca261700e48_38 e :=
  gap_iff check_9ca261700e48_38 e
example : tests check_9ca261700e48_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第二十四条（节选）　省人民政府水行政主管部门应当建立大汶河生态流量控制制度，
建立或设立事项
-/
def check_74cfe4940d55_24 : Rule := ⟨.establish, "省人民政府水行政主管部门", "大汶河生态流量控制制度"⟩
theorem rule_74cfe4940d55_24 (e : Evidence) :
    review check_74cfe4940d55_24 e = .missing ↔ gap check_74cfe4940d55_24 e :=
  gap_iff check_74cfe4940d55_24 e
example : tests check_74cfe4940d55_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第四条（节选）　齐长城位于县（市、区）行政区域边界的，毗邻的设区的市、县（市、区）人民政府应当建立沟通协作机制，
建立或设立事项
-/
def check_9b110b0239be_4 : Rule := ⟨.establish, "齐长城位于县（市、区）行政区域边界的，毗邻的设区的市、县（市、区）人民政府", "沟通协作机制"⟩
theorem rule_9b110b0239be_4 (e : Evidence) :
    review check_9b110b0239be_4 e = .missing ↔ gap check_9b110b0239be_4 e :=
  gap_iff check_9b110b0239be_4 e
example : tests check_9b110b0239be_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第三十条（节选）　泰山风景名胜区应当制定景区游览的各项具体规定，
制定文件
-/
def check_d05e811d8f05_30 : Rule := ⟨.formulate, "泰山风景名胜区", "景区游览的各项具体规定"⟩
theorem rule_d05e811d8f05_30 (e : Evidence) :
    review check_d05e811d8f05_30 e = .missing ↔ gap check_d05e811d8f05_30 e :=
  gap_iff check_d05e811d8f05_30 e
example : tests check_d05e811d8f05_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
