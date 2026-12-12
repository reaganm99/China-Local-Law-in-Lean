import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第四十四条（节选）　市人民政府物业管理主管部门应当建立物业服务规范和等级标准，
建立或设立事项
-/
def check_a557d4ea7abe_44 : Rule := ⟨.establish, "市人民政府物业管理主管部门", "物业服务规范和等级标准"⟩
theorem rule_a557d4ea7abe_44 (e : Evidence) :
    review check_a557d4ea7abe_44 e = .missing ↔ gap check_a557d4ea7abe_44 e :=
  gap_iff check_a557d4ea7abe_44 e
example : tests check_a557d4ea7abe_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第八条（节选）　市、县（市、区）人民政府应当将市容和环境卫生管理工作纳入数字化城市管理平台，
纳入或列入事项
-/
def check_8c7b31f3f7b5_8 : Rule := ⟨.includeIn "数字化城市管理平台", "市、县（市、区）人民政府", "市容和环境卫生管理工作"⟩
theorem rule_8c7b31f3f7b5_8 (e : Evidence) :
    review check_8c7b31f3f7b5_8 e = .missing ↔ gap check_8c7b31f3f7b5_8 e :=
  gap_iff check_8c7b31f3f7b5_8 e
example : tests check_8c7b31f3f7b5_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第八条（节选）　市、县（市、区）人民政府应当将工业固体废物污染环境防治工作纳入国民经济和社会发展规划、国土空间规划及生态环境保护规划，
纳入或列入事项
-/
def check_eae65785ef36_8 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划及生态环境保护规划", "市、县（市、区）人民政府", "工业固体废物污染环境防治工作"⟩
theorem rule_eae65785ef36_8 (e : Evidence) :
    review check_eae65785ef36_8 e = .missing ↔ gap check_eae65785ef36_8 e :=
  gap_iff check_eae65785ef36_8 e
example : tests check_eae65785ef36_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第四条（节选）　市、县（市、区）人民政府应当将基本殡葬公共服务经费、殡葬管理工作经费和公益性殡葬设施设备建设经费列入本级财政预算，
纳入或列入事项
-/
def check_2015f1aeed8e_4 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "基本殡葬公共服务经费、殡葬管理工作经费和公益性殡葬设施设备建设经费"⟩
theorem rule_2015f1aeed8e_4 (e : Evidence) :
    review check_2015f1aeed8e_4 e = .missing ↔ gap check_2015f1aeed8e_4 e :=
  gap_iff check_2015f1aeed8e_4 e
example : tests check_2015f1aeed8e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立民政、公安、卫生健康、财政、人力资源和社会保障等部门之间人口死亡信息交换和共享机制，
建立或设立事项
-/
def check_2015f1aeed8e_8 : Rule := ⟨.establish, "市、县（市、区）人民政府", "民政、公安、卫生健康、财政、人力资源和社会保障等部门之间人口死亡信息交换和共享机制"⟩
theorem rule_2015f1aeed8e_8 (e : Evidence) :
    review check_2015f1aeed8e_8 e = .missing ↔ gap check_2015f1aeed8e_8 e :=
  gap_iff check_2015f1aeed8e_8 e
example : tests check_2015f1aeed8e_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立生态保护补偿机制，
建立或设立事项
-/
def check_63b72d68c5c6_9 : Rule := ⟨.establish, "市、县（市、区）人民政府", "生态保护补偿机制"⟩
theorem rule_63b72d68c5c6_9 (e : Evidence) :
    review check_63b72d68c5c6_9 e = .missing ↔ gap check_63b72d68c5c6_9 e :=
  gap_iff check_63b72d68c5c6_9 e
example : tests check_63b72d68c5c6_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第二十五条（节选）　利用水库从事旅游开发活动的，市、县（市、区）人民政府及有关部门应当编制旅游开发规划，
编制文件
-/
def check_63b72d68c5c6_25 : Rule := ⟨.compile, "利用水库从事旅游开发活动的，市、县（市、区）人民政府及有关部门", "旅游开发规划"⟩
theorem rule_63b72d68c5c6_25 (e : Evidence) :
    review check_63b72d68c5c6_25 e = .missing ↔ gap check_63b72d68c5c6_25 e :=
  gap_iff check_63b72d68c5c6_25 e
example : tests check_63b72d68c5c6_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当建立水库水质保护和污染防治工作督查机制，
建立或设立事项
-/
def check_63b72d68c5c6_33 : Rule := ⟨.establish, "市、县（市、区）人民政府", "水库水质保护和污染防治工作督查机制"⟩
theorem rule_63b72d68c5c6_33 (e : Evidence) :
    review check_63b72d68c5c6_33 e = .missing ↔ gap check_63b72d68c5c6_33 e :=
  gap_iff check_63b72d68c5c6_33 e
example : tests check_63b72d68c5c6_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第三十四条（节选）　市、县（市、区）生态环境、水行政和有关部门应当建立水库水质监督信息通报制度。
建立或设立事项
-/
def check_63b72d68c5c6_34 : Rule := ⟨.establish, "市、县（市、区）生态环境、水行政和有关部门", "水库水质监督信息通报制度"⟩
theorem rule_63b72d68c5c6_34 (e : Evidence) :
    review check_63b72d68c5c6_34 e = .missing ↔ gap check_63b72d68c5c6_34 e :=
  gap_iff check_63b72d68c5c6_34 e
example : tests check_63b72d68c5c6_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第七条（节选）　市人民政府、安福县人民政府应当将吉安武功山景区的管理工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_1c5f80e3536d_7 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市人民政府、安福县人民政府", "吉安武功山景区的管理工作"⟩
theorem rule_1c5f80e3536d_7 (e : Evidence) :
    review check_1c5f80e3536d_7 e = .missing ↔ gap check_1c5f80e3536d_7 e :=
  gap_iff check_1c5f80e3536d_7 e
example : tests check_1c5f80e3536d_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
