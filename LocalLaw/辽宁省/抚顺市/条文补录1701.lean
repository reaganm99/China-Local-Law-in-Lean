import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第二十五条（节选）　教育行政部门、学校和有关社会团体应当加强青少年志愿服务意识和能力的培养；
加强工作
-/
def check_50f6d1ab0b4c_25 : Rule := ⟨"教育行政部门、学校和有关社会团体", .strengthen, "青少年志愿服务意识和能力的培养"⟩
theorem rule_50f6d1ab0b4c_25 (e : Evidence) :
    review check_50f6d1ab0b4c_25 e = .missing ↔ gap check_50f6d1ab0b4c_25 e :=
  gap_iff check_50f6d1ab0b4c_25 e
example : tests check_50f6d1ab0b4c_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第二十二条（节选）　市、县（区）人民政府应当加强对流浪乞讨未成年人的监管和保护工作。
加强工作
-/
def check_010531181eae_22 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对流浪乞讨未成年人的监管和保护工作"⟩
theorem rule_010531181eae_22 (e : Evidence) :
    review check_010531181eae_22 e = .missing ↔ gap check_010531181eae_22 e :=
  gap_iff check_010531181eae_22 e
example : tests check_010531181eae_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第八条（节选）　市、县、乡人民政府应当加强对河道整治工作的统一领导，
加强工作
-/
def check_7bc2d5dfc859_8 : Rule := ⟨"市、县、乡人民政府", .strengthen, "对河道整治工作的统一领导"⟩
theorem rule_7bc2d5dfc859_8 (e : Evidence) :
    review check_7bc2d5dfc859_8 e = .missing ↔ gap check_7bc2d5dfc859_8 e :=
  gap_iff check_7bc2d5dfc859_8 e
example : tests check_7bc2d5dfc859_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第十一条（节选）　市、县、乡人民政府应当加强河道整治资金的筹集。
加强工作
-/
def check_7bc2d5dfc859_11 : Rule := ⟨"市、县、乡人民政府", .strengthen, "河道整治资金的筹集"⟩
theorem rule_7bc2d5dfc859_11 (e : Evidence) :
    review check_7bc2d5dfc859_11 e = .missing ↔ gap check_7bc2d5dfc859_11 e :=
  gap_iff check_7bc2d5dfc859_11 e
example : tests check_7bc2d5dfc859_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第十八条（节选）　市、县、乡人民政府应当加强沿河山地的植被建设，
加强工作
-/
def check_7bc2d5dfc859_18 : Rule := ⟨"市、县、乡人民政府", .strengthen, "沿河山地的植被建设"⟩
theorem rule_7bc2d5dfc859_18 (e : Evidence) :
    review check_7bc2d5dfc859_18 e = .missing ↔ gap check_7bc2d5dfc859_18 e :=
  gap_iff check_7bc2d5dfc859_18 e
example : tests check_7bc2d5dfc859_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第四条（节选）　市、县（区）人民政府应当加强对职工劳动权益保障工作的统一领导和协调。
加强工作
-/
def check_429bfc4bafa0_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对职工劳动权益保障工作的统一领导和协调"⟩
theorem rule_429bfc4bafa0_4 (e : Evidence) :
    review check_429bfc4bafa0_4 e = .missing ↔ gap check_429bfc4bafa0_4 e :=
  gap_iff check_429bfc4bafa0_4 e
example : tests check_429bfc4bafa0_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第二十四条（节选）　市、县人民政府应当加强非税收入管理的监督检查。
加强工作
-/
def check_4b58b5f2d0f0_24 : Rule := ⟨"市、县人民政府", .strengthen, "非税收入管理的监督检查"⟩
theorem rule_4b58b5f2d0f0_24 (e : Evidence) :
    review check_4b58b5f2d0f0_24 e = .missing ↔ gap check_4b58b5f2d0f0_24 e :=
  gap_iff check_4b58b5f2d0f0_24 e
example : tests check_4b58b5f2d0f0_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
