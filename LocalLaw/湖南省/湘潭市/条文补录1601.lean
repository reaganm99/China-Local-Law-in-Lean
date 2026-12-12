import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《湘潭市促进科技成果转化若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324bf3fb96bbc
原文节选
第五条（节选）　市、县（市、区）人民政府、园区管委会应当建立健全科技成果转化人才引进和培育制度。
建立与健全事项
-/
def check_a38f84906b29_5 : Rule := ⟨.both, "市、县（市、区）人民政府、园区管委会", "科技成果转化人才引进和培育制度"⟩
theorem rule_a38f84906b29_5 (e : Evidence) :
    review check_a38f84906b29_5 e = .missing ↔ gap check_a38f84906b29_5 e :=
  gap_iff check_a38f84906b29_5 e
example : tests check_a38f84906b29_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文节选
第六条（节选）　韶山市人民政府应当将毛泽东主席故居保护管理与合理利用纳入韶山经济社会发展规划和国土空间规划。
纳入或列入事项
-/
def check_56c02e8356cb_6 : Rule := ⟨.includeIn "韶山经济社会发展规划和国土空间规划", "韶山市人民政府", "毛泽东主席故居保护管理与合理利用"⟩
theorem rule_56c02e8356cb_6 (e : Evidence) :
    review check_56c02e8356cb_6 e = .missing ↔ gap check_56c02e8356cb_6 e :=
  gap_iff check_56c02e8356cb_6 e
example : tests check_56c02e8356cb_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文节选
第十四条（节选）　湘潭市、韶山市人民政府应当建立智慧旅游服务平台，
建立或设立事项
-/
def check_56c02e8356cb_14 : Rule := ⟨.establish, "湘潭市、韶山市人民政府", "智慧旅游服务平台"⟩
theorem rule_56c02e8356cb_14 (e : Evidence) :
    review check_56c02e8356cb_14 e = .missing ↔ gap check_56c02e8356cb_14 e :=
  gap_iff check_56c02e8356cb_14 e
example : tests check_56c02e8356cb_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文节选
第十四条（节选）　教育部门应当完善老年教育政策体系，
健全或完善事项
-/
def check_1dd55f92e894_14 : Rule := ⟨.improve, "教育部门", "老年教育政策体系"⟩
theorem rule_1dd55f92e894_14 (e : Evidence) :
    review check_1dd55f92e894_14 e = .missing ↔ gap check_1dd55f92e894_14 e :=
  gap_iff check_1dd55f92e894_14 e
example : tests check_1dd55f92e894_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第十条（节选）　市、县（市、区）人民政府、乡（镇）人民政府、街道办事处应当建立健全社会风险研判制度，
建立与健全事项
-/
def check_12f1d109c61f_10 : Rule := ⟨.both, "市、县（市、区）人民政府、乡（镇）人民政府、街道办事处", "社会风险研判制度"⟩
theorem rule_12f1d109c61f_10 (e : Evidence) :
    review check_12f1d109c61f_10 e = .missing ↔ gap check_12f1d109c61f_10 e :=
  gap_iff check_12f1d109c61f_10 e
example : tests check_12f1d109c61f_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第十二条（节选）　市、县（市、区）人民政府、乡（镇）人民政府、街道办事处应当建立健全社会风险预测预警制度，
建立与健全事项
-/
def check_12f1d109c61f_12 : Rule := ⟨.both, "市、县（市、区）人民政府、乡（镇）人民政府、街道办事处", "社会风险预测预警制度"⟩
theorem rule_12f1d109c61f_12 (e : Evidence) :
    review check_12f1d109c61f_12 e = .missing ↔ gap check_12f1d109c61f_12 e :=
  gap_iff check_12f1d109c61f_12 e
example : tests check_12f1d109c61f_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第四十三条（节选）　市、县（市、区）人民政府、乡（镇）人民政府、街道办事处应当建立健全应急处置联动机制，
建立与健全事项
-/
def check_12f1d109c61f_43 : Rule := ⟨.both, "市、县（市、区）人民政府、乡（镇）人民政府、街道办事处", "应急处置联动机制"⟩
theorem rule_12f1d109c61f_43 (e : Evidence) :
    review check_12f1d109c61f_43 e = .missing ↔ gap check_12f1d109c61f_43 e :=
  gap_iff check_12f1d109c61f_43 e
example : tests check_12f1d109c61f_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第四十五条（节选）　市、县（市、区）平安建设领导小组应当建立健全平安建设领导责任制和平安建设责任体系。
建立与健全事项
-/
def check_12f1d109c61f_45 : Rule := ⟨.both, "市、县（市、区）平安建设领导小组", "平安建设领导责任制和平安建设责任体系"⟩
theorem rule_12f1d109c61f_45 (e : Evidence) :
    review check_12f1d109c61f_45 e = .missing ↔ gap check_12f1d109c61f_45 e :=
  gap_iff check_12f1d109c61f_45 e
example : tests check_12f1d109c61f_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第四十六条（节选）　市、县（市、区）平安建设领导小组应当建立健全平安建设奖励制度，
建立与健全事项
-/
def check_12f1d109c61f_46 : Rule := ⟨.both, "市、县（市、区）平安建设领导小组", "平安建设奖励制度"⟩
theorem rule_12f1d109c61f_46 (e : Evidence) :
    review check_12f1d109c61f_46 e = .missing ↔ gap check_12f1d109c61f_46 e :=
  gap_iff check_12f1d109c61f_46 e
example : tests check_12f1d109c61f_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第二十六条（节选）　教育主管部门和教育机构应当将文明行为教育纳入教育教学内容，
纳入或列入事项
-/
def check_d06fbeb054ee_26 : Rule := ⟨.includeIn "教育教学内容", "教育主管部门和教育机构", "文明行为教育"⟩
theorem rule_d06fbeb054ee_26 (e : Evidence) :
    review check_d06fbeb054ee_26 e = .missing ↔ gap check_d06fbeb054ee_26 e :=
  gap_iff check_d06fbeb054ee_26 e
example : tests check_d06fbeb054ee_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当将社会文明促进工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_d06fbeb054ee_28 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县（市、区）人民政府", "社会文明促进工作"⟩
theorem rule_d06fbeb054ee_28 (e : Evidence) :
    review check_d06fbeb054ee_28 e = .missing ↔ gap check_d06fbeb054ee_28 e :=
  gap_iff check_d06fbeb054ee_28 e
example : tests check_d06fbeb054ee_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第三十一条（节选）　各级人民政府应当将文明行为促进工作纳入对其所属部门、单位及下级人民政府工作内容；
纳入或列入事项
-/
def check_d06fbeb054ee_31 : Rule := ⟨.includeIn "对其所属部门、单位及下级人民政府工作内容", "各级人民政府", "文明行为促进工作"⟩
theorem rule_d06fbeb054ee_31 (e : Evidence) :
    review check_d06fbeb054ee_31 e = .missing ↔ gap check_d06fbeb054ee_31 e :=
  gap_iff check_d06fbeb054ee_31 e
example : tests check_d06fbeb054ee_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当建立健全文明行为表扬和奖励制度，
建立与健全事项
-/
def check_d06fbeb054ee_33 : Rule := ⟨.both, "市、县（市、区）人民政府", "文明行为表扬和奖励制度"⟩
theorem rule_d06fbeb054ee_33 (e : Evidence) :
    review check_d06fbeb054ee_33 e = .missing ↔ gap check_d06fbeb054ee_33 e :=
  gap_iff check_d06fbeb054ee_33 e
example : tests check_d06fbeb054ee_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第四条（节选）　市、县（市、区）人民政府应当将村庄建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ff5879871bbb_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "村庄建设"⟩
theorem rule_ff5879871bbb_4 (e : Evidence) :
    review check_ff5879871bbb_4 e = .missing ↔ gap check_ff5879871bbb_4 e :=
  gap_iff check_ff5879871bbb_4 e
example : tests check_ff5879871bbb_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第二十六条（节选）　各级人民政府应当完善以户为单位取得宅基地分配资格的具体条件和认定规则，
健全或完善事项
-/
def check_ff5879871bbb_26 : Rule := ⟨.improve, "各级人民政府", "以户为单位取得宅基地分配资格的具体条件和认定规则"⟩
theorem rule_ff5879871bbb_26 (e : Evidence) :
    review check_ff5879871bbb_26 e = .missing ↔ gap check_ff5879871bbb_26 e :=
  gap_iff check_ff5879871bbb_26 e
example : tests check_ff5879871bbb_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第十二条（节选）　市、县（市、区）教育主管部门应当将健康教育纳入教学内容。
纳入或列入事项
-/
def check_5665a8b31a23_12 : Rule := ⟨.includeIn "教学内容", "市、县（市、区）教育主管部门", "健康教育"⟩
theorem rule_5665a8b31a23_12 (e : Evidence) :
    review check_5665a8b31a23_12 e = .missing ↔ gap check_5665a8b31a23_12 e :=
  gap_iff check_5665a8b31a23_12 e
example : tests check_5665a8b31a23_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第三条（节选）　市、受益县（市、区）人民政府应当将灌区工程建设纳入本行政区域国民经济和社会发展规划，
纳入或列入事项
-/
def check_21aae30947d7_3 : Rule := ⟨.includeIn "本行政区域国民经济和社会发展规划", "市、受益县（市、区）人民政府", "灌区工程建设"⟩
theorem rule_21aae30947d7_3 (e : Evidence) :
    review check_21aae30947d7_3 e = .missing ↔ gap check_21aae30947d7_3 e :=
  gap_iff check_21aae30947d7_3 e
example : tests check_21aae30947d7_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第十四条（节选）　受益县（市、区）以下人民政府应当将支渠及以下渠道建设纳入农田水利工程建设年度实施计划，
纳入或列入事项
-/
def check_21aae30947d7_14 : Rule := ⟨.includeIn "农田水利工程建设年度实施计划", "受益县（市、区）以下人民政府", "支渠及以下渠道建设"⟩
theorem rule_21aae30947d7_14 (e : Evidence) :
    review check_21aae30947d7_14 e = .missing ↔ gap check_21aae30947d7_14 e :=
  gap_iff check_21aae30947d7_14 e
example : tests check_21aae30947d7_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第二十七条（节选）　韶灌局应当编制年度供水计划，
编制文件
-/
def check_21aae30947d7_27 : Rule := ⟨.compile, "韶灌局", "年度供水计划"⟩
theorem rule_21aae30947d7_27 (e : Evidence) :
    review check_21aae30947d7_27 e = .missing ↔ gap check_21aae30947d7_27 e :=
  gap_iff check_21aae30947d7_27 e
example : tests check_21aae30947d7_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
