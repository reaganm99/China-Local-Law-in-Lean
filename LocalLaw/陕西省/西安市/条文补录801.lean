import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第六条（节选）　资源规划主管部门负责历史城区、历史文化街区、历史地段、历史文化名镇、名村、历史建筑等的保护和规划管理工作。
直接负责事项
-/
def check_d27836e9ba4b_6 : Rule := ⟨.direct, "资源规划主管部门", "历史城区、历史文化街区、历史地段、历史文化名镇、名村、历史建筑等的保护和规划管理工作"⟩
theorem rule_d27836e9ba4b_6 (x : Record) :
    assess check_d27836e9ba4b_6 x = .missing ↔
      x.inScope check_d27836e9ba4b_6.office check_d27836e9ba4b_6.matter = .yes ∧
      allocation check_d27836e9ba4b_6 x = .yes ∧ x.performed check_d27836e9ba4b_6.office check_d27836e9ba4b_6.matter = .no :=
  missing_iff _ _
example : tests check_d27836e9ba4b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第九条（节选）　文化旅游、资源规划、住建等有关部门应当在各自职责范围内做好学校的安全监督管理工作。
职责分工事项
-/
def check_143a44566586_9 : Rule := ⟨.allocated, "文化旅游、资源规划、住建等有关部门", "做好学校的安全监督管理工作"⟩
theorem rule_143a44566586_9 (x : Record) :
    assess check_143a44566586_9 x = .missing ↔
      x.inScope check_143a44566586_9.office check_143a44566586_9.matter = .yes ∧
      allocation check_143a44566586_9 x = .yes ∧ x.performed check_143a44566586_9.office check_143a44566586_9.matter = .no :=
  missing_iff _ _
example : tests check_143a44566586_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第五条（节选）　工商、公安、文化、卫生计生、价格、环保、税务等行政管理部门按照各自职责协同做好有关管理工作。
职责分工事项
-/
def check_70f79fc066e5_5 : Rule := ⟨.allocated, "工商、公安、文化、卫生计生、价格、环保、税务等行政管理部门", "协同做好有关管理工作"⟩
theorem rule_70f79fc066e5_5 (x : Record) :
    assess check_70f79fc066e5_5 x = .missing ↔
      x.inScope check_70f79fc066e5_5.office check_70f79fc066e5_5.matter = .yes ∧
      allocation check_70f79fc066e5_5 x = .yes ∧ x.performed check_70f79fc066e5_5.office check_70f79fc066e5_5.matter = .no :=
  missing_iff _ _
example : tests check_70f79fc066e5_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第六条（节选）　市交通运输主管部门负责本市公共汽车客运管理工作。
直接负责事项
-/
def check_deb1de553f84_6 : Rule := ⟨.direct, "市交通运输主管部门", "本市公共汽车客运管理工作"⟩
theorem rule_deb1de553f84_6 (x : Record) :
    assess check_deb1de553f84_6 x = .missing ↔
      x.inScope check_deb1de553f84_6.office check_deb1de553f84_6.matter = .yes ∧
      allocation check_deb1de553f84_6 x = .yes ∧ x.performed check_deb1de553f84_6.office check_deb1de553f84_6.matter = .no :=
  missing_iff _ _
example : tests check_deb1de553f84_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第二十五条（节选）　阎良区、临潼区、高陵区、鄠邑区、周至县、蓝田县交通运输主管部门负责授予首末站和线路走向均在本区县范围内的公共汽车线路运营权。
直接负责事项
-/
def check_deb1de553f84_25 : Rule := ⟨.direct, "阎良区、临潼区、高陵区、鄠邑区、周至县、蓝田县交通运输主管部门", "授予首末站和线路走向均在本区县范围内的公共汽车线路运营权"⟩
theorem rule_deb1de553f84_25 (x : Record) :
    assess check_deb1de553f84_25 x = .missing ↔
      x.inScope check_deb1de553f84_25.office check_deb1de553f84_25.matter = .yes ∧
      allocation check_deb1de553f84_25 x = .yes ∧ x.performed check_deb1de553f84_25.office check_deb1de553f84_25.matter = .no :=
  missing_iff _ _
example : tests check_deb1de553f84_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第五条（节选）　区、县林业、城市管理部门按照各自职责做好本辖区的古树名木保护工作。
职责分工事项
-/
def check_61d81efdf0f2_5 : Rule := ⟨.allocated, "区、县林业、城市管理部门", "做好本辖区的古树名木保护工作"⟩
theorem rule_61d81efdf0f2_5 (x : Record) :
    assess check_61d81efdf0f2_5 x = .missing ↔
      x.inScope check_61d81efdf0f2_5.office check_61d81efdf0f2_5.matter = .yes ∧
      allocation check_61d81efdf0f2_5 x = .yes ∧ x.performed check_61d81efdf0f2_5.office check_61d81efdf0f2_5.matter = .no :=
  missing_iff _ _
example : tests check_61d81efdf0f2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第七条（节选）　区县文物行政部门负责本辖区内遗址的保护管理工作。
直接负责事项
-/
def check_ae25c5f531da_7 : Rule := ⟨.direct, "区县文物行政部门", "本辖区内遗址的保护管理工作"⟩
theorem rule_ae25c5f531da_7 (x : Record) :
    assess check_ae25c5f531da_7 x = .missing ↔
      x.inScope check_ae25c5f531da_7.office check_ae25c5f531da_7.matter = .yes ∧
      allocation check_ae25c5f531da_7 x = .yes ∧ x.performed check_ae25c5f531da_7.office check_ae25c5f531da_7.matter = .no :=
  missing_iff _ _
example : tests check_ae25c5f531da_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第三条（节选）　发改、财政、住建、城管等部门应当按照各自职责，配合资源规划主管部门做好土地储备工作。
职责分工事项
-/
def check_24c136789d16_3 : Rule := ⟨.allocated, "发改、财政、住建、城管等部门", "配合资源规划主管部门做好土地储备工作"⟩
theorem rule_24c136789d16_3 (x : Record) :
    assess check_24c136789d16_3 x = .missing ↔
      x.inScope check_24c136789d16_3.office check_24c136789d16_3.matter = .yes ∧
      allocation check_24c136789d16_3 x = .yes ∧ x.performed check_24c136789d16_3.office check_24c136789d16_3.matter = .no :=
  missing_iff _ _
example : tests check_24c136789d16_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第六十四条（节选）　常务委员会法制工作委员会负责市地方性法规的汇编、出版和译本的审定。
直接负责事项
-/
def check_3c64ec771c33_64 : Rule := ⟨.direct, "常务委员会法制工作委员会", "市地方性法规的汇编、出版和译本的审定"⟩
theorem rule_3c64ec771c33_64 (x : Record) :
    assess check_3c64ec771c33_64 x = .missing ↔
      x.inScope check_3c64ec771c33_64.office check_3c64ec771c33_64.matter = .yes ∧
      allocation check_3c64ec771c33_64 x = .yes ∧ x.performed check_3c64ec771c33_64.office check_3c64ec771c33_64.matter = .no :=
  missing_iff _ _
example : tests check_3c64ec771c33_64 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第六条（节选）　市建设行政管理部门负责本市城乡建设档案管理工作。
直接负责事项
-/
def check_9c186aef0df5_6 : Rule := ⟨.direct, "市建设行政管理部门", "本市城乡建设档案管理工作"⟩
theorem rule_9c186aef0df5_6 (x : Record) :
    assess check_9c186aef0df5_6 x = .missing ↔
      x.inScope check_9c186aef0df5_6.office check_9c186aef0df5_6.matter = .yes ∧
      allocation check_9c186aef0df5_6 x = .yes ∧ x.performed check_9c186aef0df5_6.office check_9c186aef0df5_6.matter = .no :=
  missing_iff _ _
example : tests check_9c186aef0df5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第四条（节选）　市规划行政管理部门负责本市行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_c9ea1e6622f2_4 : Rule := ⟨.direct, "市规划行政管理部门", "本市行政区域内的城乡规划管理工作"⟩
theorem rule_c9ea1e6622f2_4 (x : Record) :
    assess check_c9ea1e6622f2_4 x = .missing ↔
      x.inScope check_c9ea1e6622f2_4.office check_c9ea1e6622f2_4.matter = .yes ∧
      allocation check_c9ea1e6622f2_4 x = .yes ∧ x.performed check_c9ea1e6622f2_4.office check_c9ea1e6622f2_4.matter = .no :=
  missing_iff _ _
example : tests check_c9ea1e6622f2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第五十二条（节选）　村民委员会负责组织村庄规划的实施。
直接负责事项
-/
def check_c9ea1e6622f2_52 : Rule := ⟨.direct, "村民委员会", "组织村庄规划的实施"⟩
theorem rule_c9ea1e6622f2_52 (x : Record) :
    assess check_c9ea1e6622f2_52 x = .missing ↔
      x.inScope check_c9ea1e6622f2_52.office check_c9ea1e6622f2_52.matter = .yes ∧
      allocation check_c9ea1e6622f2_52 x = .yes ∧ x.performed check_c9ea1e6622f2_52.office check_c9ea1e6622f2_52.matter = .no :=
  missing_iff _ _
example : tests check_c9ea1e6622f2_52 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第四条（节选）　市水行政主管部门负责本行政区域内城市供水用水的行政管理和监督工作。
直接负责事项
-/
def check_ae05c865e4a8_4 : Rule := ⟨.direct, "市水行政主管部门", "本行政区域内城市供水用水的行政管理和监督工作"⟩
theorem rule_ae05c865e4a8_4 (x : Record) :
    assess check_ae05c865e4a8_4 x = .missing ↔
      x.inScope check_ae05c865e4a8_4.office check_ae05c865e4a8_4.matter = .yes ∧
      allocation check_ae05c865e4a8_4 x = .yes ∧ x.performed check_ae05c865e4a8_4.office check_ae05c865e4a8_4.matter = .no :=
  missing_iff _ _
example : tests check_ae05c865e4a8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第六条（节选）　区县住房建设行政主管部门负责辖区内综合管廊建设、运营的监督管理。
直接负责事项
-/
def check_917b78c19c03_6 : Rule := ⟨.direct, "区县住房建设行政主管部门", "辖区内综合管廊建设、运营的监督管理"⟩
theorem rule_917b78c19c03_6 (x : Record) :
    assess check_917b78c19c03_6 x = .missing ↔
      x.inScope check_917b78c19c03_6.office check_917b78c19c03_6.matter = .yes ∧
      allocation check_917b78c19c03_6 x = .yes ∧ x.performed check_917b78c19c03_6.office check_917b78c19c03_6.matter = .no :=
  missing_iff _ _
example : tests check_917b78c19c03_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第四条（节选）　区县城市管理部门负责本辖区内的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_1ea097c8c981_4 : Rule := ⟨.direct, "区县城市管理部门", "本辖区内的城市市容和环境卫生管理工作"⟩
theorem rule_1ea097c8c981_4 (x : Record) :
    assess check_1ea097c8c981_4 x = .missing ↔
      x.inScope check_1ea097c8c981_4.office check_1ea097c8c981_4.matter = .yes ∧
      allocation check_1ea097c8c981_4 x = .yes ∧ x.performed check_1ea097c8c981_4.office check_1ea097c8c981_4.matter = .no :=
  missing_iff _ _
example : tests check_1ea097c8c981_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第五条（节选）　规划、国土资源、工商、价格、公安等行政管理部门在各自职责范围内，协同房屋行政主管部门做好房屋租赁管理工作。
职责分工事项
-/
def check_43c3ff0b4ddb_5 : Rule := ⟨.allocated, "规划、国土资源、工商、价格、公安等行政管理部门", "协同房屋行政主管部门做好房屋租赁管理工作"⟩
theorem rule_43c3ff0b4ddb_5 (x : Record) :
    assess check_43c3ff0b4ddb_5 x = .missing ↔
      x.inScope check_43c3ff0b4ddb_5.office check_43c3ff0b4ddb_5.matter = .yes ∧
      allocation check_43c3ff0b4ddb_5 x = .yes ∧ x.performed check_43c3ff0b4ddb_5.office check_43c3ff0b4ddb_5.matter = .no :=
  missing_iff _ _
example : tests check_43c3ff0b4ddb_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第二十五条（节选）　水行政主管部门、城市污水处理行政主管部门、生态环境主管部门应当按照各自职责加强对城市污水集中处理单位和有污水处理设施的排水户污水处理情况的监督检查。
职责分工事项
-/
def check_c71cad8116bb_25 : Rule := ⟨.allocated, "水行政主管部门、城市污水处理行政主管部门、生态环境主管部门", "加强对城市污水集中处理单位和有污水处理设施的排水户污水处理情况的监督检查"⟩
theorem rule_c71cad8116bb_25 (x : Record) :
    assess check_c71cad8116bb_25 x = .missing ↔
      x.inScope check_c71cad8116bb_25.office check_c71cad8116bb_25.matter = .yes ∧
      allocation check_c71cad8116bb_25 x = .yes ∧ x.performed check_c71cad8116bb_25.office check_c71cad8116bb_25.matter = .no :=
  missing_iff _ _
example : tests check_c71cad8116bb_25 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第四条（节选）　区、县生态环境行政主管部门负责辖区内城市饮用水源污染防治的监督管理。
直接负责事项
-/
def check_db0e6432d667_4 : Rule := ⟨.direct, "区、县生态环境行政主管部门", "辖区内城市饮用水源污染防治的监督管理"⟩
theorem rule_db0e6432d667_4 (x : Record) :
    assess check_db0e6432d667_4 x = .missing ↔
      x.inScope check_db0e6432d667_4.office check_db0e6432d667_4.matter = .yes ∧
      allocation check_db0e6432d667_4 x = .yes ∧ x.performed check_db0e6432d667_4.office check_db0e6432d667_4.matter = .no :=
  missing_iff _ _
example : tests check_db0e6432d667_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第六条（节选）　区县工业信息行政部门负责本辖区工业节能的监督管理工作。
直接负责事项
-/
def check_a705fd01a9b7_6 : Rule := ⟨.direct, "区县工业信息行政部门", "本辖区工业节能的监督管理工作"⟩
theorem rule_a705fd01a9b7_6 (x : Record) :
    assess check_a705fd01a9b7_6 x = .missing ↔
      x.inScope check_a705fd01a9b7_6.office check_a705fd01a9b7_6.matter = .yes ∧
      allocation check_a705fd01a9b7_6 x = .yes ∧ x.performed check_a705fd01a9b7_6.office check_a705fd01a9b7_6.matter = .no :=
  missing_iff _ _
example : tests check_a705fd01a9b7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第三条（节选）　公安、资源规划、发改、交通、住建、水行政、生态环境等部门按照各自职责，做好建筑垃圾管理的相关工作。
职责分工事项
-/
def check_d115a318d2bd_3 : Rule := ⟨.allocated, "公安、资源规划、发改、交通、住建、水行政、生态环境等部门", "做好建筑垃圾管理的相关工作"⟩
theorem rule_d115a318d2bd_3 (x : Record) :
    assess check_d115a318d2bd_3 x = .missing ↔
      x.inScope check_d115a318d2bd_3.office check_d115a318d2bd_3.matter = .yes ∧
      allocation check_d115a318d2bd_3 x = .yes ∧ x.performed check_d115a318d2bd_3.office check_d115a318d2bd_3.matter = .no :=
  missing_iff _ _
example : tests check_d115a318d2bd_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第四十五条（节选）　市城市管理部门负责建立健全建筑垃圾管理信息共享平台。
直接负责事项
-/
def check_d115a318d2bd_45 : Rule := ⟨.direct, "市城市管理部门", "建立健全建筑垃圾管理信息共享平台"⟩
theorem rule_d115a318d2bd_45 (x : Record) :
    assess check_d115a318d2bd_45 x = .missing ↔
      x.inScope check_d115a318d2bd_45.office check_d115a318d2bd_45.matter = .yes ∧
      allocation check_d115a318d2bd_45 x = .yes ∧ x.performed check_d115a318d2bd_45.office check_d115a318d2bd_45.matter = .no :=
  missing_iff _ _
example : tests check_d115a318d2bd_45 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第四条（节选）　区县住房建设行政主管部门负责本辖区建筑装饰装修活动的监督管理。
直接负责事项
-/
def check_f4013dba9c85_4 : Rule := ⟨.direct, "区县住房建设行政主管部门", "本辖区建筑装饰装修活动的监督管理"⟩
theorem rule_f4013dba9c85_4 (x : Record) :
    assess check_f4013dba9c85_4 x = .missing ↔
      x.inScope check_f4013dba9c85_4.office check_f4013dba9c85_4.matter = .yes ∧
      allocation check_f4013dba9c85_4 x = .yes ∧ x.performed check_f4013dba9c85_4.office check_f4013dba9c85_4.matter = .no :=
  missing_iff _ _
example : tests check_f4013dba9c85_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第五条（节选）　区县住房建设行政主管部门负责本辖区建设工程勘察、设计活动的监督管理。
直接负责事项
-/
def check_09679902a487_5 : Rule := ⟨.direct, "区县住房建设行政主管部门", "本辖区建设工程勘察、设计活动的监督管理"⟩
theorem rule_09679902a487_5 (x : Record) :
    assess check_09679902a487_5 x = .missing ↔
      x.inScope check_09679902a487_5.office check_09679902a487_5.matter = .yes ∧
      allocation check_09679902a487_5 x = .yes ∧ x.performed check_09679902a487_5.office check_09679902a487_5.matter = .no :=
  missing_iff _ _
example : tests check_09679902a487_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第十八条（节选）　住房建设行政主管部门负责建筑工地扬尘污染防治的管理工作。
直接负责事项
-/
def check_725e4391ea74_18 : Rule := ⟨.direct, "住房建设行政主管部门", "建筑工地扬尘污染防治的管理工作"⟩
theorem rule_725e4391ea74_18 (x : Record) :
    assess check_725e4391ea74_18 x = .missing ↔
      x.inScope check_725e4391ea74_18.office check_725e4391ea74_18.matter = .yes ∧
      allocation check_725e4391ea74_18 x = .yes ∧ x.performed check_725e4391ea74_18.office check_725e4391ea74_18.matter = .no :=
  missing_iff _ _
example : tests check_725e4391ea74_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第二十二条（节选）　水行政主管部门负责水利工程设施建设、维修和养护扬尘污染防治的管理工作。
直接负责事项
-/
def check_725e4391ea74_22 : Rule := ⟨.direct, "水行政主管部门", "水利工程设施建设、维修和养护扬尘污染防治的管理工作"⟩
theorem rule_725e4391ea74_22 (x : Record) :
    assess check_725e4391ea74_22 x = .missing ↔
      x.inScope check_725e4391ea74_22.office check_725e4391ea74_22.matter = .yes ∧
      allocation check_725e4391ea74_22 x = .yes ∧ x.performed check_725e4391ea74_22.office check_725e4391ea74_22.matter = .no :=
  missing_iff _ _
example : tests check_725e4391ea74_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第二十六条（节选）　城市管理综合执法主管部门负责对建筑物、构筑物拆除施工扬尘污染防治的管理工作。
直接负责事项
-/
def check_725e4391ea74_26 : Rule := ⟨.direct, "城市管理综合执法主管部门", "对建筑物、构筑物拆除施工扬尘污染防治的管理工作"⟩
theorem rule_725e4391ea74_26 (x : Record) :
    assess check_725e4391ea74_26 x = .missing ↔
      x.inScope check_725e4391ea74_26.office check_725e4391ea74_26.matter = .yes ∧
      allocation check_725e4391ea74_26 x = .yes ∧ x.performed check_725e4391ea74_26.office check_725e4391ea74_26.matter = .no :=
  missing_iff _ _
example : tests check_725e4391ea74_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第三十三条（节选）　生态环境主管部门负责企、事业单位物料堆场、露天仓库扬尘污染防治的管理工作。
直接负责事项
-/
def check_725e4391ea74_33 : Rule := ⟨.direct, "生态环境主管部门", "企、事业单位物料堆场、露天仓库扬尘污染防治的管理工作"⟩
theorem rule_725e4391ea74_33 (x : Record) :
    assess check_725e4391ea74_33 x = .missing ↔
      x.inScope check_725e4391ea74_33.office check_725e4391ea74_33.matter = .yes ∧
      allocation check_725e4391ea74_33 x = .yes ∧ x.performed check_725e4391ea74_33.office check_725e4391ea74_33.matter = .no :=
  missing_iff _ _
example : tests check_725e4391ea74_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第三十七条（节选）　资源规划主管部门负责矿产资源开采、矿山环境治理项目扬尘污染防治的管理工作。
直接负责事项
-/
def check_725e4391ea74_37 : Rule := ⟨.direct, "资源规划主管部门", "矿产资源开采、矿山环境治理项目扬尘污染防治的管理工作"⟩
theorem rule_725e4391ea74_37 (x : Record) :
    assess check_725e4391ea74_37 x = .missing ↔
      x.inScope check_725e4391ea74_37.office check_725e4391ea74_37.matter = .yes ∧
      allocation check_725e4391ea74_37 x = .yes ∧ x.performed check_725e4391ea74_37.office check_725e4391ea74_37.matter = .no :=
  missing_iff _ _
example : tests check_725e4391ea74_37 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第六条（节选）　市、区、县人民政府负责经济体制、行政管理体制、文化体制和社会管理体制方面的改革创新。
直接负责事项
-/
def check_9d14d03d1de7_6 : Rule := ⟨.direct, "市、区、县人民政府", "经济体制、行政管理体制、文化体制和社会管理体制方面的改革创新"⟩
theorem rule_9d14d03d1de7_6 (x : Record) :
    assess check_9d14d03d1de7_6 x = .missing ↔
      x.inScope check_9d14d03d1de7_6.office check_9d14d03d1de7_6.matter = .yes ∧
      allocation check_9d14d03d1de7_6 x = .yes ∧ x.performed check_9d14d03d1de7_6.office check_9d14d03d1de7_6.matter = .no :=
  missing_iff _ _
example : tests check_9d14d03d1de7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第五条（节选）　开发区管理委员会负责开发区范围内文明行为促进工作。
直接负责事项
-/
def check_b941546247ee_5 : Rule := ⟨.direct, "开发区管理委员会", "开发区范围内文明行为促进工作"⟩
theorem rule_b941546247ee_5 (x : Record) :
    assess check_b941546247ee_5 x = .missing ↔
      x.inScope check_b941546247ee_5.office check_b941546247ee_5.matter = .yes ∧
      allocation check_b941546247ee_5 x = .yes ∧ x.performed check_b941546247ee_5.office check_b941546247ee_5.matter = .no :=
  missing_iff _ _
example : tests check_b941546247ee_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第五条（节选）　其他有关部门应当按照各自职责，做好旅游业发展的相关工作。
职责分工事项
-/
def check_14146639e4df_5 : Rule := ⟨.allocated, "其他有关部门", "做好旅游业发展的相关工作"⟩
theorem rule_14146639e4df_5 (x : Record) :
    assess check_14146639e4df_5 x = .missing ↔
      x.inScope check_14146639e4df_5.office check_14146639e4df_5.matter = .yes ∧
      allocation check_14146639e4df_5 x = .yes ∧ x.performed check_14146639e4df_5.office check_14146639e4df_5.matter = .no :=
  missing_iff _ _
example : tests check_14146639e4df_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第六条（节选）　公安、住建、资源规划、城管、市场监管、发改、财政、大数据、消防救援、税务、人防等部门按照各自职责，做好停车管理相关工作。
职责分工事项
-/
def check_e298ba20766e_6 : Rule := ⟨.allocated, "公安、住建、资源规划、城管、市场监管、发改、财政、大数据、消防救援、税务、人防等部门", "做好停车管理相关工作"⟩
theorem rule_e298ba20766e_6 (x : Record) :
    assess check_e298ba20766e_6 x = .missing ↔
      x.inScope check_e298ba20766e_6.office check_e298ba20766e_6.matter = .yes ∧
      allocation check_e298ba20766e_6 x = .yes ∧ x.performed check_e298ba20766e_6.office check_e298ba20766e_6.matter = .no :=
  missing_iff _ _
example : tests check_e298ba20766e_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第七条（节选）　区县生态环境主管部门负责辖区内机动车和非道路移动机械排气污染防治的监督管理。
直接负责事项
-/
def check_ae33cec9d551_7 : Rule := ⟨.direct, "区县生态环境主管部门", "辖区内机动车和非道路移动机械排气污染防治的监督管理"⟩
theorem rule_ae33cec9d551_7 (x : Record) :
    assess check_ae33cec9d551_7 x = .missing ↔
      x.inScope check_ae33cec9d551_7.office check_ae33cec9d551_7.matter = .yes ∧
      allocation check_ae33cec9d551_7 x = .yes ∧ x.performed check_ae33cec9d551_7.office check_ae33cec9d551_7.matter = .no :=
  missing_iff _ _
example : tests check_ae33cec9d551_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第四条（节选）　市住房建设行政主管部门负责本市村镇建设的监督和指导工作。
直接负责事项
-/
def check_d93acc19c5bc_4 : Rule := ⟨.direct, "市住房建设行政主管部门", "本市村镇建设的监督和指导工作"⟩
theorem rule_d93acc19c5bc_4 (x : Record) :
    assess check_d93acc19c5bc_4 x = .missing ↔
      x.inScope check_d93acc19c5bc_4.office check_d93acc19c5bc_4.matter = .yes ∧
      allocation check_d93acc19c5bc_4 x = .yes ∧ x.performed check_d93acc19c5bc_4.office check_d93acc19c5bc_4.matter = .no :=
  missing_iff _ _
example : tests check_d93acc19c5bc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第五条（节选）　市、区、县气象主管机构负责本行政区域内灾害性天气的监测、预报、预警及人工影响天气作业、雷电灾害防御等管理工作。
直接负责事项
-/
def check_d54a50f9525d_5 : Rule := ⟨.direct, "市、区、县气象主管机构", "本行政区域内灾害性天气的监测、预报、预警及人工影响天气作业、雷电灾害防御等管理工作"⟩
theorem rule_d54a50f9525d_5 (x : Record) :
    assess check_d54a50f9525d_5 x = .missing ↔
      x.inScope check_d54a50f9525d_5.office check_d54a50f9525d_5.matter = .yes ∧
      allocation check_d54a50f9525d_5 x = .yes ∧ x.performed check_d54a50f9525d_5.office check_d54a50f9525d_5.matter = .no :=
  missing_iff _ _
example : tests check_d54a50f9525d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第七条（节选）　公安、工商、人力资源和社会保障、民政、教育、建设、房管等有关行政管理部门应当在各自的职责范围内做好流动人口计划生育管理和服务工作。
职责分工事项
-/
def check_4c967de3368c_7 : Rule := ⟨.allocated, "公安、工商、人力资源和社会保障、民政、教育、建设、房管等有关行政管理部门", "做好流动人口计划生育管理和服务工作"⟩
theorem rule_4c967de3368c_7 (x : Record) :
    assess check_4c967de3368c_7 x = .missing ↔
      x.inScope check_4c967de3368c_7.office check_4c967de3368c_7.matter = .yes ∧
      allocation check_4c967de3368c_7 x = .yes ∧ x.performed check_4c967de3368c_7.office check_4c967de3368c_7.matter = .no :=
  missing_iff _ _
example : tests check_4c967de3368c_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第四条（节选）　区、县价格行政管理部门负责本辖区内涉案物品价格鉴证工作的监督管理。
直接负责事项
-/
def check_c82fa09f88f7_4 : Rule := ⟨.direct, "区、县价格行政管理部门", "本辖区内涉案物品价格鉴证工作的监督管理"⟩
theorem rule_c82fa09f88f7_4 (x : Record) :
    assess check_c82fa09f88f7_4 x = .missing ↔
      x.inScope check_c82fa09f88f7_4.office check_c82fa09f88f7_4.matter = .yes ∧
      allocation check_c82fa09f88f7_4 x = .yes ∧ x.performed check_c82fa09f88f7_4.office check_c82fa09f88f7_4.matter = .no :=
  missing_iff _ _
example : tests check_c82fa09f88f7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第五条（节选）　区县林业主管部门负责本辖区内湿地保护的监督管理工作。
直接负责事项
-/
def check_216763adea20_5 : Rule := ⟨.direct, "区县林业主管部门", "本辖区内湿地保护的监督管理工作"⟩
theorem rule_216763adea20_5 (x : Record) :
    assess check_216763adea20_5 x = .missing ↔
      x.inScope check_216763adea20_5.office check_216763adea20_5.matter = .yes ∧
      allocation check_216763adea20_5 x = .yes ∧ x.performed check_216763adea20_5.office check_216763adea20_5.matter = .no :=
  missing_iff _ _
example : tests check_216763adea20_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第四条（节选）　区县人民政府燃气行政主管部门和开发区管理委员会负责辖区内的燃气管理工作。
直接负责事项
-/
def check_4e370f67cd8c_4 : Rule := ⟨.direct, "区县人民政府燃气行政主管部门和开发区管理委员会", "辖区内的燃气管理工作"⟩
theorem rule_4e370f67cd8c_4 (x : Record) :
    assess check_4e370f67cd8c_4 x = .missing ↔
      x.inScope check_4e370f67cd8c_4.office check_4e370f67cd8c_4.matter = .yes ∧
      allocation check_4e370f67cd8c_4 x = .yes ∧ x.performed check_4e370f67cd8c_4.office check_4e370f67cd8c_4.matter = .no :=
  missing_iff _ _
example : tests check_4e370f67cd8c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第五条（节选）　发改、资源规划、城管、市场监管、公安、水行政、生态环境、民政、人防等相关部门应当按照各自职责，做好物业管理活动的相关监督管理工作。
职责分工事项
-/
def check_299bd6a0a564_5 : Rule := ⟨.allocated, "发改、资源规划、城管、市场监管、公安、水行政、生态环境、民政、人防等相关部门", "做好物业管理活动的相关监督管理工作"⟩
theorem rule_299bd6a0a564_5 (x : Record) :
    assess check_299bd6a0a564_5 x = .missing ↔
      x.inScope check_299bd6a0a564_5.office check_299bd6a0a564_5.matter = .yes ∧
      allocation check_299bd6a0a564_5 x = .yes ∧ x.performed check_299bd6a0a564_5.office check_299bd6a0a564_5.matter = .no :=
  missing_iff _ _
example : tests check_299bd6a0a564_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第七条（节选）　生态环境、农业、住建、商务、发改、资源规划、财政、市场监管、公安、交通、教育、文化旅游等行政管理部门按照各自职责分工，共同做好生活垃圾分类管理的相关工作。
职责分工事项
-/
def check_bd90f033091b_7 : Rule := ⟨.allocated, "生态环境、农业、住建、商务、发改、资源规划、财政、市场监管、公安、交通、教育、文化旅游等行政管理部门", "共同做好生活垃圾分类管理的相关工作"⟩
theorem rule_bd90f033091b_7 (x : Record) :
    assess check_bd90f033091b_7 x = .missing ↔
      x.inScope check_bd90f033091b_7.office check_bd90f033091b_7.matter = .yes ∧
      allocation check_bd90f033091b_7 x = .yes ∧ x.performed check_bd90f033091b_7.office check_bd90f033091b_7.matter = .no :=
  missing_iff _ _
example : tests check_bd90f033091b_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
原文节选
第六条（节选）　财政、电信、公安、交通、药监、民政、市政、电力、消防、人力资源和社会保障等有关部门应当按照各自职责，协助卫生计生行政部门做好社会急救医疗工作。
职责分工事项
-/
def check_c93f040a9dc9_6 : Rule := ⟨.allocated, "财政、电信、公安、交通、药监、民政、市政、电力、消防、人力资源和社会保障等有关部门", "协助卫生计生行政部门做好社会急救医疗工作"⟩
theorem rule_c93f040a9dc9_6 (x : Record) :
    assess check_c93f040a9dc9_6 x = .missing ↔
      x.inScope check_c93f040a9dc9_6.office check_c93f040a9dc9_6.matter = .yes ∧
      allocation check_c93f040a9dc9_6 x = .yes ∧ x.performed check_c93f040a9dc9_6.office check_c93f040a9dc9_6.matter = .no :=
  missing_iff _ _
example : tests check_c93f040a9dc9_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第四条（节选）　其他相关部门在各自的职责范围内，负责科技创新相关工作。
职责分工事项
-/
def check_545fe7bb1520_4 : Rule := ⟨.allocated, "其他相关部门", "负责科技创新相关工作"⟩
theorem rule_545fe7bb1520_4 (x : Record) :
    assess check_545fe7bb1520_4 x = .missing ↔
      x.inScope check_545fe7bb1520_4.office check_545fe7bb1520_4.matter = .yes ∧
      allocation check_545fe7bb1520_4 x = .yes ∧ x.performed check_545fe7bb1520_4.office check_545fe7bb1520_4.matter = .no :=
  missing_iff _ _
example : tests check_545fe7bb1520_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第四条（节选）　秦岭范围内的相关区县（以下简称相关区县）人民政府负责本辖区秦岭生态环境保护工作。
直接负责事项
-/
def check_d3c2dd0ec7f5_4 : Rule := ⟨.direct, "秦岭范围内的相关区县（以下简称相关区县）人民政府", "本辖区秦岭生态环境保护工作"⟩
theorem rule_d3c2dd0ec7f5_4 (x : Record) :
    assess check_d3c2dd0ec7f5_4 x = .missing ↔
      x.inScope check_d3c2dd0ec7f5_4.office check_d3c2dd0ec7f5_4.matter = .yes ∧
      allocation check_d3c2dd0ec7f5_4 x = .yes ∧ x.performed check_d3c2dd0ec7f5_4.office check_d3c2dd0ec7f5_4.matter = .no :=
  missing_iff _ _
example : tests check_d3c2dd0ec7f5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第十二条（节选）　财政、民族宗教、商务、工信、审计、气象、民政、公安、大数据、统计、科技、应急、市场监管、体育、文物等部门在各自职责范围内，共同做好秦岭生态环境保护工作。
职责分工事项
-/
def check_d3c2dd0ec7f5_12 : Rule := ⟨.allocated, "财政、民族宗教、商务、工信、审计、气象、民政、公安、大数据、统计、科技、应急、市场监管、体育、文物等部门", "共同做好秦岭生态环境保护工作"⟩
theorem rule_d3c2dd0ec7f5_12 (x : Record) :
    assess check_d3c2dd0ec7f5_12 x = .missing ↔
      x.inScope check_d3c2dd0ec7f5_12.office check_d3c2dd0ec7f5_12.matter = .yes ∧
      allocation check_d3c2dd0ec7f5_12 x = .yes ∧ x.performed check_d3c2dd0ec7f5_12.office check_d3c2dd0ec7f5_12.matter = .no :=
  missing_iff _ _
example : tests check_d3c2dd0ec7f5_12 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第五条（节选）　区、县财政部门负责本辖区内的税收保障工作。
直接负责事项
-/
def check_a364d2d0eba5_5 : Rule := ⟨.direct, "区、县财政部门", "本辖区内的税收保障工作"⟩
theorem rule_a364d2d0eba5_5 (x : Record) :
    assess check_a364d2d0eba5_5 x = .missing ↔
      x.inScope check_a364d2d0eba5_5.office check_a364d2d0eba5_5.matter = .yes ∧
      allocation check_a364d2d0eba5_5 x = .yes ∧ x.performed check_a364d2d0eba5_5.office check_a364d2d0eba5_5.matter = .no :=
  missing_iff _ _
example : tests check_a364d2d0eba5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第六条（节选）　市、区县人民政府水行政主管部门负责本行政区域内节约用水工作。
直接负责事项
-/
def check_4cd559c5f47e_6 : Rule := ⟨.direct, "市、区县人民政府水行政主管部门", "本行政区域内节约用水工作"⟩
theorem rule_4cd559c5f47e_6 (x : Record) :
    assess check_4cd559c5f47e_6 x = .missing ↔
      x.inScope check_4cd559c5f47e_6.office check_4cd559c5f47e_6.matter = .yes ∧
      allocation check_4cd559c5f47e_6 x = .yes ∧ x.performed check_4cd559c5f47e_6.office check_4cd559c5f47e_6.matter = .no :=
  missing_iff _ _
example : tests check_4cd559c5f47e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第四条（节选）　区县蔬菜行政管理部门负责辖区内蔬菜基地的保护和管理工作。
直接负责事项
-/
def check_3b62a3db8c7f_4 : Rule := ⟨.direct, "区县蔬菜行政管理部门", "辖区内蔬菜基地的保护和管理工作"⟩
theorem rule_3b62a3db8c7f_4 (x : Record) :
    assess check_3b62a3db8c7f_4 x = .missing ↔
      x.inScope check_3b62a3db8c7f_4.office check_3b62a3db8c7f_4.matter = .yes ∧
      allocation check_3b62a3db8c7f_4 x = .yes ∧ x.performed check_3b62a3db8c7f_4.office check_3b62a3db8c7f_4.matter = .no :=
  missing_iff _ _
example : tests check_3b62a3db8c7f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第四条（节选）　市公安机关交通管理部门负责本市行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_7a974c3dd5b4_4 : Rule := ⟨.direct, "市公安机关交通管理部门", "本市行政区域内的道路交通安全管理工作"⟩
theorem rule_7a974c3dd5b4_4 (x : Record) :
    assess check_7a974c3dd5b4_4 x = .missing ↔
      x.inScope check_7a974c3dd5b4_4.office check_7a974c3dd5b4_4.matter = .yes ∧
      allocation check_7a974c3dd5b4_4 x = .yes ∧ x.performed check_7a974c3dd5b4_4.office check_7a974c3dd5b4_4.matter = .no :=
  missing_iff _ _
example : tests check_7a974c3dd5b4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市销售燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284916dd081a
原文节选
第三条（节选）　安全生产监督管理部门负责销售燃放烟花爆竹的安全监督管理；
直接负责事项
-/
def check_f28e34783284_3 : Rule := ⟨.direct, "安全生产监督管理部门", "销售燃放烟花爆竹的安全监督管理"⟩
theorem rule_f28e34783284_3 (x : Record) :
    assess check_f28e34783284_3 x = .missing ↔
      x.inScope check_f28e34783284_3.office check_f28e34783284_3.matter = .yes ∧
      allocation check_f28e34783284_3 x = .yes ∧ x.performed check_f28e34783284_3.office check_f28e34783284_3.matter = .no :=
  missing_iff _ _
example : tests check_f28e34783284_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第三条（节选）　市政府负责编制市本级预算、决算草案和预算调整方案草案；
直接负责事项
-/
def check_e4794d8d1fb3_3 : Rule := ⟨.direct, "市政府", "编制市本级预算、决算草案和预算调整方案草案"⟩
theorem rule_e4794d8d1fb3_3 (x : Record) :
    assess check_e4794d8d1fb3_3 x = .missing ↔
      x.inScope check_e4794d8d1fb3_3.office check_e4794d8d1fb3_3.matter = .yes ∧
      allocation check_e4794d8d1fb3_3 x = .yes ∧ x.performed check_e4794d8d1fb3_3.office check_e4794d8d1fb3_3.matter = .no :=
  missing_iff _ _
example : tests check_e4794d8d1fb3_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西安市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
原文节选
第六条（节选）　市、区、县人民政府妇女儿童工作委员会负责组织、协调、指导、监督预防和制止家庭暴力的工作。
直接负责事项
-/
def check_0e210d04a60f_6 : Rule := ⟨.direct, "市、区、县人民政府妇女儿童工作委员会", "组织、协调、指导、监督预防和制止家庭暴力的工作"⟩
theorem rule_0e210d04a60f_6 (x : Record) :
    assess check_0e210d04a60f_6 x = .missing ↔
      x.inScope check_0e210d04a60f_6.office check_0e210d04a60f_6.matter = .yes ∧
      allocation check_0e210d04a60f_6 x = .yes ∧ x.performed check_0e210d04a60f_6.office check_0e210d04a60f_6.matter = .no :=
  missing_iff _ _
example : tests check_0e210d04a60f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
