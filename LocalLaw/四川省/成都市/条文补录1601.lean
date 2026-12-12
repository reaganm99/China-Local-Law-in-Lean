import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第二十条（节选）　市人民政府应当建立本市跨行政区域重要河道断面水质交接责任制，
建立或设立事项
-/
def check_69225fb6b000_20 : Rule := ⟨.establish, "市人民政府", "本市跨行政区域重要河道断面水质交接责任制"⟩
theorem rule_69225fb6b000_20 (e : Evidence) :
    review check_69225fb6b000_20 e = .missing ↔ gap check_69225fb6b000_20 e :=
  gap_iff check_69225fb6b000_20 e
example : tests check_69225fb6b000_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第四条（节选）　市和区（市）县人民政府应当把渔业生产纳入国民经济和社会发展计划；
纳入或列入事项
-/
def check_10943c2a2fd2_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市和区（市）县人民政府", "渔业生产"⟩
theorem rule_10943c2a2fd2_4 (e : Evidence) :
    review check_10943c2a2fd2_4 e = .missing ↔ gap check_10943c2a2fd2_4 e :=
  gap_iff check_10943c2a2fd2_4 e
example : tests check_10943c2a2fd2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市《中华人民共和国献血法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e
原文节选
第六条（节选）　市血液中心应当制定采供血计划，
制定文件
-/
def check_a6da7749e7e3_6 : Rule := ⟨.formulate, "市血液中心", "采供血计划"⟩
theorem rule_a6da7749e7e3_6 (e : Evidence) :
    review check_a6da7749e7e3_6 e = .missing ↔ gap check_a6da7749e7e3_6 e :=
  gap_iff check_a6da7749e7e3_6 e
example : tests check_a6da7749e7e3_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第三条（节选）　生产者、销售者应当建立健全内部产品质量管理制度，
建立与健全事项
-/
def check_6c9af649edd1_3 : Rule := ⟨.both, "生产者、销售者", "内部产品质量管理制度"⟩
theorem rule_6c9af649edd1_3 (e : Evidence) :
    review check_6c9af649edd1_3 e = .missing ↔ gap check_6c9af649edd1_3 e :=
  gap_iff check_6c9af649edd1_3 e
example : tests check_6c9af649edd1_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第十条（节选）　市和区（市）县人民政府应当建立优化营商环境工作考核和激励机制，
建立或设立事项
-/
def check_aafa900937ca_10 : Rule := ⟨.establish, "市和区（市）县人民政府", "优化营商环境工作考核和激励机制"⟩
theorem rule_aafa900937ca_10 (e : Evidence) :
    review check_aafa900937ca_10 e = .missing ↔ gap check_aafa900937ca_10 e :=
  gap_iff check_aafa900937ca_10 e
example : tests check_aafa900937ca_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第五十二条（节选）　制定机关以及市场监管部门应当建立健全涉及公平竞争审查反映、举报的处理反馈机制。
建立与健全事项
-/
def check_aafa900937ca_52 : Rule := ⟨.both, "制定机关以及市场监管部门", "涉及公平竞争审查反映、举报的处理反馈机制"⟩
theorem rule_aafa900937ca_52 (e : Evidence) :
    review check_aafa900937ca_52 e = .missing ↔ gap check_aafa900937ca_52 e :=
  gap_iff check_aafa900937ca_52 e
example : tests check_aafa900937ca_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第十二条（节选）　市和县（市、区）人民政府应当制定本辖区内的全民健身实施计划，
制定文件
-/
def check_96e70077625b_12 : Rule := ⟨.formulate, "市和县（市、区）人民政府", "本辖区内的全民健身实施计划"⟩
theorem rule_96e70077625b_12 (e : Evidence) :
    review check_96e70077625b_12 e = .missing ↔ gap check_96e70077625b_12 e :=
  gap_iff check_96e70077625b_12 e
example : tests check_96e70077625b_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第二十条（节选）　市和县（市、区）教育主管部门和学校应当建立完善学校体育和体质健康管理评价机制。
建立与健全事项
-/
def check_96e70077625b_20 : Rule := ⟨.both, "市和县（市、区）教育主管部门和学校", "学校体育和体质健康管理评价机制"⟩
theorem rule_96e70077625b_20 (e : Evidence) :
    review check_96e70077625b_20 e = .missing ↔ gap check_96e70077625b_20 e :=
  gap_iff check_96e70077625b_20 e
example : tests check_96e70077625b_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第三十五条（节选）　市和县（市、区）人民政府应当制定体育产业发展规划，
制定文件
-/
def check_96e70077625b_35 : Rule := ⟨.formulate, "市和县（市、区）人民政府", "体育产业发展规划"⟩
theorem rule_96e70077625b_35 (e : Evidence) :
    review check_96e70077625b_35 e = .missing ↔ gap check_96e70077625b_35 e :=
  gap_iff check_96e70077625b_35 e
example : tests check_96e70077625b_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第二十三条（节选）　县（市、区）人民政府应当建立农村供水设施运行维护资金保障机制，
建立或设立事项
-/
def check_2b41c3236617_23 : Rule := ⟨.establish, "县（市、区）人民政府", "农村供水设施运行维护资金保障机制"⟩
theorem rule_2b41c3236617_23 (e : Evidence) :
    review check_2b41c3236617_23 e = .missing ↔ gap check_2b41c3236617_23 e :=
  gap_iff check_2b41c3236617_23 e
example : tests check_2b41c3236617_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第二十八条（节选）　城市供水管网覆盖区域，供水单位应当制定线上、线下用水报装办事指南，
制定文件
-/
def check_2b41c3236617_28 : Rule := ⟨.formulate, "城市供水管网覆盖区域，供水单位", "线上、线下用水报装办事指南"⟩
theorem rule_2b41c3236617_28 (e : Evidence) :
    review check_2b41c3236617_28 e = .missing ↔ gap check_2b41c3236617_28 e :=
  gap_iff check_2b41c3236617_28 e
example : tests check_2b41c3236617_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第十八条（节选）　人民法院、人民检察院、司法行政部门、仲裁机构等单位和市律师协会应当建立健全定期沟通交流机制，
建立与健全事项
-/
def check_ec88b77a0d40_18 : Rule := ⟨.both, "人民法院、人民检察院、司法行政部门、仲裁机构等单位和市律师协会", "定期沟通交流机制"⟩
theorem rule_ec88b77a0d40_18 (e : Evidence) :
    review check_ec88b77a0d40_18 e = .missing ↔ gap check_ec88b77a0d40_18 e :=
  gap_iff check_ec88b77a0d40_18 e
example : tests check_ec88b77a0d40_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第二十三条（节选）　市和县（市、区）旅游主管部门应当建立健全旅游公共服务资源信息采集、上传、发布等机制，
建立与健全事项
-/
def check_81eb5e09953f_23 : Rule := ⟨.both, "市和县（市、区）旅游主管部门", "旅游公共服务资源信息采集、上传、发布等机制"⟩
theorem rule_81eb5e09953f_23 (e : Evidence) :
    review check_81eb5e09953f_23 e = .missing ↔ gap check_81eb5e09953f_23 e :=
  gap_iff check_81eb5e09953f_23 e
example : tests check_81eb5e09953f_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第二十六条（节选）　市和县（市、区）人民政府应当建立健全旅游业融合发展宣传推广机制，
建立与健全事项
-/
def check_81eb5e09953f_26 : Rule := ⟨.both, "市和县（市、区）人民政府", "旅游业融合发展宣传推广机制"⟩
theorem rule_81eb5e09953f_26 (e : Evidence) :
    review check_81eb5e09953f_26 e = .missing ↔ gap check_81eb5e09953f_26 e :=
  gap_iff check_81eb5e09953f_26 e
example : tests check_81eb5e09953f_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第三十二条（节选）　市和区（市）县人民政府应当建立健全政府补贴机制，
建立与健全事项
-/
def check_dcffcea8d02f_32 : Rule := ⟨.both, "市和区（市）县人民政府", "政府补贴机制"⟩
theorem rule_dcffcea8d02f_32 (e : Evidence) :
    review check_dcffcea8d02f_32 e = .missing ↔ gap check_dcffcea8d02f_32 e :=
  gap_iff check_dcffcea8d02f_32 e
example : tests check_dcffcea8d02f_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第十二条（节选）　市和县（市、区）人民政府应当建立城市体检评估制度，
建立或设立事项
-/
def check_8b551e7085db_12 : Rule := ⟨.establish, "市和县（市、区）人民政府", "城市体检评估制度"⟩
theorem rule_8b551e7085db_12 (e : Evidence) :
    review check_8b551e7085db_12 e = .missing ↔ gap check_8b551e7085db_12 e :=
  gap_iff check_8b551e7085db_12 e
example : tests check_8b551e7085db_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第三十三条（节选）　公安机关应当将家庭暴力报案纳入报警服务受理范围，
纳入或列入事项
-/
def check_02a158a1f9fd_33 : Rule := ⟨.includeIn "报警服务受理范围", "公安机关", "家庭暴力报案"⟩
theorem rule_02a158a1f9fd_33 (e : Evidence) :
    review check_02a158a1f9fd_33 e = .missing ↔ gap check_02a158a1f9fd_33 e :=
  gap_iff check_02a158a1f9fd_33 e
example : tests check_02a158a1f9fd_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第六条（节选）　市和区(市)县人民政府应当建立健全统一领导、职责明确、分工负责、协调配合的工作机制，
建立与健全事项
-/
def check_b038cac912cf_6 : Rule := ⟨.both, "市和区(市)县人民政府", "统一领导、职责明确、分工负责、协调配合的工作机制"⟩
theorem rule_b038cac912cf_6 (e : Evidence) :
    review check_b038cac912cf_6 e = .missing ↔ gap check_b038cac912cf_6 e :=
  gap_iff check_b038cac912cf_6 e
example : tests check_b038cac912cf_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第八条（节选）　市和区(市)县人民政府应当建立逐级督查制度，
建立或设立事项
-/
def check_b038cac912cf_8 : Rule := ⟨.establish, "市和区(市)县人民政府", "逐级督查制度"⟩
theorem rule_b038cac912cf_8 (e : Evidence) :
    review check_b038cac912cf_8 e = .missing ↔ gap check_b038cac912cf_8 e :=
  gap_iff check_b038cac912cf_8 e
example : tests check_b038cac912cf_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第十四条（节选）　市人民政府应当建立人力资源信息共享平台，
建立或设立事项
-/
def check_b038cac912cf_14 : Rule := ⟨.establish, "市人民政府", "人力资源信息共享平台"⟩
theorem rule_b038cac912cf_14 (e : Evidence) :
    review check_b038cac912cf_14 e = .missing ↔ gap check_b038cac912cf_14 e :=
  gap_iff check_b038cac912cf_14 e
example : tests check_b038cac912cf_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第二十六条（节选）　市和区(市)县人民政府应当建立健全就业见习制度，
建立与健全事项
-/
def check_b038cac912cf_26 : Rule := ⟨.both, "市和区(市)县人民政府", "就业见习制度"⟩
theorem rule_b038cac912cf_26 (e : Evidence) :
    review check_b038cac912cf_26 e = .missing ↔ gap check_b038cac912cf_26 e :=
  gap_iff check_b038cac912cf_26 e
example : tests check_b038cac912cf_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第三十八条（节选）　市和区(市)县人民政府应当建立就业援助制度，
建立或设立事项
-/
def check_b038cac912cf_38 : Rule := ⟨.establish, "市和区(市)县人民政府", "就业援助制度"⟩
theorem rule_b038cac912cf_38 (e : Evidence) :
    review check_b038cac912cf_38 e = .missing ↔ gap check_b038cac912cf_38 e :=
  gap_iff check_b038cac912cf_38 e
example : tests check_b038cac912cf_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第四十条（节选）　市和区(市)县人民政府应当建立就业援助即时服务和托底安置服务机制，
建立或设立事项
-/
def check_b038cac912cf_40 : Rule := ⟨.establish, "市和区(市)县人民政府", "就业援助即时服务和托底安置服务机制"⟩
theorem rule_b038cac912cf_40 (e : Evidence) :
    review check_b038cac912cf_40 e = .missing ↔ gap check_b038cac912cf_40 e :=
  gap_iff check_b038cac912cf_40 e
example : tests check_b038cac912cf_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第六条（节选）　市和区（市）县应当设立志愿服务工作委员会，
建立或设立事项
-/
def check_f8cb3d6c8e7b_6 : Rule := ⟨.establish, "市和区（市）县", "志愿服务工作委员会"⟩
theorem rule_f8cb3d6c8e7b_6 (e : Evidence) :
    review check_f8cb3d6c8e7b_6 e = .missing ↔ gap check_f8cb3d6c8e7b_6 e :=
  gap_iff check_f8cb3d6c8e7b_6 e
example : tests check_f8cb3d6c8e7b_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第二十一条（节选）　市公共数据管理部门应当建立健全公共数据开放管理制度，
建立与健全事项
-/
def check_d102e837a934_21 : Rule := ⟨.both, "市公共数据管理部门", "公共数据开放管理制度"⟩
theorem rule_d102e837a934_21 (e : Evidence) :
    review check_d102e837a934_21 e = .missing ↔ gap check_d102e837a934_21 e :=
  gap_iff check_d102e837a934_21 e
example : tests check_d102e837a934_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第二十一条（节选）　市和县（市、区）人民政府及有关部门应当建立健全智慧蓉城建设专家咨询制度，
建立与健全事项
-/
def check_ebf144c54044_21 : Rule := ⟨.both, "市和县（市、区）人民政府及有关部门", "智慧蓉城建设专家咨询制度"⟩
theorem rule_ebf144c54044_21 (e : Evidence) :
    review check_ebf144c54044_21 e = .missing ↔ gap check_ebf144c54044_21 e :=
  gap_iff check_ebf144c54044_21 e
example : tests check_ebf144c54044_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第三十六条（节选）　学校组织大型集体活动应当建立相关安全应急预案。
建立或设立事项
-/
def check_999769ae7558_36 : Rule := ⟨.establish, "学校组织大型集体活动", "相关安全应急预案"⟩
theorem rule_999769ae7558_36 (e : Evidence) :
    review check_999769ae7558_36 e = .missing ↔ gap check_999769ae7558_36 e :=
  gap_iff check_999769ae7558_36 e
example : tests check_999769ae7558_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第十二条（节选）　未达到水生态环境保护规划确定的水环境质量改善目标要求的，市、区（市）县人民政府应当制定限期达标规划，
制定文件
-/
def check_709a0cf85ff7_12 : Rule := ⟨.formulate, "未达到水生态环境保护规划确定的水环境质量改善目标要求的，市、区（市）县人民政府", "限期达标规划"⟩
theorem rule_709a0cf85ff7_12 (e : Evidence) :
    review check_709a0cf85ff7_12 e = .missing ↔ gap check_709a0cf85ff7_12 e :=
  gap_iff check_709a0cf85ff7_12 e
example : tests check_709a0cf85ff7_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第三十九条（节选）　水行政主管部门应当编制辖区内的水量分配方案，
编制文件
-/
def check_709a0cf85ff7_39 : Rule := ⟨.compile, "水行政主管部门", "辖区内的水量分配方案"⟩
theorem rule_709a0cf85ff7_39 (e : Evidence) :
    review check_709a0cf85ff7_39 e = .missing ↔ gap check_709a0cf85ff7_39 e :=
  gap_iff check_709a0cf85ff7_39 e
example : tests check_709a0cf85ff7_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第四条（节选）　市和区（市）县人民政府应当将法律援助纳入同级国民经济和社会发展总体规划、民生工程、基本公共服务体系，
纳入或列入事项
-/
def check_05f22fa19209_4 : Rule := ⟨.includeIn "同级国民经济和社会发展总体规划、民生工程、基本公共服务体系", "市和区（市）县人民政府", "法律援助"⟩
theorem rule_05f22fa19209_4 (e : Evidence) :
    review check_05f22fa19209_4 e = .missing ↔ gap check_05f22fa19209_4 e :=
  gap_iff check_05f22fa19209_4 e
example : tests check_05f22fa19209_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第三十一条（节选）　市和县（市、区）人民政府消防救援部门应当建立健全消防站联勤联训联动机制，
建立与健全事项
-/
def check_1fe73089caaf_31 : Rule := ⟨.both, "市和县（市、区）人民政府消防救援部门", "消防站联勤联训联动机制"⟩
theorem rule_1fe73089caaf_31 (e : Evidence) :
    review check_1fe73089caaf_31 e = .missing ↔ gap check_1fe73089caaf_31 e :=
  gap_iff check_1fe73089caaf_31 e
example : tests check_1fe73089caaf_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第三十五条（节选）　单位燃气用户应当建立健全安全管理制度，
建立与健全事项
-/
def check_4188d2d5268c_35 : Rule := ⟨.both, "单位燃气用户", "安全管理制度"⟩
theorem rule_4188d2d5268c_35 (e : Evidence) :
    review check_4188d2d5268c_35 e = .missing ↔ gap check_4188d2d5268c_35 e :=
  gap_iff check_4188d2d5268c_35 e
example : tests check_4188d2d5268c_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第八十八条（节选）　市和区（市）县人民政府、镇人民政府、街道办事处应当建立健全物业管理违法行为投诉、举报制度，
建立与健全事项
-/
def check_82d30cd49249_88 : Rule := ⟨.both, "市和区（市）县人民政府、镇人民政府、街道办事处", "物业管理违法行为投诉、举报制度"⟩
theorem rule_82d30cd49249_88 (e : Evidence) :
    review check_82d30cd49249_88 e = .missing ↔ gap check_82d30cd49249_88 e :=
  gap_iff check_82d30cd49249_88 e
example : tests check_82d30cd49249_88 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第五条（节选）　市和区（市）县人民政府应当建立生活垃圾管理制度，
建立或设立事项
-/
def check_2a90d6335968_5 : Rule := ⟨.establish, "市和区（市）县人民政府", "生活垃圾管理制度"⟩
theorem rule_2a90d6335968_5 (e : Evidence) :
    review check_2a90d6335968_5 e = .missing ↔ gap check_2a90d6335968_5 e :=
  gap_iff check_2a90d6335968_5 e
example : tests check_2a90d6335968_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第二十二条（节选）　市和区（市）县人民政府应当建立社区道德评议和诚信激励机制，
建立或设立事项
-/
def check_67152250d4cb_22 : Rule := ⟨.establish, "市和区（市）县人民政府", "社区道德评议和诚信激励机制"⟩
theorem rule_67152250d4cb_22 (e : Evidence) :
    review check_67152250d4cb_22 e = .missing ↔ gap check_67152250d4cb_22 e :=
  gap_iff check_67152250d4cb_22 e
example : tests check_67152250d4cb_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第三十二条（节选）　市和区（市）县人民政府应当将社区教育工作纳入年度目标管理，
纳入或列入事项
-/
def check_946588ca726c_32 : Rule := ⟨.includeIn "年度目标管理", "市和区（市）县人民政府", "社区教育工作"⟩
theorem rule_946588ca726c_32 (e : Evidence) :
    review check_946588ca726c_32 e = .missing ↔ gap check_946588ca726c_32 e :=
  gap_iff check_946588ca726c_32 e
example : tests check_946588ca726c_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第八条（节选）　市和区（市）县人民政府应当将科技创新投入纳入本级财政预算，
纳入或列入事项
-/
def check_74e310a9e7a9_8 : Rule := ⟨.includeIn "本级财政预算", "市和区（市）县人民政府", "科技创新投入"⟩
theorem rule_74e310a9e7a9_8 (e : Evidence) :
    review check_74e310a9e7a9_8 e = .missing ↔ gap check_74e310a9e7a9_8 e :=
  gap_iff check_74e310a9e7a9_8 e
example : tests check_74e310a9e7a9_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第三十九条（节选）　市国有资产监督管理等部门应当建立健全适应创业投资市场化规律的国有股权管理、资产评估和考核激励制度，
建立与健全事项
-/
def check_74e310a9e7a9_39 : Rule := ⟨.both, "市国有资产监督管理等部门", "适应创业投资市场化规律的国有股权管理、资产评估和考核激励制度"⟩
theorem rule_74e310a9e7a9_39 (e : Evidence) :
    review check_74e310a9e7a9_39 e = .missing ↔ gap check_74e310a9e7a9_39 e :=
  gap_iff check_74e310a9e7a9_39 e
example : tests check_74e310a9e7a9_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第八条（节选）　市和区(市)县人民政府应当建立职业教育联席会议制度，
建立或设立事项
-/
def check_76cf1a8fa0d1_8 : Rule := ⟨.establish, "市和区(市)县人民政府", "职业教育联席会议制度"⟩
theorem rule_76cf1a8fa0d1_8 (e : Evidence) :
    review check_76cf1a8fa0d1_8 e = .missing ↔ gap check_76cf1a8fa0d1_8 e :=
  gap_iff check_76cf1a8fa0d1_8 e
example : tests check_76cf1a8fa0d1_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第十条（节选）　市和区(市)县人民政府应当建立和健全职业教育目标考核体系，
建立与健全事项
-/
def check_76cf1a8fa0d1_10 : Rule := ⟨.both, "市和区(市)县人民政府", "职业教育目标考核体系"⟩
theorem rule_76cf1a8fa0d1_10 (e : Evidence) :
    review check_76cf1a8fa0d1_10 e = .missing ↔ gap check_76cf1a8fa0d1_10 e :=
  gap_iff check_76cf1a8fa0d1_10 e
example : tests check_76cf1a8fa0d1_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第二十二条（节选）　职业院校应当建立和健全教学质量监控和评价制度，
建立与健全事项
-/
def check_76cf1a8fa0d1_22 : Rule := ⟨.both, "职业院校", "教学质量监控和评价制度"⟩
theorem rule_76cf1a8fa0d1_22 (e : Evidence) :
    review check_76cf1a8fa0d1_22 e = .missing ↔ gap check_76cf1a8fa0d1_22 e :=
  gap_iff check_76cf1a8fa0d1_22 e
example : tests check_76cf1a8fa0d1_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第七条（节选）　街道办事处、镇人民政府应当建立违法建设属地责任制、巡查制度和信息登记报告制度，
建立或设立事项
-/
def check_f71d83d87f9e_7 : Rule := ⟨.establish, "街道办事处、镇人民政府", "违法建设属地责任制、巡查制度和信息登记报告制度"⟩
theorem rule_f71d83d87f9e_7 (e : Evidence) :
    review check_f71d83d87f9e_7 e = .missing ↔ gap check_f71d83d87f9e_7 e :=
  gap_iff check_f71d83d87f9e_7 e
example : tests check_f71d83d87f9e_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第二十六条（节选）　市邮政管理部门应当建立邮政普遍服务、快递服务社会监督机制，
建立或设立事项
-/
def check_a05e978f9e4b_26 : Rule := ⟨.establish, "市邮政管理部门", "邮政普遍服务、快递服务社会监督机制"⟩
theorem rule_a05e978f9e4b_26 (e : Evidence) :
    review check_a05e978f9e4b_26 e = .missing ↔ gap check_a05e978f9e4b_26 e :=
  gap_iff check_a05e978f9e4b_26 e
example : tests check_a05e978f9e4b_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第六条（节选）　教育行政主管部门、学校应当将非机动车的道路交通安全和消防安全教育纳入法治教育。
纳入或列入事项
-/
def check_096caa27ca8f_6 : Rule := ⟨.includeIn "法治教育", "教育行政主管部门、学校", "非机动车的道路交通安全和消防安全教育"⟩
theorem rule_096caa27ca8f_6 (e : Evidence) :
    review check_096caa27ca8f_6 e = .missing ↔ gap check_096caa27ca8f_6 e :=
  gap_iff check_096caa27ca8f_6 e
example : tests check_096caa27ca8f_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第十五条（节选）　市交通运输主管部门应当建立互联网租赁自行车行业信息服务平台。
建立或设立事项
-/
def check_096caa27ca8f_15 : Rule := ⟨.establish, "市交通运输主管部门", "互联网租赁自行车行业信息服务平台"⟩
theorem rule_096caa27ca8f_15 (e : Evidence) :
    review check_096caa27ca8f_15 e = .missing ↔ gap check_096caa27ca8f_15 e :=
  gap_iff check_096caa27ca8f_15 e
example : tests check_096caa27ca8f_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
