import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第二十一条（节选）　市人民政府、淮安区人民政府应当建立淮安国家历史文化名城保护补偿制度，
建立或设立事项
-/
def check_97295f9ae7d5_21 : Rule := ⟨.establish, "市人民政府、淮安区人民政府", "淮安国家历史文化名城保护补偿制度"⟩
theorem rule_97295f9ae7d5_21 (e : Evidence) :
    review check_97295f9ae7d5_21 e = .missing ↔ gap check_97295f9ae7d5_21 e :=
  gap_iff check_97295f9ae7d5_21 e
example : tests check_97295f9ae7d5_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第六条（节选）　市、县（区）人民政府应当建立和完善住宅物业管理工作奖惩机制，
建立与健全事项
-/
def check_103ab5ba880e_6 : Rule := ⟨.both, "市、县（区）人民政府", "住宅物业管理工作奖惩机制"⟩
theorem rule_103ab5ba880e_6 (e : Evidence) :
    review check_103ab5ba880e_6 e = .missing ↔ gap check_103ab5ba880e_6 e :=
  gap_iff check_103ab5ba880e_6 e
example : tests check_103ab5ba880e_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第七十三条（节选）　老旧小区内供水、供电、供气、供热等专业经营设施设备未实现分户计量、分户控制的，市、县（区）人民政府应当制定统筹改造方案，
制定文件
-/
def check_103ab5ba880e_73 : Rule := ⟨.formulate, "老旧小区内供水、供电、供气、供热等专业经营设施设备未实现分户计量、分户控制的，市、县（区）人民政府", "统筹改造方案"⟩
theorem rule_103ab5ba880e_73 (e : Evidence) :
    review check_103ab5ba880e_73 e = .missing ↔ gap check_103ab5ba880e_73 e :=
  gap_iff check_103ab5ba880e_73 e
example : tests check_103ab5ba880e_73 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第七十六条（节选）　市、县（区）物业管理主管部门应当建立包括电子数据投票系统在内的统一的住宅物业管理信息平台，
建立或设立事项
-/
def check_103ab5ba880e_76 : Rule := ⟨.establish, "市、县（区）物业管理主管部门", "包括电子数据投票系统在内的统一的住宅物业管理信息平台"⟩
theorem rule_103ab5ba880e_76 (e : Evidence) :
    review check_103ab5ba880e_76 e = .missing ↔ gap check_103ab5ba880e_76 e :=
  gap_iff check_103ab5ba880e_76 e
example : tests check_103ab5ba880e_76 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第八十一条（节选）　街道办事处（镇人民政府）应当建立物业管理工作协商会办制度，
建立或设立事项
-/
def check_103ab5ba880e_81 : Rule := ⟨.establish, "街道办事处（镇人民政府）", "物业管理工作协商会办制度"⟩
theorem rule_103ab5ba880e_81 (e : Evidence) :
    review check_103ab5ba880e_81 e = .missing ↔ gap check_103ab5ba880e_81 e :=
  gap_iff check_103ab5ba880e_81 e
example : tests check_103ab5ba880e_81 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第八条（节选）　市、县（区）人民政府应当建立农贸市场监督管理工作目标考核和督查通报制度，
建立或设立事项
-/
def check_be9b66173cfc_8 : Rule := ⟨.establish, "市、县（区）人民政府", "农贸市场监督管理工作目标考核和督查通报制度"⟩
theorem rule_be9b66173cfc_8 (e : Evidence) :
    review check_be9b66173cfc_8 e = .missing ↔ gap check_be9b66173cfc_8 e :=
  gap_iff check_be9b66173cfc_8 e
example : tests check_be9b66173cfc_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第五条（节选）　市、县（区）人民政府应当将古淮河保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_886a0c835495_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "古淮河保护"⟩
theorem rule_886a0c835495_5 (e : Evidence) :
    review check_886a0c835495_5 e = .missing ↔ gap check_886a0c835495_5 e :=
  gap_iff check_886a0c835495_5 e
example : tests check_886a0c835495_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第七条（节选）　市、县（区）人民政府应当建立古淮河保护信息公开机制，
建立或设立事项
-/
def check_886a0c835495_7 : Rule := ⟨.establish, "市、县（区）人民政府", "古淮河保护信息公开机制"⟩
theorem rule_886a0c835495_7 (e : Evidence) :
    review check_886a0c835495_7 e = .missing ↔ gap check_886a0c835495_7 e :=
  gap_iff check_886a0c835495_7 e
example : tests check_886a0c835495_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第八条（节选）　市、县（区）人民政府应当建立古淮河保护工作目标责任和考核评价制度。
建立或设立事项
-/
def check_886a0c835495_8 : Rule := ⟨.establish, "市、县（区）人民政府", "古淮河保护工作目标责任和考核评价制度"⟩
theorem rule_886a0c835495_8 (e : Evidence) :
    review check_886a0c835495_8 e = .missing ↔ gap check_886a0c835495_8 e :=
  gap_iff check_886a0c835495_8 e
example : tests check_886a0c835495_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第十六条（节选）　市、县自然资源和规划行政主管部门应当将古淮河保护纳入本行政区域国土空间规划，
纳入或列入事项
-/
def check_886a0c835495_16 : Rule := ⟨.includeIn "本行政区域国土空间规划", "市、县自然资源和规划行政主管部门", "古淮河保护"⟩
theorem rule_886a0c835495_16 (e : Evidence) :
    review check_886a0c835495_16 e = .missing ↔ gap check_886a0c835495_16 e :=
  gap_iff check_886a0c835495_16 e
example : tests check_886a0c835495_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第二十九条（节选）　在纪念地保护范围内，纪念地管理局应当建立健全消防安全管理制度，
建立与健全事项
-/
def check_82a6b1e7246f_29 : Rule := ⟨.both, "在纪念地保护范围内，纪念地管理局", "消防安全管理制度"⟩
theorem rule_82a6b1e7246f_29 (e : Evidence) :
    review check_82a6b1e7246f_29 e = .missing ↔ gap check_82a6b1e7246f_29 e :=
  gap_iff check_82a6b1e7246f_29 e
example : tests check_82a6b1e7246f_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第三十七条（节选）　市、县（区）人民政府应当将地下管线信息系统建设、更新、运行和维护经费纳入年度财政预算，
纳入或列入事项
-/
def check_519bd1f33e7f_37 : Rule := ⟨.includeIn "年度财政预算", "市、县（区）人民政府", "地下管线信息系统建设、更新、运行和维护经费"⟩
theorem rule_519bd1f33e7f_37 (e : Evidence) :
    review check_519bd1f33e7f_37 e = .missing ↔ gap check_519bd1f33e7f_37 e :=
  gap_iff check_519bd1f33e7f_37 e
example : tests check_519bd1f33e7f_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
原文节选
第五条（节选）　市、县（区）人民政府应当制定产业发展规划，
制定文件
-/
def check_c37894ddbe51_5 : Rule := ⟨.formulate, "市、县（区）人民政府", "产业发展规划"⟩
theorem rule_c37894ddbe51_5 (e : Evidence) :
    review check_c37894ddbe51_5 e = .missing ↔ gap check_c37894ddbe51_5 e :=
  gap_iff check_c37894ddbe51_5 e
example : tests check_c37894ddbe51_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第十七条（节选）　市、县（区）人民政府应当制定大运河文化遗产保护的扶持政策，
制定文件
-/
def check_6d9eb4f7537e_17 : Rule := ⟨.formulate, "市、县（区）人民政府", "大运河文化遗产保护的扶持政策"⟩
theorem rule_6d9eb4f7537e_17 (e : Evidence) :
    review check_6d9eb4f7537e_17 e = .missing ↔ gap check_6d9eb4f7537e_17 e :=
  gap_iff check_6d9eb4f7537e_17 e
example : tests check_6d9eb4f7537e_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第二十条（节选）　市、县（区）文化主管部门应当建立大运河文化遗产保护巡查机制，
建立或设立事项
-/
def check_6d9eb4f7537e_20 : Rule := ⟨.establish, "市、县（区）文化主管部门", "大运河文化遗产保护巡查机制"⟩
theorem rule_6d9eb4f7537e_20 (e : Evidence) :
    review check_6d9eb4f7537e_20 e = .missing ↔ gap check_6d9eb4f7537e_20 e :=
  gap_iff check_6d9eb4f7537e_20 e
example : tests check_6d9eb4f7537e_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第二十一条（节选）　市、县（区）人民政府应当建立大运河文化遗产保护和大运河文化带建设联合执法、综合执法机制，
建立或设立事项
-/
def check_6d9eb4f7537e_21 : Rule := ⟨.establish, "市、县（区）人民政府", "大运河文化遗产保护和大运河文化带建设联合执法、综合执法机制"⟩
theorem rule_6d9eb4f7537e_21 (e : Evidence) :
    review check_6d9eb4f7537e_21 e = .missing ↔ gap check_6d9eb4f7537e_21 e :=
  gap_iff check_6d9eb4f7537e_21 e
example : tests check_6d9eb4f7537e_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第六条（节选）　市、县（区）人民政府应当建立市容管理工作激励机制，
建立或设立事项
-/
def check_3abed9de5f4e_6 : Rule := ⟨.establish, "市、县（区）人民政府", "市容管理工作激励机制"⟩
theorem rule_3abed9de5f4e_6 (e : Evidence) :
    review check_3abed9de5f4e_6 e = .missing ↔ gap check_3abed9de5f4e_6 e :=
  gap_iff check_3abed9de5f4e_6 e
example : tests check_3abed9de5f4e_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第四条（节选）　市、县（区）人民政府应当建立建筑垃圾管理协调机制，
建立或设立事项
-/
def check_34dc7f8cd778_4 : Rule := ⟨.establish, "市、县（区）人民政府", "建筑垃圾管理协调机制"⟩
theorem rule_34dc7f8cd778_4 (e : Evidence) :
    review check_34dc7f8cd778_4 e = .missing ↔ gap check_34dc7f8cd778_4 e :=
  gap_iff check_34dc7f8cd778_4 e
example : tests check_34dc7f8cd778_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第二十五条（节选）　国家机关、基层自治组织、企事业单位、社会团体和其他组织应当建立健全文明行为和文明行为促进工作宣传教育机制，
建立与健全事项
-/
def check_da58e444018b_25 : Rule := ⟨.both, "国家机关、基层自治组织、企事业单位、社会团体和其他组织", "文明行为和文明行为促进工作宣传教育机制"⟩
theorem rule_da58e444018b_25 (e : Evidence) :
    review check_da58e444018b_25 e = .missing ↔ gap check_da58e444018b_25 e :=
  gap_iff check_da58e444018b_25 e
example : tests check_da58e444018b_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第三十八条（节选）　对重点治理的不文明行为，应当建立专项整治机制。
建立或设立事项
-/
def check_da58e444018b_38 : Rule := ⟨.establish, "对重点治理的不文明行为，", "专项整治机制"⟩
theorem rule_da58e444018b_38 (e : Evidence) :
    review check_da58e444018b_38 e = .missing ↔ gap check_da58e444018b_38 e :=
  gap_iff check_da58e444018b_38 e
example : tests check_da58e444018b_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第五条（节选）　市、县（区）人民政府应当设立文物保护管理委员会，
建立或设立事项
-/
def check_0cf3cf18efbb_5 : Rule := ⟨.establish, "市、县（区）人民政府", "文物保护管理委员会"⟩
theorem rule_0cf3cf18efbb_5 (e : Evidence) :
    review check_0cf3cf18efbb_5 e = .missing ↔ gap check_0cf3cf18efbb_5 e :=
  gap_iff check_0cf3cf18efbb_5 e
example : tests check_0cf3cf18efbb_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第十四条（节选）　市、县（区）人民政府应当建立文物保护信息互通机制。
建立或设立事项
-/
def check_0cf3cf18efbb_14 : Rule := ⟨.establish, "市、县（区）人民政府", "文物保护信息互通机制"⟩
theorem rule_0cf3cf18efbb_14 (e : Evidence) :
    review check_0cf3cf18efbb_14 e = .missing ↔ gap check_0cf3cf18efbb_14 e :=
  gap_iff check_0cf3cf18efbb_14 e
example : tests check_0cf3cf18efbb_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第十一条（节选）　市、县自然资源和规划部门应当将永久性绿地规划纳入本行政区域国土空间规划，
纳入或列入事项
-/
def check_9fdb08eda5ed_11 : Rule := ⟨.includeIn "本行政区域国土空间规划", "市、县自然资源和规划部门", "永久性绿地规划"⟩
theorem rule_9fdb08eda5ed_11 (e : Evidence) :
    review check_9fdb08eda5ed_11 e = .missing ↔ gap check_9fdb08eda5ed_11 e :=
  gap_iff check_9fdb08eda5ed_11 e
example : tests check_9fdb08eda5ed_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第十五条（节选）　市、县（区）自然资源主管部门应当建立健全湿地资源监测网络，
建立与健全事项
-/
def check_bfc91567ae57_15 : Rule := ⟨.both, "市、县（区）自然资源主管部门", "湿地资源监测网络"⟩
theorem rule_bfc91567ae57_15 (e : Evidence) :
    review check_bfc91567ae57_15 e = .missing ↔ gap check_bfc91567ae57_15 e :=
  gap_iff check_bfc91567ae57_15 e
example : tests check_bfc91567ae57_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文节选
第五条（节选）　市、县（区）人民政府应当建立餐厨垃圾管理协调机制，
建立或设立事项
-/
def check_98ee892d7c26_5 : Rule := ⟨.establish, "市、县（区）人民政府", "餐厨垃圾管理协调机制"⟩
theorem rule_98ee892d7c26_5 (e : Evidence) :
    review check_98ee892d7c26_5 e = .missing ↔ gap check_98ee892d7c26_5 e :=
  gap_iff check_98ee892d7c26_5 e
example : tests check_98ee892d7c26_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文节选
第十七条（节选）　市、县（区）人民政府应当建立城市管理、公安、生态环境、住房和城乡建设、水利、农业农村、市场监督管理等相关部门联合执法机制，
建立或设立事项
-/
def check_98ee892d7c26_17 : Rule := ⟨.establish, "市、县（区）人民政府", "城市管理、公安、生态环境、住房和城乡建设、水利、农业农村、市场监督管理等相关部门联合执法机制"⟩
theorem rule_98ee892d7c26_17 (e : Evidence) :
    review check_98ee892d7c26_17 e = .missing ↔ gap check_98ee892d7c26_17 e :=
  gap_iff check_98ee892d7c26_17 e
example : tests check_98ee892d7c26_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
