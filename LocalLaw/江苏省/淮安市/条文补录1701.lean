import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第五条（节选）　市、县（区）人民政府应当加强优化营商环境工作的考核和奖惩，
加强工作
-/
def check_86e46b5115c1_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "优化营商环境工作的考核和奖惩"⟩
theorem rule_86e46b5115c1_5 (e : Evidence) :
    review check_86e46b5115c1_5 e = .missing ↔ gap check_86e46b5115c1_5 e :=
  gap_iff check_86e46b5115c1_5 e
example : tests check_86e46b5115c1_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第八十三条（节选）　物业服务行业协会、业主委员会协会应当加强自律管理，
加强工作
-/
def check_103ab5ba880e_83 : Rule := ⟨"物业服务行业协会、业主委员会协会", .strengthen, "自律管理"⟩
theorem rule_103ab5ba880e_83 (e : Evidence) :
    review check_103ab5ba880e_83 e = .missing ↔ gap check_103ab5ba880e_83 e :=
  gap_iff check_103ab5ba880e_83 e
example : tests check_103ab5ba880e_83 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第三条（节选）　市、县（区）人民政府应当加强对住宅电梯安全工作的领导，
加强工作
-/
def check_ff2e9311b668_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对住宅电梯安全工作的领导"⟩
theorem rule_ff2e9311b668_3 (e : Evidence) :
    review check_ff2e9311b668_3 e = .missing ↔ gap check_ff2e9311b668_3 e :=
  gap_iff check_ff2e9311b668_3 e
example : tests check_ff2e9311b668_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第六十条（节选）　专门委员会、常务委员会工作机构应当加强立法宣传工作，
加强工作
-/
def check_979ba8366144_60 : Rule := ⟨"专门委员会、常务委员会工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_979ba8366144_60 (e : Evidence) :
    review check_979ba8366144_60 e = .missing ↔ gap check_979ba8366144_60 e :=
  gap_iff check_979ba8366144_60 e
example : tests check_979ba8366144_60 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第三十二条（节选）　市、县（区）人民政府应当加强古淮河沿线垃圾的无害化、资源化处理等生态环境保护基础设施建设。
加强工作
-/
def check_886a0c835495_32 : Rule := ⟨"市、县（区）人民政府", .strengthen, "古淮河沿线垃圾的无害化、资源化处理等生态环境保护基础设施建设"⟩
theorem rule_886a0c835495_32 (e : Evidence) :
    review check_886a0c835495_32 e = .missing ↔ gap check_886a0c835495_32 e :=
  gap_iff check_886a0c835495_32 e
example : tests check_886a0c835495_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第三十三条（节选）　市、县（区）文化广电旅游行政主管部门应当加强古淮河文化资源的发掘、保护和利用工作，
加强工作
-/
def check_886a0c835495_33 : Rule := ⟨"市、县（区）文化广电旅游行政主管部门", .strengthen, "古淮河文化资源的发掘、保护和利用工作"⟩
theorem rule_886a0c835495_33 (e : Evidence) :
    review check_886a0c835495_33 e = .missing ↔ gap check_886a0c835495_33 e :=
  gap_iff check_886a0c835495_33 e
example : tests check_886a0c835495_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第二十七条（节选）　市、区人民政府应当加强纪念地及周边的道路交通、停车场所、地下管线、垃圾处理、水电气、信息网络、消防等基础设施建设，
加强工作
-/
def check_82a6b1e7246f_27 : Rule := ⟨"市、区人民政府", .strengthen, "纪念地及周边的道路交通、停车场所、地下管线、垃圾处理、水电气、信息网络、消防等基础设施建设"⟩
theorem rule_82a6b1e7246f_27 (e : Evidence) :
    review check_82a6b1e7246f_27 e = .missing ↔ gap check_82a6b1e7246f_27 e :=
  gap_iff check_82a6b1e7246f_27 e
example : tests check_82a6b1e7246f_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
原文节选
第四条（节选）　市、县（区）人民政府应当组织开展具有独特品质的初级农产品、加工食品、传统手工艺品等资源普查工作，
组织开展活动
-/
def check_c37894ddbe51_4 : Rule := ⟨"市、县（区）人民政府", .organizeConduct, "具有独特品质的初级农产品、加工食品、传统手工艺品等资源普查工作"⟩
theorem rule_c37894ddbe51_4 (e : Evidence) :
    review check_c37894ddbe51_4 e = .missing ↔ gap check_c37894ddbe51_4 e :=
  gap_iff check_c37894ddbe51_4 e
example : tests check_c37894ddbe51_4 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第十一条（节选）　市、县（区）文化主管部门应当加强对以淮剧、淮海戏为代表的传统戏剧，
加强工作
-/
def check_6d9eb4f7537e_11 : Rule := ⟨"市、县（区）文化主管部门", .strengthen, "对以淮剧、淮海戏为代表的传统戏剧"⟩
theorem rule_6d9eb4f7537e_11 (e : Evidence) :
    review check_6d9eb4f7537e_11 e = .missing ↔ gap check_6d9eb4f7537e_11 e :=
  gap_iff check_6d9eb4f7537e_11 e
example : tests check_6d9eb4f7537e_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第二十八条（节选）　市、县（区）人民政府应当加强大运河沿线市政公用、公共生活服务、公共文化体育等基础设施建设，
加强工作
-/
def check_6d9eb4f7537e_28 : Rule := ⟨"市、县（区）人民政府", .strengthen, "大运河沿线市政公用、公共生活服务、公共文化体育等基础设施建设"⟩
theorem rule_6d9eb4f7537e_28 (e : Evidence) :
    review check_6d9eb4f7537e_28 e = .missing ↔ gap check_6d9eb4f7537e_28 e :=
  gap_iff check_6d9eb4f7537e_28 e
example : tests check_6d9eb4f7537e_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第二十九条（节选）　市、县（区）有关部门应当加强大运河档案资料的收集整理研究工作，
加强工作
-/
def check_6d9eb4f7537e_29 : Rule := ⟨"市、县（区）有关部门", .strengthen, "大运河档案资料的收集整理研究工作"⟩
theorem rule_6d9eb4f7537e_29 (e : Evidence) :
    review check_6d9eb4f7537e_29 e = .missing ↔ gap check_6d9eb4f7537e_29 e :=
  gap_iff check_6d9eb4f7537e_29 e
example : tests check_6d9eb4f7537e_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第二十七条（节选）　市、县（区）人民政府应当加强历史文化街区的保护，
加强工作
-/
def check_0cf3cf18efbb_27 : Rule := ⟨"市、县（区）人民政府", .strengthen, "历史文化街区的保护"⟩
theorem rule_0cf3cf18efbb_27 (e : Evidence) :
    review check_0cf3cf18efbb_27 e = .missing ↔ gap check_0cf3cf18efbb_27 e :=
  gap_iff check_0cf3cf18efbb_27 e
example : tests check_0cf3cf18efbb_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
