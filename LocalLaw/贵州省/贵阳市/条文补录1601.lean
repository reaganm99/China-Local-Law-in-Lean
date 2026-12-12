import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文节选
第十八条（节选）　旅游行业协会应当制定行业规范，
制定文件
-/
def check_fbcf66140d21_18 : Rule := ⟨.formulate, "旅游行业协会", "行业规范"⟩
theorem rule_fbcf66140d21_18 (e : Evidence) :
    review check_fbcf66140d21_18 e = .missing ↔ gap check_fbcf66140d21_18 e :=
  gap_iff check_fbcf66140d21_18 e
example : tests check_fbcf66140d21_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第十四条（节选）　乡镇人民政府、街道办事处应当建立农村生活垃圾收集、运输制度，
建立或设立事项
-/
def check_5d5472d2cef0_14 : Rule := ⟨.establish, "乡镇人民政府、街道办事处", "农村生活垃圾收集、运输制度"⟩
theorem rule_5d5472d2cef0_14 (e : Evidence) :
    review check_5d5472d2cef0_14 e = .missing ↔ gap check_5d5472d2cef0_14 e :=
  gap_iff check_5d5472d2cef0_14 e
example : tests check_5d5472d2cef0_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第二十条（节选）　城市客运管理机构应当建立学习培训制度，
建立或设立事项
-/
def check_77ce5fab741e_20 : Rule := ⟨.establish, "城市客运管理机构", "学习培训制度"⟩
theorem rule_77ce5fab741e_20 (e : Evidence) :
    review check_77ce5fab741e_20 e = .missing ↔ gap check_77ce5fab741e_20 e :=
  gap_iff check_77ce5fab741e_20 e
example : tests check_77ce5fab741e_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第四十四条（节选）　城市轨道交通运营单位应当制定城市轨道交通突发事件应急处置方案，
制定文件
-/
def check_eb030e4753ed_44 : Rule := ⟨.formulate, "城市轨道交通运营单位", "城市轨道交通突发事件应急处置方案"⟩
theorem rule_eb030e4753ed_44 (e : Evidence) :
    review check_eb030e4753ed_44 e = .missing ↔ gap check_eb030e4753ed_44 e :=
  gap_iff check_eb030e4753ed_44 e
example : tests check_eb030e4753ed_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第三十三条（节选）　公安、大数据主管部门应当建立大数据安全管理诚信档案，
建立或设立事项
-/
def check_ff4c707c008f_33 : Rule := ⟨.establish, "公安、大数据主管部门", "大数据安全管理诚信档案"⟩
theorem rule_ff4c707c008f_33 (e : Evidence) :
    review check_ff4c707c008f_33 e = .missing ↔ gap check_ff4c707c008f_33 e :=
  gap_iff check_ff4c707c008f_33 e
example : tests check_ff4c707c008f_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第二十一条（节选）　教育主管部门应当将生态文明教育纳入地方课程，
纳入或列入事项
-/
def check_870b444ca203_21 : Rule := ⟨.includeIn "地方课程", "教育主管部门", "生态文明教育"⟩
theorem rule_870b444ca203_21 (e : Evidence) :
    review check_870b444ca203_21 e = .missing ↔ gap check_870b444ca203_21 e :=
  gap_iff check_870b444ca203_21 e
example : tests check_870b444ca203_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第二十二条（节选）　机关以及使用财政性资金的其他组织，应当建立绿色采购制度，
建立或设立事项
-/
def check_870b444ca203_22 : Rule := ⟨.establish, "机关以及使用财政性资金的其他组织，", "绿色采购制度"⟩
theorem rule_870b444ca203_22 (e : Evidence) :
    review check_870b444ca203_22 e = .missing ↔ gap check_870b444ca203_22 e :=
  gap_iff check_870b444ca203_22 e
example : tests check_870b444ca203_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第三十二条（节选）　生态文明建设主管部门应当建立监督员培训指导和信息收集、利用、处理、反馈等工作机制。
建立或设立事项
-/
def check_870b444ca203_32 : Rule := ⟨.establish, "生态文明建设主管部门", "监督员培训指导和信息收集、利用、处理、反馈等工作机制"⟩
theorem rule_870b444ca203_32 (e : Evidence) :
    review check_870b444ca203_32 e = .missing ↔ gap check_870b444ca203_32 e :=
  gap_iff check_870b444ca203_32 e
example : tests check_870b444ca203_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第二十七条（节选）　县级以上人民政府以及湿地公园主管部门，应当建立协调、检查、考核、投诉受理等工作制度，
建立或设立事项
-/
def check_c73f9a51d1e1_27 : Rule := ⟨.establish, "县级以上人民政府以及湿地公园主管部门，", "协调、检查、考核、投诉受理等工作制度"⟩
theorem rule_c73f9a51d1e1_27 (e : Evidence) :
    review check_c73f9a51d1e1_27 e = .missing ↔ gap check_c73f9a51d1e1_27 e :=
  gap_iff check_c73f9a51d1e1_27 e
example : tests check_c73f9a51d1e1_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第五条（节选）　燃气主管部门和市场监管、应急、发展改革、综合行政执法等有关主管部门应当建立健全监督制度，
建立与健全事项
-/
def check_2daf069caf0e_5 : Rule := ⟨.both, "燃气主管部门和市场监管、应急、发展改革、综合行政执法等有关主管部门", "监督制度"⟩
theorem rule_2daf069caf0e_5 (e : Evidence) :
    review check_2daf069caf0e_5 e = .missing ↔ gap check_2daf069caf0e_5 e :=
  gap_iff check_2daf069caf0e_5 e
example : tests check_2daf069caf0e_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第十八条（节选）　社区议事协商组织应当制定议事规则，
制定文件
-/
def check_9eca3a134421_18 : Rule := ⟨.formulate, "社区议事协商组织", "议事规则"⟩
theorem rule_9eca3a134421_18 (e : Evidence) :
    review check_9eca3a134421_18 e = .missing ↔ gap check_9eca3a134421_18 e :=
  gap_iff check_9eca3a134421_18 e
example : tests check_9eca3a134421_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第四十一条（节选）　区（市、县）人民政府应当建立、完善符合社区工作实际的双向考核机制，
建立与健全事项
-/
def check_9eca3a134421_41 : Rule := ⟨.both, "区（市、县）人民政府", "符合社区工作实际的双向考核机制"⟩
theorem rule_9eca3a134421_41 (e : Evidence) :
    review check_9eca3a134421_41 e = .missing ↔ gap check_9eca3a134421_41 e :=
  gap_iff check_9eca3a134421_41 e
example : tests check_9eca3a134421_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第三十八条（节选）　各级人民政府及其有关部门、街道办事处应当将社区戒毒康复人员纳入网格化服务管理体系。
纳入或列入事项
-/
def check_454554ce01c4_38 : Rule := ⟨.includeIn "网格化服务管理体系", "各级人民政府及其有关部门、街道办事处", "社区戒毒康复人员"⟩
theorem rule_454554ce01c4_38 (e : Evidence) :
    review check_454554ce01c4_38 e = .missing ↔ gap check_454554ce01c4_38 e :=
  gap_iff check_454554ce01c4_38 e
example : tests check_454554ce01c4_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第十一条（节选）　公务员主管部门应当将科学素质教育纳入公务员教育培训计划；
纳入或列入事项
-/
def check_c61c8de13d92_11 : Rule := ⟨.includeIn "公务员教育培训计划", "公务员主管部门", "科学素质教育"⟩
theorem rule_c61c8de13d92_11 (e : Evidence) :
    review check_c61c8de13d92_11 e = .missing ↔ gap check_c61c8de13d92_11 e :=
  gap_iff check_c61c8de13d92_11 e
example : tests check_c61c8de13d92_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第二十三条（节选）　管护责任主体应当建立管护制度，
建立或设立事项
-/
def check_43158a6b936e_23 : Rule := ⟨.establish, "管护责任主体", "管护制度"⟩
theorem rule_43158a6b936e_23 (e : Evidence) :
    review check_43158a6b936e_23 e = .missing ↔ gap check_43158a6b936e_23 e :=
  gap_iff check_43158a6b936e_23 e
example : tests check_43158a6b936e_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第十二条（节选）　街道办事处应当建立健全内部工作机制，
建立与健全事项
-/
def check_84d00649208b_12 : Rule := ⟨.both, "街道办事处", "内部工作机制"⟩
theorem rule_84d00649208b_12 (e : Evidence) :
    review check_84d00649208b_12 e = .missing ↔ gap check_84d00649208b_12 e :=
  gap_iff check_84d00649208b_12 e
example : tests check_84d00649208b_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第三十二条（节选）　街道办事处应当建立健全辖区维稳、治安、禁毒、安全风险防范工作机制，
建立与健全事项
-/
def check_84d00649208b_32 : Rule := ⟨.both, "街道办事处", "辖区维稳、治安、禁毒、安全风险防范工作机制"⟩
theorem rule_84d00649208b_32 (e : Evidence) :
    review check_84d00649208b_32 e = .missing ↔ gap check_84d00649208b_32 e :=
  gap_iff check_84d00649208b_32 e
example : tests check_84d00649208b_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第四十五条（节选）　县级人民政府应当建立健全街道办事处工作考核激励制度，
建立与健全事项
-/
def check_84d00649208b_45 : Rule := ⟨.both, "县级人民政府", "街道办事处工作考核激励制度"⟩
theorem rule_84d00649208b_45 (e : Evidence) :
    review check_84d00649208b_45 e = .missing ↔ gap check_84d00649208b_45 e :=
  gap_iff check_84d00649208b_45 e
example : tests check_84d00649208b_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第四条（节选）　市人民政府以及观山湖区、云岩区、花溪区、白云区人民政府应当将阿哈水库流域水资源环境保护管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_97601d8be6a2_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府以及观山湖区、云岩区、花溪区、白云区人民政府", "阿哈水库流域水资源环境保护管理"⟩
theorem rule_97601d8be6a2_4 (e : Evidence) :
    review check_97601d8be6a2_4 e = .missing ↔ gap check_97601d8be6a2_4 e :=
  gap_iff check_97601d8be6a2_4 e
example : tests check_97601d8be6a2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第八条（节选）　市、花溪区人民政府应当将青岩古镇保护工作纳入同级政府年度目标绩效考核。
纳入或列入事项
-/
def check_d95d3177fdf7_8 : Rule := ⟨.includeIn "同级政府年度目标绩效考核", "市、花溪区人民政府", "青岩古镇保护工作"⟩
theorem rule_d95d3177fdf7_8 (e : Evidence) :
    review check_d95d3177fdf7_8 e = .missing ↔ gap check_d95d3177fdf7_8 e :=
  gap_iff check_d95d3177fdf7_8 e
example : tests check_d95d3177fdf7_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第二十六条（节选）　已经安装的，古镇管理机构应当制定计划、采取措施，
制定文件
-/
def check_d95d3177fdf7_26 : Rule := ⟨.formulate, "已经安装的，古镇管理机构", "计划、采取措施"⟩
theorem rule_d95d3177fdf7_26 (e : Evidence) :
    review check_d95d3177fdf7_26 e = .missing ↔ gap check_d95d3177fdf7_26 e :=
  gap_iff check_d95d3177fdf7_26 e
example : tests check_d95d3177fdf7_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第十九条（节选）　管委会应当建立有利于第三方检验、鉴定等专业机构规范和发展的制度。
建立或设立事项
-/
def check_61a23c41406f_19 : Rule := ⟨.establish, "管委会", "有利于第三方检验、鉴定等专业机构规范和发展的制度"⟩
theorem rule_61a23c41406f_19 (e : Evidence) :
    review check_61a23c41406f_19 e = .missing ↔ gap check_61a23c41406f_19 e :=
  gap_iff check_61a23c41406f_19 e
example : tests check_61a23c41406f_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第二十条（节选）　高新区应当建立完善招商引资激励机制，
建立与健全事项
-/
def check_fbb5fd33cf3d_20 : Rule := ⟨.both, "高新区", "招商引资激励机制"⟩
theorem rule_fbb5fd33cf3d_20 (e : Evidence) :
    review check_fbb5fd33cf3d_20 e = .missing ↔ gap check_fbb5fd33cf3d_20 e :=
  gap_iff check_fbb5fd33cf3d_20 e
example : tests check_fbb5fd33cf3d_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
