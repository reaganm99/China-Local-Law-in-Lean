import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第二十一条（节选）　起草地方性法规草案，起草单位应当建立工作责任制度。
建立或设立事项
-/
def check_f9df89fcc933_21 : Rule := ⟨.establish, "起草地方性法规草案，起草单位", "工作责任制度"⟩
theorem rule_f9df89fcc933_21 (e : Evidence) :
    review check_f9df89fcc933_21 e = .missing ↔ gap check_f9df89fcc933_21 e :=
  gap_iff check_f9df89fcc933_21 e
example : tests check_f9df89fcc933_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第四十四条（节选）　人民法院应当完善执行联动机制,加强与政府相关部门、人民检察院以及企事业单位的协作,健全信息共享机制。
健全或完善事项
-/
def check_0935029951d5_44 : Rule := ⟨.improve, "人民法院", "执行联动机制,加强与政府相关部门、人民检察院以及企事业单位的协作,健全信息共享机制"⟩
theorem rule_0935029951d5_44 (e : Evidence) :
    review check_0935029951d5_44 e = .missing ↔ gap check_0935029951d5_44 e :=
  gap_iff check_0935029951d5_44 e
example : tests check_0935029951d5_44 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第十一条（节选）　市、县（市）区人民政府及其有关部门应当建立金融机构与中小企业融资沟通协调制度，
建立或设立事项
-/
def check_0463d0d9bf6c_11 : Rule := ⟨.establish, "市、县（市）区人民政府及其有关部门", "金融机构与中小企业融资沟通协调制度"⟩
theorem rule_0463d0d9bf6c_11 (e : Evidence) :
    review check_0463d0d9bf6c_11 e = .missing ↔ gap check_0463d0d9bf6c_11 e :=
  gap_iff check_0463d0d9bf6c_11 e
example : tests check_0463d0d9bf6c_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第二十八条（节选）　市、县（市）区人民政府及其有关部门应当建立健全中小企业服务体系，
建立与健全事项
-/
def check_0463d0d9bf6c_28 : Rule := ⟨.both, "市、县（市）区人民政府及其有关部门", "中小企业服务体系"⟩
theorem rule_0463d0d9bf6c_28 (e : Evidence) :
    review check_0463d0d9bf6c_28 e = .missing ↔ gap check_0463d0d9bf6c_28 e :=
  gap_iff check_0463d0d9bf6c_28 e
example : tests check_0463d0d9bf6c_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第三十二条（节选）　市、县（市）区人民政府应当建立面向全社会的信息公开制度和政策咨询制度；
建立或设立事项
-/
def check_0463d0d9bf6c_32 : Rule := ⟨.establish, "市、县（市）区人民政府", "面向全社会的信息公开制度和政策咨询制度"⟩
theorem rule_0463d0d9bf6c_32 (e : Evidence) :
    review check_0463d0d9bf6c_32 e = .missing ↔ gap check_0463d0d9bf6c_32 e :=
  gap_iff check_0463d0d9bf6c_32 e
example : tests check_0463d0d9bf6c_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第三十三条（节选）　市、县（市）区人民政府应当建立健全中小企业负担监督管理制度，
建立与健全事项
-/
def check_0463d0d9bf6c_33 : Rule := ⟨.both, "市、县（市）区人民政府", "中小企业负担监督管理制度"⟩
theorem rule_0463d0d9bf6c_33 (e : Evidence) :
    review check_0463d0d9bf6c_33 e = .missing ↔ gap check_0463d0d9bf6c_33 e :=
  gap_iff check_0463d0d9bf6c_33 e
example : tests check_0463d0d9bf6c_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第三十四条（节选）　市、县（市）区人民政府应当建立维护中小企业合法权益投诉中心，
建立或设立事项
-/
def check_0463d0d9bf6c_34 : Rule := ⟨.establish, "市、县（市）区人民政府", "维护中小企业合法权益投诉中心"⟩
theorem rule_0463d0d9bf6c_34 (e : Evidence) :
    review check_0463d0d9bf6c_34 e = .missing ↔ gap check_0463d0d9bf6c_34 e :=
  gap_iff check_0463d0d9bf6c_34 e
example : tests check_0463d0d9bf6c_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第二十二条（节选）　供热单位应当建立用户室温检测档案，
建立或设立事项
-/
def check_320040013689_22 : Rule := ⟨.establish, "供热单位", "用户室温检测档案"⟩
theorem rule_320040013689_22 (e : Evidence) :
    review check_320040013689_22 e = .missing ↔ gap check_320040013689_22 e :=
  gap_iff check_320040013689_22 e
example : tests check_320040013689_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第十六条（节选）　市政管理、住房城乡建设、自然资源、公安交通管理、交通运输、生态环境等部门应当建立联动机制，
建立或设立事项
-/
def check_b94fc1686d07_16 : Rule := ⟨.establish, "市政管理、住房城乡建设、自然资源、公安交通管理、交通运输、生态环境等部门", "联动机制"⟩
theorem rule_b94fc1686d07_16 (e : Evidence) :
    review check_b94fc1686d07_16 e = .missing ↔ gap check_b94fc1686d07_16 e :=
  gap_iff check_b94fc1686d07_16 e
example : tests check_b94fc1686d07_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第二十二条（节选）　挖掘单位、修复单位应当建立健全安全管理制度，
建立与健全事项
-/
def check_b94fc1686d07_22 : Rule := ⟨.both, "挖掘单位、修复单位", "安全管理制度"⟩
theorem rule_b94fc1686d07_22 (e : Evidence) :
    review check_b94fc1686d07_22 e = .missing ↔ gap check_b94fc1686d07_22 e :=
  gap_iff check_b94fc1686d07_22 e
example : tests check_b94fc1686d07_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第十六条（节选）　市、县（市）人民政府应当建立燃气应急储备制度。
建立或设立事项
-/
def check_8474f0cee302_16 : Rule := ⟨.establish, "市、县（市）人民政府", "燃气应急储备制度"⟩
theorem rule_8474f0cee302_16 (e : Evidence) :
    review check_8474f0cee302_16 e = .missing ↔ gap check_8474f0cee302_16 e :=
  gap_iff check_8474f0cee302_16 e
example : tests check_8474f0cee302_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第五十条（节选）　市、县（市）区燃气主管部门应当制定本行政区域内的燃气事故应急预案，
制定文件
-/
def check_8474f0cee302_50 : Rule := ⟨.formulate, "市、县（市）区燃气主管部门", "本行政区域内的燃气事故应急预案"⟩
theorem rule_8474f0cee302_50 (e : Evidence) :
    review check_8474f0cee302_50 e = .missing ↔ gap check_8474f0cee302_50 e :=
  gap_iff check_8474f0cee302_50 e
example : tests check_8474f0cee302_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第五十二条（节选）　燃气经营者应当建立健全燃气安全评估和风险管控体系，
建立与健全事项
-/
def check_8474f0cee302_52 : Rule := ⟨.both, "燃气经营者", "燃气安全评估和风险管控体系"⟩
theorem rule_8474f0cee302_52 (e : Evidence) :
    review check_8474f0cee302_52 e = .missing ↔ gap check_8474f0cee302_52 e :=
  gap_iff check_8474f0cee302_52 e
example : tests check_8474f0cee302_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第三条（节选）　市、县（市）区人民政府应当将城镇绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b6151985deb4_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "城镇绿化建设"⟩
theorem rule_b6151985deb4_3 (e : Evidence) :
    review check_b6151985deb4_3 e = .missing ↔ gap check_b6151985deb4_3 e :=
  gap_iff check_b6151985deb4_3 e
example : tests check_b6151985deb4_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第四条（节选）　市人民政府应当建立大气污染防治目标考核评价制度。
建立或设立事项
-/
def check_61235a447140_4 : Rule := ⟨.establish, "市人民政府", "大气污染防治目标考核评价制度"⟩
theorem rule_61235a447140_4 (e : Evidence) :
    review check_61235a447140_4 e = .missing ↔ gap check_61235a447140_4 e :=
  gap_iff check_61235a447140_4 e
example : tests check_61235a447140_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第二十三条（节选）　石化、重点有机化工等工业企业应当建立泄漏检测与修复制度，
建立或设立事项
-/
def check_61235a447140_23 : Rule := ⟨.establish, "石化、重点有机化工等工业企业", "泄漏检测与修复制度"⟩
theorem rule_61235a447140_23 (e : Evidence) :
    review check_61235a447140_23 e = .missing ↔ gap check_61235a447140_23 e :=
  gap_iff check_61235a447140_23 e
example : tests check_61235a447140_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第二十一条（节选）　工业遗产保护责任人应当建立完备的遗产档案，
建立或设立事项
-/
def check_217b2e9e0490_21 : Rule := ⟨.establish, "工业遗产保护责任人", "完备的遗产档案"⟩
theorem rule_217b2e9e0490_21 (e : Evidence) :
    review check_217b2e9e0490_21 e = .missing ↔ gap check_217b2e9e0490_21 e :=
  gap_iff check_217b2e9e0490_21 e
example : tests check_217b2e9e0490_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第六条（节选）　市、县（市）区人民政府应当将志愿服务纳入社会发展规划，
纳入或列入事项
-/
def check_984b0df7da74_6 : Rule := ⟨.includeIn "社会发展规划", "市、县（市）区人民政府", "志愿服务"⟩
theorem rule_984b0df7da74_6 (e : Evidence) :
    review check_984b0df7da74_6 e = .missing ↔ gap check_984b0df7da74_6 e :=
  gap_iff check_984b0df7da74_6 e
example : tests check_984b0df7da74_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第十八条（节选）　监理单位应当将监理扬尘治理情况纳入日常工作，
纳入或列入事项
-/
def check_d40a66d9fc36_18 : Rule := ⟨.includeIn "日常工作", "监理单位", "监理扬尘治理情况"⟩
theorem rule_d40a66d9fc36_18 (e : Evidence) :
    review check_d40a66d9fc36_18 e = .missing ↔ gap check_d40a66d9fc36_18 e :=
  gap_iff check_d40a66d9fc36_18 e
example : tests check_d40a66d9fc36_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第十八条（节选）　热线工作机构应当建立健全诉求办理审核机制，
建立与健全事项
-/
def check_91d11344c4e4_18 : Rule := ⟨.both, "热线工作机构", "诉求办理审核机制"⟩
theorem rule_91d11344c4e4_18 (e : Evidence) :
    review check_91d11344c4e4_18 e = .missing ↔ gap check_91d11344c4e4_18 e :=
  gap_iff check_91d11344c4e4_18 e
example : tests check_91d11344c4e4_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第三十条（节选）　市、县（市）区精神文明建设指导委员会应当建立文明行为促进工作联席会议制度，
建立或设立事项
-/
def check_b1296230f444_30 : Rule := ⟨.establish, "市、县（市）区精神文明建设指导委员会", "文明行为促进工作联席会议制度"⟩
theorem rule_b1296230f444_30 (e : Evidence) :
    review check_b1296230f444_30 e = .missing ↔ gap check_b1296230f444_30 e :=
  gap_iff check_b1296230f444_30 e
example : tests check_b1296230f444_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第十四条（节选）　市、县（市）气象主管机构应当制定人工影响天气作业方案，
制定文件
-/
def check_7edc535ebdf6_14 : Rule := ⟨.formulate, "市、县（市）气象主管机构", "人工影响天气作业方案"⟩
theorem rule_7edc535ebdf6_14 (e : Evidence) :
    review check_7edc535ebdf6_14 e = .missing ↔ gap check_7edc535ebdf6_14 e :=
  gap_iff check_7edc535ebdf6_14 e
example : tests check_7edc535ebdf6_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第二十六条（节选）　市、县（市）区人民政府应当建立完善暴雨、暴雪等气象灾害红色预警信号生效期间的停课机制。
建立与健全事项
-/
def check_7edc535ebdf6_26 : Rule := ⟨.both, "市、县（市）区人民政府", "暴雨、暴雪等气象灾害红色预警信号生效期间的停课机制"⟩
theorem rule_7edc535ebdf6_26 (e : Evidence) :
    review check_7edc535ebdf6_26 e = .missing ↔ gap check_7edc535ebdf6_26 e :=
  gap_iff check_7edc535ebdf6_26 e
example : tests check_7edc535ebdf6_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第三十五条（节选）　市住房和城乡建设行政主管部门应当建立物业服务企业信用管理制度，
建立或设立事项
-/
def check_88c5a80c8c16_35 : Rule := ⟨.establish, "市住房和城乡建设行政主管部门", "物业服务企业信用管理制度"⟩
theorem rule_88c5a80c8c16_35 (e : Evidence) :
    review check_88c5a80c8c16_35 e = .missing ↔ gap check_88c5a80c8c16_35 e :=
  gap_iff check_88c5a80c8c16_35 e
example : tests check_88c5a80c8c16_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第四十三条（节选）　市、县（市）区人民政府应当建立老旧住宅区管理长效机制，
建立或设立事项
-/
def check_88c5a80c8c16_43 : Rule := ⟨.establish, "市、县（市）区人民政府", "老旧住宅区管理长效机制"⟩
theorem rule_88c5a80c8c16_43 (e : Evidence) :
    review check_88c5a80c8c16_43 e = .missing ↔ gap check_88c5a80c8c16_43 e :=
  gap_iff check_88c5a80c8c16_43 e
example : tests check_88c5a80c8c16_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第三十二条（节选）　市、县（市）区环境卫生主管部门应当建立生活垃圾分类管理监督评价制度，
建立或设立事项
-/
def check_6b4fdfd03549_32 : Rule := ⟨.establish, "市、县（市）区环境卫生主管部门", "生活垃圾分类管理监督评价制度"⟩
theorem rule_6b4fdfd03549_32 (e : Evidence) :
    review check_6b4fdfd03549_32 e = .missing ↔ gap check_6b4fdfd03549_32 e :=
  gap_iff check_6b4fdfd03549_32 e
example : tests check_6b4fdfd03549_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第三十三条（节选）　市、县（市）区环境卫生主管部门应当建立生活垃圾分类管理信息系统，
建立或设立事项
-/
def check_6b4fdfd03549_33 : Rule := ⟨.establish, "市、县（市）区环境卫生主管部门", "生活垃圾分类管理信息系统"⟩
theorem rule_6b4fdfd03549_33 (e : Evidence) :
    review check_6b4fdfd03549_33 e = .missing ↔ gap check_6b4fdfd03549_33 e :=
  gap_iff check_6b4fdfd03549_33 e
example : tests check_6b4fdfd03549_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第三十四条（节选）　市、县（市）区环境卫生主管部门应当建立生活垃圾收集、运输、处理突发事件应急机制，
建立或设立事项
-/
def check_6b4fdfd03549_34 : Rule := ⟨.establish, "市、县（市）区环境卫生主管部门", "生活垃圾收集、运输、处理突发事件应急机制"⟩
theorem rule_6b4fdfd03549_34 (e : Evidence) :
    review check_6b4fdfd03549_34 e = .missing ↔ gap check_6b4fdfd03549_34 e :=
  gap_iff check_6b4fdfd03549_34 e
example : tests check_6b4fdfd03549_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第二十七条（节选）　市、县（市）区人民政府矿产资源行政主管部门应当建立本行政区域内的矿山地质环境监测工作体系，
建立或设立事项
-/
def check_4e0bb8463de4_27 : Rule := ⟨.establish, "市、县（市）区人民政府矿产资源行政主管部门", "本行政区域内的矿山地质环境监测工作体系"⟩
theorem rule_4e0bb8463de4_27 (e : Evidence) :
    review check_4e0bb8463de4_27 e = .missing ↔ gap check_4e0bb8463de4_27 e :=
  gap_iff check_4e0bb8463de4_27 e
example : tests check_4e0bb8463de4_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第十九条（节选）　市、县（市）人民政府应当将矿业权出让收益、矿业权占用费纳入一般公共预算管理，
纳入或列入事项
-/
def check_cab53316512f_19 : Rule := ⟨.includeIn "一般公共预算管理", "市、县（市）人民政府", "矿业权出让收益、矿业权占用费"⟩
theorem rule_cab53316512f_19 (e : Evidence) :
    review check_cab53316512f_19 e = .missing ↔ gap check_cab53316512f_19 e :=
  gap_iff check_cab53316512f_19 e
example : tests check_cab53316512f_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第二十九条（节选）　县（市）和管辖农村的城区、乡（镇）人民政府应当建立健全农业科学技术推广机构，
建立与健全事项
-/
def check_fa3276c16b72_29 : Rule := ⟨.both, "县（市）和管辖农村的城区、乡（镇）人民政府", "农业科学技术推广机构"⟩
theorem rule_fa3276c16b72_29 (e : Evidence) :
    review check_fa3276c16b72_29 e = .missing ↔ gap check_fa3276c16b72_29 e :=
  gap_iff check_fa3276c16b72_29 e
example : tests check_fa3276c16b72_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第三十一条（节选）　市、县（市）和管辖农村的城区人民政府及其有关部门应当建立健全农村科学技术培训体系，
建立与健全事项
-/
def check_fa3276c16b72_31 : Rule := ⟨.both, "市、县（市）和管辖农村的城区人民政府及其有关部门", "农村科学技术培训体系"⟩
theorem rule_fa3276c16b72_31 (e : Evidence) :
    review check_fa3276c16b72_31 e = .missing ↔ gap check_fa3276c16b72_31 e :=
  gap_iff check_fa3276c16b72_31 e
example : tests check_fa3276c16b72_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第四十九条（节选）　市、县（市）区人民政府应当建立健全科学技术资源信息研究、统计和管理体系，
建立与健全事项
-/
def check_fa3276c16b72_49 : Rule := ⟨.both, "市、县（市）区人民政府", "科学技术资源信息研究、统计和管理体系"⟩
theorem rule_fa3276c16b72_49 (e : Evidence) :
    review check_fa3276c16b72_49 e = .missing ↔ gap check_fa3276c16b72_49 e :=
  gap_iff check_fa3276c16b72_49 e
example : tests check_fa3276c16b72_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第十二条（节选）　管委会对风景区内距今数十亿年的古老岩石区，应当制定相应的保护措施。
制定文件
-/
def check_f9b6e26766b2_12 : Rule := ⟨.formulate, "管委会对风景区内距今数十亿年的古老岩石区，", "相应的保护措施"⟩
theorem rule_f9b6e26766b2_12 (e : Evidence) :
    review check_f9b6e26766b2_12 e = .missing ↔ gap check_f9b6e26766b2_12 e :=
  gap_iff check_f9b6e26766b2_12 e
example : tests check_f9b6e26766b2_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
