import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第二十六条（节选）　市人民政府应当建立健全生态补水协调机制，
建立与健全事项
-/
def check_81b68c1c9d14_26 : Rule := ⟨.both, "市人民政府", "生态补水协调机制"⟩
theorem rule_81b68c1c9d14_26 (e : Evidence) :
    review check_81b68c1c9d14_26 e = .missing ↔ gap check_81b68c1c9d14_26 e :=
  gap_iff check_81b68c1c9d14_26 e
example : tests check_81b68c1c9d14_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第二十一条（节选）　市人民政府应当建立生态环境损害赔偿案件线索筛查和移送机制，
建立或设立事项
-/
def check_c2c9a1e27bee_21 : Rule := ⟨.establish, "市人民政府", "生态环境损害赔偿案件线索筛查和移送机制"⟩
theorem rule_c2c9a1e27bee_21 (e : Evidence) :
    review check_c2c9a1e27bee_21 e = .missing ↔ gap check_c2c9a1e27bee_21 e :=
  gap_iff check_c2c9a1e27bee_21 e
example : tests check_c2c9a1e27bee_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第五十五条（节选）　市、县（区）人民政府应当建立面向国内国际两个市场的宣传推广机制，
建立或设立事项
-/
def check_c2c9a1e27bee_55 : Rule := ⟨.establish, "市、县（区）人民政府", "面向国内国际两个市场的宣传推广机制"⟩
theorem rule_c2c9a1e27bee_55 (e : Evidence) :
    review check_c2c9a1e27bee_55 e = .missing ↔ gap check_c2c9a1e27bee_55 e :=
  gap_iff check_c2c9a1e27bee_55 e
example : tests check_c2c9a1e27bee_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第五十七条（节选）　市、县（区）人民政府应当建立促进国际一流旅游城市建设目标责任体系和考核评价制度，
建立或设立事项
-/
def check_c2c9a1e27bee_57 : Rule := ⟨.establish, "市、县（区）人民政府", "促进国际一流旅游城市建设目标责任体系和考核评价制度"⟩
theorem rule_c2c9a1e27bee_57 (e : Evidence) :
    review check_c2c9a1e27bee_57 e = .missing ↔ gap check_c2c9a1e27bee_57 e :=
  gap_iff check_c2c9a1e27bee_57 e
example : tests check_c2c9a1e27bee_57 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第六条（节选）　市、区人民政府应当将山海关古城保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0dc296fb761a_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "山海关古城保护工作"⟩
theorem rule_0dc296fb761a_6 (e : Evidence) :
    review check_0dc296fb761a_6 e = .missing ↔ gap check_0dc296fb761a_6 e :=
  gap_iff check_0dc296fb761a_6 e
example : tests check_0dc296fb761a_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第二十二条（节选）　国家机关、企业事业单位、人民团体、社会组织等，应当将文明行为规范纳入本单位职业规范要求、岗位培训和考核内容。
纳入或列入事项
-/
def check_c340d8a07de7_22 : Rule := ⟨.includeIn "本单位职业规范要求、岗位培训和考核内容", "国家机关、企业事业单位、人民团体、社会组织等，", "文明行为规范"⟩
theorem rule_c340d8a07de7_22 (e : Evidence) :
    review check_c340d8a07de7_22 e = .missing ↔ gap check_c340d8a07de7_22 e :=
  gap_iff check_c340d8a07de7_22 e
example : tests check_c340d8a07de7_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第二十八条（节选）　行政执法部门应当建立互联网等线上举报、投诉平台，
建立或设立事项
-/
def check_c340d8a07de7_28 : Rule := ⟨.establish, "行政执法部门", "互联网等线上举报、投诉平台"⟩
theorem rule_c340d8a07de7_28 (e : Evidence) :
    review check_c340d8a07de7_28 e = .missing ↔ gap check_c340d8a07de7_28 e :=
  gap_iff check_c340d8a07de7_28 e
example : tests check_c340d8a07de7_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第三十六条（节选）　餐饮经营者应当建立食品进货查验记录制度，
建立或设立事项
-/
def check_c815a808ddc9_36 : Rule := ⟨.establish, "餐饮经营者", "食品进货查验记录制度"⟩
theorem rule_c815a808ddc9_36 (e : Evidence) :
    review check_c815a808ddc9_36 e = .missing ↔ gap check_c815a808ddc9_36 e :=
  gap_iff check_c815a808ddc9_36 e
example : tests check_c815a808ddc9_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第四条（节选）　市、县（区）人民政府应当将沿海防护林的建设、管理和保护纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_ca4279ab4aa8_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府", "沿海防护林的建设、管理和保护"⟩
theorem rule_ca4279ab4aa8_4 (e : Evidence) :
    review check_ca4279ab4aa8_4 e = .missing ↔ gap check_ca4279ab4aa8_4 e :=
  gap_iff check_ca4279ab4aa8_4 e
example : tests check_ca4279ab4aa8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第七条（节选）　市、县（区）人民政府应当将沿海防护林建设纳入植树造林计划，
纳入或列入事项
-/
def check_ca4279ab4aa8_7 : Rule := ⟨.includeIn "植树造林计划", "市、县（区）人民政府", "沿海防护林建设"⟩
theorem rule_ca4279ab4aa8_7 (e : Evidence) :
    review check_ca4279ab4aa8_7 e = .missing ↔ gap check_ca4279ab4aa8_7 e :=
  gap_iff check_ca4279ab4aa8_7 e
example : tests check_ca4279ab4aa8_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第十七条（节选）　市、县（区）人民政府应当建立造林补贴和森林生态效益补偿制度，
建立或设立事项
-/
def check_ca4279ab4aa8_17 : Rule := ⟨.establish, "市、县（区）人民政府", "造林补贴和森林生态效益补偿制度"⟩
theorem rule_ca4279ab4aa8_17 (e : Evidence) :
    review check_ca4279ab4aa8_17 e = .missing ↔ gap check_ca4279ab4aa8_17 e :=
  gap_iff check_ca4279ab4aa8_17 e
example : tests check_ca4279ab4aa8_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第二十六条（节选）　单位应当建立日常的病媒生物预防控制制度，
建立或设立事项
-/
def check_56ab34e53f30_26 : Rule := ⟨.establish, "单位", "日常的病媒生物预防控制制度"⟩
theorem rule_56ab34e53f30_26 (e : Evidence) :
    review check_56ab34e53f30_26 e = .missing ↔ gap check_56ab34e53f30_26 e :=
  gap_iff check_56ab34e53f30_26 e
example : tests check_56ab34e53f30_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第四条（节选）　市、县（区）人民政府应当将物业管理纳入现代服务业发展规划、社区建设规划和社区治理体系，
纳入或列入事项
-/
def check_a896823fe225_4 : Rule := ⟨.includeIn "现代服务业发展规划、社区建设规划和社区治理体系", "市、县（区）人民政府", "物业管理"⟩
theorem rule_a896823fe225_4 (e : Evidence) :
    review check_a896823fe225_4 e = .missing ↔ gap check_a896823fe225_4 e :=
  gap_iff check_a896823fe225_4 e
example : tests check_a896823fe225_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第三十五条（节选）　市住建主管部门应当建立健全物业管理项目考核标准，
建立与健全事项
-/
def check_a896823fe225_35 : Rule := ⟨.both, "市住建主管部门", "物业管理项目考核标准"⟩
theorem rule_a896823fe225_35 (e : Evidence) :
    review check_a896823fe225_35 e = .missing ↔ gap check_a896823fe225_35 e :=
  gap_iff check_a896823fe225_35 e
example : tests check_a896823fe225_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第六十四条（节选）　市、县（区）人民政府应当建立和完善物业管理工作综合考核制度，
建立与健全事项
-/
def check_a896823fe225_64 : Rule := ⟨.both, "市、县（区）人民政府", "物业管理工作综合考核制度"⟩
theorem rule_a896823fe225_64 (e : Evidence) :
    review check_a896823fe225_64 e = .missing ↔ gap check_a896823fe225_64 e :=
  gap_iff check_a896823fe225_64 e
example : tests check_a896823fe225_64 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第五条（节选）　市、县（区）人民政府应当将长城保护经费纳入本级财政预算，
纳入或列入事项
-/
def check_c9e49466a76d_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "长城保护经费"⟩
theorem rule_c9e49466a76d_5 (e : Evidence) :
    review check_c9e49466a76d_5 e = .missing ↔ gap check_c9e49466a76d_5 e :=
  gap_iff check_c9e49466a76d_5 e
example : tests check_c9e49466a76d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第二十三条（节选）　市、县级人民政府应当建立餐厨废弃物监督管理联动工作机制，
建立或设立事项
-/
def check_20ee58507ca0_23 : Rule := ⟨.establish, "市、县级人民政府", "餐厨废弃物监督管理联动工作机制"⟩
theorem rule_20ee58507ca0_23 (e : Evidence) :
    review check_20ee58507ca0_23 e = .missing ↔ gap check_20ee58507ca0_23 e :=
  gap_iff check_20ee58507ca0_23 e
example : tests check_20ee58507ca0_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第二十六条（节选）　市、县级人民政府应当建立健全饮用水水源地保护巡查制度，
建立与健全事项
-/
def check_52659eff2075_26 : Rule := ⟨.both, "市、县级人民政府", "饮用水水源地保护巡查制度"⟩
theorem rule_52659eff2075_26 (e : Evidence) :
    review check_52659eff2075_26 e = .missing ↔ gap check_52659eff2075_26 e :=
  gap_iff check_52659eff2075_26 e
example : tests check_52659eff2075_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第二十八条（节选）　市人民政府应当建立饮用水水源地保护流域协调机制。
建立或设立事项
-/
def check_52659eff2075_28 : Rule := ⟨.establish, "市人民政府", "饮用水水源地保护流域协调机制"⟩
theorem rule_52659eff2075_28 (e : Evidence) :
    review check_52659eff2075_28 e = .missing ↔ gap check_52659eff2075_28 e :=
  gap_iff check_52659eff2075_28 e
example : tests check_52659eff2075_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
