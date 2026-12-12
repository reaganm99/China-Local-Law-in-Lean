import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第七条（节选）　市、县（区）人民政府应当加强农田防护林建设管理宣传教育，
加强工作
-/
def check_2f7c55b5111f_7 : Rule := ⟨"市、县（区）人民政府", .strengthen, "农田防护林建设管理宣传教育"⟩
theorem rule_2f7c55b5111f_7 (e : Evidence) :
    review check_2f7c55b5111f_7 e = .missing ↔ gap check_2f7c55b5111f_7 e :=
  gap_iff check_2f7c55b5111f_7 e
example : tests check_2f7c55b5111f_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第十七条（节选）　市、县（区）人民政府应当组织相关单位和个人对缺失的农田防护林进行恢复、新建，
组织活动
-/
def check_2f7c55b5111f_17 : Rule := ⟨"市、县（区）人民政府", .organize, "相关单位和个人对缺失的农田防护林进行恢复、新建"⟩
theorem rule_2f7c55b5111f_17 (e : Evidence) :
    review check_2f7c55b5111f_17 e = .missing ↔ gap check_2f7c55b5111f_17 e :=
  gap_iff check_2f7c55b5111f_17 e
example : tests check_2f7c55b5111f_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第三十二条（节选）　市、县（区）人民政府应当加强乡村土地集约利用，
加强工作
-/
def check_93011bd100b7_32 : Rule := ⟨"市、县（区）人民政府", .strengthen, "乡村土地集约利用"⟩
theorem rule_93011bd100b7_32 (e : Evidence) :
    review check_93011bd100b7_32 e = .missing ↔ gap check_93011bd100b7_32 e :=
  gap_iff check_93011bd100b7_32 e
example : tests check_93011bd100b7_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第四十四条（节选）　市、县（区）人民政府应当加强科技兴农，
加强工作
-/
def check_93011bd100b7_44 : Rule := ⟨"市、县（区）人民政府", .strengthen, "科技兴农"⟩
theorem rule_93011bd100b7_44 (e : Evidence) :
    review check_93011bd100b7_44 e = .missing ↔ gap check_93011bd100b7_44 e :=
  gap_iff check_93011bd100b7_44 e
example : tests check_93011bd100b7_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第二十六条（节选）　市、县（区）人民政府应当加强地下水水源补给保护，
加强工作
-/
def check_1df3539796b1_26 : Rule := ⟨"市、县（区）人民政府", .strengthen, "地下水水源补给保护"⟩
theorem rule_1df3539796b1_26 (e : Evidence) :
    review check_1df3539796b1_26 e = .missing ↔ gap check_1df3539796b1_26 e :=
  gap_iff check_1df3539796b1_26 e
example : tests check_1df3539796b1_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第二十七条（节选）　市、县（区）人民政府及其有关部门应当加强地下水污染防治和风险管控，
加强工作
-/
def check_1df3539796b1_27 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "地下水污染防治和风险管控"⟩
theorem rule_1df3539796b1_27 (e : Evidence) :
    review check_1df3539796b1_27 e = .missing ↔ gap check_1df3539796b1_27 e :=
  gap_iff check_1df3539796b1_27 e
example : tests check_1df3539796b1_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第三十条（节选）　市、县（区）人民政府应当加强对城市绿地系统规划、城市绿线划定以及实施情况的监督检查。
加强工作
-/
def check_5a6c76bd6ca1_30 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市绿地系统规划、城市绿线划定以及实施情况的监督检查"⟩
theorem rule_5a6c76bd6ca1_30 (e : Evidence) :
    review check_5a6c76bd6ca1_30 e = .missing ↔ gap check_5a6c76bd6ca1_30 e :=
  gap_iff check_5a6c76bd6ca1_30 e
example : tests check_5a6c76bd6ca1_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第八条（节选）　市、县区人民政府和有关部门应当加强道路交通安全法律、法规的宣传教育，
加强工作
-/
def check_36941edfa4e5_8 : Rule := ⟨"市、县区人民政府和有关部门", .strengthen, "道路交通安全法律、法规的宣传教育"⟩
theorem rule_36941edfa4e5_8 (e : Evidence) :
    review check_36941edfa4e5_8 e = .missing ↔ gap check_36941edfa4e5_8 e :=
  gap_iff check_36941edfa4e5_8 e
example : tests check_36941edfa4e5_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第三十一条（节选）　市、县区人民政府应当组织发展和改革、自然资源、住房和城乡建设、公安机关交通管理、城市管理综合执法等部门编制停车场（库）专项规划。
组织活动
-/
def check_36941edfa4e5_31 : Rule := ⟨"市、县区人民政府", .organize, "发展和改革、自然资源、住房和城乡建设、公安机关交通管理、城市管理综合执法等部门编制停车场（库）专项规划"⟩
theorem rule_36941edfa4e5_31 (e : Evidence) :
    review check_36941edfa4e5_31 e = .missing ↔ gap check_36941edfa4e5_31 e :=
  gap_iff check_36941edfa4e5_31 e
example : tests check_36941edfa4e5_31 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第三十六条（节选）　市场监督管理部门应当加强停车场（库）收费的监督管理。
加强工作
-/
def check_36941edfa4e5_36 : Rule := ⟨"市场监督管理部门", .strengthen, "停车场（库）收费的监督管理"⟩
theorem rule_36941edfa4e5_36 (e : Evidence) :
    review check_36941edfa4e5_36 e = .missing ↔ gap check_36941edfa4e5_36 e :=
  gap_iff check_36941edfa4e5_36 e
example : tests check_36941edfa4e5_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第六条（节选）　市、县（区）人民政府应当加强政务诚信建设，
加强工作
-/
def check_409d5a319aa2_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "政务诚信建设"⟩
theorem rule_409d5a319aa2_6 (e : Evidence) :
    review check_409d5a319aa2_6 e = .missing ↔ gap check_409d5a319aa2_6 e :=
  gap_iff check_409d5a319aa2_6 e
example : tests check_409d5a319aa2_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第十九条（节选）　市、县（区）知识产权主管部门应当加强商标注册、专利申请等方面的信用管理，
加强工作
-/
def check_409d5a319aa2_19 : Rule := ⟨"市、县（区）知识产权主管部门", .strengthen, "商标注册、专利申请等方面的信用管理"⟩
theorem rule_409d5a319aa2_19 (e : Evidence) :
    review check_409d5a319aa2_19 e = .missing ↔ gap check_409d5a319aa2_19 e :=
  gap_iff check_409d5a319aa2_19 e
example : tests check_409d5a319aa2_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第二十条（节选）　市、县（区）商务主管部门应当加强对单用途预付消费卡监管，
加强工作
-/
def check_409d5a319aa2_20 : Rule := ⟨"市、县（区）商务主管部门", .strengthen, "对单用途预付消费卡监管"⟩
theorem rule_409d5a319aa2_20 (e : Evidence) :
    review check_409d5a319aa2_20 e = .missing ↔ gap check_409d5a319aa2_20 e :=
  gap_iff check_409d5a319aa2_20 e
example : tests check_409d5a319aa2_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
