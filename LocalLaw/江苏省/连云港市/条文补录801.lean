import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第五条（节选）　市场监督管理部门负责水晶品牌保护、质量监督、标准化建设、知识产权保护等工作。
直接负责事项
-/
def check_8bf48785989b_5 : Rule := ⟨.direct, "市场监督管理部门", "水晶品牌保护、质量监督、标准化建设、知识产权保护等工作"⟩
theorem rule_8bf48785989b_5 (x : Record) :
    assess check_8bf48785989b_5 x = .missing ↔
      x.inScope check_8bf48785989b_5.office check_8bf48785989b_5.matter = .yes ∧
      allocation check_8bf48785989b_5 x = .yes ∧ x.performed check_8bf48785989b_5.office check_8bf48785989b_5.matter = .no :=
  missing_iff _ _
example : tests check_8bf48785989b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第五条（节选）　农业农村主管部门负责乡村清洁工作的统筹协调、监督管理、检查考核。
直接负责事项
-/
def check_93087593f13e_5 : Rule := ⟨.direct, "农业农村主管部门", "乡村清洁工作的统筹协调、监督管理、检查考核"⟩
theorem rule_93087593f13e_5 (x : Record) :
    assess check_93087593f13e_5 x = .missing ↔
      x.inScope check_93087593f13e_5.office check_93087593f13e_5.matter = .yes ∧
      allocation check_93087593f13e_5 x = .yes ∧ x.performed check_93087593f13e_5.office check_93087593f13e_5.matter = .no :=
  missing_iff _ _
example : tests check_93087593f13e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第十二条（节选）　乡（镇）人民政府、村民委员会负责乡村卫生公厕、生活垃圾和污水处理等乡村清洁设施的日常管理和维护。
直接负责事项
-/
def check_93087593f13e_12 : Rule := ⟨.direct, "乡（镇）人民政府、村民委员会", "乡村卫生公厕、生活垃圾和污水处理等乡村清洁设施的日常管理和维护"⟩
theorem rule_93087593f13e_12 (x : Record) :
    assess check_93087593f13e_12 x = .missing ↔
      x.inScope check_93087593f13e_12.office check_93087593f13e_12.matter = .yes ∧
      allocation check_93087593f13e_12 x = .yes ∧ x.performed check_93087593f13e_12.office check_93087593f13e_12.matter = .no :=
  missing_iff _ _
example : tests check_93087593f13e_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第十三条（节选）　村民委员会负责村庄内道路、河道、水渠、广场等公共区域的清洁工作。
直接负责事项
-/
def check_93087593f13e_13 : Rule := ⟨.direct, "村民委员会", "村庄内道路、河道、水渠、广场等公共区域的清洁工作"⟩
theorem rule_93087593f13e_13 (x : Record) :
    assess check_93087593f13e_13 x = .missing ↔
      x.inScope check_93087593f13e_13.office check_93087593f13e_13.matter = .yes ∧
      allocation check_93087593f13e_13 x = .yes ∧ x.performed check_93087593f13e_13.office check_93087593f13e_13.matter = .no :=
  missing_iff _ _
example : tests check_93087593f13e_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第五条（节选）　民政行政主管部门负责养老服务的指导、监督和管理工作。
直接负责事项
-/
def check_fa42ff21b7f9_5 : Rule := ⟨.direct, "民政行政主管部门", "养老服务的指导、监督和管理工作"⟩
theorem rule_fa42ff21b7f9_5 (x : Record) :
    assess check_fa42ff21b7f9_5 x = .missing ↔
      x.inScope check_fa42ff21b7f9_5.office check_fa42ff21b7f9_5.matter = .yes ∧
      allocation check_fa42ff21b7f9_5 x = .yes ∧ x.performed check_fa42ff21b7f9_5.office check_fa42ff21b7f9_5.matter = .no :=
  missing_iff _ _
example : tests check_fa42ff21b7f9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第四条（节选）　街道办事处、乡镇人民政府在各自职责范围内做好本区域内的市容和环境卫生管理相关工作。
职责分工事项
-/
def check_0159163edfa0_4 : Rule := ⟨.allocated, "街道办事处、乡镇人民政府", "做好本区域内的市容和环境卫生管理相关工作"⟩
theorem rule_0159163edfa0_4 (x : Record) :
    assess check_0159163edfa0_4 x = .missing ↔
      x.inScope check_0159163edfa0_4.office check_0159163edfa0_4.matter = .yes ∧
      allocation check_0159163edfa0_4 x = .yes ∧ x.performed check_0159163edfa0_4.office check_0159163edfa0_4.matter = .no :=
  missing_iff _ _
example : tests check_0159163edfa0_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第五条（节选）　市、县（区）人民政府旅游主管部门负责本区域内旅游发展的指导、协调、服务和监督管理工作。
直接负责事项
-/
def check_1f5b34e1be37_5 : Rule := ⟨.direct, "市、县（区）人民政府旅游主管部门", "本区域内旅游发展的指导、协调、服务和监督管理工作"⟩
theorem rule_1f5b34e1be37_5 (x : Record) :
    assess check_1f5b34e1be37_5 x = .missing ↔
      x.inScope check_1f5b34e1be37_5.office check_1f5b34e1be37_5.matter = .yes ∧
      allocation check_1f5b34e1be37_5 x = .yes ∧ x.performed check_1f5b34e1be37_5.office check_1f5b34e1be37_5.matter = .no :=
  missing_iff _ _
example : tests check_1f5b34e1be37_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第十一条（节选）　水利部门负责实行最严格水资源管理制度、河道疏浚和水利配套设施建设、水域面积率控制、河湖健康评估、河湖执法监管；
直接负责事项
-/
def check_57a5cf561ff8_11 : Rule := ⟨.direct, "水利部门", "实行最严格水资源管理制度、河道疏浚和水利配套设施建设、水域面积率控制、河湖健康评估、河湖执法监管"⟩
theorem rule_57a5cf561ff8_11 (x : Record) :
    assess check_57a5cf561ff8_11 x = .missing ↔
      x.inScope check_57a5cf561ff8_11.office check_57a5cf561ff8_11.matter = .yes ∧
      allocation check_57a5cf561ff8_11 x = .yes ∧ x.performed check_57a5cf561ff8_11.office check_57a5cf561ff8_11.matter = .no :=
  missing_iff _ _
example : tests check_57a5cf561ff8_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第六条（节选）　市、县（区）海洋行政主管部门负责管辖海域内无居民海岛的保护和开发利用的管理工作以及有居民海岛及其周边海域的生态保护工作。
直接负责事项
-/
def check_6cff3ba4926c_6 : Rule := ⟨.direct, "市、县（区）海洋行政主管部门", "管辖海域内无居民海岛的保护和开发利用的管理工作以及有居民海岛及其周边海域的生态保护工作"⟩
theorem rule_6cff3ba4926c_6 (x : Record) :
    assess check_6cff3ba4926c_6 x = .missing ↔
      x.inScope check_6cff3ba4926c_6.office check_6cff3ba4926c_6.matter = .yes ∧
      allocation check_6cff3ba4926c_6 x = .yes ∧ x.performed check_6cff3ba4926c_6.office check_6cff3ba4926c_6.matter = .no :=
  missing_iff _ _
example : tests check_6cff3ba4926c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第五条（节选）　市海洋与渔业行政主管部门负责海洋牧场的综合管理工作。
直接负责事项
-/
def check_a6b684cc7f61_5 : Rule := ⟨.direct, "市海洋与渔业行政主管部门", "海洋牧场的综合管理工作"⟩
theorem rule_a6b684cc7f61_5 (x : Record) :
    assess check_a6b684cc7f61_5 x = .missing ↔
      x.inScope check_a6b684cc7f61_5.office check_a6b684cc7f61_5.matter = .yes ∧
      allocation check_a6b684cc7f61_5 x = .yes ∧ x.performed check_a6b684cc7f61_5.office check_a6b684cc7f61_5.matter = .no :=
  missing_iff _ _
example : tests check_a6b684cc7f61_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第二十二条（节选）　海洋与渔业行政主管部门负责海洋牧场海洋环境的调查、监测、监视、评价及污染损害防治等工作。
直接负责事项
-/
def check_a6b684cc7f61_22 : Rule := ⟨.direct, "海洋与渔业行政主管部门", "海洋牧场海洋环境的调查、监测、监视、评价及污染损害防治等工作"⟩
theorem rule_a6b684cc7f61_22 (x : Record) :
    assess check_a6b684cc7f61_22 x = .missing ↔
      x.inScope check_a6b684cc7f61_22.office check_a6b684cc7f61_22.matter = .yes ∧
      allocation check_a6b684cc7f61_22 x = .yes ∧ x.performed check_a6b684cc7f61_22.office check_a6b684cc7f61_22.matter = .no :=
  missing_iff _ _
example : tests check_a6b684cc7f61_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第七条（节选）　市、县（区）人民政府有关部门应当在各自职责范围内依法做好本行业、本领域的消防工作。
职责分工事项
-/
def check_e341f0e8bb79_7 : Rule := ⟨.allocated, "市、县（区）人民政府有关部门", "依法做好本行业、本领域的消防工作"⟩
theorem rule_e341f0e8bb79_7 (x : Record) :
    assess check_e341f0e8bb79_7 x = .missing ↔
      x.inScope check_e341f0e8bb79_7.office check_e341f0e8bb79_7.matter = .yes ∧
      allocation check_e341f0e8bb79_7 x = .yes ∧ x.performed check_e341f0e8bb79_7.office check_e341f0e8bb79_7.matter = .no :=
  missing_iff _ _
example : tests check_e341f0e8bb79_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第六条（节选）　公安机关负责生活垃圾运输车辆的行驶路线、时间和道路交通管理等工作。
直接负责事项
-/
def check_27144837d422_6 : Rule := ⟨.direct, "公安机关", "生活垃圾运输车辆的行驶路线、时间和道路交通管理等工作"⟩
theorem rule_27144837d422_6 (x : Record) :
    assess check_27144837d422_6 x = .missing ↔
      x.inScope check_27144837d422_6.office check_27144837d422_6.matter = .yes ∧
      allocation check_27144837d422_6 x = .yes ∧ x.performed check_27144837d422_6.office check_27144837d422_6.matter = .no :=
  missing_iff _ _
example : tests check_27144837d422_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第五条（节选）　农业农村、自然资源和规划、林业部门负责农产品、植物新品种等知识产权保护和促进工作。
直接负责事项
-/
def check_6a915530506b_5 : Rule := ⟨.direct, "农业农村、自然资源和规划、林业部门", "农产品、植物新品种等知识产权保护和促进工作"⟩
theorem rule_6a915530506b_5 (x : Record) :
    assess check_6a915530506b_5 x = .missing ↔
      x.inScope check_6a915530506b_5.office check_6a915530506b_5.matter = .yes ∧
      allocation check_6a915530506b_5 x = .yes ∧ x.performed check_6a915530506b_5.office check_6a915530506b_5.matter = .no :=
  missing_iff _ _
example : tests check_6a915530506b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第六条（节选）　住房和城乡建设主管部门负责对核定公布为文物保护单位的石刻的保护范围和建设控制地带内建设工程的监督管理。
直接负责事项
-/
def check_8d82ef973d90_6 : Rule := ⟨.direct, "住房和城乡建设主管部门", "对核定公布为文物保护单位的石刻的保护范围和建设控制地带内建设工程的监督管理"⟩
theorem rule_8d82ef973d90_6 (x : Record) :
    assess check_8d82ef973d90_6 x = .missing ↔
      x.inScope check_8d82ef973d90_6.office check_8d82ef973d90_6.matter = .yes ∧
      allocation check_8d82ef973d90_6 x = .yes ∧ x.performed check_8d82ef973d90_6.office check_8d82ef973d90_6.matter = .no :=
  missing_iff _ _
example : tests check_8d82ef973d90_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第五条（节选）　水行政主管部门负责集中式饮用水水源的水量调配、水量供给保障、水源地规划和达标建设工作。
直接负责事项
-/
def check_52b7c05a78a8_5 : Rule := ⟨.direct, "水行政主管部门", "集中式饮用水水源的水量调配、水量供给保障、水源地规划和达标建设工作"⟩
theorem rule_52b7c05a78a8_5 (x : Record) :
    assess check_52b7c05a78a8_5 x = .missing ↔
      x.inScope check_52b7c05a78a8_5.office check_52b7c05a78a8_5.matter = .yes ∧
      allocation check_52b7c05a78a8_5 x = .yes ∧ x.performed check_52b7c05a78a8_5.office check_52b7c05a78a8_5.matter = .no :=
  missing_iff _ _
example : tests check_52b7c05a78a8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第五条（节选）　徐圩新区管理机构负责徐圩港区的开发建设以及相关管理工作。
直接负责事项
-/
def check_b1fcfe8310a3_5 : Rule := ⟨.direct, "徐圩新区管理机构", "徐圩港区的开发建设以及相关管理工作"⟩
theorem rule_b1fcfe8310a3_5 (x : Record) :
    assess check_b1fcfe8310a3_5 x = .missing ↔
      x.inScope check_b1fcfe8310a3_5.office check_b1fcfe8310a3_5.matter = .yes ∧
      allocation check_b1fcfe8310a3_5 x = .yes ∧ x.performed check_b1fcfe8310a3_5.office check_b1fcfe8310a3_5.matter = .no :=
  missing_iff _ _
example : tests check_b1fcfe8310a3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
