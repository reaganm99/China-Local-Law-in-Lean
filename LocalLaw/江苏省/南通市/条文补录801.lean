import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第五条（节选）　市人才工作综合主管部门负责全市人才发展工作的统筹协调、业务指导和督促检查。
直接负责事项
-/
def check_dc288d5eb02b_5 : Rule := ⟨.direct, "市人才工作综合主管部门", "全市人才发展工作的统筹协调、业务指导和督促检查"⟩
theorem rule_dc288d5eb02b_5 (x : Record) :
    assess check_dc288d5eb02b_5 x = .missing ↔
      x.inScope check_dc288d5eb02b_5.office check_dc288d5eb02b_5.matter = .yes ∧
      allocation check_dc288d5eb02b_5 x = .yes ∧ x.performed check_dc288d5eb02b_5.office check_dc288d5eb02b_5.matter = .no :=
  missing_iff _ _
example : tests check_dc288d5eb02b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第五条（节选）　民政部门负责养老服务工作的统筹组织、督促指导和监督管理。
直接负责事项
-/
def check_0b0128ef2a8e_5 : Rule := ⟨.direct, "民政部门", "养老服务工作的统筹组织、督促指导和监督管理"⟩
theorem rule_0b0128ef2a8e_5 (x : Record) :
    assess check_0b0128ef2a8e_5 x = .missing ↔
      x.inScope check_0b0128ef2a8e_5.office check_0b0128ef2a8e_5.matter = .yes ∧
      allocation check_0b0128ef2a8e_5 x = .yes ∧ x.performed check_0b0128ef2a8e_5.office check_0b0128ef2a8e_5.matter = .no :=
  missing_iff _ _
example : tests check_0b0128ef2a8e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第五条（节选）　其他有关部门在各自职责范围内做好建筑垃圾污染防治的监督管理工作。
职责分工事项
-/
def check_3024b1473153_5 : Rule := ⟨.allocated, "其他有关部门", "做好建筑垃圾污染防治的监督管理工作"⟩
theorem rule_3024b1473153_5 (x : Record) :
    assess check_3024b1473153_5 x = .missing ↔
      x.inScope check_3024b1473153_5.office check_3024b1473153_5.matter = .yes ∧
      allocation check_3024b1473153_5 x = .yes ∧ x.performed check_3024b1473153_5.office check_3024b1473153_5.matter = .no :=
  missing_iff _ _
example : tests check_3024b1473153_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第三十条（节选）　自然资源和规划、生态环境、海事等部门应当按照各自职责加强建筑垃圾处理活动监督管理的相关工作。
职责分工事项
-/
def check_3024b1473153_30 : Rule := ⟨.allocated, "自然资源和规划、生态环境、海事等部门", "加强建筑垃圾处理活动监督管理的相关工作"⟩
theorem rule_3024b1473153_30 (x : Record) :
    assess check_3024b1473153_30 x = .missing ↔
      x.inScope check_3024b1473153_30.office check_3024b1473153_30.matter = .yes ∧
      allocation check_3024b1473153_30 x = .yes ∧ x.performed check_3024b1473153_30.office check_3024b1473153_30.matter = .no :=
  missing_iff _ _
example : tests check_3024b1473153_30 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第四条（节选）　市、县级住房和城乡建设部门负责本行政区域内房屋安全的统一指导和综合监督。
直接负责事项
-/
def check_e2a012d66b7d_4 : Rule := ⟨.direct, "市、县级住房和城乡建设部门", "本行政区域内房屋安全的统一指导和综合监督"⟩
theorem rule_e2a012d66b7d_4 (x : Record) :
    assess check_e2a012d66b7d_4 x = .missing ↔
      x.inScope check_e2a012d66b7d_4.office check_e2a012d66b7d_4.matter = .yes ∧
      allocation check_e2a012d66b7d_4 x = .yes ∧ x.performed check_e2a012d66b7d_4.office check_e2a012d66b7d_4.matter = .no :=
  missing_iff _ _
example : tests check_e2a012d66b7d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第六条（节选）　自然资源和规划部门负责停车场建设的用地保障和规划监督等工作。
直接负责事项
-/
def check_ce0b4a0c23b1_6 : Rule := ⟨.direct, "自然资源和规划部门", "停车场建设的用地保障和规划监督等工作"⟩
theorem rule_ce0b4a0c23b1_6 (x : Record) :
    assess check_ce0b4a0c23b1_6 x = .missing ↔
      x.inScope check_ce0b4a0c23b1_6.office check_ce0b4a0c23b1_6.matter = .yes ∧
      allocation check_ce0b4a0c23b1_6 x = .yes ∧ x.performed check_ce0b4a0c23b1_6.office check_ce0b4a0c23b1_6.matter = .no :=
  missing_iff _ _
example : tests check_ce0b4a0c23b1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南通市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
原文节选
第三条（节选）　公安、应急管理、市场监督管理、城市管理、生态环境、住房和城乡建设、交通运输、教育、民政、财政、数据、邮政管理等部门应当按照各自职责，做好烟花爆竹燃放管理以及宣传等相关工作。
职责分工事项
-/
def check_c4bf616964bd_3 : Rule := ⟨.allocated, "公安、应急管理、市场监督管理、城市管理、生态环境、住房和城乡建设、交通运输、教育、民政、财政、数据、邮政管理等部门", "做好烟花爆竹燃放管理以及宣传等相关工作"⟩
theorem rule_c4bf616964bd_3 (x : Record) :
    assess check_c4bf616964bd_3 x = .missing ↔
      x.inScope check_c4bf616964bd_3.office check_c4bf616964bd_3.matter = .yes ∧
      allocation check_c4bf616964bd_3 x = .yes ∧ x.performed check_c4bf616964bd_3.office check_c4bf616964bd_3.matter = .no :=
  missing_iff _ _
example : tests check_c4bf616964bd_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文节选
第三条（节选）　市生态环境部门负责指导全市生态环境损害赔偿工作。
直接负责事项
-/
def check_7e454b7ad512_3 : Rule := ⟨.direct, "市生态环境部门", "指导全市生态环境损害赔偿工作"⟩
theorem rule_7e454b7ad512_3 (x : Record) :
    assess check_7e454b7ad512_3 x = .missing ↔
      x.inScope check_7e454b7ad512_3.office check_7e454b7ad512_3.matter = .yes ∧
      allocation check_7e454b7ad512_3 x = .yes ∧ x.performed check_7e454b7ad512_3.office check_7e454b7ad512_3.matter = .no :=
  missing_iff _ _
example : tests check_7e454b7ad512_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
原文节选
第四条（节选）　生态环境主管部门负责畜禽养殖污染防治的统一监督管理。
直接负责事项
-/
def check_e4888f7058ec_4 : Rule := ⟨.direct, "生态环境主管部门", "畜禽养殖污染防治的统一监督管理"⟩
theorem rule_e4888f7058ec_4 (x : Record) :
    assess check_e4888f7058ec_4 x = .missing ↔
      x.inScope check_e4888f7058ec_4.office check_e4888f7058ec_4.matter = .yes ∧
      allocation check_e4888f7058ec_4 x = .yes ∧ x.performed check_e4888f7058ec_4.office check_e4888f7058ec_4.matter = .no :=
  missing_iff _ _
example : tests check_e4888f7058ec_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第五条（节选）　其他有关部门按照各自职责，共同做好知识产权促进和保护工作。
职责分工事项
-/
def check_6d630212b1b1_5 : Rule := ⟨.allocated, "其他有关部门", "共同做好知识产权促进和保护工作"⟩
theorem rule_6d630212b1b1_5 (x : Record) :
    assess check_6d630212b1b1_5 x = .missing ↔
      x.inScope check_6d630212b1b1_5.office check_6d630212b1b1_5.matter = .yes ∧
      allocation check_6d630212b1b1_5 x = .yes ∧ x.performed check_6d630212b1b1_5.office check_6d630212b1b1_5.matter = .no :=
  missing_iff _ _
example : tests check_6d630212b1b1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第四十四条（节选）　市场监督管理（知识产权）部门负责协调知识产权评议工作。
直接负责事项
-/
def check_6d630212b1b1_44 : Rule := ⟨.direct, "市场监督管理（知识产权）部门", "协调知识产权评议工作"⟩
theorem rule_6d630212b1b1_44 (x : Record) :
    assess check_6d630212b1b1_44 x = .missing ↔
      x.inScope check_6d630212b1b1_44.office check_6d630212b1b1_44.matter = .yes ∧
      allocation check_6d630212b1b1_44 x = .yes ∧ x.performed check_6d630212b1b1_44.office check_6d630212b1b1_44.matter = .no :=
  missing_iff _ _
example : tests check_6d630212b1b1_44 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第五条（节选）　市、县（市、区）科技行政主管部门负责本行政区域内科技创新促进活动的统筹协调、服务保障和管理监督。
直接负责事项
-/
def check_84f95c50e780_5 : Rule := ⟨.direct, "市、县（市、区）科技行政主管部门", "本行政区域内科技创新促进活动的统筹协调、服务保障和管理监督"⟩
theorem rule_84f95c50e780_5 (x : Record) :
    assess check_84f95c50e780_5 x = .missing ↔
      x.inScope check_84f95c50e780_5.office check_84f95c50e780_5.matter = .yes ∧
      allocation check_84f95c50e780_5 x = .yes ∧ x.performed check_84f95c50e780_5.office check_84f95c50e780_5.matter = .no :=
  missing_iff _ _
example : tests check_84f95c50e780_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文节选
第三条（节选）　市、县级食品安全监督管理部门负责本行政区域内网络餐饮服务食品安全监督管理工作。
直接负责事项
-/
def check_c4a38278fade_3 : Rule := ⟨.direct, "市、县级食品安全监督管理部门", "本行政区域内网络餐饮服务食品安全监督管理工作"⟩
theorem rule_c4a38278fade_3 (x : Record) :
    assess check_c4a38278fade_3 x = .missing ↔
      x.inScope check_c4a38278fade_3.office check_c4a38278fade_3.matter = .yes ∧
      allocation check_c4a38278fade_3 x = .yes ∧ x.performed check_c4a38278fade_3.office check_c4a38278fade_3.matter = .no :=
  missing_iff _ _
example : tests check_c4a38278fade_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第六条（节选）　住房和城乡建设主管部门负责轨道交通建设的监督管理工作。
直接负责事项
-/
def check_512384e65fdf_6 : Rule := ⟨.direct, "住房和城乡建设主管部门", "轨道交通建设的监督管理工作"⟩
theorem rule_512384e65fdf_6 (x : Record) :
    assess check_512384e65fdf_6 x = .missing ↔
      x.inScope check_512384e65fdf_6.office check_512384e65fdf_6.matter = .yes ∧
      allocation check_512384e65fdf_6 x = .yes ∧ x.performed check_512384e65fdf_6.office check_512384e65fdf_6.matter = .no :=
  missing_iff _ _
example : tests check_512384e65fdf_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
