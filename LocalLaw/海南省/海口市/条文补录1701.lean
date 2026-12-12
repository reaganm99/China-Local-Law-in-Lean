import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第四条（节选）　市、区人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_46551f9efa12_4 : Rule := ⟨"市、区人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_46551f9efa12_4 (e : Evidence) :
    review check_46551f9efa12_4 e = .missing ↔ gap check_46551f9efa12_4 e :=
  gap_iff check_46551f9efa12_4 e
example : tests check_46551f9efa12_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第十条（节选）　管护单位应当加强对城市道路的维护和保养，
加强工作
-/
def check_c6b1965e2153_10 : Rule := ⟨"管护单位", .strengthen, "对城市道路的维护和保养"⟩
theorem rule_c6b1965e2153_10 (e : Evidence) :
    review check_c6b1965e2153_10 e = .missing ↔ gap check_c6b1965e2153_10 e :=
  gap_iff check_c6b1965e2153_10 e
example : tests check_c6b1965e2153_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第三十六条（节选）　市、区人民政府应当加强对综合执法工作的监督检查。
加强工作
-/
def check_d98fb19957b8_36 : Rule := ⟨"市、区人民政府", .strengthen, "对综合执法工作的监督检查"⟩
theorem rule_d98fb19957b8_36 (e : Evidence) :
    review check_d98fb19957b8_36 e = .missing ↔ gap check_d98fb19957b8_36 e :=
  gap_iff check_d98fb19957b8_36 e
example : tests check_d98fb19957b8_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第三十六条（节选）　市、区园林绿化行政主管部门应当加强对园林绿化企业及其从业人员的监督和管理，
加强工作
-/
def check_3b0caa63b752_36 : Rule := ⟨"市、区园林绿化行政主管部门", .strengthen, "对园林绿化企业及其从业人员的监督和管理"⟩
theorem rule_3b0caa63b752_36 (e : Evidence) :
    review check_3b0caa63b752_36 e = .missing ↔ gap check_3b0caa63b752_36 e :=
  gap_iff check_3b0caa63b752_36 e
example : tests check_3b0caa63b752_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第三十条（节选）　市、区民政行政管理部门应当加强对国务院民政部门指定的志愿服务信息系统的管理和维护，
加强工作
-/
def check_fd2b0c6a2d57_30 : Rule := ⟨"市、区民政行政管理部门", .strengthen, "对国务院民政部门指定的志愿服务信息系统的管理和维护"⟩
theorem rule_fd2b0c6a2d57_30 (e : Evidence) :
    review check_fd2b0c6a2d57_30 e = .missing ↔ gap check_fd2b0c6a2d57_30 e :=
  gap_iff check_fd2b0c6a2d57_30 e
example : tests check_fd2b0c6a2d57_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第五十条（节选）　市房屋行政管理部门应当加强对房屋安全鉴定、白蚁防治的监督管理，
加强工作
-/
def check_60382a2061a4_50 : Rule := ⟨"市房屋行政管理部门", .strengthen, "对房屋安全鉴定、白蚁防治的监督管理"⟩
theorem rule_60382a2061a4_50 (e : Evidence) :
    review check_60382a2061a4_50 e = .missing ↔ gap check_60382a2061a4_50 e :=
  gap_iff check_60382a2061a4_50 e
example : tests check_60382a2061a4_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第二十五条（节选）　民办学校应当加强教学、食宿场所和设施的安全及饮食卫生管理，
加强工作
-/
def check_039f9bb9df6c_25 : Rule := ⟨"民办学校", .strengthen, "教学、食宿场所和设施的安全及饮食卫生管理"⟩
theorem rule_039f9bb9df6c_25 (e : Evidence) :
    review check_039f9bb9df6c_25 e = .missing ↔ gap check_039f9bb9df6c_25 e :=
  gap_iff check_039f9bb9df6c_25 e
example : tests check_039f9bb9df6c_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第十五条（节选）　市、区人民政府应当组织开展全民健康教育与健康促进活动，
组织开展活动
-/
def check_6b5b02c7cf71_15 : Rule := ⟨"市、区人民政府", .organizeConduct, "全民健康教育与健康促进活动"⟩
theorem rule_6b5b02c7cf71_15 (e : Evidence) :
    review check_6b5b02c7cf71_15 e = .missing ↔ gap check_6b5b02c7cf71_15 e :=
  gap_iff check_6b5b02c7cf71_15 e
example : tests check_6b5b02c7cf71_15 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第二十四条（节选）　市、区人民政府有关行政管理部门应当组织开展行业性的卫生单位创建活动。
组织开展活动
-/
def check_6b5b02c7cf71_24 : Rule := ⟨"市、区人民政府有关行政管理部门", .organizeConduct, "行业性的卫生单位创建活动"⟩
theorem rule_6b5b02c7cf71_24 (e : Evidence) :
    review check_6b5b02c7cf71_24 e = .missing ↔ gap check_6b5b02c7cf71_24 e :=
  gap_iff check_6b5b02c7cf71_24 e
example : tests check_6b5b02c7cf71_24 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第三条（节选）　市、区人民政府应当加强对电梯安全工作的领导，
加强工作
-/
def check_fd313632330b_3 : Rule := ⟨"市、区人民政府", .strengthen, "对电梯安全工作的领导"⟩
theorem rule_fd313632330b_3 (e : Evidence) :
    review check_fd313632330b_3 e = .missing ↔ gap check_fd313632330b_3 e :=
  gap_iff check_fd313632330b_3 e
example : tests check_fd313632330b_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第四条（节选）　市、区人民政府应当加强对社区居委会服务场所建设保障工作的领导，
加强工作
-/
def check_55762765ede7_4 : Rule := ⟨"市、区人民政府", .strengthen, "对社区居委会服务场所建设保障工作的领导"⟩
theorem rule_55762765ede7_4 (e : Evidence) :
    review check_55762765ede7_4 e = .missing ↔ gap check_55762765ede7_4 e :=
  gap_iff check_55762765ede7_4 e
example : tests check_55762765ede7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第五条（节选）　市、区人民政府应当加强对科普工作的领导，
加强工作
-/
def check_beea3571e9a6_5 : Rule := ⟨"市、区人民政府", .strengthen, "对科普工作的领导"⟩
theorem rule_beea3571e9a6_5 (e : Evidence) :
    review check_beea3571e9a6_5 e = .missing ↔ gap check_beea3571e9a6_5 e :=
  gap_iff check_beea3571e9a6_5 e
example : tests check_beea3571e9a6_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第十一条（节选）　市、区人民政府应当加强城市基础设施建设，
加强工作
-/
def check_c31ffc7ce71c_11 : Rule := ⟨"市、区人民政府", .strengthen, "城市基础设施建设"⟩
theorem rule_c31ffc7ce71c_11 (e : Evidence) :
    review check_c31ffc7ce71c_11 e = .missing ↔ gap check_c31ffc7ce71c_11 e :=
  gap_iff check_c31ffc7ce71c_11 e
example : tests check_c31ffc7ce71c_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第二十条（节选）　市、区水行政主管部门应当加强龙塘饮用水水源地水土保持工作，
加强工作
-/
def check_c3860c10e9f3_20 : Rule := ⟨"市、区水行政主管部门", .strengthen, "龙塘饮用水水源地水土保持工作"⟩
theorem rule_c3860c10e9f3_20 (e : Evidence) :
    review check_c3860c10e9f3_20 e = .missing ↔ gap check_c3860c10e9f3_20 e :=
  gap_iff check_c3860c10e9f3_20 e
example : tests check_c3860c10e9f3_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第二十一条（节选）　市、区农业行政主管部门应当加强对龙塘饮用水水源准保护区及周边区域种植业、畜禽养殖业和农药、化肥使用的监督管理，
加强工作
-/
def check_c3860c10e9f3_21 : Rule := ⟨"市、区农业行政主管部门", .strengthen, "对龙塘饮用水水源准保护区及周边区域种植业、畜禽养殖业和农药、化肥使用的监督管理"⟩
theorem rule_c3860c10e9f3_21 (e : Evidence) :
    review check_c3860c10e9f3_21 e = .missing ↔ gap check_c3860c10e9f3_21 e :=
  gap_iff check_c3860c10e9f3_21 e
example : tests check_c3860c10e9f3_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
