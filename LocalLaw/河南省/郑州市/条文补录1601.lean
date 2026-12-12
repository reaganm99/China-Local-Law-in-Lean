import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第四条（节选）　市、县（市）、区人民政府应当将专利促进和保护工作纳入国民经济和社会发展中长期规划及年度计划，
纳入或列入事项
-/
def check_9e9baa383560_4 : Rule := ⟨.includeIn "国民经济和社会发展中长期规划及年度计划", "市、县（市）、区人民政府", "专利促进和保护工作"⟩
theorem rule_9e9baa383560_4 (e : Evidence) :
    review check_9e9baa383560_4 e = .missing ↔ gap check_9e9baa383560_4 e :=
  gap_iff check_9e9baa383560_4 e
example : tests check_9e9baa383560_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第八条（节选）　市、县（市）、上街区人民政府应当将中医药服务和中医医疗机构建设纳入区域卫生发展规划和医疗机构设置规划，
纳入或列入事项
-/
def check_43a6e3d02a74_8 : Rule := ⟨.includeIn "区域卫生发展规划和医疗机构设置规划", "市、县（市）、上街区人民政府", "中医药服务和中医医疗机构建设"⟩
theorem rule_43a6e3d02a74_8 (e : Evidence) :
    review check_43a6e3d02a74_8 e = .missing ↔ gap check_43a6e3d02a74_8 e :=
  gap_iff check_43a6e3d02a74_8 e
example : tests check_43a6e3d02a74_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第十七条（节选）　市中医药主管部门应当建立中医药数智服务平台，
建立或设立事项
-/
def check_43a6e3d02a74_17 : Rule := ⟨.establish, "市中医药主管部门", "中医药数智服务平台"⟩
theorem rule_43a6e3d02a74_17 (e : Evidence) :
    review check_43a6e3d02a74_17 e = .missing ↔ gap check_43a6e3d02a74_17 e :=
  gap_iff check_43a6e3d02a74_17 e
example : tests check_43a6e3d02a74_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第四条（节选）　学校应当建立、健全学校安全管理制度，
建立与健全事项
-/
def check_5aca8cfa0025_4 : Rule := ⟨.both, "学校", "学校安全管理制度"⟩
theorem rule_5aca8cfa0025_4 (e : Evidence) :
    review check_5aca8cfa0025_4 e = .missing ↔ gap check_5aca8cfa0025_4 e :=
  gap_iff check_5aca8cfa0025_4 e
example : tests check_5aca8cfa0025_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第二十条（节选）　学校为学生提供住宿的，应当建立健全住宿管理制度，
建立与健全事项
-/
def check_5aca8cfa0025_20 : Rule := ⟨.both, "学校为学生提供住宿的，", "住宿管理制度"⟩
theorem rule_5aca8cfa0025_20 (e : Evidence) :
    review check_5aca8cfa0025_20 e = .missing ↔ gap check_5aca8cfa0025_20 e :=
  gap_iff check_5aca8cfa0025_20 e
example : tests check_5aca8cfa0025_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第十三条（节选）　社会保险经办机构应当建立用人单位和参保人员的缴费记录，
建立或设立事项
-/
def check_4f0a86bc985c_13 : Rule := ⟨.establish, "社会保险经办机构", "用人单位和参保人员的缴费记录"⟩
theorem rule_4f0a86bc985c_13 (e : Evidence) :
    review check_4f0a86bc985c_13 e = .missing ↔ gap check_4f0a86bc985c_13 e :=
  gap_iff check_4f0a86bc985c_13 e
example : tests check_4f0a86bc985c_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第二十四条（节选）　市、县（市）、区人民政府应当完善会展活动知识产权保护机制。
健全或完善事项
-/
def check_a8758115b564_24 : Rule := ⟨.improve, "市、县（市）、区人民政府", "会展活动知识产权保护机制"⟩
theorem rule_a8758115b564_24 (e : Evidence) :
    review check_a8758115b564_24 e = .missing ↔ gap check_a8758115b564_24 e :=
  gap_iff check_a8758115b564_24 e
example : tests check_a8758115b564_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第九条（节选）　住房租赁企业、房地产经纪机构、互联网信息平台应当建立投诉处理机制，
建立或设立事项
-/
def check_607d4feb01b4_9 : Rule := ⟨.establish, "住房租赁企业、房地产经纪机构、互联网信息平台", "投诉处理机制"⟩
theorem rule_607d4feb01b4_9 (e : Evidence) :
    review check_607d4feb01b4_9 e = .missing ↔ gap check_607d4feb01b4_9 e :=
  gap_iff check_607d4feb01b4_9 e
example : tests check_607d4feb01b4_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第四十一条（节选）　市、县（市）、区人民政府应当建立健全劳动用工诚信评价体系。
建立与健全事项
-/
def check_2dff372d98cb_41 : Rule := ⟨.both, "市、县（市）、区人民政府", "劳动用工诚信评价体系"⟩
theorem rule_2dff372d98cb_41 (e : Evidence) :
    review check_2dff372d98cb_41 e = .missing ↔ gap check_2dff372d98cb_41 e :=
  gap_iff check_2dff372d98cb_41 e
example : tests check_2dff372d98cb_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文节选
第六条（节选）　市和县（市）、区人民政府应当将医疗卫生设施的规划和建设纳入国民经济和社会发展规划、国土空间总体规划。
纳入或列入事项
-/
def check_2313719bf8cc_6 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间总体规划", "市和县（市）、区人民政府", "医疗卫生设施的规划和建设"⟩
theorem rule_2313719bf8cc_6 (e : Evidence) :
    review check_2313719bf8cc_6 e = .missing ↔ gap check_2313719bf8cc_6 e :=
  gap_iff check_2313719bf8cc_6 e
example : tests check_2313719bf8cc_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第七条（节选）　郑州市、巩义市人民政府应当将双槐树遗址保护工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_999762774db8_7 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "郑州市、巩义市人民政府", "双槐树遗址保护工作"⟩
theorem rule_999762774db8_7 (e : Evidence) :
    review check_999762774db8_7 e = .missing ↔ gap check_999762774db8_7 e :=
  gap_iff check_999762774db8_7 e
example : tests check_999762774db8_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第二十九条（节选）　建设单位应当制定施工保护方案，
制定文件
-/
def check_c7ab1e3d7b23_29 : Rule := ⟨.formulate, "建设单位", "施工保护方案"⟩
theorem rule_c7ab1e3d7b23_29 (e : Evidence) :
    review check_c7ab1e3d7b23_29 e = .missing ↔ gap check_c7ab1e3d7b23_29 e :=
  gap_iff check_c7ab1e3d7b23_29 e
example : tests check_c7ab1e3d7b23_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第九条（节选）　市、县（市）、上街区人民政府应当将城市供水纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_9ce0e58db64b_9 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）、上街区人民政府", "城市供水"⟩
theorem rule_9ce0e58db64b_9 (e : Evidence) :
    review check_9ce0e58db64b_9 e = .missing ↔ gap check_9ce0e58db64b_9 e :=
  gap_iff check_9ce0e58db64b_9 e
example : tests check_9ce0e58db64b_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第四十一条（节选）　市、县（市）、上街区人民政府应当建立城市公共供水企业政策性亏损财政补偿机制。
建立或设立事项
-/
def check_9ce0e58db64b_41 : Rule := ⟨.establish, "市、县（市）、上街区人民政府", "城市公共供水企业政策性亏损财政补偿机制"⟩
theorem rule_9ce0e58db64b_41 (e : Evidence) :
    review check_9ce0e58db64b_41 e = .missing ↔ gap check_9ce0e58db64b_41 e :=
  gap_iff check_9ce0e58db64b_41 e
example : tests check_9ce0e58db64b_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第二十条（节选）　市、县（市）、上街区人民政府应当建立城市公共汽车客运经营者运营成本监审和补贴、补偿制度，
建立或设立事项
-/
def check_30f08d120002_20 : Rule := ⟨.establish, "市、县（市）、上街区人民政府", "城市公共汽车客运经营者运营成本监审和补贴、补偿制度"⟩
theorem rule_30f08d120002_20 (e : Evidence) :
    review check_30f08d120002_20 e = .missing ↔ gap check_30f08d120002_20 e :=
  gap_iff check_30f08d120002_20 e
example : tests check_30f08d120002_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第三条（节选）　市、县（市）、区人民政府应当将城市园林绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_69f5f8104f3f_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）、区人民政府", "城市园林绿化建设"⟩
theorem rule_69f5f8104f3f_3 (e : Evidence) :
    review check_69f5f8104f3f_3 e = .missing ↔ gap check_69f5f8104f3f_3 e :=
  gap_iff check_69f5f8104f3f_3 e
example : tests check_69f5f8104f3f_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第十七条（节选）　建设工程项目应当将附属绿化费用纳入投资预算。
纳入或列入事项
-/
def check_69f5f8104f3f_17 : Rule := ⟨.includeIn "投资预算", "建设工程项目", "附属绿化费用"⟩
theorem rule_69f5f8104f3f_17 (e : Evidence) :
    review check_69f5f8104f3f_17 e = .missing ↔ gap check_69f5f8104f3f_17 e :=
  gap_iff check_69f5f8104f3f_17 e
example : tests check_69f5f8104f3f_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第五条（节选）　市、县（市）、区人民政府应当将市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_6c397e3ba8c3_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市）、区人民政府", "市容和环境卫生事业"⟩
theorem rule_6c397e3ba8c3_5 (e : Evidence) :
    review check_6c397e3ba8c3_5 e = .missing ↔ gap check_6c397e3ba8c3_5 e :=
  gap_iff check_6c397e3ba8c3_5 e
example : tests check_6c397e3ba8c3_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第三十三条（节选）　市城市更新主管部门应当制定考核细则，
制定文件
-/
def check_acfc08276f16_33 : Rule := ⟨.formulate, "市城市更新主管部门", "考核细则"⟩
theorem rule_acfc08276f16_33 (e : Evidence) :
    review check_acfc08276f16_33 e = .missing ↔ gap check_acfc08276f16_33 e :=
  gap_iff check_acfc08276f16_33 e
example : tests check_acfc08276f16_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第六条（节选）　教育行政主管部门和学校应当将道路交通安全教育纳入法制教育的内容。
纳入或列入事项
-/
def check_aa2dbb1b1725_6 : Rule := ⟨.includeIn "法制教育的内容", "教育行政主管部门和学校", "道路交通安全教育"⟩
theorem rule_aa2dbb1b1725_6 (e : Evidence) :
    review check_aa2dbb1b1725_6 e = .missing ↔ gap check_aa2dbb1b1725_6 e :=
  gap_iff check_aa2dbb1b1725_6 e
example : tests check_aa2dbb1b1725_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第四条（节选）　市、县（市）、区人民政府应当将大气污染防治工作纳入国民经济和社会发展规划以及年度工作计划，
纳入或列入事项
-/
def check_9879d3c21ec6_4 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度工作计划", "市、县（市）、区人民政府", "大气污染防治工作"⟩
theorem rule_9879d3c21ec6_4 (e : Evidence) :
    review check_9879d3c21ec6_4 e = .missing ↔ gap check_9879d3c21ec6_4 e :=
  gap_iff check_9879d3c21ec6_4 e
example : tests check_9879d3c21ec6_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第十条（节选）　市、县（市）、区人民政府应当制定重污染天气应对预案和突发大气污染事件应急预案，
制定文件
-/
def check_9879d3c21ec6_10 : Rule := ⟨.formulate, "市、县（市）、区人民政府", "重污染天气应对预案和突发大气污染事件应急预案"⟩
theorem rule_9879d3c21ec6_10 (e : Evidence) :
    review check_9879d3c21ec6_10 e = .missing ↔ gap check_9879d3c21ec6_10 e :=
  gap_iff check_9879d3c21ec6_10 e
example : tests check_9879d3c21ec6_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第十二条（节选）　教育行政部门、学校应当将大气污染防治知识纳入学校教育内容，
纳入或列入事项
-/
def check_9879d3c21ec6_12 : Rule := ⟨.includeIn "学校教育内容", "教育行政部门、学校", "大气污染防治知识"⟩
theorem rule_9879d3c21ec6_12 (e : Evidence) :
    review check_9879d3c21ec6_12 e = .missing ↔ gap check_9879d3c21ec6_12 e :=
  gap_iff check_9879d3c21ec6_12 e
example : tests check_9879d3c21ec6_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第四条（节选）　市、县（市）、区人民政府应当制定家庭教育工作专项规划，
制定文件
-/
def check_b447e5185fd3_4 : Rule := ⟨.formulate, "市、县（市）、区人民政府", "家庭教育工作专项规划"⟩
theorem rule_b447e5185fd3_4 (e : Evidence) :
    review check_b447e5185fd3_4 e = .missing ↔ gap check_b447e5185fd3_4 e :=
  gap_iff check_b447e5185fd3_4 e
example : tests check_b447e5185fd3_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第三十六条（节选）　由财政拨款的机关、事业单位，应当把按职工工资总额的百分之二拨交工会经费列入年度预算，
纳入或列入事项
-/
def check_f4fa7755f77a_36 : Rule := ⟨.includeIn "年度预算", "由财政拨款的机关、事业单位，", "按职工工资总额的百分之二拨交工会经费"⟩
theorem rule_f4fa7755f77a_36 (e : Evidence) :
    review check_f4fa7755f77a_36 e = .missing ↔ gap check_f4fa7755f77a_36 e :=
  gap_iff check_f4fa7755f77a_36 e
example : tests check_f4fa7755f77a_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第三十二条（节选）　市、县（市）、区城乡建设行政主管部门及其他有关部门应当建立建设工程信息公开制度，
建立或设立事项
-/
def check_3cff60a6dfe5_32 : Rule := ⟨.establish, "市、县（市）、区城乡建设行政主管部门及其他有关部门", "建设工程信息公开制度"⟩
theorem rule_3cff60a6dfe5_32 (e : Evidence) :
    review check_3cff60a6dfe5_32 e = .missing ↔ gap check_3cff60a6dfe5_32 e :=
  gap_iff check_3cff60a6dfe5_32 e
example : tests check_3cff60a6dfe5_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第六条（节选）　市、县（市）、区人民政府应当将房屋使用安全管理专项经费纳入同级财政预算，
纳入或列入事项
-/
def check_46296775661d_6 : Rule := ⟨.includeIn "同级财政预算", "市、县（市）、区人民政府", "房屋使用安全管理专项经费"⟩
theorem rule_46296775661d_6 (e : Evidence) :
    review check_46296775661d_6 e = .missing ↔ gap check_46296775661d_6 e :=
  gap_iff check_46296775661d_6 e
example : tests check_46296775661d_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第三十二条（节选）　市、县（市）、区人民政府应当建立健全房屋安全应急抢险组织体系，
建立与健全事项
-/
def check_46296775661d_32 : Rule := ⟨.both, "市、县（市）、区人民政府", "房屋安全应急抢险组织体系"⟩
theorem rule_46296775661d_32 (e : Evidence) :
    review check_46296775661d_32 e = .missing ↔ gap check_46296775661d_32 e :=
  gap_iff check_46296775661d_32 e
example : tests check_46296775661d_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第七条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_e743afd45c70_7 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_e743afd45c70_7 (e : Evidence) :
    review check_e743afd45c70_7 e = .missing ↔ gap check_e743afd45c70_7 e :=
  gap_iff check_e743afd45c70_7 e
example : tests check_e743afd45c70_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当建立健全文明行为促进工作目标责任制和考评制度，
建立与健全事项
-/
def check_e743afd45c70_27 : Rule := ⟨.both, "市、县（市、区）人民政府", "文明行为促进工作目标责任制和考评制度"⟩
theorem rule_e743afd45c70_27 (e : Evidence) :
    review check_e743afd45c70_27 e = .missing ↔ gap check_e743afd45c70_27 e :=
  gap_iff check_e743afd45c70_27 e
example : tests check_e743afd45c70_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第二十八条（节选）　市、县（市、区）人民政府及有关部门和单位应当建立健全文明行为表彰奖励制度和先进人物礼遇、困难帮扶制度。
建立与健全事项
-/
def check_e743afd45c70_28 : Rule := ⟨.both, "市、县（市、区）人民政府及有关部门和单位", "文明行为表彰奖励制度和先进人物礼遇、困难帮扶制度"⟩
theorem rule_e743afd45c70_28 (e : Evidence) :
    review check_e743afd45c70_28 e = .missing ↔ gap check_e743afd45c70_28 e :=
  gap_iff check_e743afd45c70_28 e
example : tests check_e743afd45c70_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第九条（节选）　市、县（市）、区人民政府应当健全极端天气应急处置机制，
健全或完善事项
-/
def check_9eb365395497_9 : Rule := ⟨.improve, "市、县（市）、区人民政府", "极端天气应急处置机制"⟩
theorem rule_9eb365395497_9 (e : Evidence) :
    review check_9eb365395497_9 e = .missing ↔ gap check_9eb365395497_9 e :=
  gap_iff check_9eb365395497_9 e
example : tests check_9eb365395497_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第十五条（节选）　市、县（市）、区人民政府应当建立健全应急通信保障体系，
建立与健全事项
-/
def check_9eb365395497_15 : Rule := ⟨.both, "市、县（市）、区人民政府", "应急通信保障体系"⟩
theorem rule_9eb365395497_15 (e : Evidence) :
    review check_9eb365395497_15 e = .missing ↔ gap check_9eb365395497_15 e :=
  gap_iff check_9eb365395497_15 e
example : tests check_9eb365395497_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当设立消防安全服务中心，
建立或设立事项
-/
def check_7c90de807578_5 : Rule := ⟨.establish, "乡镇人民政府、街道办事处", "消防安全服务中心"⟩
theorem rule_7c90de807578_5 (e : Evidence) :
    review check_7c90de807578_5 e = .missing ↔ gap check_7c90de807578_5 e :=
  gap_iff check_7c90de807578_5 e
example : tests check_7c90de807578_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第十二条（节选）　市、县（市）、区人民政府应当建立灭火救援装备和物资储备制度，
建立或设立事项
-/
def check_7c90de807578_12 : Rule := ⟨.establish, "市、县（市）、区人民政府", "灭火救援装备和物资储备制度"⟩
theorem rule_7c90de807578_12 (e : Evidence) :
    review check_7c90de807578_12 e = .missing ↔ gap check_7c90de807578_12 e :=
  gap_iff check_7c90de807578_12 e
example : tests check_7c90de807578_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第二十七条（节选）　市、县（市）、区人民政府应当将国家综合性消防救援队伍及人员纳入地方表彰和奖励范围，
纳入或列入事项
-/
def check_7c90de807578_27 : Rule := ⟨.includeIn "地方表彰和奖励范围", "市、县（市）、区人民政府", "国家综合性消防救援队伍及人员"⟩
theorem rule_7c90de807578_27 (e : Evidence) :
    review check_7c90de807578_27 e = .missing ↔ gap check_7c90de807578_27 e :=
  gap_iff check_7c90de807578_27 e
example : tests check_7c90de807578_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建立健全湿地生态效益补偿制度。
建立与健全事项
-/
def check_2f7b9219ebfa_29 : Rule := ⟨.both, "市、县（市、区）人民政府", "湿地生态效益补偿制度"⟩
theorem rule_2f7b9219ebfa_29 (e : Evidence) :
    review check_2f7b9219ebfa_29 e = .missing ↔ gap check_2f7b9219ebfa_29 e :=
  gap_iff check_2f7b9219ebfa_29 e
example : tests check_2f7b9219ebfa_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第三十三条（节选）　市、县（市、区）湿地保护管理部门应当建立湿地保护工作的巡查、检查制度，
建立或设立事项
-/
def check_2f7b9219ebfa_33 : Rule := ⟨.establish, "市、县（市、区）湿地保护管理部门", "湿地保护工作的巡查、检查制度"⟩
theorem rule_2f7b9219ebfa_33 (e : Evidence) :
    review check_2f7b9219ebfa_33 e = .missing ↔ gap check_2f7b9219ebfa_33 e :=
  gap_iff check_2f7b9219ebfa_33 e
example : tests check_2f7b9219ebfa_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第五条（节选）　市、县（市）、区人民政府应当将生态林的建设、保护和管理纳入国民经济和社会发展中长期规划及年度计划，
纳入或列入事项
-/
def check_ffd240a1b87f_5 : Rule := ⟨.includeIn "国民经济和社会发展中长期规划及年度计划", "市、县（市）、区人民政府", "生态林的建设、保护和管理"⟩
theorem rule_ffd240a1b87f_5 (e : Evidence) :
    review check_ffd240a1b87f_5 e = .missing ↔ gap check_ffd240a1b87f_5 e :=
  gap_iff check_ffd240a1b87f_5 e
example : tests check_ffd240a1b87f_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第二十六条（节选）　开采共生、伴生矿产，应当制定综合性开采方案。
制定文件
-/
def check_6360480652f7_26 : Rule := ⟨.formulate, "开采共生、伴生矿产，", "综合性开采方案"⟩
theorem rule_6360480652f7_26 (e : Evidence) :
    review check_6360480652f7_26 e = .missing ↔ gap check_6360480652f7_26 e :=
  gap_iff check_6360480652f7_26 e
example : tests check_6360480652f7_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立稳定的社会急救医疗财政投入和增长机制。
建立或设立事项
-/
def check_1fed1a9eb02e_5 : Rule := ⟨.establish, "市、县（市、区）人民政府", "稳定的社会急救医疗财政投入和增长机制"⟩
theorem rule_1fed1a9eb02e_5 (e : Evidence) :
    review check_1fed1a9eb02e_5 e = .missing ↔ gap check_1fed1a9eb02e_5 e :=
  gap_iff check_1fed1a9eb02e_5 e
example : tests check_1fed1a9eb02e_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第十三条（节选）　机场、车站、地铁、大型商场、风景名胜区等人员密集场所和矿山、建筑施工企业及其他大型工业企业应当建立救护组织，
建立或设立事项
-/
def check_1fed1a9eb02e_13 : Rule := ⟨.establish, "机场、车站、地铁、大型商场、风景名胜区等人员密集场所和矿山、建筑施工企业及其他大型工业企业", "救护组织"⟩
theorem rule_1fed1a9eb02e_13 (e : Evidence) :
    review check_1fed1a9eb02e_13 e = .missing ↔ gap check_1fed1a9eb02e_13 e :=
  gap_iff check_1fed1a9eb02e_13 e
example : tests check_1fed1a9eb02e_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第十五条（节选）　市、县（市、区）卫生行政部门应当制定突发公共事件紧急医疗救援应急预案，
制定文件
-/
def check_1fed1a9eb02e_15 : Rule := ⟨.formulate, "市、县（市、区）卫生行政部门", "突发公共事件紧急医疗救援应急预案"⟩
theorem rule_1fed1a9eb02e_15 (e : Evidence) :
    review check_1fed1a9eb02e_15 e = .missing ↔ gap check_1fed1a9eb02e_15 e :=
  gap_iff check_1fed1a9eb02e_15 e
example : tests check_1fed1a9eb02e_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当设立疾病应急救助基金。
建立或设立事项
-/
def check_1fed1a9eb02e_28 : Rule := ⟨.establish, "市、县（市、区）人民政府", "疾病应急救助基金"⟩
theorem rule_1fed1a9eb02e_28 (e : Evidence) :
    review check_1fed1a9eb02e_28 e = .missing ↔ gap check_1fed1a9eb02e_28 e :=
  gap_iff check_1fed1a9eb02e_28 e
example : tests check_1fed1a9eb02e_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第二十四条（节选）　市、县（市）、区人民政府应当将科普场所及其设施的建设纳入城市市政、文化建设规划。
纳入或列入事项
-/
def check_0ed205d25778_24 : Rule := ⟨.includeIn "城市市政、文化建设规划", "市、县（市）、区人民政府", "科普场所及其设施的建设"⟩
theorem rule_0ed205d25778_24 (e : Evidence) :
    review check_0ed205d25778_24 e = .missing ↔ gap check_0ed205d25778_24 e :=
  gap_iff check_0ed205d25778_24 e
example : tests check_0ed205d25778_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文节选
第六条（节选）　查处非法客运行为，有关部门和单位应当建立沟通协调机制，
建立或设立事项
-/
def check_655318b15074_6 : Rule := ⟨.establish, "查处非法客运行为，有关部门和单位", "沟通协调机制"⟩
theorem rule_655318b15074_6 (e : Evidence) :
    review check_655318b15074_6 e = .missing ↔ gap check_655318b15074_6 e :=
  gap_iff check_655318b15074_6 e
example : tests check_655318b15074_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第四十四条（节选）　贾鲁河干流跨汛期施工的涉河工程项目，应当制定工程度汛方案，
制定文件
-/
def check_630ed554cab9_44 : Rule := ⟨.formulate, "贾鲁河干流跨汛期施工的涉河工程项目，", "工程度汛方案"⟩
theorem rule_630ed554cab9_44 (e : Evidence) :
    review check_630ed554cab9_44 e = .missing ↔ gap check_630ed554cab9_44 e :=
  gap_iff check_630ed554cab9_44 e
example : tests check_630ed554cab9_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第十条（节选）　新郑市人民政府应当将郑韩故城遗址保护纳入本级国民经济和社会发展规划、土地利用总体规划和城乡建设规划。
纳入或列入事项
-/
def check_bfe2488d6c84_10 : Rule := ⟨.includeIn "本级国民经济和社会发展规划、土地利用总体规划和城乡建设规划", "新郑市人民政府", "郑韩故城遗址保护"⟩
theorem rule_bfe2488d6c84_10 (e : Evidence) :
    review check_bfe2488d6c84_10 e = .missing ↔ gap check_bfe2488d6c84_10 e :=
  gap_iff check_bfe2488d6c84_10 e
example : tests check_bfe2488d6c84_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第十七条（节选）　国家机关、人民团体、国有企事业单位应当把预防职务犯罪工作列入本单位工作计划、目标管理和廉政建设责任制的内容，
纳入或列入事项
-/
def check_16219c7d61df_17 : Rule := ⟨.includeIn "本单位工作计划、目标管理和廉政建设责任制的内容", "国家机关、人民团体、国有企事业单位", "预防职务犯罪工作"⟩
theorem rule_16219c7d61df_17 (e : Evidence) :
    review check_16219c7d61df_17 e = .missing ↔ gap check_16219c7d61df_17 e :=
  gap_iff check_16219c7d61df_17 e
example : tests check_16219c7d61df_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第四条（节选）　市、县（市）、区人民政府应当将网格化服务管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a143e5bd4fff_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）、区人民政府", "网格化服务管理"⟩
theorem rule_a143e5bd4fff_4 (e : Evidence) :
    review check_a143e5bd4fff_4 e = .missing ↔ gap check_a143e5bd4fff_4 e :=
  gap_iff check_a143e5bd4fff_4 e
example : tests check_a143e5bd4fff_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第十六条（节选）　市社会治理综合协调机构应当建立社区（村）网格服务管理事项负面清单，
建立或设立事项
-/
def check_a143e5bd4fff_16 : Rule := ⟨.establish, "市社会治理综合协调机构", "社区（村）网格服务管理事项负面清单"⟩
theorem rule_a143e5bd4fff_16 (e : Evidence) :
    review check_a143e5bd4fff_16 e = .missing ↔ gap check_a143e5bd4fff_16 e :=
  gap_iff check_a143e5bd4fff_16 e
example : tests check_a143e5bd4fff_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
