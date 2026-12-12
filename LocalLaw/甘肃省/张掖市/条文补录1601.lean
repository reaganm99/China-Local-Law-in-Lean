import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第八条（节选）　市人民政府、临泽县人民政府、肃南县人民政府应当将七彩丹霞保护管理工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_b7e42252e9a9_8 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市人民政府、临泽县人民政府、肃南县人民政府", "七彩丹霞保护管理工作"⟩
theorem rule_b7e42252e9a9_8 (e : Evidence) :
    review check_b7e42252e9a9_8 e = .missing ↔ gap check_b7e42252e9a9_8 e :=
  gap_iff check_b7e42252e9a9_8 e
example : tests check_b7e42252e9a9_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第十六条（节选）　张掖国家地质公园管理局应当建立日常巡查制度，
建立或设立事项
-/
def check_b7e42252e9a9_16 : Rule := ⟨.establish, "张掖国家地质公园管理局", "日常巡查制度"⟩
theorem rule_b7e42252e9a9_16 (e : Evidence) :
    review check_b7e42252e9a9_16 e = .missing ↔ gap check_b7e42252e9a9_16 e :=
  gap_iff check_b7e42252e9a9_16 e
example : tests check_b7e42252e9a9_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第五条（节选）　各级林长制办公室应当健全落实巡查制度，
健全或完善事项
-/
def check_2f7c55b5111f_5 : Rule := ⟨.improve, "各级林长制办公室", "落实巡查制度"⟩
theorem rule_2f7c55b5111f_5 (e : Evidence) :
    review check_2f7c55b5111f_5 e = .missing ↔ gap check_2f7c55b5111f_5 e :=
  gap_iff check_2f7c55b5111f_5 e
example : tests check_2f7c55b5111f_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第六条（节选）　市、县（区）人民政府应当将农田防护林建设管理纳入森林资源保护发展目标责任考核。
纳入或列入事项
-/
def check_2f7c55b5111f_6 : Rule := ⟨.includeIn "森林资源保护发展目标责任考核", "市、县（区）人民政府", "农田防护林建设管理"⟩
theorem rule_2f7c55b5111f_6 (e : Evidence) :
    review check_2f7c55b5111f_6 e = .missing ↔ gap check_2f7c55b5111f_6 e :=
  gap_iff check_2f7c55b5111f_6 e
example : tests check_2f7c55b5111f_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第十五条（节选）　国家机关、企业事业单位和其他组织应当健全节约用水制度，
健全或完善事项
-/
def check_1df3539796b1_15 : Rule := ⟨.improve, "国家机关、企业事业单位和其他组织", "节约用水制度"⟩
theorem rule_1df3539796b1_15 (e : Evidence) :
    review check_1df3539796b1_15 e = .missing ↔ gap check_1df3539796b1_15 e :=
  gap_iff check_1df3539796b1_15 e
example : tests check_1df3539796b1_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第二十七条（节选）　市、县（区）水行政主管部门应当将城市绿化灌溉用水纳入生态用水范围，
纳入或列入事项
-/
def check_5a6c76bd6ca1_27 : Rule := ⟨.includeIn "生态用水范围", "市、县（区）水行政主管部门", "城市绿化灌溉用水"⟩
theorem rule_5a6c76bd6ca1_27 (e : Evidence) :
    review check_5a6c76bd6ca1_27 e = .missing ↔ gap check_5a6c76bd6ca1_27 e :=
  gap_iff check_5a6c76bd6ca1_27 e
example : tests check_5a6c76bd6ca1_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第九条（节选）　市人民政府及道路交通行政主管部门应当编制综合交通体系规划和城市道路交通专项规划，
编制文件
-/
def check_36941edfa4e5_9 : Rule := ⟨.compile, "市人民政府及道路交通行政主管部门", "综合交通体系规划和城市道路交通专项规划"⟩
theorem rule_36941edfa4e5_9 (e : Evidence) :
    review check_36941edfa4e5_9 e = .missing ↔ gap check_36941edfa4e5_9 e :=
  gap_iff check_36941edfa4e5_9 e
example : tests check_36941edfa4e5_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第十一条（节选）　市、县区人民政府应当建立慢行交通体系。
建立或设立事项
-/
def check_36941edfa4e5_11 : Rule := ⟨.establish, "市、县区人民政府", "慢行交通体系"⟩
theorem rule_36941edfa4e5_11 (e : Evidence) :
    review check_36941edfa4e5_11 e = .missing ↔ gap check_36941edfa4e5_11 e :=
  gap_iff check_36941edfa4e5_11 e
example : tests check_36941edfa4e5_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第四十九条（节选）　公安机关、城市管理综合执法等部门应当建立执法质量社会评价机制，
建立或设立事项
-/
def check_36941edfa4e5_49 : Rule := ⟨.establish, "公安机关、城市管理综合执法等部门", "执法质量社会评价机制"⟩
theorem rule_36941edfa4e5_49 (e : Evidence) :
    review check_36941edfa4e5_49 e = .missing ↔ gap check_36941edfa4e5_49 e :=
  gap_iff check_36941edfa4e5_49 e
example : tests check_36941edfa4e5_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第二十二条（节选）　市、县（区）住房和城乡建设、生态环境、自然资源、农业农村、交通运输、水务、林草、城市管理综合执法等有关部门应当建立扬尘管控责任制度，
建立或设立事项
-/
def check_6f8457095d3f_22 : Rule := ⟨.establish, "市、县（区）住房和城乡建设、生态环境、自然资源、农业农村、交通运输、水务、林草、城市管理综合执法等有关部门", "扬尘管控责任制度"⟩
theorem rule_6f8457095d3f_22 (e : Evidence) :
    review check_6f8457095d3f_22 e = .missing ↔ gap check_6f8457095d3f_22 e :=
  gap_iff check_6f8457095d3f_22 e
example : tests check_6f8457095d3f_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第四十六条（节选）　市、县（区）人民政府应当健全完善大气污染防治督察工作制度，
健全或完善事项
-/
def check_6f8457095d3f_46 : Rule := ⟨.improve, "市、县（区）人民政府", "完善大气污染防治督察工作制度"⟩
theorem rule_6f8457095d3f_46 (e : Evidence) :
    review check_6f8457095d3f_46 e = .missing ↔ gap check_6f8457095d3f_46 e :=
  gap_iff check_6f8457095d3f_46 e
example : tests check_6f8457095d3f_46 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第十七条（节选）　市、县（区）生态环境主管部门应当将企业事业单位和其他生产经营者有关生态环境违法信息纳入信用体系，
纳入或列入事项
-/
def check_409d5a319aa2_17 : Rule := ⟨.includeIn "信用体系", "市、县（区）生态环境主管部门", "企业事业单位和其他生产经营者有关生态环境违法信息"⟩
theorem rule_409d5a319aa2_17 (e : Evidence) :
    review check_409d5a319aa2_17 e = .missing ↔ gap check_409d5a319aa2_17 e :=
  gap_iff check_409d5a319aa2_17 e
example : tests check_409d5a319aa2_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第十八条（节选）　市、县（区）公共资源交易主管部门应当建立完善公共资源交易信用管理办法和评价标准，
建立与健全事项
-/
def check_409d5a319aa2_18 : Rule := ⟨.both, "市、县（区）公共资源交易主管部门", "公共资源交易信用管理办法和评价标准"⟩
theorem rule_409d5a319aa2_18 (e : Evidence) :
    review check_409d5a319aa2_18 e = .missing ↔ gap check_409d5a319aa2_18 e :=
  gap_iff check_409d5a319aa2_18 e
example : tests check_409d5a319aa2_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第二十一条（节选）　市、县（区）教育主管部门应当建立健全学校（含幼儿园）、中小学校外培训机构及其从业人员信用评价机制，
建立与健全事项
-/
def check_409d5a319aa2_21 : Rule := ⟨.both, "市、县（区）教育主管部门", "学校（含幼儿园）、中小学校外培训机构及其从业人员信用评价机制"⟩
theorem rule_409d5a319aa2_21 (e : Evidence) :
    review check_409d5a319aa2_21 e = .missing ↔ gap check_409d5a319aa2_21 e :=
  gap_iff check_409d5a319aa2_21 e
example : tests check_409d5a319aa2_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
