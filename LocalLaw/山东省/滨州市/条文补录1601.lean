import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第十二条（节选）　市、县（市、区）人民政府应当建立市、县（市、区）、乡镇（街道）、村（社区）四级政务服务体系，
建立或设立事项
-/
def check_fa8180bf238a_12 : Rule := ⟨.establish, "市、县（市、区）人民政府", "市、县（市、区）、乡镇（街道）、村（社区）四级政务服务体系"⟩
theorem rule_fa8180bf238a_12 (e : Evidence) :
    review check_fa8180bf238a_12 e = .missing ↔ gap check_fa8180bf238a_12 e :=
  gap_iff check_fa8180bf238a_12 e
example : tests check_fa8180bf238a_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第十三条（节选）　市、县（市、区）人民政府有关部门应当建立健全权责清单制度，
建立与健全事项
-/
def check_fa8180bf238a_13 : Rule := ⟨.both, "市、县（市、区）人民政府有关部门", "权责清单制度"⟩
theorem rule_fa8180bf238a_13 (e : Evidence) :
    review check_fa8180bf238a_13 e = .missing ↔ gap check_fa8180bf238a_13 e :=
  gap_iff check_fa8180bf238a_13 e
example : tests check_fa8180bf238a_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第十八条（节选）　市、县（市、区）人民政府应当健全政务服务事项容缺受理工作机制，
健全或完善事项
-/
def check_fa8180bf238a_18 : Rule := ⟨.improve, "市、县（市、区）人民政府", "政务服务事项容缺受理工作机制"⟩
theorem rule_fa8180bf238a_18 (e : Evidence) :
    review check_fa8180bf238a_18 e = .missing ↔ gap check_fa8180bf238a_18 e :=
  gap_iff check_fa8180bf238a_18 e
example : tests check_fa8180bf238a_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第二十条（节选）　政务服务场所应当制定帮办代办服务标准，
制定文件
-/
def check_fa8180bf238a_20 : Rule := ⟨.formulate, "政务服务场所", "帮办代办服务标准"⟩
theorem rule_fa8180bf238a_20 (e : Evidence) :
    review check_fa8180bf238a_20 e = .missing ↔ gap check_fa8180bf238a_20 e :=
  gap_iff check_fa8180bf238a_20 e
example : tests check_fa8180bf238a_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第三十八条（节选）　对审批与监管分离的事项，市、县（市、区）人民政府应当建立健全审管联动机制，
建立与健全事项
-/
def check_fa8180bf238a_38 : Rule := ⟨.both, "对审批与监管分离的事项，市、县（市、区）人民政府", "审管联动机制"⟩
theorem rule_fa8180bf238a_38 (e : Evidence) :
    review check_fa8180bf238a_38 e = .missing ↔ gap check_fa8180bf238a_38 e :=
  gap_iff check_fa8180bf238a_38 e
example : tests check_fa8180bf238a_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第四十二条（节选）　网信管理机构应当建立营商环境网络舆情监测、研判、处置、反馈机制，
建立或设立事项
-/
def check_fa8180bf238a_42 : Rule := ⟨.establish, "网信管理机构", "营商环境网络舆情监测、研判、处置、反馈机制"⟩
theorem rule_fa8180bf238a_42 (e : Evidence) :
    review check_fa8180bf238a_42 e = .missing ↔ gap check_fa8180bf238a_42 e :=
  gap_iff check_fa8180bf238a_42 e
example : tests check_fa8180bf238a_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第二十四条（节选）　市、有关县（市、区）人民政府应当将吕剧基础设施建设纳入公共文化建设规划，
纳入或列入事项
-/
def check_a942eebba908_24 : Rule := ⟨.includeIn "公共文化建设规划", "市、有关县（市、区）人民政府", "吕剧基础设施建设"⟩
theorem rule_a942eebba908_24 (e : Evidence) :
    review check_a942eebba908_24 e = .missing ↔ gap check_a942eebba908_24 e :=
  gap_iff check_a942eebba908_24 e
example : tests check_a942eebba908_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第六条（节选）　城市管理、自然资源规划、住房城乡建设、市场监督管理、公安机关交通管理等部门应当建立协调联动工作机制，
建立或设立事项
-/
def check_7656ce213235_6 : Rule := ⟨.establish, "城市管理、自然资源规划、住房城乡建设、市场监督管理、公安机关交通管理等部门", "协调联动工作机制"⟩
theorem rule_7656ce213235_6 (e : Evidence) :
    review check_7656ce213235_6 e = .missing ↔ gap check_7656ce213235_6 e :=
  gap_iff check_7656ce213235_6 e
example : tests check_7656ce213235_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第六条（节选）　市、有关县（市、区）人民政府农业农村、市场监管部门应当建立冬枣质量安全投诉举报制度，
建立或设立事项
-/
def check_e613b7ffa3e3_6 : Rule := ⟨.establish, "市、有关县（市、区）人民政府农业农村、市场监管部门", "冬枣质量安全投诉举报制度"⟩
theorem rule_e613b7ffa3e3_6 (e : Evidence) :
    review check_e613b7ffa3e3_6 e = .missing ↔ gap check_e613b7ffa3e3_6 e :=
  gap_iff check_e613b7ffa3e3_6 e
example : tests check_e613b7ffa3e3_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第十二条（节选）　规划区内的城镇建设用地，应当编制控制性详细规划，
编制文件
-/
def check_0c9ba6bfcf7f_12 : Rule := ⟨.compile, "规划区内的城镇建设用地，", "控制性详细规划"⟩
theorem rule_0c9ba6bfcf7f_12 (e : Evidence) :
    review check_0c9ba6bfcf7f_12 e = .missing ↔ gap check_0c9ba6bfcf7f_12 e :=
  gap_iff check_0c9ba6bfcf7f_12 e
example : tests check_0c9ba6bfcf7f_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第六条（节选）　市、县（区）人民政府应当将城区道路的规划、建设、管理、养护和维修等纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ab4a4b09ee0a_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城区道路的规划、建设、管理、养护和维修等"⟩
theorem rule_ab4a4b09ee0a_6 (e : Evidence) :
    review check_ab4a4b09ee0a_6 e = .missing ↔ gap check_ab4a4b09ee0a_6 e :=
  gap_iff check_ab4a4b09ee0a_6 e
example : tests check_ab4a4b09ee0a_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立健全城市景观风貌保护专家和社会公众参与制度。
建立与健全事项
-/
def check_6b1adc7dcc75_7 : Rule := ⟨.both, "市、县（市、区）人民政府", "城市景观风貌保护专家和社会公众参与制度"⟩
theorem rule_6b1adc7dcc75_7 (e : Evidence) :
    review check_6b1adc7dcc75_7 e = .missing ↔ gap check_6b1adc7dcc75_7 e :=
  gap_iff check_6b1adc7dcc75_7 e
example : tests check_6b1adc7dcc75_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第二十条（节选）　市、县（市）人民政府自然资源规划部门应当建立城市景观风貌保护数据库和管理信息系统，
建立或设立事项
-/
def check_6b1adc7dcc75_20 : Rule := ⟨.establish, "市、县（市）人民政府自然资源规划部门", "城市景观风貌保护数据库和管理信息系统"⟩
theorem rule_6b1adc7dcc75_20 (e : Evidence) :
    review check_6b1adc7dcc75_20 e = .missing ↔ gap check_6b1adc7dcc75_20 e :=
  gap_iff check_6b1adc7dcc75_20 e
example : tests check_6b1adc7dcc75_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第四条（节选）　市、县（市、区）、镇人民政府应当将城镇容貌和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_2db1b8a357d7_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）、镇人民政府", "城镇容貌和环境卫生事业"⟩
theorem rule_2db1b8a357d7_4 (e : Evidence) :
    review check_2db1b8a357d7_4 e = .missing ↔ gap check_2db1b8a357d7_4 e :=
  gap_iff check_2db1b8a357d7_4 e
example : tests check_2db1b8a357d7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第七条（节选）　市、县（市、区）、镇人民政府应当完善环境卫生管理制度，
健全或完善事项
-/
def check_2db1b8a357d7_7 : Rule := ⟨.improve, "市、县（市、区）、镇人民政府", "环境卫生管理制度"⟩
theorem rule_2db1b8a357d7_7 (e : Evidence) :
    review check_2db1b8a357d7_7 e = .missing ↔ gap check_2db1b8a357d7_7 e :=
  gap_iff check_2db1b8a357d7_7 e
example : tests check_2db1b8a357d7_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立健全帮办代办全流程服务机制，
建立与健全事项
-/
def check_69cd73b828e4_8 : Rule := ⟨.both, "市、县（市、区）人民政府", "帮办代办全流程服务机制"⟩
theorem rule_69cd73b828e4_8 (e : Evidence) :
    review check_69cd73b828e4_8 e = .missing ↔ gap check_69cd73b828e4_8 e :=
  gap_iff check_69cd73b828e4_8 e
example : tests check_69cd73b828e4_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文节选
第七条（节选）　对扬尘污染防治负有监督管理职责的部门应当建立日常巡查制度，
建立或设立事项
-/
def check_1135f33da792_7 : Rule := ⟨.establish, "对扬尘污染防治负有监督管理职责的部门", "日常巡查制度"⟩
theorem rule_1135f33da792_7 (e : Evidence) :
    review check_1135f33da792_7 e = .missing ↔ gap check_1135f33da792_7 e :=
  gap_iff check_1135f33da792_7 e
example : tests check_1135f33da792_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第二十九条（节选）　市、县（区）精神文明建设工作机构应当把文明行为促进工作纳入城市文明指数测评体系和文明单位评选内容，
纳入或列入事项
-/
def check_381d90849260_29 : Rule := ⟨.includeIn "城市文明指数测评体系和文明单位评选内容", "市、县（区）精神文明建设工作机构", "文明行为促进工作"⟩
theorem rule_381d90849260_29 (e : Evidence) :
    review check_381d90849260_29 e = .missing ↔ gap check_381d90849260_29 e :=
  gap_iff check_381d90849260_29 e
example : tests check_381d90849260_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第三十五条（节选）　市、县（区）人民政府有关部门应当建立健全海岸带生态保护与利用监督巡查制度，
建立与健全事项
-/
def check_f21cdff5701b_35 : Rule := ⟨.both, "市、县（区）人民政府有关部门", "海岸带生态保护与利用监督巡查制度"⟩
theorem rule_f21cdff5701b_35 (e : Evidence) :
    review check_f21cdff5701b_35 e = .missing ↔ gap check_f21cdff5701b_35 e :=
  gap_iff check_f21cdff5701b_35 e
example : tests check_f21cdff5701b_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第十六条（节选）　县（区）文物行政部门应当建立保护管理制度，
建立或设立事项
-/
def check_c429629f25af_16 : Rule := ⟨.establish, "县（区）文物行政部门", "保护管理制度"⟩
theorem rule_c429629f25af_16 (e : Evidence) :
    review check_c429629f25af_16 e = .missing ↔ gap check_c429629f25af_16 e :=
  gap_iff check_c429629f25af_16 e
example : tests check_c429629f25af_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第四条（节选）　市、县（市、区）人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d22a4a909097_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "生活垃圾分类管理工作"⟩
theorem rule_d22a4a909097_4 (e : Evidence) :
    review check_d22a4a909097_4 e = .missing ↔ gap check_d22a4a909097_4 e :=
  gap_iff check_d22a4a909097_4 e
example : tests check_d22a4a909097_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第十七条（节选）　市、县（市、区）人民政府市容环境卫生行政主管部门应当建立生活垃圾分类管理信息系统，
建立或设立事项
-/
def check_d22a4a909097_17 : Rule := ⟨.establish, "市、县（市、区）人民政府市容环境卫生行政主管部门", "生活垃圾分类管理信息系统"⟩
theorem rule_d22a4a909097_17 (e : Evidence) :
    review check_d22a4a909097_17 e = .missing ↔ gap check_d22a4a909097_17 e :=
  gap_iff check_d22a4a909097_17 e
example : tests check_d22a4a909097_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第五条（节选）　学校、幼儿园应当将电梯安全知识纳入公共安全教育内容，
纳入或列入事项
-/
def check_292afea25931_5 : Rule := ⟨.includeIn "公共安全教育内容", "学校、幼儿园", "电梯安全知识"⟩
theorem rule_292afea25931_5 (e : Evidence) :
    review check_292afea25931_5 e = .missing ↔ gap check_292afea25931_5 e :=
  gap_iff check_292afea25931_5 e
example : tests check_292afea25931_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第十八条（节选）　市、县（市、区）人民政府教育主管部门应当将学生心理健康教育纳入教育事业发展规划和年度工作计划。
纳入或列入事项
-/
def check_c22166a9042d_18 : Rule := ⟨.includeIn "教育事业发展规划和年度工作计划", "市、县（市、区）人民政府教育主管部门", "学生心理健康教育"⟩
theorem rule_c22166a9042d_18 (e : Evidence) :
    review check_c22166a9042d_18 e = .missing ↔ gap check_c22166a9042d_18 e :=
  gap_iff check_c22166a9042d_18 e
example : tests check_c22166a9042d_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第二十一条（节选）　卫生健康、公安、民政等部门应当建立健全精神卫生综合管理机制，
建立与健全事项
-/
def check_c22166a9042d_21 : Rule := ⟨.both, "卫生健康、公安、民政等部门", "精神卫生综合管理机制"⟩
theorem rule_c22166a9042d_21 (e : Evidence) :
    review check_c22166a9042d_21 e = .missing ↔ gap check_c22166a9042d_21 e :=
  gap_iff check_c22166a9042d_21 e
example : tests check_c22166a9042d_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第十三条（节选）　市、县（市、区）负责网格化服务管理工作的机构、乡镇人民政府、街道办事处应当建立健全信息安全保障体系，
建立与健全事项
-/
def check_bdce0a67b747_13 : Rule := ⟨.both, "市、县（市、区）负责网格化服务管理工作的机构、乡镇人民政府、街道办事处", "信息安全保障体系"⟩
theorem rule_bdce0a67b747_13 (e : Evidence) :
    review check_bdce0a67b747_13 e = .missing ↔ gap check_bdce0a67b747_13 e :=
  gap_iff check_bdce0a67b747_13 e
example : tests check_bdce0a67b747_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第十五条（节选）　市、县（市、区）、乡镇人民政府应当将网格化服务管理建设运行和工作经费纳入同级财政预算，
纳入或列入事项
-/
def check_bdce0a67b747_15 : Rule := ⟨.includeIn "同级财政预算", "市、县（市、区）、乡镇人民政府", "网格化服务管理建设运行和工作经费"⟩
theorem rule_bdce0a67b747_15 (e : Evidence) :
    review check_bdce0a67b747_15 e = .missing ↔ gap check_bdce0a67b747_15 e :=
  gap_iff check_bdce0a67b747_15 e
example : tests check_bdce0a67b747_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
