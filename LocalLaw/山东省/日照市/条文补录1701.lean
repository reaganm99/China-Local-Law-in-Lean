import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第十条（节选）　市、县（区）人民政府文化和旅游主管部门应当组织编制全域旅游发展规划，
组织活动
-/
def check_6d8022041311_10 : Rule := ⟨"市、县（区）人民政府文化和旅游主管部门", .organize, "编制全域旅游发展规划"⟩
theorem rule_6d8022041311_10 (e : Evidence) :
    review check_6d8022041311_10 e = .missing ↔ gap check_6d8022041311_10 e :=
  gap_iff check_6d8022041311_10 e
example : tests check_6d8022041311_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第九条（节选）　市、县（区）人民政府及有关部门应当加强文物保护的宣传教育，
加强工作
-/
def check_02008b6a3c1d_9 : Rule := ⟨"市、县（区）人民政府及有关部门", .strengthen, "文物保护的宣传教育"⟩
theorem rule_02008b6a3c1d_9 (e : Evidence) :
    review check_02008b6a3c1d_9 e = .missing ↔ gap check_02008b6a3c1d_9 e :=
  gap_iff check_02008b6a3c1d_9 e
example : tests check_02008b6a3c1d_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第十二条（节选）　市、县（区）人民政府农业农村主管部门应当加强对茶树种质资源的保护和利用，
加强工作
-/
def check_c8919a5c769c_12 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", .strengthen, "对茶树种质资源的保护和利用"⟩
theorem rule_c8919a5c769c_12 (e : Evidence) :
    review check_c8919a5c769c_12 e = .missing ↔ gap check_c8919a5c769c_12 e :=
  gap_iff check_c8919a5c769c_12 e
example : tests check_c8919a5c769c_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第三十四条（节选）　市、县（区）人民政府及其有关部门应当加强对日照绿茶茶文化的宣传和推广，
加强工作
-/
def check_c8919a5c769c_34 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对日照绿茶茶文化的宣传和推广"⟩
theorem rule_c8919a5c769c_34 (e : Evidence) :
    review check_c8919a5c769c_34 e = .missing ↔ gap check_c8919a5c769c_34 e :=
  gap_iff check_c8919a5c769c_34 e
example : tests check_c8919a5c769c_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第四条（节选）　市、区人民政府应当加强对海上交通安全工作的领导，
加强工作
-/
def check_7d936bc43c44_4 : Rule := ⟨"市、区人民政府", .strengthen, "对海上交通安全工作的领导"⟩
theorem rule_7d936bc43c44_4 (e : Evidence) :
    review check_7d936bc43c44_4 e = .missing ↔ gap check_7d936bc43c44_4 e :=
  gap_iff check_7d936bc43c44_4 e
example : tests check_7d936bc43c44_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第三十二条（节选）　区人民政府及其有关部门应当加强休闲船舶停泊点、靠泊设施建设和管理，
加强工作
-/
def check_7d936bc43c44_32 : Rule := ⟨"区人民政府及其有关部门", .strengthen, "休闲船舶停泊点、靠泊设施建设和管理"⟩
theorem rule_7d936bc43c44_32 (e : Evidence) :
    review check_7d936bc43c44_32 e = .missing ↔ gap check_7d936bc43c44_32 e :=
  gap_iff check_7d936bc43c44_32 e
example : tests check_7d936bc43c44_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第四十六条（节选）　市、区人民政府应当加强对海岸带保护、利用的监督管理，
加强工作
-/
def check_12cac828da32_46 : Rule := ⟨"市、区人民政府", .strengthen, "对海岸带保护、利用的监督管理"⟩
theorem rule_12cac828da32_46 (e : Evidence) :
    review check_12cac828da32_46 e = .missing ↔ gap check_12cac828da32_46 e :=
  gap_iff check_12cac828da32_46 e
example : tests check_12cac828da32_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第四条（节选）　市、区人民政府应当加强对海洋牧场发展的组织领导，
加强工作
-/
def check_8be92b1744b7_4 : Rule := ⟨"市、区人民政府", .strengthen, "对海洋牧场发展的组织领导"⟩
theorem rule_8be92b1744b7_4 (e : Evidence) :
    review check_8be92b1744b7_4 e = .missing ↔ gap check_8be92b1744b7_4 e :=
  gap_iff check_8be92b1744b7_4 e
example : tests check_8be92b1744b7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第七条（节选）　市、区人民政府及相关部门和单位应当加强海洋牧场保护和利用科学研究和先进技术的推广应用，
加强工作
-/
def check_8be92b1744b7_7 : Rule := ⟨"市、区人民政府及相关部门和单位", .strengthen, "海洋牧场保护和利用科学研究和先进技术的推广应用"⟩
theorem rule_8be92b1744b7_7 (e : Evidence) :
    review check_8be92b1744b7_7 e = .missing ↔ gap check_8be92b1744b7_7 e :=
  gap_iff check_8be92b1744b7_7 e
example : tests check_8be92b1744b7_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第二十五条（节选）　市、区人民政府应当加强对餐饮服务业布局和设置的引导，
加强工作
-/
def check_1fb9812f3fb9_25 : Rule := ⟨"市、区人民政府", .strengthen, "对餐饮服务业布局和设置的引导"⟩
theorem rule_1fb9812f3fb9_25 (e : Evidence) :
    review check_1fb9812f3fb9_25 e = .missing ↔ gap check_1fb9812f3fb9_25 e :=
  gap_iff check_1fb9812f3fb9_25 e
example : tests check_1fb9812f3fb9_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第三十一条（节选）　互联网租赁电动自行车运营企业应当加强线上、线下管理和服务，
加强工作
-/
def check_1fb9812f3fb9_31 : Rule := ⟨"互联网租赁电动自行车运营企业", .strengthen, "线上、线下管理和服务"⟩
theorem rule_1fb9812f3fb9_31 (e : Evidence) :
    review check_1fb9812f3fb9_31 e = .missing ↔ gap check_1fb9812f3fb9_31 e :=
  gap_iff check_1fb9812f3fb9_31 e
example : tests check_1fb9812f3fb9_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第二十三条（节选）　市、县（区）人民政府应当加强饮用水水源保护区外调水沿线污染综合治理，
加强工作
-/
def check_bf14dc861168_23 : Rule := ⟨"市、县（区）人民政府", .strengthen, "饮用水水源保护区外调水沿线污染综合治理"⟩
theorem rule_bf14dc861168_23 (e : Evidence) :
    review check_bf14dc861168_23 e = .missing ↔ gap check_bf14dc861168_23 e :=
  gap_iff check_bf14dc861168_23 e
example : tests check_bf14dc861168_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
