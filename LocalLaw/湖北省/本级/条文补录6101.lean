import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第二条（节选）　本条例所称企业国有资产（以下称国有资产），是指各级人民政府对企业各种形式的出资所形成的权益，主要包括：（一）各级人民政府出资的国有独资企业、国有独资公司、国有资本控股公司、国有资本参股公司中的国有资产；（二）按照《中华人民共和国公务员法》管理的行政单位、参照《中华人民共和国公务员法》管理的单位和财政全额拨款的事业单位投资的企业或者经济实体的国有资产；
列举前两项归类核对
-/
def check_1607f82761db_2 : Rule :=
  ⟨"本条例所称企业国有资产（以下称国有资产），是指各级人民政府对企业各种形式的出资所形成的权益，主要包括", .member, "各级人民政府出资的国有独资企业、国有独资公司、国有资本控股公司、国有资本参股公司中的国有资产", "按照《中华人民共和国公务员法》管理的行政单位、参照《中华人民共和国公务员法》管理的单位和财政全额拨款的事业单位投资的企业或者经济实体的国有资产"⟩
theorem rule_1607f82761db_2 (e : Evidence) (i : Position) :
    review check_1607f82761db_2 e i = .listed ↔
    e.applies check_1607f82761db_2 i (words check_1607f82761db_2 i) = .yes ∧
    e.fact check_1607f82761db_2 i (words check_1607f82761db_2 i) = .yes :=
  positive_iff check_1607f82761db_2 e i
example : tests check_1607f82761db_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第六条（节选）　履行出资人职责的机构的主要职责是：（一）依法对国家出资企业行使资产收益、参与重大决策和选择管理者等权利；（二）指导推进国有独资企业、国有独资公司、国有资本控股公司的改革和重组，提高企业效益；
列举前两项归类核对
-/
def check_1607f82761db_6 : Rule :=
  ⟨"履行出资人职责的机构的主要职责是", .member, "依法对国家出资企业行使资产收益、参与重大决策和选择管理者等权利", "指导推进国有独资企业、国有独资公司、国有资本控股公司的改革和重组，提高企业效益"⟩
theorem rule_1607f82761db_6 (e : Evidence) (i : Position) :
    review check_1607f82761db_6 e i = .listed ↔
    e.applies check_1607f82761db_6 i (words check_1607f82761db_6 i) = .yes ∧
    e.fact check_1607f82761db_6 i (words check_1607f82761db_6 i) = .yes :=
  positive_iff check_1607f82761db_6 e i
example : tests check_1607f82761db_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第三十六条（节选）　国有资本经营预算的收入包括：（一）国有独资企业、国有独资公司按规定上缴的利润；（二）国有资本控股公司、国有资本参股公司中国有股应分得的股息、红利；
列举前两项归类核对
-/
def check_1607f82761db_36 : Rule :=
  ⟨"国有资本经营预算的收入包括", .member, "国有独资企业、国有独资公司按规定上缴的利润", "国有资本控股公司、国有资本参股公司中国有股应分得的股息、红利"⟩
theorem rule_1607f82761db_36 (e : Evidence) (i : Position) :
    review check_1607f82761db_36 e i = .listed ↔
    e.applies check_1607f82761db_36 i (words check_1607f82761db_36 i) = .yes ∧
    e.fact check_1607f82761db_36 i (words check_1607f82761db_36 i) = .yes :=
  positive_iff check_1607f82761db_36 e i
example : tests check_1607f82761db_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第九条（节选）　农村集体经济组织所有的资产包括：（一）依法归农村集体经济组织所有的土地、森林、山岭、草原、荒地、滩涂、水面等自然资源；（二）农村集体经济组织投资形成或拥有的建筑物、机械设备、产役畜、林木、农田水利设施、乡村道路和教育、科学、文化、卫生体育等公益设施；
列举前两项归类核对
-/
def check_bf2ee9bb75b2_9 : Rule :=
  ⟨"农村集体经济组织所有的资产包括", .member, "依法归农村集体经济组织所有的土地、森林、山岭、草原、荒地、滩涂、水面等自然资源", "农村集体经济组织投资形成或拥有的建筑物、机械设备、产役畜、林木、农田水利设施、乡村道路和教育、科学、文化、卫生体育等公益设施"⟩
theorem rule_bf2ee9bb75b2_9 (e : Evidence) (i : Position) :
    review check_bf2ee9bb75b2_9 e i = .listed ↔
    e.applies check_bf2ee9bb75b2_9 i (words check_bf2ee9bb75b2_9 i) = .yes ∧
    e.fact check_bf2ee9bb75b2_9 i (words check_bf2ee9bb75b2_9 i) = .yes :=
  positive_iff check_bf2ee9bb75b2_9 e i
example : tests check_bf2ee9bb75b2_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第十五条（节选）　农村集体经济组织成员大会或成员代表大会选举产生的管理机构负责本组织集体资产的管理工作，其职责是：（一）组织实施成员大会或成员代表大会关于集体资产管理的决定；（二）制订和执行集体资产管理制度，保障集体资产保值增值；
列举前两项归类核对
-/
def check_bf2ee9bb75b2_15 : Rule :=
  ⟨"农村集体经济组织成员大会或成员代表大会选举产生的管理机构负责本组织集体资产的管理工作，其职责是", .member, "组织实施成员大会或成员代表大会关于集体资产管理的决定", "制订和执行集体资产管理制度，保障集体资产保值增值"⟩
theorem rule_bf2ee9bb75b2_15 (e : Evidence) (i : Position) :
    review check_bf2ee9bb75b2_15 e i = .listed ↔
    e.applies check_bf2ee9bb75b2_15 i (words check_bf2ee9bb75b2_15 i) = .yes ∧
    e.fact check_bf2ee9bb75b2_15 i (words check_bf2ee9bb75b2_15 i) = .yes :=
  positive_iff check_bf2ee9bb75b2_15 e i
example : tests check_bf2ee9bb75b2_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第四条（节选）　各级农民负担主管部门的职责是：（一）宣传贯彻有关农民负担的法律、法规和政策，组织实施本条例；（二）会同相关部门审核本级人民政府各部门和其他单位涉及农民负担的文件及规定、措施；
列举前两项归类核对
-/
def check_b9f8042eab38_4 : Rule :=
  ⟨"各级农民负担主管部门的职责是", .member, "宣传贯彻有关农民负担的法律、法规和政策，组织实施本条例", "会同相关部门审核本级人民政府各部门和其他单位涉及农民负担的文件及规定、措施"⟩
theorem rule_b9f8042eab38_4 (e : Evidence) (i : Position) :
    review check_b9f8042eab38_4 e i = .listed ↔
    e.applies check_b9f8042eab38_4 i (words check_b9f8042eab38_4 i) = .yes ∧
    e.fact check_b9f8042eab38_4 i (words check_b9f8042eab38_4 i) = .yes :=
  positive_iff check_b9f8042eab38_4 e i
example : tests check_b9f8042eab38_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第三十四条（节选）　县级以上人民政府及其有关部门应当对下列天然林保护工作情况实施监督检查：（一）应保尽保责任落实情况；（二）管护任务完成情况和成效；
列举前两项分别核对
-/
def check_a4ed74d30762_34 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当对下列天然林保护工作情况实施监督检查", .must, "应保尽保责任落实情况", "管护任务完成情况和成效"⟩
theorem rule_a4ed74d30762_34 (e : Evidence) (i : Position) :
    review check_a4ed74d30762_34 e i = .fulfilled ↔
    e.applies check_a4ed74d30762_34 i (words check_a4ed74d30762_34 i) = .yes ∧
    e.fact check_a4ed74d30762_34 i (words check_a4ed74d30762_34 i) = .yes :=
  positive_iff check_a4ed74d30762_34 e i
example : tests check_a4ed74d30762_34 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第二十八条（节选）　代表小组活动的主要内容包括：（一）学习、宣传宪法和法律法规；（二）开展视察；
列举前两项归类核对
-/
def check_8ce4bcdbcd26_28 : Rule :=
  ⟨"代表小组活动的主要内容包括", .member, "学习、宣传宪法和法律法规", "开展视察"⟩
theorem rule_8ce4bcdbcd26_28 (e : Evidence) (i : Position) :
    review check_8ce4bcdbcd26_28 e i = .listed ↔
    e.applies check_8ce4bcdbcd26_28 i (words check_8ce4bcdbcd26_28 i) = .yes ∧
    e.fact check_8ce4bcdbcd26_28 i (words check_8ce4bcdbcd26_28 i) = .yes :=
  positive_iff check_8ce4bcdbcd26_28 e i
example : tests check_8ce4bcdbcd26_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第三条（节选）　其主要职权是：（一）贯彻实施相关的法律、法规和政策，制订房地产业发展规划；（二）指导管理城镇国有土地使用权有偿转让和开发利用工作；
列举前两项归类核对
-/
def check_fda55aeaff0f_3 : Rule :=
  ⟨"其主要职权是", .member, "贯彻实施相关的法律、法规和政策，制订房地产业发展规划", "指导管理城镇国有土地使用权有偿转让和开发利用工作"⟩
theorem rule_fda55aeaff0f_3 (e : Evidence) (i : Position) :
    review check_fda55aeaff0f_3 e i = .listed ↔
    e.applies check_fda55aeaff0f_3 i (words check_fda55aeaff0f_3 i) = .yes ∧
    e.fact check_fda55aeaff0f_3 i (words check_fda55aeaff0f_3 i) = .yes :=
  positive_iff check_fda55aeaff0f_3 e i
example : tests check_fda55aeaff0f_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第五条（节选）　未成年人保护委员会承担下列职责：（一）宣传贯彻有关未成年人保护的法律、法规，并对实施情况进行监督、检查；（二）制定未成年人保护工作发展规划、年度工作计划和相关工作制度；
列举前两项归类核对
-/
def check_e363feb4d1f9_5 : Rule :=
  ⟨"未成年人保护委员会承担下列职责", .member, "宣传贯彻有关未成年人保护的法律、法规，并对实施情况进行监督、检查", "制定未成年人保护工作发展规划、年度工作计划和相关工作制度"⟩
theorem rule_e363feb4d1f9_5 (e : Evidence) (i : Position) :
    review check_e363feb4d1f9_5 e i = .listed ↔
    e.applies check_e363feb4d1f9_5 i (words check_e363feb4d1f9_5 i) = .yes ∧
    e.fact check_e363feb4d1f9_5 i (words check_e363feb4d1f9_5 i) = .yes :=
  positive_iff check_e363feb4d1f9_5 e i
example : tests check_e363feb4d1f9_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第三条（节选）　县（含县、县级市、省辖市的区，下同）以上人民政府卫生健康主管部门主管本行政区域内母婴保健工作，其主要职责是：（一）负责《母婴保健法》及本办法的贯彻实施工作，依法对母婴保健工作进行监督管理；（二）负责组织母婴保健先进适用技术的推广与应用以及宣传教育工作；
列举前两项归类核对
-/
def check_55aa4e3a1c75_3 : Rule :=
  ⟨"县（含县、县级市、省辖市的区，下同）以上人民政府卫生健康主管部门主管本行政区域内母婴保健工作，其主要职责是", .member, "负责《母婴保健法》及本办法的贯彻实施工作，依法对母婴保健工作进行监督管理", "负责组织母婴保健先进适用技术的推广与应用以及宣传教育工作"⟩
theorem rule_55aa4e3a1c75_3 (e : Evidence) (i : Position) :
    review check_55aa4e3a1c75_3 e i = .listed ↔
    e.applies check_55aa4e3a1c75_3 i (words check_55aa4e3a1c75_3 i) = .yes ∧
    e.fact check_55aa4e3a1c75_3 i (words check_55aa4e3a1c75_3 i) = .yes :=
  positive_iff check_55aa4e3a1c75_3 e i
example : tests check_55aa4e3a1c75_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第四条（节选）　主要包括：（一）为当地服务的气象探测、气象通信、气象预报、气象科学技术研究及其基础设施建设；（二）防汛抗旱以及城市、农村和农业气象服务体系；
列举前两项归类核对
-/
def check_cb57d4479c58_4 : Rule :=
  ⟨"主要包括", .member, "为当地服务的气象探测、气象通信、气象预报、气象科学技术研究及其基础设施建设", "防汛抗旱以及城市、农村和农业气象服务体系"⟩
theorem rule_cb57d4479c58_4 (e : Evidence) (i : Position) :
    review check_cb57d4479c58_4 e i = .listed ↔
    e.applies check_cb57d4479c58_4 i (words check_cb57d4479c58_4 i) = .yes ∧
    e.fact check_cb57d4479c58_4 i (words check_cb57d4479c58_4 i) = .yes :=
  positive_iff check_cb57d4479c58_4 e i
example : tests check_cb57d4479c58_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第二十六条（节选）　能源审计主要包括下列内容：（一）查阅用能系统、设备台账资料，检查节能设计标准的执行情况；（二）核对能源消耗计量记录和财务账单，评估分类与分项的能耗；
列举前两项归类核对
-/
def check_60eb3371f326_26 : Rule :=
  ⟨"能源审计主要包括下列内容", .member, "查阅用能系统、设备台账资料，检查节能设计标准的执行情况", "核对能源消耗计量记录和财务账单，评估分类与分项的能耗"⟩
theorem rule_60eb3371f326_26 (e : Evidence) (i : Position) :
    review check_60eb3371f326_26 e i = .listed ↔
    e.applies check_60eb3371f326_26 i (words check_60eb3371f326_26 i) = .yes ∧
    e.fact check_60eb3371f326_26 i (words check_60eb3371f326_26 i) = .yes :=
  positive_iff check_60eb3371f326_26 e i
example : tests check_60eb3371f326_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第四条（节选）　家庭教育的主要内容包括：（一）爱国主义、集体主义、中国特色社会主义教育；（二）世界观、人生观、价值观的教育；
列举前两项归类核对
-/
def check_ab603a8d45d2_4 : Rule :=
  ⟨"家庭教育的主要内容包括", .member, "爱国主义、集体主义、中国特色社会主义教育", "世界观、人生观、价值观的教育"⟩
theorem rule_ab603a8d45d2_4 (e : Evidence) (i : Position) :
    review check_ab603a8d45d2_4 e i = .listed ↔
    e.applies check_ab603a8d45d2_4 i (words check_ab603a8d45d2_4 i) = .yes ∧
    e.fact check_ab603a8d45d2_4 i (words check_ab603a8d45d2_4 i) = .yes :=
  positive_iff check_ab603a8d45d2_4 e i
example : tests check_ab603a8d45d2_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第十五条（节选）　居民选举委员会应当在选举前对下列表示参加选举的人员进行登记：（一）户籍在本社区的居民；（二）户籍不在本社区但在本社区常住的居民。
列举前两项分别核对
-/
def check_a588f2b4c5d3_15 : Rule :=
  ⟨"居民选举委员会应当在选举前对下列表示参加选举的人员进行登记", .must, "户籍在本社区的居民", "户籍不在本社区但在本社区常住的居民"⟩
theorem rule_a588f2b4c5d3_15 (e : Evidence) (i : Position) :
    review check_a588f2b4c5d3_15 e i = .fulfilled ↔
    e.applies check_a588f2b4c5d3_15 i (words check_a588f2b4c5d3_15 i) = .yes ∧
    e.fact check_a588f2b4c5d3_15 i (words check_a588f2b4c5d3_15 i) = .yes :=
  positive_iff check_a588f2b4c5d3_15 e i
example : tests check_a588f2b4c5d3_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第十三条（节选）　工会劳动法律监督主要包括下列事项：（一）平等就业情况；（二）劳动合同的订立、履行、变更、解除或者终止情况；
列举前两项归类核对
-/
def check_72726385ed4a_13 : Rule :=
  ⟨"工会劳动法律监督主要包括下列事项", .member, "平等就业情况", "劳动合同的订立、履行、变更、解除或者终止情况"⟩
theorem rule_72726385ed4a_13 (e : Evidence) (i : Position) :
    review check_72726385ed4a_13 e i = .listed ↔
    e.applies check_72726385ed4a_13 i (words check_72726385ed4a_13 i) = .yes ∧
    e.fact check_72726385ed4a_13 i (words check_72726385ed4a_13 i) = .yes :=
  positive_iff check_72726385ed4a_13 e i
example : tests check_72726385ed4a_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第二十八条（节选）　志愿服务经费来源包括：（一）政府财政支持；（二）依法获得的社会捐赠、资助；
列举前两项归类核对
-/
def check_2ea001829bc1_28 : Rule :=
  ⟨"志愿服务经费来源包括", .member, "政府财政支持", "依法获得的社会捐赠、资助"⟩
theorem rule_2ea001829bc1_28 (e : Evidence) (i : Position) :
    review check_2ea001829bc1_28 e i = .listed ↔
    e.applies check_2ea001829bc1_28 i (words check_2ea001829bc1_28 i) = .yes ∧
    e.fact check_2ea001829bc1_28 i (words check_2ea001829bc1_28 i) = .yes :=
  positive_iff check_2ea001829bc1_28 e i
example : tests check_2ea001829bc1_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文节选
第二十一条（节选）　本条例所称林区包括：（一）森林自然保护区、森林风景名胜区、森林公园和林场所辖范围；（二）国家和省重点生态工程建设区和大型林业基地；
列举前两项归类核对
-/
def check_92b41408f060_21 : Rule :=
  ⟨"本条例所称林区包括", .member, "森林自然保护区、森林风景名胜区、森林公园和林场所辖范围", "国家和省重点生态工程建设区和大型林业基地"⟩
theorem rule_92b41408f060_21 (e : Evidence) (i : Position) :
    review check_92b41408f060_21 e i = .listed ↔
    e.applies check_92b41408f060_21 i (words check_92b41408f060_21 i) = .yes ∧
    e.fact check_92b41408f060_21 i (words check_92b41408f060_21 i) = .yes :=
  positive_iff check_92b41408f060_21 e i
example : tests check_92b41408f060_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第十七条（节选）　申请办理河道采砂许可，应当提交或者提请许可机关核实下列资料：（一）河道采砂申请；（二）营业执照；
列举前两项分别核对
-/
def check_4eae8bf072a2_17 : Rule :=
  ⟨"申请办理河道采砂许可，应当提交或者提请许可机关核实下列资料", .must, "河道采砂申请", "营业执照"⟩
theorem rule_4eae8bf072a2_17 (e : Evidence) (i : Position) :
    review check_4eae8bf072a2_17 e i = .fulfilled ↔
    e.applies check_4eae8bf072a2_17 i (words check_4eae8bf072a2_17 i) = .yes ∧
    e.fact check_4eae8bf072a2_17 i (words check_4eae8bf072a2_17 i) = .yes :=
  positive_iff check_4eae8bf072a2_17 e i
example : tests check_4eae8bf072a2_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第四十一条（节选）　县级以上人民政府市场监督管理部门应当对下列电梯实施重点监督检查：（一）公众聚集场所使用的；（二）使用年限超过十五年的；
列举前两项分别核对
-/
def check_12ea15f0c5c4_41 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门应当对下列电梯实施重点监督检查", .must, "公众聚集场所使用的", "使用年限超过十五年的"⟩
theorem rule_12ea15f0c5c4_41 (e : Evidence) (i : Position) :
    review check_12ea15f0c5c4_41 e i = .fulfilled ↔
    e.applies check_12ea15f0c5c4_41 i (words check_12ea15f0c5c4_41 i) = .yes ∧
    e.fact check_12ea15f0c5c4_41 i (words check_12ea15f0c5c4_41 i) = .yes :=
  positive_iff check_12ea15f0c5c4_41 e i
example : tests check_12ea15f0c5c4_41 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第三条（节选）　石家河遗址保护对象包括：（一）遗址的历史风貌和自然环境；（二）城垣、城壕、水利设施、道路、房址、墓葬、祭台、窑址等历史文化遗迹；
列举前两项归类核对
-/
def check_a11a0060db5d_3 : Rule :=
  ⟨"石家河遗址保护对象包括", .member, "遗址的历史风貌和自然环境", "城垣、城壕、水利设施、道路、房址、墓葬、祭台、窑址等历史文化遗迹"⟩
theorem rule_a11a0060db5d_3 (e : Evidence) (i : Position) :
    review check_a11a0060db5d_3 e i = .listed ↔
    e.applies check_a11a0060db5d_3 i (words check_a11a0060db5d_3 i) = .yes ∧
    e.fact check_a11a0060db5d_3 i (words check_a11a0060db5d_3 i) = .yes :=
  positive_iff check_a11a0060db5d_3 e i
example : tests check_a11a0060db5d_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第三十四条（节选）　申请食品生产加工小作坊生产许可的，所在地县级人民政府食品安全监督管理部门应当核实以下信息：（一）申请书；（二）营业执照；
列举前两项分别核对
-/
def check_73230c315ebb_34 : Rule :=
  ⟨"申请食品生产加工小作坊生产许可的，所在地县级人民政府食品安全监督管理部门应当核实以下信息", .must, "申请书", "营业执照"⟩
theorem rule_73230c315ebb_34 (e : Evidence) (i : Position) :
    review check_73230c315ebb_34 e i = .fulfilled ↔
    e.applies check_73230c315ebb_34 i (words check_73230c315ebb_34 i) = .yes ∧
    e.fact check_73230c315ebb_34 i (words check_73230c315ebb_34 i) = .yes :=
  positive_iff check_73230c315ebb_34 e i
example : tests check_73230c315ebb_34 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第四十一条（节选）　申请小餐饮经营许可的，所在地县级人民政府食品安全监督管理部门应当核实以下信息：（一）申请书；（二）营业执照；
列举前两项分别核对
-/
def check_73230c315ebb_41 : Rule :=
  ⟨"申请小餐饮经营许可的，所在地县级人民政府食品安全监督管理部门应当核实以下信息", .must, "申请书", "营业执照"⟩
theorem rule_73230c315ebb_41 (e : Evidence) (i : Position) :
    review check_73230c315ebb_41 e i = .fulfilled ↔
    e.applies check_73230c315ebb_41 i (words check_73230c315ebb_41 i) = .yes ∧
    e.fact check_73230c315ebb_41 i (words check_73230c315ebb_41 i) = .yes :=
  positive_iff check_73230c315ebb_41 e i
example : tests check_73230c315ebb_41 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
