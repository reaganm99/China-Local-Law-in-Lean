import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第七条（节选）　市、县级市（区）人民政府应当建立健全涉企政策综合协调审查机制和政策执行情况监督机制。
建立与健全事项
-/
def check_b18b82cdcd80_7 : Rule := ⟨.both, "市、县级市（区）人民政府", "涉企政策综合协调审查机制和政策执行情况监督机制"⟩
theorem rule_b18b82cdcd80_7 (e : Evidence) :
    review check_b18b82cdcd80_7 e = .missing ↔ gap check_b18b82cdcd80_7 e :=
  gap_iff check_b18b82cdcd80_7 e
example : tests check_b18b82cdcd80_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第十六条（节选）　市、县级市（区）人民政府应当将促进个体工商户发展纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_b18b82cdcd80_16 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县级市（区）人民政府", "促进个体工商户发展"⟩
theorem rule_b18b82cdcd80_16 (e : Evidence) :
    review check_b18b82cdcd80_16 e = .missing ↔ gap check_b18b82cdcd80_16 e :=
  gap_iff check_b18b82cdcd80_16 e
example : tests check_b18b82cdcd80_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第二十二条（节选）　市、县级市（区）人民政府及其有关部门应当建立高效、便利的市场主体退出机制，
建立或设立事项
-/
def check_b18b82cdcd80_22 : Rule := ⟨.establish, "市、县级市（区）人民政府及其有关部门", "高效、便利的市场主体退出机制"⟩
theorem rule_b18b82cdcd80_22 (e : Evidence) :
    review check_b18b82cdcd80_22 e = .missing ↔ gap check_b18b82cdcd80_22 e :=
  gap_iff check_b18b82cdcd80_22 e
example : tests check_b18b82cdcd80_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第四十八条（节选）　市、县级市（区）人民政府应当建立健全单用途预付卡综合监管和协同监管机制，
建立与健全事项
-/
def check_b18b82cdcd80_48 : Rule := ⟨.both, "市、县级市（区）人民政府", "单用途预付卡综合监管和协同监管机制"⟩
theorem rule_b18b82cdcd80_48 (e : Evidence) :
    review check_b18b82cdcd80_48 e = .missing ↔ gap check_b18b82cdcd80_48 e :=
  gap_iff check_b18b82cdcd80_48 e
example : tests check_b18b82cdcd80_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第五十一条（节选）　行政机关应当完善自我纠错机制，
健全或完善事项
-/
def check_b18b82cdcd80_51 : Rule := ⟨.improve, "行政机关", "自我纠错机制"⟩
theorem rule_b18b82cdcd80_51 (e : Evidence) :
    review check_b18b82cdcd80_51 e = .missing ↔ gap check_b18b82cdcd80_51 e :=
  gap_iff check_b18b82cdcd80_51 e
example : tests check_b18b82cdcd80_51 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第四十二条（节选）　县级市（区）人民政府、乡镇人民政府、街道办事处应当建立和完善住宅物业管理矛盾投诉调解机制，
建立与健全事项
-/
def check_c919c7221288_42 : Rule := ⟨.both, "县级市（区）人民政府、乡镇人民政府、街道办事处", "住宅物业管理矛盾投诉调解机制"⟩
theorem rule_c919c7221288_42 (e : Evidence) :
    review check_c919c7221288_42 e = .missing ↔ gap check_c919c7221288_42 e :=
  gap_iff check_c919c7221288_42 e
example : tests check_c919c7221288_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第四十四条（节选）　对配套设施不齐全、环境较差的老旧住宅小区，市、县级市（区）人民政府应当制定改造规划和年度实施计划，
制定文件
-/
def check_c919c7221288_44 : Rule := ⟨.formulate, "对配套设施不齐全、环境较差的老旧住宅小区，市、县级市（区）人民政府", "改造规划和年度实施计划"⟩
theorem rule_c919c7221288_44 (e : Evidence) :
    review check_c919c7221288_44 e = .missing ↔ gap check_c919c7221288_44 e :=
  gap_iff check_c919c7221288_44 e
example : tests check_c919c7221288_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第四十九条（节选）　市、县级市（区）住宅物业管理主管部门应当建立物业维修保险机制，
建立或设立事项
-/
def check_c919c7221288_49 : Rule := ⟨.establish, "市、县级市（区）住宅物业管理主管部门", "物业维修保险机制"⟩
theorem rule_c919c7221288_49 (e : Evidence) :
    review check_c919c7221288_49 e = .missing ↔ gap check_c919c7221288_49 e :=
  gap_iff check_c919c7221288_49 e
example : tests check_c919c7221288_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第十二条（节选）　市、县级市（区）人民政府应当将本行政区域内公共体育场地设施的建设纳入国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_213cdfb1590b_12 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划", "市、县级市（区）人民政府", "本行政区域内公共体育场地设施的建设"⟩
theorem rule_213cdfb1590b_12 (e : Evidence) :
    review check_213cdfb1590b_12 e = .missing ↔ gap check_213cdfb1590b_12 e :=
  gap_iff check_213cdfb1590b_12 e
example : tests check_213cdfb1590b_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第十三条（节选）　市、县级市（区）人民政府应当将农村基本养老服务设施和能力建设纳入乡村振兴战略规划，
纳入或列入事项
-/
def check_7ba8c41acfe3_13 : Rule := ⟨.includeIn "乡村振兴战略规划", "市、县级市（区）人民政府", "农村基本养老服务设施和能力建设"⟩
theorem rule_7ba8c41acfe3_13 (e : Evidence) :
    review check_7ba8c41acfe3_13 e = .missing ↔ gap check_7ba8c41acfe3_13 e :=
  gap_iff check_7ba8c41acfe3_13 e
example : tests check_7ba8c41acfe3_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第三十六条（节选）　市、县级市（区）人民政府应当设立养老服务体系建设专项资金，
建立或设立事项
-/
def check_7ba8c41acfe3_36 : Rule := ⟨.establish, "市、县级市（区）人民政府", "养老服务体系建设专项资金"⟩
theorem rule_7ba8c41acfe3_36 (e : Evidence) :
    review check_7ba8c41acfe3_36 e = .missing ↔ gap check_7ba8c41acfe3_36 e :=
  gap_iff check_7ba8c41acfe3_36 e
example : tests check_7ba8c41acfe3_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第三十七条（节选）　市、县级市（区）人民政府应当建立健全养老服务政府补贴制度，
建立与健全事项
-/
def check_7ba8c41acfe3_37 : Rule := ⟨.both, "市、县级市（区）人民政府", "养老服务政府补贴制度"⟩
theorem rule_7ba8c41acfe3_37 (e : Evidence) :
    review check_7ba8c41acfe3_37 e = .missing ↔ gap check_7ba8c41acfe3_37 e :=
  gap_iff check_7ba8c41acfe3_37 e
example : tests check_7ba8c41acfe3_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第四十四条（节选）　市、县级市（区）人民政府应当健全养老服务综合监管制度，
健全或完善事项
-/
def check_7ba8c41acfe3_44 : Rule := ⟨.improve, "市、县级市（区）人民政府", "养老服务综合监管制度"⟩
theorem rule_7ba8c41acfe3_44 (e : Evidence) :
    review check_7ba8c41acfe3_44 e = .missing ↔ gap check_7ba8c41acfe3_44 e :=
  gap_iff check_7ba8c41acfe3_44 e
example : tests check_7ba8c41acfe3_44 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第二十六条（节选）　农药经营者、废旧农用薄膜和农药包装废弃物回收主体应当建立回收台账，
建立或设立事项
-/
def check_ffefa8f52340_26 : Rule := ⟨.establish, "农药经营者、废旧农用薄膜和农药包装废弃物回收主体", "回收台账"⟩
theorem rule_ffefa8f52340_26 (e : Evidence) :
    review check_ffefa8f52340_26 e = .missing ↔ gap check_ffefa8f52340_26 e :=
  gap_iff check_ffefa8f52340_26 e
example : tests check_ffefa8f52340_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第三十四条（节选）　生态环境、农业农村、自然资源规划、市场监督管理等部门和乡镇人民政府、涉农街道办事处应当建立完善农业面源污染防治信息共享、协作机制。
建立与健全事项
-/
def check_ffefa8f52340_34 : Rule := ⟨.both, "生态环境、农业农村、自然资源规划、市场监督管理等部门和乡镇人民政府、涉农街道办事处", "农业面源污染防治信息共享、协作机制"⟩
theorem rule_ffefa8f52340_34 (e : Evidence) :
    review check_ffefa8f52340_34 e = .missing ↔ gap check_ffefa8f52340_34 e :=
  gap_iff check_ffefa8f52340_34 e
example : tests check_ffefa8f52340_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第九条（节选）　市、县级市人民政府应当建立历史文化名城名镇保护名录制度。
建立或设立事项
-/
def check_906544868dc1_9 : Rule := ⟨.establish, "市、县级市人民政府", "历史文化名城名镇保护名录制度"⟩
theorem rule_906544868dc1_9 (e : Evidence) :
    review check_906544868dc1_9 e = .missing ↔ gap check_906544868dc1_9 e :=
  gap_iff check_906544868dc1_9 e
example : tests check_906544868dc1_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第三十八条（节选）　市、县级市（区）人民政府应当建立健全文明行为规范与倡导工作目标责任制和考评制度，
建立与健全事项
-/
def check_d81e3b84bb66_38 : Rule := ⟨.both, "市、县级市（区）人民政府", "文明行为规范与倡导工作目标责任制和考评制度"⟩
theorem rule_d81e3b84bb66_38 (e : Evidence) :
    review check_d81e3b84bb66_38 e = .missing ↔ gap check_d81e3b84bb66_38 e :=
  gap_iff check_d81e3b84bb66_38 e
example : tests check_d81e3b84bb66_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第四十三条（节选）　用人单位应当将文明行为规范纳入职工入职和岗位培训内容，
纳入或列入事项
-/
def check_d81e3b84bb66_43 : Rule := ⟨.includeIn "职工入职和岗位培训内容", "用人单位", "文明行为规范"⟩
theorem rule_d81e3b84bb66_43 (e : Evidence) :
    review check_d81e3b84bb66_43 e = .missing ↔ gap check_d81e3b84bb66_43 e :=
  gap_iff check_d81e3b84bb66_43 e
example : tests check_d81e3b84bb66_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第三十二条（节选）　市、县级市（区）人民政府应当将标准化工作经费纳入本级财政预算；
纳入或列入事项
-/
def check_8b345bf64c37_32 : Rule := ⟨.includeIn "本级财政预算", "市、县级市（区）人民政府", "标准化工作经费"⟩
theorem rule_8b345bf64c37_32 (e : Evidence) :
    review check_8b345bf64c37_32 e = .missing ↔ gap check_8b345bf64c37_32 e :=
  gap_iff check_8b345bf64c37_32 e
example : tests check_8b345bf64c37_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第三十三条（节选）　市、县级市（区）人民政府应当建立健全标准化工作评价考核机制，
建立与健全事项
-/
def check_8b345bf64c37_33 : Rule := ⟨.both, "市、县级市（区）人民政府", "标准化工作评价考核机制"⟩
theorem rule_8b345bf64c37_33 (e : Evidence) :
    review check_8b345bf64c37_33 e = .missing ↔ gap check_8b345bf64c37_33 e :=
  gap_iff check_8b345bf64c37_33 e
example : tests check_8b345bf64c37_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第八条（节选）　长江饮用水源地所在县级市（区）人民政府应当建立水源地保护工作联动机制，
建立或设立事项
-/
def check_91529792f64c_8 : Rule := ⟨.establish, "长江饮用水源地所在县级市（区）人民政府", "水源地保护工作联动机制"⟩
theorem rule_91529792f64c_8 (e : Evidence) :
    review check_91529792f64c_8 e = .missing ↔ gap check_91529792f64c_8 e :=
  gap_iff check_91529792f64c_8 e
example : tests check_91529792f64c_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第十条（节选）　市发展和改革、住房和城乡建设、水利等行政主管部门对未能以长江作为饮用水源的地区，应当编制专项规划，
编制文件
-/
def check_91529792f64c_10 : Rule := ⟨.compile, "市发展和改革、住房和城乡建设、水利等行政主管部门对未能以长江作为饮用水源的地区，", "专项规划"⟩
theorem rule_91529792f64c_10 (e : Evidence) :
    review check_91529792f64c_10 e = .missing ↔ gap check_91529792f64c_10 e :=
  gap_iff check_91529792f64c_10 e
example : tests check_91529792f64c_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第二十三条（节选）　对本市行政区域内跨管辖区域的河湖，流经的县级市（区）、乡镇（街道）、村（居）应当建立协同机制，
建立或设立事项
-/
def check_4aee7ae41467_23 : Rule := ⟨.establish, "对本市行政区域内跨管辖区域的河湖，流经的县级市（区）、乡镇（街道）、村（居）", "协同机制"⟩
theorem rule_4aee7ae41467_23 (e : Evidence) :
    review check_4aee7ae41467_23 e = .missing ↔ gap check_4aee7ae41467_23 e :=
  gap_iff check_4aee7ae41467_23 e
example : tests check_4aee7ae41467_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第三十条（节选）　市、县级市（区）人民政府应当将河长制工作纳入地方年度综合考核体系。
纳入或列入事项
-/
def check_4aee7ae41467_30 : Rule := ⟨.includeIn "地方年度综合考核体系", "市、县级市（区）人民政府", "河长制工作"⟩
theorem rule_4aee7ae41467_30 (e : Evidence) :
    review check_4aee7ae41467_30 e = .missing ↔ gap check_4aee7ae41467_30 e :=
  gap_iff check_4aee7ae41467_30 e
example : tests check_4aee7ae41467_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第三条（节选）　本市各级人民政府负责本行政区域内的消防工作，应当将消防工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4aaa91f4290a_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "本市各级人民政府负责本行政区域内的消防工作，", "消防工作"⟩
theorem rule_4aaa91f4290a_3 (e : Evidence) :
    review check_4aaa91f4290a_3 e = .missing ↔ gap check_4aaa91f4290a_3 e :=
  gap_iff check_4aaa91f4290a_3 e
example : tests check_4aaa91f4290a_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第六条（节选）　市、县级市（区）人民政府应当建立健全消防工作考核评价体系，
建立与健全事项
-/
def check_4aaa91f4290a_6 : Rule := ⟨.both, "市、县级市（区）人民政府", "消防工作考核评价体系"⟩
theorem rule_4aaa91f4290a_6 (e : Evidence) :
    review check_4aaa91f4290a_6 e = .missing ↔ gap check_4aaa91f4290a_6 e :=
  gap_iff check_4aaa91f4290a_6 e
example : tests check_4aaa91f4290a_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第三十条（节选）　市、县级市（区）人民政府应当设立无偿献血关爱公益基金，
建立或设立事项
-/
def check_75d69d44958f_30 : Rule := ⟨.establish, "市、县级市（区）人民政府", "无偿献血关爱公益基金"⟩
theorem rule_75d69d44958f_30 (e : Evidence) :
    review check_75d69d44958f_30 e = .missing ↔ gap check_75d69d44958f_30 e :=
  gap_iff check_75d69d44958f_30 e
example : tests check_75d69d44958f_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第六条（节选）　电力企业应当建立健全安全生产管理制度和内部治安保卫工作制度，
建立与健全事项
-/
def check_60f694c8ea35_6 : Rule := ⟨.both, "电力企业", "安全生产管理制度和内部治安保卫工作制度"⟩
theorem rule_60f694c8ea35_6 (e : Evidence) :
    review check_60f694c8ea35_6 e = .missing ↔ gap check_60f694c8ea35_6 e :=
  gap_iff check_60f694c8ea35_6 e
example : tests check_60f694c8ea35_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第二十九条（节选）　市、县级市（区）人民政府应当将电梯应急救援纳入突发事件应急救援体系，
纳入或列入事项
-/
def check_1fbe2c8d7213_29 : Rule := ⟨.includeIn "突发事件应急救援体系", "市、县级市（区）人民政府", "电梯应急救援"⟩
theorem rule_1fbe2c8d7213_29 (e : Evidence) :
    review check_1fbe2c8d7213_29 e = .missing ↔ gap check_1fbe2c8d7213_29 e :=
  gap_iff check_1fbe2c8d7213_29 e
example : tests check_1fbe2c8d7213_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第七条（节选）　负有知识产权管理职责的部门、人民法院、人民检察院应当建立健全知识产权信息发布机制，
建立与健全事项
-/
def check_d96ca45a26fa_7 : Rule := ⟨.both, "负有知识产权管理职责的部门、人民法院、人民检察院", "知识产权信息发布机制"⟩
theorem rule_d96ca45a26fa_7 (e : Evidence) :
    review check_d96ca45a26fa_7 e = .missing ↔ gap check_d96ca45a26fa_7 e :=
  gap_iff check_d96ca45a26fa_7 e
example : tests check_d96ca45a26fa_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
