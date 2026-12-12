import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第四条（节选）　市、县（市）区人民政府应当将人才工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_cb17a89e187d_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "人才工作"⟩
theorem rule_cb17a89e187d_4 (e : Evidence) :
    review check_cb17a89e187d_4 e = .missing ↔ gap check_cb17a89e187d_4 e :=
  gap_iff check_cb17a89e187d_4 e
example : tests check_cb17a89e187d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第三十条（节选）　市、县（市）区人民政府应当健全以政府奖励为导向、用人单位和社会力量奖励为主体的人才奖励体系。
健全或完善事项
-/
def check_cb17a89e187d_30 : Rule := ⟨.improve, "市、县（市）区人民政府", "以政府奖励为导向、用人单位和社会力量奖励为主体的人才奖励体系"⟩
theorem rule_cb17a89e187d_30 (e : Evidence) :
    review check_cb17a89e187d_30 e = .missing ↔ gap check_cb17a89e187d_30 e :=
  gap_iff check_cb17a89e187d_30 e
example : tests check_cb17a89e187d_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第三十四条（节选）　市、县（市）区人民政府应当建立健全体现人才价值的薪酬体系和收入增长机制。
建立与健全事项
-/
def check_cb17a89e187d_34 : Rule := ⟨.both, "市、县（市）区人民政府", "体现人才价值的薪酬体系和收入增长机制"⟩
theorem rule_cb17a89e187d_34 (e : Evidence) :
    review check_cb17a89e187d_34 e = .missing ↔ gap check_cb17a89e187d_34 e :=
  gap_iff check_cb17a89e187d_34 e
example : tests check_cb17a89e187d_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第三十七条（节选）　市、县（市）区人民政府应当建立符合人才创新规律的科研经费管理办法，
建立或设立事项
-/
def check_cb17a89e187d_37 : Rule := ⟨.establish, "市、县（市）区人民政府", "符合人才创新规律的科研经费管理办法"⟩
theorem rule_cb17a89e187d_37 (e : Evidence) :
    review check_cb17a89e187d_37 e = .missing ↔ gap check_cb17a89e187d_37 e :=
  gap_iff check_cb17a89e187d_37 e
example : tests check_cb17a89e187d_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第四十条（节选）　市、县（市）区人民政府应当建立健全人才守信激励和失信惩戒机制，
建立与健全事项
-/
def check_cb17a89e187d_40 : Rule := ⟨.both, "市、县（市）区人民政府", "人才守信激励和失信惩戒机制"⟩
theorem rule_cb17a89e187d_40 (e : Evidence) :
    review check_cb17a89e187d_40 e = .missing ↔ gap check_cb17a89e187d_40 e :=
  gap_iff check_cb17a89e187d_40 e
example : tests check_cb17a89e187d_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第三十条（节选）　市、县（市）区人民政府及其有关部门应当建立政府定价的涉企收费清单制度，
建立或设立事项
-/
def check_f29c50d73e8b_30 : Rule := ⟨.establish, "市、县（市）区人民政府及其有关部门", "政府定价的涉企收费清单制度"⟩
theorem rule_f29c50d73e8b_30 (e : Evidence) :
    review check_f29c50d73e8b_30 e = .missing ↔ gap check_f29c50d73e8b_30 e :=
  gap_iff check_f29c50d73e8b_30 e
example : tests check_f29c50d73e8b_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第三十三条（节选）　市、县（市）区人民政府应当建立健全民营经济投诉维权平台，
建立与健全事项
-/
def check_f29c50d73e8b_33 : Rule := ⟨.both, "市、县（市）区人民政府", "民营经济投诉维权平台"⟩
theorem rule_f29c50d73e8b_33 (e : Evidence) :
    review check_f29c50d73e8b_33 e = .missing ↔ gap check_f29c50d73e8b_33 e :=
  gap_iff check_f29c50d73e8b_33 e
example : tests check_f29c50d73e8b_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第二十六条（节选）　市、县（市）区人民政府应当建立探访关爱制度，
建立或设立事项
-/
def check_55da72512b7b_26 : Rule := ⟨.establish, "市、县（市）区人民政府", "探访关爱制度"⟩
theorem rule_55da72512b7b_26 (e : Evidence) :
    review check_55da72512b7b_26 e = .missing ↔ gap check_55da72512b7b_26 e :=
  gap_iff check_55da72512b7b_26 e
example : tests check_55da72512b7b_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第六十三条（节选）　市、县（市）区人民政府应当建立健全养老服务综合监管制度，
建立与健全事项
-/
def check_55da72512b7b_63 : Rule := ⟨.both, "市、县（市）区人民政府", "养老服务综合监管制度"⟩
theorem rule_55da72512b7b_63 (e : Evidence) :
    review check_55da72512b7b_63 e = .missing ↔ gap check_55da72512b7b_63 e :=
  gap_iff check_55da72512b7b_63 e
example : tests check_55da72512b7b_63 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第六十六条（节选）　市、县（市）区人民政府应当建立健全养老服务领域风险防控机制，
建立与健全事项
-/
def check_55da72512b7b_66 : Rule := ⟨.both, "市、县（市）区人民政府", "养老服务领域风险防控机制"⟩
theorem rule_55da72512b7b_66 (e : Evidence) :
    review check_55da72512b7b_66 e = .missing ↔ gap check_55da72512b7b_66 e :=
  gap_iff check_55da72512b7b_66 e
example : tests check_55da72512b7b_66 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第六十八条（节选）　市、县（市）区人民政府应当建立健全养老服务资金监管机制，
建立与健全事项
-/
def check_55da72512b7b_68 : Rule := ⟨.both, "市、县（市）区人民政府", "养老服务资金监管机制"⟩
theorem rule_55da72512b7b_68 (e : Evidence) :
    review check_55da72512b7b_68 e = .missing ↔ gap check_55da72512b7b_68 e :=
  gap_iff check_55da72512b7b_68 e
example : tests check_55da72512b7b_68 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第六十九条（节选）　市、县（市）区民政主管部门应当建立健全养老服务举报投诉处理机制，
建立与健全事项
-/
def check_55da72512b7b_69 : Rule := ⟨.both, "市、县（市）区民政主管部门", "养老服务举报投诉处理机制"⟩
theorem rule_55da72512b7b_69 (e : Evidence) :
    review check_55da72512b7b_69 e = .missing ↔ gap check_55da72512b7b_69 e :=
  gap_iff check_55da72512b7b_69 e
example : tests check_55da72512b7b_69 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第七条（节选）　开发利用地热水资源，应当建立健全节约用水投入机制，
建立与健全事项
-/
def check_0b88e91d8f22_7 : Rule := ⟨.both, "开发利用地热水资源，", "节约用水投入机制"⟩
theorem rule_0b88e91d8f22_7 (e : Evidence) :
    review check_0b88e91d8f22_7 e = .missing ↔ gap check_0b88e91d8f22_7 e :=
  gap_iff check_0b88e91d8f22_7 e
example : tests check_0b88e91d8f22_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第十七条（节选）　市、县（市）区水行政、生态环境等主管部门应当建立从事地热水节约、保护、利用活动的单位和个人的诚信档案，
建立或设立事项
-/
def check_0b88e91d8f22_17 : Rule := ⟨.establish, "市、县（市）区水行政、生态环境等主管部门", "从事地热水节约、保护、利用活动的单位和个人的诚信档案"⟩
theorem rule_0b88e91d8f22_17 (e : Evidence) :
    review check_0b88e91d8f22_17 e = .missing ↔ gap check_0b88e91d8f22_17 e :=
  gap_iff check_0b88e91d8f22_17 e
example : tests check_0b88e91d8f22_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第三十条（节选）　供热单位应当建立用户室内温度定期抽样测温制度，
建立或设立事项
-/
def check_1c75d3640d9e_30 : Rule := ⟨.establish, "供热单位", "用户室内温度定期抽样测温制度"⟩
theorem rule_1c75d3640d9e_30 (e : Evidence) :
    review check_1c75d3640d9e_30 e = .missing ↔ gap check_1c75d3640d9e_30 e :=
  gap_iff check_1c75d3640d9e_30 e
example : tests check_1c75d3640d9e_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第三十四条（节选）　市、县（市）区人民政府应当建立政府热费救助补贴制度，
建立或设立事项
-/
def check_1c75d3640d9e_34 : Rule := ⟨.establish, "市、县（市）区人民政府", "政府热费救助补贴制度"⟩
theorem rule_1c75d3640d9e_34 (e : Evidence) :
    review check_1c75d3640d9e_34 e = .missing ↔ gap check_1c75d3640d9e_34 e :=
  gap_iff check_1c75d3640d9e_34 e
example : tests check_1c75d3640d9e_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第四条（节选）　市和县（市）区人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_326ad5b7b7fa_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和县（市）区人民政府", "大气污染防治工作"⟩
theorem rule_326ad5b7b7fa_4 (e : Evidence) :
    review check_326ad5b7b7fa_4 e = .missing ↔ gap check_326ad5b7b7fa_4 e :=
  gap_iff check_326ad5b7b7fa_4 e
example : tests check_326ad5b7b7fa_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第二十九条（节选）　市总工会、市妇联应当建立本地区家政行业工会、行业妇女委员会，
建立或设立事项
-/
def check_fe5edb0236a4_29 : Rule := ⟨.establish, "市总工会、市妇联", "本地区家政行业工会、行业妇女委员会"⟩
theorem rule_fe5edb0236a4_29 (e : Evidence) :
    review check_fe5edb0236a4_29 e = .missing ↔ gap check_fe5edb0236a4_29 e :=
  gap_iff check_fe5edb0236a4_29 e
example : tests check_fe5edb0236a4_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第三十条（节选）　市和县（市）区人民政府及工会、妇联等相关部门应当建立和完善家政服务机构及家政服务人员的评先评优制度，
建立与健全事项
-/
def check_fe5edb0236a4_30 : Rule := ⟨.both, "市和县（市）区人民政府及工会、妇联等相关部门", "家政服务机构及家政服务人员的评先评优制度"⟩
theorem rule_fe5edb0236a4_30 (e : Evidence) :
    review check_fe5edb0236a4_30 e = .missing ↔ gap check_fe5edb0236a4_30 e :=
  gap_iff check_fe5edb0236a4_30 e
example : tests check_fe5edb0236a4_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第二十九条（节选）　市、县（市）区精神文明建设工作机构应当设立曝光平台，
建立或设立事项
-/
def check_1af973c245bb_29 : Rule := ⟨.establish, "市、县（市）区精神文明建设工作机构", "曝光平台"⟩
theorem rule_1af973c245bb_29 (e : Evidence) :
    review check_1af973c245bb_29 e = .missing ↔ gap check_1af973c245bb_29 e :=
  gap_iff check_1af973c245bb_29 e
example : tests check_1af973c245bb_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第三十八条（节选）　行政执法部门之间应当建立有关违法行为的证据、信息共享和执法合作机制。
建立或设立事项
-/
def check_1af973c245bb_38 : Rule := ⟨.establish, "行政执法部门之间", "有关违法行为的证据、信息共享和执法合作机制"⟩
theorem rule_1af973c245bb_38 (e : Evidence) :
    review check_1af973c245bb_38 e = .missing ↔ gap check_1af973c245bb_38 e :=
  gap_iff check_1af973c245bb_38 e
example : tests check_1af973c245bb_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第十三条（节选）　市、县（市）区人民政府应当完善气象灾害监测体系，
健全或完善事项
-/
def check_ecbdbed0905e_13 : Rule := ⟨.improve, "市、县（市）区人民政府", "气象灾害监测体系"⟩
theorem rule_ecbdbed0905e_13 (e : Evidence) :
    review check_ecbdbed0905e_13 e = .missing ↔ gap check_ecbdbed0905e_13 e :=
  gap_iff check_ecbdbed0905e_13 e
example : tests check_ecbdbed0905e_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第十五条（节选）　生态环境主管部门应当将重点水污染物排放企业的环境信用信息纳入信用信息共享平台和企业信用信息公示系统，
纳入或列入事项
-/
def check_9fe317f3f6e9_15 : Rule := ⟨.includeIn "信用信息共享平台和企业信用信息公示系统", "生态环境主管部门", "重点水污染物排放企业的环境信用信息"⟩
theorem rule_9fe317f3f6e9_15 (e : Evidence) :
    review check_9fe317f3f6e9_15 e = .missing ↔ gap check_9fe317f3f6e9_15 e :=
  gap_iff check_9fe317f3f6e9_15 e
example : tests check_9fe317f3f6e9_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第二十一条（节选）　城市排水主管部门应当制定城镇排水管网建设改造计划，
制定文件
-/
def check_9fe317f3f6e9_21 : Rule := ⟨.formulate, "城市排水主管部门", "城镇排水管网建设改造计划"⟩
theorem rule_9fe317f3f6e9_21 (e : Evidence) :
    review check_9fe317f3f6e9_21 e = .missing ↔ gap check_9fe317f3f6e9_21 e :=
  gap_iff check_9fe317f3f6e9_21 e
example : tests check_9fe317f3f6e9_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文节选
第四条（节选）　市、县（市）区人民政府应当建立非物质文化遗产经费保障机制，
建立或设立事项
-/
def check_343f08b9059a_4 : Rule := ⟨.establish, "市、县（市）区人民政府", "非物质文化遗产经费保障机制"⟩
theorem rule_343f08b9059a_4 (e : Evidence) :
    review check_343f08b9059a_4 e = .missing ↔ gap check_343f08b9059a_4 e :=
  gap_iff check_343f08b9059a_4 e
example : tests check_343f08b9059a_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文节选
第十八条（节选）　市、县（市）区人民政府应当将非物质文化遗产法律、法规的宣传教育纳入普法规划和年度普法计划。
纳入或列入事项
-/
def check_343f08b9059a_18 : Rule := ⟨.includeIn "普法规划和年度普法计划", "市、县（市）区人民政府", "非物质文化遗产法律、法规的宣传教育"⟩
theorem rule_343f08b9059a_18 (e : Evidence) :
    review check_343f08b9059a_18 e = .missing ↔ gap check_343f08b9059a_18 e :=
  gap_iff check_343f08b9059a_18 e
example : tests check_343f08b9059a_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
