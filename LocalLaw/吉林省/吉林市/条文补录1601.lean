import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第三十四条（节选）　物业管理工作应当建立健全物业管理违法行为投诉、举报处理制度。
建立与健全事项
-/
def check_8b1d0031dabf_34 : Rule := ⟨.both, "物业管理工作", "物业管理违法行为投诉、举报处理制度"⟩
theorem rule_8b1d0031dabf_34 (e : Evidence) :
    review check_8b1d0031dabf_34 e = .missing ↔ gap check_8b1d0031dabf_34 e :=
  gap_iff check_8b1d0031dabf_34 e
example : tests check_8b1d0031dabf_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第十九条（节选）　各级人民政府应当将本级财政供养单位的住房公积金列入本级预算；
纳入或列入事项
-/
def check_47b0e6591889_19 : Rule := ⟨.includeIn "本级预算", "各级人民政府", "本级财政供养单位的住房公积金"⟩
theorem rule_47b0e6591889_19 (e : Evidence) :
    review check_47b0e6591889_19 e = .missing ↔ gap check_47b0e6591889_19 e :=
  gap_iff check_47b0e6591889_19 e
example : tests check_47b0e6591889_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第五十条（节选）　热源生产企业、供热经营企业、房屋产权单位应当制定供热应急预案，
制定文件
-/
def check_2e87e7ba3a0c_50 : Rule := ⟨.formulate, "热源生产企业、供热经营企业、房屋产权单位", "供热应急预案"⟩
theorem rule_2e87e7ba3a0c_50 (e : Evidence) :
    review check_2e87e7ba3a0c_50 e = .missing ↔ gap check_2e87e7ba3a0c_50 e :=
  gap_iff check_2e87e7ba3a0c_50 e
example : tests check_2e87e7ba3a0c_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第三十一条（节选）　市客运出租汽车管理机构和客运出租汽车经营企业应当建立投诉受理监督制度，
建立或设立事项
-/
def check_0c7313950453_31 : Rule := ⟨.establish, "市客运出租汽车管理机构和客运出租汽车经营企业", "投诉受理监督制度"⟩
theorem rule_0c7313950453_31 (e : Evidence) :
    review check_0c7313950453_31 e = .missing ↔ gap check_0c7313950453_31 e :=
  gap_iff check_0c7313950453_31 e
example : tests check_0c7313950453_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市文明祭祀管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460
原文节选
第四条（节选）　市、区人民政府应当建立祭祀管理联合执法工作机制。
建立或设立事项
-/
def check_2c90b9e5672d_4 : Rule := ⟨.establish, "市、区人民政府", "祭祀管理联合执法工作机制"⟩
theorem rule_2c90b9e5672d_4 (e : Evidence) :
    review check_2c90b9e5672d_4 e = .missing ↔ gap check_2c90b9e5672d_4 e :=
  gap_iff check_2c90b9e5672d_4 e
example : tests check_2c90b9e5672d_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第十条（节选）　综合档案馆、专业档案馆和各单位档案管理机构应当建立健全相应的管理制度，
建立与健全事项
-/
def check_b19f1ba95a1e_10 : Rule := ⟨.both, "综合档案馆、专业档案馆和各单位档案管理机构", "相应的管理制度"⟩
theorem rule_b19f1ba95a1e_10 (e : Evidence) :
    review check_b19f1ba95a1e_10 e = .missing ↔ gap check_b19f1ba95a1e_10 e :=
  gap_iff check_b19f1ba95a1e_10 e
example : tests check_b19f1ba95a1e_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第七条（节选）　应当将水土保持规划确定的任务纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_68580fe61262_7 : Rule := ⟨.includeIn "国民经济和社会发展计划", "", "水土保持规划确定的任务"⟩
theorem rule_68580fe61262_7 (e : Evidence) :
    review check_68580fe61262_7 e = .missing ↔ gap check_68580fe61262_7 e :=
  gap_iff check_68580fe61262_7 e
example : tests check_68580fe61262_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第十九条（节选）　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办可能造成水土流失的生产建设项目，生产建设单位应当编制水土保持方案，
编制文件
-/
def check_68580fe61262_19 : Rule := ⟨.compile, "在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办可能造成水土流失的生产建设项目，生产建设单位", "水土保持方案"⟩
theorem rule_68580fe61262_19 (e : Evidence) :
    review check_68580fe61262_19 e = .missing ↔ gap check_68580fe61262_19 e :=
  gap_iff check_68580fe61262_19 e
example : tests check_68580fe61262_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第八条（节选）　市、县（市）区人民政府应当把爱国卫生工作纳入国民经济和社会发展总体规划，
纳入或列入事项
-/
def check_331f7a43daa4_8 : Rule := ⟨.includeIn "国民经济和社会发展总体规划", "市、县（市）区人民政府", "爱国卫生工作"⟩
theorem rule_331f7a43daa4_8 (e : Evidence) :
    review check_331f7a43daa4_8 e = .missing ↔ gap check_331f7a43daa4_8 e :=
  gap_iff check_331f7a43daa4_8 e
example : tests check_331f7a43daa4_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第十四条（节选）　市、县（市）区人民政府应当建立健康知识和技能的核心信息发布制度，
建立或设立事项
-/
def check_331f7a43daa4_14 : Rule := ⟨.establish, "市、县（市）区人民政府", "健康知识和技能的核心信息发布制度"⟩
theorem rule_331f7a43daa4_14 (e : Evidence) :
    review check_331f7a43daa4_14 e = .missing ↔ gap check_331f7a43daa4_14 e :=
  gap_iff check_331f7a43daa4_14 e
example : tests check_331f7a43daa4_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第十六条（节选）　市、县（市）区人民政府应当健全全民健身公共服务体系，
健全或完善事项
-/
def check_331f7a43daa4_16 : Rule := ⟨.improve, "市、县（市）区人民政府", "全民健身公共服务体系"⟩
theorem rule_331f7a43daa4_16 (e : Evidence) :
    review check_331f7a43daa4_16 e = .missing ↔ gap check_331f7a43daa4_16 e :=
  gap_iff check_331f7a43daa4_16 e
example : tests check_331f7a43daa4_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第三十五条（节选）　市、县（市）区人民政府应当将爱国卫生活动开展情况纳入政府绩效考核指标体系，
纳入或列入事项
-/
def check_331f7a43daa4_35 : Rule := ⟨.includeIn "政府绩效考核指标体系", "市、县（市）区人民政府", "爱国卫生活动开展情况"⟩
theorem rule_331f7a43daa4_35 (e : Evidence) :
    review check_331f7a43daa4_35 e = .missing ↔ gap check_331f7a43daa4_35 e :=
  gap_iff check_331f7a43daa4_35 e
example : tests check_331f7a43daa4_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第八十二条（节选）　市、县（市）区物业行政主管部门应当建立物业管理投诉受理制度。
建立或设立事项
-/
def check_eb7a7c354e0f_82 : Rule := ⟨.establish, "市、县（市）区物业行政主管部门", "物业管理投诉受理制度"⟩
theorem rule_eb7a7c354e0f_82 (e : Evidence) :
    review check_eb7a7c354e0f_82 e = .missing ↔ gap check_eb7a7c354e0f_82 e :=
  gap_iff check_eb7a7c354e0f_82 e
example : tests check_eb7a7c354e0f_82 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第十三条（节选）　市、县级人民政府及有关行政主管部门应当建立和健全农村科学技术培训体系，
建立与健全事项
-/
def check_86bf61c1e355_13 : Rule := ⟨.both, "市、县级人民政府及有关行政主管部门", "农村科学技术培训体系"⟩
theorem rule_86bf61c1e355_13 (e : Evidence) :
    review check_86bf61c1e355_13 e = .missing ↔ gap check_86bf61c1e355_13 e :=
  gap_iff check_86bf61c1e355_13 e
example : tests check_86bf61c1e355_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第三十六条（节选）　市、县级人民政府各有关部门应当完善财政性科学技术经费使用和管理制度，
健全或完善事项
-/
def check_86bf61c1e355_36 : Rule := ⟨.improve, "市、县级人民政府各有关部门", "财政性科学技术经费使用和管理制度"⟩
theorem rule_86bf61c1e355_36 (e : Evidence) :
    review check_86bf61c1e355_36 e = .missing ↔ gap check_86bf61c1e355_36 e :=
  gap_iff check_86bf61c1e355_36 e
example : tests check_86bf61c1e355_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第十八条（节选）　餐厨垃圾收运、处置企业应当建立收运、处置台账，
建立或设立事项
-/
def check_dd1d8ebdf679_18 : Rule := ⟨.establish, "餐厨垃圾收运、处置企业", "收运、处置台账"⟩
theorem rule_dd1d8ebdf679_18 (e : Evidence) :
    review check_dd1d8ebdf679_18 e = .missing ↔ gap check_dd1d8ebdf679_18 e :=
  gap_iff check_dd1d8ebdf679_18 e
example : tests check_dd1d8ebdf679_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第二十一条（节选）　市、区人民政府应当建立餐厨垃圾管理联动工作机制，
建立或设立事项
-/
def check_dd1d8ebdf679_21 : Rule := ⟨.establish, "市、区人民政府", "餐厨垃圾管理联动工作机制"⟩
theorem rule_dd1d8ebdf679_21 (e : Evidence) :
    review check_dd1d8ebdf679_21 e = .missing ↔ gap check_dd1d8ebdf679_21 e :=
  gap_iff check_dd1d8ebdf679_21 e
example : tests check_dd1d8ebdf679_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
