import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第六条（节选）　市、永济市人民政府应当将伍姓湖保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_20af533136c1_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、永济市人民政府", "伍姓湖保护"⟩
theorem rule_20af533136c1_6 (e : Evidence) :
    review check_20af533136c1_6 e = .missing ↔ gap check_20af533136c1_6 e :=
  gap_iff check_20af533136c1_6 e
example : tests check_20af533136c1_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第三十一条（节选）　县（市、区）人民政府农业农村主管部门和乡镇人民政府、街道办事处应当建立农村环境卫生管理社会监督机制，
建立或设立事项
-/
def check_d49ce57f65e5_31 : Rule := ⟨.establish, "县（市、区）人民政府农业农村主管部门和乡镇人民政府、街道办事处", "农村环境卫生管理社会监督机制"⟩
theorem rule_d49ce57f65e5_31 (e : Evidence) :
    review check_d49ce57f65e5_31 e = .missing ↔ gap check_d49ce57f65e5_31 e :=
  gap_iff check_d49ce57f65e5_31 e
example : tests check_d49ce57f65e5_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市古堆泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
原文节选
第十六条（节选）　市、新绛县人民政府水行政、生态环境等主管部门应当建立从事古堆泉水资源节约、保护、利用活动的单位和个人的诚信档案，
建立或设立事项
-/
def check_a5a2842ebe55_16 : Rule := ⟨.establish, "市、新绛县人民政府水行政、生态环境等主管部门", "从事古堆泉水资源节约、保护、利用活动的单位和个人的诚信档案"⟩
theorem rule_a5a2842ebe55_16 (e : Evidence) :
    review check_a5a2842ebe55_16 e = .missing ↔ gap check_a5a2842ebe55_16 e :=
  gap_iff check_a5a2842ebe55_16 e
example : tests check_a5a2842ebe55_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文节选
第四条（节选）　市、国家湿地公园所在地的县（市、区）人民政府应当建立国家湿地公园保护综合协调机制，
建立或设立事项
-/
def check_e4ea228da7ef_4 : Rule := ⟨.establish, "市、国家湿地公园所在地的县（市、区）人民政府", "国家湿地公园保护综合协调机制"⟩
theorem rule_e4ea228da7ef_4 (e : Evidence) :
    review check_e4ea228da7ef_4 e = .missing ↔ gap check_e4ea228da7ef_4 e :=
  gap_iff check_e4ea228da7ef_4 e
example : tests check_e4ea228da7ef_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文节选
第十八条（节选）　国家湿地公园所在地的县（市、区）人民政府应当建立湿地生态补水协调机制，
建立或设立事项
-/
def check_e4ea228da7ef_18 : Rule := ⟨.establish, "国家湿地公园所在地的县（市、区）人民政府", "湿地生态补水协调机制"⟩
theorem rule_e4ea228da7ef_18 (e : Evidence) :
    review check_e4ea228da7ef_18 e = .missing ↔ gap check_e4ea228da7ef_18 e :=
  gap_iff check_e4ea228da7ef_18 e
example : tests check_e4ea228da7ef_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立健全建筑垃圾处置和价格调节机制，
建立与健全事项
-/
def check_0896c1ab7523_9 : Rule := ⟨.both, "市、县（市、区）人民政府", "建筑垃圾处置和价格调节机制"⟩
theorem rule_0896c1ab7523_9 (e : Evidence) :
    review check_0896c1ab7523_9 e = .missing ↔ gap check_0896c1ab7523_9 e :=
  gap_iff check_0896c1ab7523_9 e
example : tests check_0896c1ab7523_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第十四条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当建立健全建筑垃圾减量化工作机制，
建立与健全事项
-/
def check_0896c1ab7523_14 : Rule := ⟨.both, "市、县（市、区）人民政府住房和城乡建设主管部门", "建筑垃圾减量化工作机制"⟩
theorem rule_0896c1ab7523_14 (e : Evidence) :
    review check_0896c1ab7523_14 e = .missing ↔ gap check_0896c1ab7523_14 e :=
  gap_iff check_0896c1ab7523_14 e
example : tests check_0896c1ab7523_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当将建筑垃圾资源化利用项目列入科技发展规划和（工业）产业发展规划，
纳入或列入事项
-/
def check_0896c1ab7523_24 : Rule := ⟨.includeIn "科技发展规划和（工业）产业发展规划", "市、县（市、区）人民政府", "建筑垃圾资源化利用项目"⟩
theorem rule_0896c1ab7523_24 (e : Evidence) :
    review check_0896c1ab7523_24 e = .missing ↔ gap check_0896c1ab7523_24 e :=
  gap_iff check_0896c1ab7523_24 e
example : tests check_0896c1ab7523_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第十三条（节选）　市、县（市、区）人民政府应当将机动车和非道路移动机械排放污染防治工作纳入本行政区域大气污染防治规划、交通运输规划和城市规划，
纳入或列入事项
-/
def check_d04c33921bfa_13 : Rule := ⟨.includeIn "本行政区域大气污染防治规划、交通运输规划和城市规划", "市、县（市、区）人民政府", "机动车和非道路移动机械排放污染防治工作"⟩
theorem rule_d04c33921bfa_13 (e : Evidence) :
    review check_d04c33921bfa_13 e = .missing ↔ gap check_d04c33921bfa_13 e :=
  gap_iff check_d04c33921bfa_13 e
example : tests check_d04c33921bfa_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第十八条（节选）　施工单位应当制定具体的施工扬尘污染防治实施方案，
制定文件
-/
def check_d04c33921bfa_18 : Rule := ⟨.formulate, "施工单位", "具体的施工扬尘污染防治实施方案"⟩
theorem rule_d04c33921bfa_18 (e : Evidence) :
    review check_d04c33921bfa_18 e = .missing ↔ gap check_d04c33921bfa_18 e :=
  gap_iff check_d04c33921bfa_18 e
example : tests check_d04c33921bfa_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文节选
第八条（节选）　学校、幼儿园应当将消防知识纳入教育教学内容，
纳入或列入事项
-/
def check_f236c8fc8fb0_8 : Rule := ⟨.includeIn "教育教学内容", "学校、幼儿园", "消防知识"⟩
theorem rule_f236c8fc8fb0_8 (e : Evidence) :
    review check_f236c8fc8fb0_8 e = .missing ↔ gap check_f236c8fc8fb0_8 e :=
  gap_iff check_f236c8fc8fb0_8 e
example : tests check_f236c8fc8fb0_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文节选
第十八条（节选）　市、县（市、区）人民政府对影响居民住宅区消防安全的重大火灾隐患，应当制定整治方案，
制定文件
-/
def check_f236c8fc8fb0_18 : Rule := ⟨.formulate, "市、县（市、区）人民政府对影响居民住宅区消防安全的重大火灾隐患，", "整治方案"⟩
theorem rule_f236c8fc8fb0_18 (e : Evidence) :
    review check_f236c8fc8fb0_18 e = .missing ↔ gap check_f236c8fc8fb0_18 e :=
  gap_iff check_f236c8fc8fb0_18 e
example : tests check_f236c8fc8fb0_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第六条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_731e89f3927c_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_731e89f3927c_6 (e : Evidence) :
    review check_731e89f3927c_6 e = .missing ↔ gap check_731e89f3927c_6 e :=
  gap_iff check_731e89f3927c_6 e
example : tests check_731e89f3927c_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第十九条（节选）　市、县（市、区）精神文明建设指导委员会办事机构应当将文明行为促进工作纳入文明村镇、文明单位、文明家庭、文明校园测评体系。
纳入或列入事项
-/
def check_731e89f3927c_19 : Rule := ⟨.includeIn "文明村镇、文明单位、文明家庭、文明校园测评体系", "市、县（市、区）精神文明建设指导委员会办事机构", "文明行为促进工作"⟩
theorem rule_731e89f3927c_19 (e : Evidence) :
    review check_731e89f3927c_19 e = .missing ↔ gap check_731e89f3927c_19 e :=
  gap_iff check_731e89f3927c_19 e
example : tests check_731e89f3927c_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第三十二条（节选）　流域内县（市、区）人民政府应当建立部门联合执法检查机制，
建立或设立事项
-/
def check_9e1b5bf1216a_32 : Rule := ⟨.establish, "流域内县（市、区）人民政府", "部门联合执法检查机制"⟩
theorem rule_9e1b5bf1216a_32 (e : Evidence) :
    review check_9e1b5bf1216a_32 e = .missing ↔ gap check_9e1b5bf1216a_32 e :=
  gap_iff check_9e1b5bf1216a_32 e
example : tests check_9e1b5bf1216a_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第六条（节选）　教育行政部门、学校、幼儿园应当将电动自行车管理法律、法规和交通安全、消防安全等方面的知识纳入法治宣传教育内容。
纳入或列入事项
-/
def check_d2a646298fb4_6 : Rule := ⟨.includeIn "法治宣传教育内容", "教育行政部门、学校、幼儿园", "电动自行车管理法律、法规和交通安全、消防安全等方面的知识"⟩
theorem rule_d2a646298fb4_6 (e : Evidence) :
    review check_d2a646298fb4_6 e = .missing ↔ gap check_d2a646298fb4_6 e :=
  gap_iff check_d2a646298fb4_6 e
example : tests check_d2a646298fb4_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第二十三条（节选）　市、县（市、区）人民政府有关部门应当将电动自行车停放区域纳入城市道路相关建设规划，
纳入或列入事项
-/
def check_d2a646298fb4_23 : Rule := ⟨.includeIn "城市道路相关建设规划", "市、县（市、区）人民政府有关部门", "电动自行车停放区域"⟩
theorem rule_d2a646298fb4_23 (e : Evidence) :
    review check_d2a646298fb4_23 e = .missing ↔ gap check_d2a646298fb4_23 e :=
  gap_iff check_d2a646298fb4_23 e
example : tests check_d2a646298fb4_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第二十四条（节选）　城镇老旧小区改造应当将增建、改建电动自行车集中停放场所和集中充电设施纳入改造范围。
纳入或列入事项
-/
def check_d2a646298fb4_24 : Rule := ⟨.includeIn "改造范围", "城镇老旧小区改造", "增建、改建电动自行车集中停放场所和集中充电设施"⟩
theorem rule_d2a646298fb4_24 (e : Evidence) :
    review check_d2a646298fb4_24 e = .missing ↔ gap check_d2a646298fb4_24 e :=
  gap_iff check_d2a646298fb4_24 e
example : tests check_d2a646298fb4_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文节选
第五条（节选）　市、盐湖所在地的县（区）人民政府应当将盐湖保护纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_4e761cd0c6ec_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、盐湖所在地的县（区）人民政府", "盐湖保护"⟩
theorem rule_4e761cd0c6ec_5 (e : Evidence) :
    review check_4e761cd0c6ec_5 e = .missing ↔ gap check_4e761cd0c6ec_5 e :=
  gap_iff check_4e761cd0c6ec_5 e
example : tests check_4e761cd0c6ec_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第十三条（节选）　市、永济市人民政府应当将遗址保护工作纳入本级国民经济和社会发展、国土空间等相关规划。
纳入或列入事项
-/
def check_66cb47dcb11d_13 : Rule := ⟨.includeIn "本级国民经济和社会发展、国土空间等相关规划", "市、永济市人民政府", "遗址保护工作"⟩
theorem rule_66cb47dcb11d_13 (e : Evidence) :
    review check_66cb47dcb11d_13 e = .missing ↔ gap check_66cb47dcb11d_13 e :=
  gap_iff check_66cb47dcb11d_13 e
example : tests check_66cb47dcb11d_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
