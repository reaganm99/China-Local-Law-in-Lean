import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第三十五条（节选）　财政部门应当加强对住宅专项维修资金的财务管理和会计核算制度执行情况的监督。
加强工作
-/
def check_a7b399073dfb_35 : Rule := ⟨"财政部门", .strengthen, "对住宅专项维修资金的财务管理和会计核算制度执行情况的监督"⟩
theorem rule_a7b399073dfb_35 (e : Evidence) :
    review check_a7b399073dfb_35 e = .missing ↔ gap check_a7b399073dfb_35 e :=
  gap_iff check_a7b399073dfb_35 e
example : tests check_a7b399073dfb_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第二十五条（节选）　山仔水库、东张水库等湖库型饮用水水源所在地县（市、区）人民政府应当加强水华防控，
加强工作
-/
def check_7b43cc60864e_25 : Rule := ⟨"山仔水库、东张水库等湖库型饮用水水源所在地县（市、区）人民政府", .strengthen, "水华防控"⟩
theorem rule_7b43cc60864e_25 (e : Evidence) :
    review check_7b43cc60864e_25 e = .missing ↔ gap check_7b43cc60864e_25 e :=
  gap_iff check_7b43cc60864e_25 e
example : tests check_7b43cc60864e_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第五十六条（节选）　市、县（市、区）人民政府应当加强对罗星塔、天宝陂等涉水历史文化遗产和福船制作技艺等涉水非物质文化遗产的保护，
加强工作
-/
def check_7b43cc60864e_56 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对罗星塔、天宝陂等涉水历史文化遗产和福船制作技艺等涉水非物质文化遗产的保护"⟩
theorem rule_7b43cc60864e_56 (e : Evidence) :
    review check_7b43cc60864e_56 e = .missing ↔ gap check_7b43cc60864e_56 e :=
  gap_iff check_7b43cc60864e_56 e
example : tests check_7b43cc60864e_56 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第二十六条（节选）　市、区人民政府应当开展革命文物重点保护，
开展活动
-/
def check_25f57fdafde8_26 : Rule := ⟨"市、区人民政府", .conduct, "革命文物重点保护"⟩
theorem rule_25f57fdafde8_26 (e : Evidence) :
    review check_25f57fdafde8_26 e = .missing ↔ gap check_25f57fdafde8_26 e :=
  gap_iff check_25f57fdafde8_26 e
example : tests check_25f57fdafde8_26 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第三条（节选）　各级人民政府应当加强供水和节约用水的科学技术研究和管理，
加强工作
-/
def check_d57f67a8d2c5_3 : Rule := ⟨"各级人民政府", .strengthen, "供水和节约用水的科学技术研究和管理"⟩
theorem rule_d57f67a8d2c5_3 (e : Evidence) :
    review check_d57f67a8d2c5_3 e = .missing ↔ gap check_d57f67a8d2c5_3 e :=
  gap_iff check_d57f67a8d2c5_3 e
example : tests check_d57f67a8d2c5_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第四条（节选）　市、县（区）人民政府应当加强对城市内河管理工作的领导，
加强工作
-/
def check_4b6be2c98b9b_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市内河管理工作的领导"⟩
theorem rule_4b6be2c98b9b_4 (e : Evidence) :
    review check_4b6be2c98b9b_4 e = .missing ↔ gap check_4b6be2c98b9b_4 e :=
  gap_iff check_4b6be2c98b9b_4 e
example : tests check_4b6be2c98b9b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第十六条（节选）　城乡建设主管部门应当加强工业园区以及外围天然气管网建设。
加强工作
-/
def check_d6b2df6b6a33_16 : Rule := ⟨"城乡建设主管部门", .strengthen, "工业园区以及外围天然气管网建设"⟩
theorem rule_d6b2df6b6a33_16 (e : Evidence) :
    review check_d6b2df6b6a33_16 e = .missing ↔ gap check_d6b2df6b6a33_16 e :=
  gap_iff check_d6b2df6b6a33_16 e
example : tests check_d6b2df6b6a33_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当加强湿地保护宣传教育和科学知识普及工作，
加强工作
-/
def check_39f63e2f1184_9 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "湿地保护宣传教育和科学知识普及工作"⟩
theorem rule_39f63e2f1184_9 (e : Evidence) :
    review check_39f63e2f1184_9 e = .missing ↔ gap check_39f63e2f1184_9 e :=
  gap_iff check_39f63e2f1184_9 e
example : tests check_39f63e2f1184_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强水源保护和水污染防治，
加强工作
-/
def check_39f63e2f1184_22 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "水源保护和水污染防治"⟩
theorem rule_39f63e2f1184_22 (e : Evidence) :
    review check_39f63e2f1184_22 e = .missing ↔ gap check_39f63e2f1184_22 e :=
  gap_iff check_39f63e2f1184_22 e
example : tests check_39f63e2f1184_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第二十七条（节选）　市、沿海县（市、区）人民政府应当组织自然资源和规划、林业等有关部门，
组织活动
-/
def check_39f63e2f1184_27 : Rule := ⟨"市、沿海县（市、区）人民政府", .organize, "自然资源和规划、林业等有关部门"⟩
theorem rule_39f63e2f1184_27 (e : Evidence) :
    review check_39f63e2f1184_27 e = .missing ↔ gap check_39f63e2f1184_27 e :=
  gap_iff check_39f63e2f1184_27 e
example : tests check_39f63e2f1184_27 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对生活垃圾分类管理工作的领导，
加强工作
-/
def check_f7489d76a3d3_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对生活垃圾分类管理工作的领导"⟩
theorem rule_f7489d76a3d3_4 (e : Evidence) :
    review check_f7489d76a3d3_4 e = .missing ↔ gap check_f7489d76a3d3_4 e :=
  gap_iff check_f7489d76a3d3_4 e
example : tests check_f7489d76a3d3_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第六条（节选）　各级人民政府应当加强科学技术普及工作，
加强工作
-/
def check_22c06a0b0122_6 : Rule := ⟨"各级人民政府", .strengthen, "科学技术普及工作"⟩
theorem rule_22c06a0b0122_6 (e : Evidence) :
    review check_22c06a0b0122_6 e = .missing ↔ gap check_22c06a0b0122_6 e :=
  gap_iff check_22c06a0b0122_6 e
example : tests check_22c06a0b0122_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第二十一条（节选）　市、县（市、区）文化主管部门应当组织保护单位建设代表性项目传承基地，
组织活动
-/
def check_f3a21e21da68_21 : Rule := ⟨"市、县（市、区）文化主管部门", .organize, "保护单位建设代表性项目传承基地"⟩
theorem rule_f3a21e21da68_21 (e : Evidence) :
    review check_f3a21e21da68_21 e = .missing ↔ gap check_f3a21e21da68_21 e :=
  gap_iff check_f3a21e21da68_21 e
example : tests check_f3a21e21da68_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第三条（节选）　市、县（市）人民政府应当加强本行政区域内风景名胜资源的保护，
加强工作
-/
def check_f0449ff03fe0_3 : Rule := ⟨"市、县（市）人民政府", .strengthen, "本行政区域内风景名胜资源的保护"⟩
theorem rule_f0449ff03fe0_3 (e : Evidence) :
    review check_f0449ff03fe0_3 e = .missing ↔ gap check_f0449ff03fe0_3 e :=
  gap_iff check_f0449ff03fe0_3 e
example : tests check_f0449ff03fe0_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
