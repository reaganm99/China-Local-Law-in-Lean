import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对乡村绿化工作的领导，
加强工作
-/
def check_9fe9c63433b4_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对乡村绿化工作的领导"⟩
theorem rule_9fe9c63433b4_4 (e : Evidence) :
    review check_9fe9c63433b4_4 e = .missing ↔ gap check_9fe9c63433b4_4 e :=
  gap_iff check_9fe9c63433b4_4 e
example : tests check_9fe9c63433b4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第二十条（节选）　市、县（市、区）人民政府应当实施疏林地提质增效工程，
实施事项
-/
def check_9fe9c63433b4_20 : Rule := ⟨"市、县（市、区）人民政府", .implement, "疏林地提质增效工程"⟩
theorem rule_9fe9c63433b4_20 (e : Evidence) :
    review check_9fe9c63433b4_20 e = .missing ↔ gap check_9fe9c63433b4_20 e :=
  gap_iff check_9fe9c63433b4_20 e
example : tests check_9fe9c63433b4_20 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对古树名木保护和管理工作的领导，
加强工作
-/
def check_b1187f136563_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对古树名木保护和管理工作的领导"⟩
theorem rule_b1187f136563_5 (e : Evidence) :
    review check_b1187f136563_5 e = .missing ↔ gap check_b1187f136563_5 e :=
  gap_iff check_b1187f136563_5 e
example : tests check_b1187f136563_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当加强对古树名木保护的宣传教育，
加强工作
-/
def check_b1187f136563_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "对古树名木保护的宣传教育"⟩
theorem rule_b1187f136563_7 (e : Evidence) :
    review check_b1187f136563_7 e = .missing ↔ gap check_b1187f136563_7 e :=
  gap_iff check_b1187f136563_7 e
example : tests check_b1187f136563_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第二十五条（节选）　施工单位应当加强对非道路移动机械所有人、使用人排气污染防治的监督管理。
加强工作
-/
def check_5b4100ec8d2b_25 : Rule := ⟨"施工单位", .strengthen, "对非道路移动机械所有人、使用人排气污染防治的监督管理"⟩
theorem rule_5b4100ec8d2b_25 (e : Evidence) :
    review check_5b4100ec8d2b_25 e = .missing ↔ gap check_5b4100ec8d2b_25 e :=
  gap_iff check_5b4100ec8d2b_25 e
example : tests check_5b4100ec8d2b_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第五条（节选）　市、县（区）人民政府应当加强对柳林泉域水资源保护和管理工作的领导，
加强工作
-/
def check_df5ebb7a5476_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对柳林泉域水资源保护和管理工作的领导"⟩
theorem rule_df5ebb7a5476_5 (e : Evidence) :
    review check_df5ebb7a5476_5 e = .missing ↔ gap check_df5ebb7a5476_5 e :=
  gap_iff check_df5ebb7a5476_5 e
example : tests check_df5ebb7a5476_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第七条（节选）　市、县（区）人民政府应当加强节约用水、保护水资源和水污染防治的宣传，
加强工作
-/
def check_df5ebb7a5476_7 : Rule := ⟨"市、县（区）人民政府", .strengthen, "节约用水、保护水资源和水污染防治的宣传"⟩
theorem rule_df5ebb7a5476_7 (e : Evidence) :
    review check_df5ebb7a5476_7 e = .missing ↔ gap check_df5ebb7a5476_7 e :=
  gap_iff check_df5ebb7a5476_7 e
example : tests check_df5ebb7a5476_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第十七条（节选）　市、县（区）人民政府应当加强流域水环境综合治理，
加强工作
-/
def check_df5ebb7a5476_17 : Rule := ⟨"市、县（区）人民政府", .strengthen, "流域水环境综合治理"⟩
theorem rule_df5ebb7a5476_17 (e : Evidence) :
    review check_df5ebb7a5476_17 e = .missing ↔ gap check_df5ebb7a5476_17 e :=
  gap_iff check_df5ebb7a5476_17 e
example : tests check_df5ebb7a5476_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文节选
第十九条（节选）　市、县人民政府应当加强水环境综合治理，
加强工作
-/
def check_d1f860fe7ac5_19 : Rule := ⟨"市、县人民政府", .strengthen, "水环境综合治理"⟩
theorem rule_d1f860fe7ac5_19 (e : Evidence) :
    review check_d1f860fe7ac5_19 e = .missing ↔ gap check_d1f860fe7ac5_19 e :=
  gap_iff check_d1f860fe7ac5_19 e
example : tests check_d1f860fe7ac5_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当加强水土保持宣传教育，
加强工作
-/
def check_c433522ff25f_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "水土保持宣传教育"⟩
theorem rule_c433522ff25f_6 (e : Evidence) :
    review check_c433522ff25f_6 e = .missing ↔ gap check_c433522ff25f_6 e :=
  gap_iff check_c433522ff25f_6 e
example : tests check_c433522ff25f_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第三十二条（节选）　市、县（市、区）人民政府水行政主管部门应当加强水土流失动态监测，
加强工作
-/
def check_c433522ff25f_32 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", .strengthen, "水土流失动态监测"⟩
theorem rule_c433522ff25f_32 (e : Evidence) :
    review check_c433522ff25f_32 e = .missing ↔ gap check_c433522ff25f_32 e :=
  gap_iff check_c433522ff25f_32 e
example : tests check_c433522ff25f_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对河道管理的统一领导，
加强工作
-/
def check_18b4a453138b_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对河道管理的统一领导"⟩
theorem rule_18b4a453138b_4 (e : Evidence) :
    review check_18b4a453138b_4 e = .missing ↔ gap check_18b4a453138b_4 e :=
  gap_iff check_18b4a453138b_4 e
example : tests check_18b4a453138b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第十六条（节选）　市、县（市、区）人民政府水行政主管部门应当加强河道生态流量水量的管理，
加强工作
-/
def check_18b4a453138b_16 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", .strengthen, "河道生态流量水量的管理"⟩
theorem rule_18b4a453138b_16 (e : Evidence) :
    review check_18b4a453138b_16 e = .missing ↔ gap check_18b4a453138b_16 e :=
  gap_iff check_18b4a453138b_16 e
example : tests check_18b4a453138b_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对电动自行车管理工作的领导，
加强工作
-/
def check_a5576143d476_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对电动自行车管理工作的领导"⟩
theorem rule_a5576143d476_5 (e : Evidence) :
    review check_a5576143d476_5 e = .missing ↔ gap check_a5576143d476_5 e :=
  gap_iff check_a5576143d476_5 e
example : tests check_a5576143d476_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强禁牧休牧宣传，
加强工作
-/
def check_8d38ffc76a67_7 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "禁牧休牧宣传"⟩
theorem rule_8d38ffc76a67_7 (e : Evidence) :
    review check_8d38ffc76a67_7 e = .missing ↔ gap check_8d38ffc76a67_7 e :=
  gap_iff check_8d38ffc76a67_7 e
example : tests check_8d38ffc76a67_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第八条（节选）　市、县（市、区）人民政府应当加强非物质文化遗产保护专业队伍建设，
加强工作
-/
def check_ee9e0fdf7f8b_8 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "非物质文化遗产保护专业队伍建设"⟩
theorem rule_ee9e0fdf7f8b_8 (e : Evidence) :
    review check_ee9e0fdf7f8b_8 e = .missing ↔ gap check_ee9e0fdf7f8b_8 e :=
  gap_iff check_ee9e0fdf7f8b_8 e
example : tests check_ee9e0fdf7f8b_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第二十一条（节选）　市、县(市、区)人民政府应当组织文化主管部门和其他有关部门结合文化和自然遗产日、传统节庆和各种民俗活动,展示非物质文化遗产代表性项目保护成果。
组织活动
-/
def check_ee9e0fdf7f8b_21 : Rule := ⟨"市、县(市、区)人民政府", .organize, "文化主管部门和其他有关部门结合文化和自然遗产日、传统节庆和各种民俗活动,展示非物质文化遗产代表性项目保护成果"⟩
theorem rule_ee9e0fdf7f8b_21 (e : Evidence) :
    review check_ee9e0fdf7f8b_21 e = .missing ↔ gap check_ee9e0fdf7f8b_21 e :=
  gap_iff check_ee9e0fdf7f8b_21 e
example : tests check_ee9e0fdf7f8b_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
