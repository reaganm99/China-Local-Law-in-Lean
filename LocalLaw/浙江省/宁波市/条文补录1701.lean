import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第三条（节选）　市和县（市）、区人民政府应当加强对专利工作的领导，
加强工作
-/
def check_459260f1d5f9_3 : Rule := ⟨"市和县（市）、区人民政府", .strengthen, "对专利工作的领导"⟩
theorem rule_459260f1d5f9_3 (e : Evidence) :
    review check_459260f1d5f9_3 e = .missing ↔ gap check_459260f1d5f9_3 e :=
  gap_iff check_459260f1d5f9_3 e
example : tests check_459260f1d5f9_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第二十四条（节选）　人力资源和社会保障主管部门应当加强对劳动定额标准工作的指导和管理，
加强工作
-/
def check_724d51797d69_24 : Rule := ⟨"人力资源和社会保障主管部门", .strengthen, "对劳动定额标准工作的指导和管理"⟩
theorem rule_724d51797d69_24 (e : Evidence) :
    review check_724d51797d69_24 e = .missing ↔ gap check_724d51797d69_24 e :=
  gap_iff check_724d51797d69_24 e
example : tests check_724d51797d69_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第五条（节选）　市、区（县、市）人民政府应当加强对供水和节约用水工作的领导，
加强工作
-/
def check_6a34b440c0dd_5 : Rule := ⟨"市、区（县、市）人民政府", .strengthen, "对供水和节约用水工作的领导"⟩
theorem rule_6a34b440c0dd_5 (e : Evidence) :
    review check_6a34b440c0dd_5 e = .missing ↔ gap check_6a34b440c0dd_5 e :=
  gap_iff check_6a34b440c0dd_5 e
example : tests check_6a34b440c0dd_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第七条（节选）　市、区（县、市）人民政府应当开展节约用水宣传教育活动，
开展活动
-/
def check_6a34b440c0dd_7 : Rule := ⟨"市、区（县、市）人民政府", .conduct, "节约用水宣传教育活动"⟩
theorem rule_6a34b440c0dd_7 (e : Evidence) :
    review check_6a34b440c0dd_7 e = .missing ↔ gap check_6a34b440c0dd_7 e :=
  gap_iff check_6a34b440c0dd_7 e
example : tests check_6a34b440c0dd_7 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第三条（节选）　市和县（市）、区人民政府应当加强对本行政区域内信息化工作的领导，
加强工作
-/
def check_ee8ab006d478_3 : Rule := ⟨"市和县（市）、区人民政府", .strengthen, "对本行政区域内信息化工作的领导"⟩
theorem rule_ee8ab006d478_3 (e : Evidence) :
    review check_ee8ab006d478_3 e = .missing ↔ gap check_ee8ab006d478_3 e :=
  gap_iff check_ee8ab006d478_3 e
example : tests check_ee8ab006d478_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第十九条（节选）　财政、审计部门应当加强对农村绿化资金使用的监督检查。
加强工作
-/
def check_c6b6ef9adba5_19 : Rule := ⟨"财政、审计部门", .strengthen, "对农村绿化资金使用的监督检查"⟩
theorem rule_c6b6ef9adba5_19 (e : Evidence) :
    review check_c6b6ef9adba5_19 e = .missing ↔ gap check_c6b6ef9adba5_19 e :=
  gap_iff check_c6b6ef9adba5_19 e
example : tests check_c6b6ef9adba5_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第四条（节选）　市和区（县、市）人民政府应当加强对出租房安全管理工作的组织领导，
加强工作
-/
def check_51ede8742c23_4 : Rule := ⟨"市和区（县、市）人民政府", .strengthen, "对出租房安全管理工作的组织领导"⟩
theorem rule_51ede8742c23_4 (e : Evidence) :
    review check_51ede8742c23_4 e = .missing ↔ gap check_51ede8742c23_4 e :=
  gap_iff check_51ede8742c23_4 e
example : tests check_51ede8742c23_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第四条（节选）　市和区（县、市）人民政府应当加强对本市行政区域内历史文化名城保护工作的领导，
加强工作
-/
def check_584f3ba643b1_4 : Rule := ⟨"市和区（县、市）人民政府", .strengthen, "对本市行政区域内历史文化名城保护工作的领导"⟩
theorem rule_584f3ba643b1_4 (e : Evidence) :
    review check_584f3ba643b1_4 e = .missing ↔ gap check_584f3ba643b1_4 e :=
  gap_iff check_584f3ba643b1_4 e
example : tests check_584f3ba643b1_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文节选
第四条（节选）　市和区（县、市）人民政府应当加强对古树名木保护工作的领导，
加强工作
-/
def check_e3bf2e6c2ac3_4 : Rule := ⟨"市和区（县、市）人民政府", .strengthen, "对古树名木保护工作的领导"⟩
theorem rule_e3bf2e6c2ac3_4 (e : Evidence) :
    review check_e3bf2e6c2ac3_4 e = .missing ↔ gap check_e3bf2e6c2ac3_4 e :=
  gap_iff check_e3bf2e6c2ac3_4 e
example : tests check_e3bf2e6c2ac3_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第五十二条（节选）　自然资源和规划主管部门应当加强对建设工程规划许可实施的监督管理。
加强工作
-/
def check_b3a1bd18e58b_52 : Rule := ⟨"自然资源和规划主管部门", .strengthen, "对建设工程规划许可实施的监督管理"⟩
theorem rule_b3a1bd18e58b_52 (e : Evidence) :
    review check_b3a1bd18e58b_52 e = .missing ↔ gap check_b3a1bd18e58b_52 e :=
  gap_iff check_b3a1bd18e58b_52 e
example : tests check_b3a1bd18e58b_52 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第五条（节选）　市和区（县、市）人民政府应当加强对地名管理工作的领导，
加强工作
-/
def check_f0863ea7d5ca_5 : Rule := ⟨"市和区（县、市）人民政府", .strengthen, "对地名管理工作的领导"⟩
theorem rule_f0863ea7d5ca_5 (e : Evidence) :
    review check_f0863ea7d5ca_5 e = .missing ↔ gap check_f0863ea7d5ca_5 e :=
  gap_iff check_f0863ea7d5ca_5 e
example : tests check_f0863ea7d5ca_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第七条（节选）　市和区县（市）人民政府应当组织实施对地理信息资源目录编制、更新情况的督促与考核。
组织实施事项
-/
def check_e85c6ecd56fb_7 : Rule := ⟨"市和区县（市）人民政府", .organizeImplement, "对地理信息资源目录编制、更新情况的督促与考核"⟩
theorem rule_e85c6ecd56fb_7 (e : Evidence) :
    review check_e85c6ecd56fb_7 e = .missing ↔ gap check_e85c6ecd56fb_7 e :=
  gap_iff check_e85c6ecd56fb_7 e
example : tests check_e85c6ecd56fb_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第四条（节选）　市和区（县、市）人民政府应当加强对城市更新工作的领导和统筹，
加强工作
-/
def check_f29068d5e79f_4 : Rule := ⟨"市和区（县、市）人民政府", .strengthen, "对城市更新工作的领导和统筹"⟩
theorem rule_f29068d5e79f_4 (e : Evidence) :
    review check_f29068d5e79f_4 e = .missing ↔ gap check_f29068d5e79f_4 e :=
  gap_iff check_f29068d5e79f_4 e
example : tests check_f29068d5e79f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第十六条（节选）　市、区县（市）人民政府应当组织住房和城乡建设、城市绿化等行政主管部门，
组织活动
-/
def check_ff74d3ef57ae_16 : Rule := ⟨"市、区县（市）人民政府", .organize, "住房和城乡建设、城市绿化等行政主管部门"⟩
theorem rule_ff74d3ef57ae_16 (e : Evidence) :
    review check_ff74d3ef57ae_16 e = .missing ↔ gap check_ff74d3ef57ae_16 e :=
  gap_iff check_ff74d3ef57ae_16 e
example : tests check_ff74d3ef57ae_16 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第四十二条（节选）　市场监督管理部门应当加强监督管理，
加强工作
-/
def check_32273f68a95a_42 : Rule := ⟨"市场监督管理部门", .strengthen, "监督管理"⟩
theorem rule_32273f68a95a_42 (e : Evidence) :
    review check_32273f68a95a_42 e = .missing ↔ gap check_32273f68a95a_42 e :=
  gap_iff check_32273f68a95a_42 e
example : tests check_32273f68a95a_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第四条（节选）　市、区（县、市）人民政府应当加强对征地房屋补偿工作的领导和监督检查，
加强工作
-/
def check_1c9aab94460e_4 : Rule := ⟨"市、区（县、市）人民政府", .strengthen, "对征地房屋补偿工作的领导和监督检查"⟩
theorem rule_1c9aab94460e_4 (e : Evidence) :
    review check_1c9aab94460e_4 e = .missing ↔ gap check_1c9aab94460e_4 e :=
  gap_iff check_1c9aab94460e_4 e
example : tests check_1c9aab94460e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第七条（节选）　市、区（县、市）人民政府应当加强征地房屋补偿工作数字技术应用，
加强工作
-/
def check_1c9aab94460e_7 : Rule := ⟨"市、区（县、市）人民政府", .strengthen, "征地房屋补偿工作数字技术应用"⟩
theorem rule_1c9aab94460e_7 (e : Evidence) :
    review check_1c9aab94460e_7 e = .missing ↔ gap check_1c9aab94460e_7 e :=
  gap_iff check_1c9aab94460e_7 e
example : tests check_1c9aab94460e_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第二十六条（节选）　国家机关、人民团体、群众团体、企业事业单位和其他组织应当加强志愿服务精神宣传，
加强工作
-/
def check_47fe2886eb36_26 : Rule := ⟨"国家机关、人民团体、群众团体、企业事业单位和其他组织", .strengthen, "志愿服务精神宣传"⟩
theorem rule_47fe2886eb36_26 (e : Evidence) :
    review check_47fe2886eb36_26 e = .missing ↔ gap check_47fe2886eb36_26 e :=
  gap_iff check_47fe2886eb36_26 e
example : tests check_47fe2886eb36_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第五条（节选）　市和区（县、市）人民政府应当加强对数据应用及其管理工作的领导，
加强工作
-/
def check_17a0f069791d_5 : Rule := ⟨"市和区（县、市）人民政府", .strengthen, "对数据应用及其管理工作的领导"⟩
theorem rule_17a0f069791d_5 (e : Evidence) :
    review check_17a0f069791d_5 e = .missing ↔ gap check_17a0f069791d_5 e :=
  gap_iff check_17a0f069791d_5 e
example : tests check_17a0f069791d_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第三十六条（节选）　市发展和改革、数据、数字经济等有关部门应当加强新型算力基础设施统筹布局，
加强工作
-/
def check_17a0f069791d_36 : Rule := ⟨"市发展和改革、数据、数字经济等有关部门", .strengthen, "新型算力基础设施统筹布局"⟩
theorem rule_17a0f069791d_36 (e : Evidence) :
    review check_17a0f069791d_36 e = .missing ↔ gap check_17a0f069791d_36 e :=
  gap_iff check_17a0f069791d_36 e
example : tests check_17a0f069791d_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第二十八条（节选）　气象主管机构及有关主管部门应当加强气候资源保护的监督管理，
加强工作
-/
def check_ef22c24a3374_28 : Rule := ⟨"气象主管机构及有关主管部门", .strengthen, "气候资源保护的监督管理"⟩
theorem rule_ef22c24a3374_28 (e : Evidence) :
    review check_ef22c24a3374_28 e = .missing ↔ gap check_ef22c24a3374_28 e :=
  gap_iff check_ef22c24a3374_28 e
example : tests check_ef22c24a3374_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第四条（节选）　市、区县（市）人民政府应当加强对燃气管理工作的领导，
加强工作
-/
def check_96e9ff15fea7_4 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "对燃气管理工作的领导"⟩
theorem rule_96e9ff15fea7_4 (e : Evidence) :
    review check_96e9ff15fea7_4 e = .missing ↔ gap check_96e9ff15fea7_4 e :=
  gap_iff check_96e9ff15fea7_4 e
example : tests check_96e9ff15fea7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第五条（节选）　市和区县(市)人民政府应当加强对生活垃圾分类管理工作的统一领导，
加强工作
-/
def check_1532cc55f251_5 : Rule := ⟨"市和区县(市)人民政府", .strengthen, "对生活垃圾分类管理工作的统一领导"⟩
theorem rule_1532cc55f251_5 (e : Evidence) :
    review check_1532cc55f251_5 e = .missing ↔ gap check_1532cc55f251_5 e :=
  gap_iff check_1532cc55f251_5 e
example : tests check_1532cc55f251_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第七条（节选）　市和沿江区（市）人民政府应当加强对三江河道管理工作的领导，
加强工作
-/
def check_786be5bc8a2a_7 : Rule := ⟨"市和沿江区（市）人民政府", .strengthen, "对三江河道管理工作的领导"⟩
theorem rule_786be5bc8a2a_7 (e : Evidence) :
    review check_786be5bc8a2a_7 e = .missing ↔ gap check_786be5bc8a2a_7 e :=
  gap_iff check_786be5bc8a2a_7 e
example : tests check_786be5bc8a2a_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第三十二条（节选）　行业协会、商会等社会组织应当加强自律管理和行业服务；
加强工作
-/
def check_0e4e72e7324c_32 : Rule := ⟨"行业协会、商会等社会组织", .strengthen, "自律管理和行业服务"⟩
theorem rule_0e4e72e7324c_32 (e : Evidence) :
    review check_0e4e72e7324c_32 e = .missing ↔ gap check_0e4e72e7324c_32 e :=
  gap_iff check_0e4e72e7324c_32 e
example : tests check_0e4e72e7324c_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第九条（节选）　教育机构应当加强对教职员工、在校学生的诚信教育，
加强工作
-/
def check_ad1ef6f1b9bd_9 : Rule := ⟨"教育机构", .strengthen, "对教职员工、在校学生的诚信教育"⟩
theorem rule_ad1ef6f1b9bd_9 (e : Evidence) :
    review check_ad1ef6f1b9bd_9 e = .missing ↔ gap check_ad1ef6f1b9bd_9 e :=
  gap_iff check_ad1ef6f1b9bd_9 e
example : tests check_ad1ef6f1b9bd_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第二十五条（节选）　农业、林业、海洋渔业、气象等主管部门应当开展农业、林业、渔业科技培训，
开展活动
-/
def check_60c958db5407_25 : Rule := ⟨"农业、林业、海洋渔业、气象等主管部门", .conduct, "农业、林业、渔业科技培训"⟩
theorem rule_60c958db5407_25 (e : Evidence) :
    review check_60c958db5407_25 e = .missing ↔ gap check_60c958db5407_25 e :=
  gap_iff check_60c958db5407_25 e
example : tests check_60c958db5407_25 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第三十六条（节选）　中小学校、青少年宫等单位应当加强科技辅导员队伍建设，
加强工作
-/
def check_60c958db5407_36 : Rule := ⟨"中小学校、青少年宫等单位", .strengthen, "科技辅导员队伍建设"⟩
theorem rule_60c958db5407_36 (e : Evidence) :
    review check_60c958db5407_36 e = .missing ↔ gap check_60c958db5407_36 e :=
  gap_iff check_60c958db5407_36 e
example : tests check_60c958db5407_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第三十四条（节选）　市和区（县、市）人民政府应当实施积极、开放、有效的人才政策，
实施事项
-/
def check_934c12544aa9_34 : Rule := ⟨"市和区（县、市）人民政府", .implement, "积极、开放、有效的人才政策"⟩
theorem rule_934c12544aa9_34 (e : Evidence) :
    review check_934c12544aa9_34 e = .missing ↔ gap check_934c12544aa9_34 e :=
  gap_iff check_934c12544aa9_34 e
example : tests check_934c12544aa9_34 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第四条（节选）　市和区（县、市）人民政府应当加强对职业技能培训工作的领导，
加强工作
-/
def check_f6abd23a9fe9_4 : Rule := ⟨"市和区（县、市）人民政府", .strengthen, "对职业技能培训工作的领导"⟩
theorem rule_f6abd23a9fe9_4 (e : Evidence) :
    review check_f6abd23a9fe9_4 e = .missing ↔ gap check_f6abd23a9fe9_4 e :=
  gap_iff check_f6abd23a9fe9_4 e
example : tests check_f6abd23a9fe9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第九条（节选）　市和区（县、市）人民政府应当加强职业技能培训能力建设，
加强工作
-/
def check_f6abd23a9fe9_9 : Rule := ⟨"市和区（县、市）人民政府", .strengthen, "职业技能培训能力建设"⟩
theorem rule_f6abd23a9fe9_9 (e : Evidence) :
    review check_f6abd23a9fe9_9 e = .missing ↔ gap check_f6abd23a9fe9_9 e :=
  gap_iff check_f6abd23a9fe9_9 e
example : tests check_f6abd23a9fe9_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第二十二条（节选）　市场监督管理、综合行政执法、排水等有关部门应当加强对社区菜店、生鲜超市等商业形态的规范化管理和监督。
加强工作
-/
def check_e4bc445c2a98_22 : Rule := ⟨"市场监督管理、综合行政执法、排水等有关部门", .strengthen, "对社区菜店、生鲜超市等商业形态的规范化管理和监督"⟩
theorem rule_e4bc445c2a98_22 (e : Evidence) :
    review check_e4bc445c2a98_22 e = .missing ↔ gap check_e4bc445c2a98_22 e :=
  gap_iff check_e4bc445c2a98_22 e
example : tests check_e4bc445c2a98_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第四条（节选）　市和区（县、市）人民政府应当加强对预防和制止家庭暴力工作的组织领导,建立健全预防和制止家庭暴力的工作体系,将预防和制止家庭暴力工作纳入精神文明建设和基层社会治理工作内容,给予必要的经费保障。
加强工作
-/
def check_12ca3594e2e8_4 : Rule := ⟨"市和区（县、市）人民政府", .strengthen, "对预防和制止家庭暴力工作的组织领导,建立健全预防和制止家庭暴力的工作体系,将预防和制止家庭暴力工作纳入精神文明建设和基层社会治理工作内容,给予必要的经费保障"⟩
theorem rule_12ca3594e2e8_4 (e : Evidence) :
    review check_12ca3594e2e8_4 e = .missing ↔ gap check_12ca3594e2e8_4 e :=
  gap_iff check_12ca3594e2e8_4 e
example : tests check_12ca3594e2e8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
