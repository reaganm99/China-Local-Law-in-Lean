import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第十四条（节选）　西安历史文化名城的保护对象包括下列内容：（一）世界文化遗产；（二）大遗址等不可移动文物；
列举前两项归类核对
-/
def check_d27836e9ba4b_14 : Rule :=
  ⟨"西安历史文化名城的保护对象包括下列内容", .member, "世界文化遗产", "大遗址等不可移动文物"⟩
theorem rule_d27836e9ba4b_14 (e : Evidence) (i : Position) :
    review check_d27836e9ba4b_14 e i = .listed ↔
    e.applies check_d27836e9ba4b_14 i (words check_d27836e9ba4b_14 i) = .yes ∧
    e.fact check_d27836e9ba4b_14 i (words check_d27836e9ba4b_14 i) = .yes :=
  positive_iff check_d27836e9ba4b_14 e i
example : tests check_d27836e9ba4b_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第三条（节选）　本条例所称的不可移动文物包括：（一）具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画；（二）与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近代现代重要史迹、代表性建筑；
列举前两项归类核对
-/
def check_01dfc3440344_3 : Rule :=
  ⟨"本条例所称的不可移动文物包括", .member, "具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画", "与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近代现代重要史迹、代表性建筑"⟩
theorem rule_01dfc3440344_3 (e : Evidence) (i : Position) :
    review check_01dfc3440344_3 e i = .listed ↔
    e.applies check_01dfc3440344_3 i (words check_01dfc3440344_3 i) = .yes ∧
    e.fact check_01dfc3440344_3 i (words check_01dfc3440344_3 i) = .yes :=
  positive_iff check_01dfc3440344_3 e i
example : tests check_01dfc3440344_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第十条（节选）　勘测规划档案包括：（一）编制城乡规划所需的工程地质、水文地质普查及详细成果副本；（二）编制城乡规划所必要的控制测量、地形测量、摄影测量、工程测量成果副本；
列举前两项归类核对
-/
def check_9c186aef0df5_10 : Rule :=
  ⟨"勘测规划档案包括", .member, "编制城乡规划所需的工程地质、水文地质普查及详细成果副本", "编制城乡规划所必要的控制测量、地形测量、摄影测量、工程测量成果副本"⟩
theorem rule_9c186aef0df5_10 (e : Evidence) (i : Position) :
    review check_9c186aef0df5_10 e i = .listed ↔
    e.applies check_9c186aef0df5_10 i (words check_9c186aef0df5_10 i) = .yes ∧
    e.fact check_9c186aef0df5_10 i (words check_9c186aef0df5_10 i) = .yes :=
  positive_iff check_9c186aef0df5_10 e i
example : tests check_9c186aef0df5_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第十五条（节选）　建设单位应当按照建设工程所在地向下列城建档案馆报送建设工程档案：（一）新城区、碑林区、莲湖区、雁塔区、未央区、灞桥区内的，向市城建档案馆报送；（二）阎良区、临潼区、长安区、高陵区、鄠邑区和市辖县内的，向所在区、县城建档案馆报送，其中市级以上重点建设工程及跨区县工程，同时向市城建档案馆报送；
列举前两项分别核对
-/
def check_9c186aef0df5_15 : Rule :=
  ⟨"建设单位应当按照建设工程所在地向下列城建档案馆报送建设工程档案", .must, "新城区、碑林区、莲湖区、雁塔区、未央区、灞桥区内的，向市城建档案馆报送", "阎良区、临潼区、长安区、高陵区、鄠邑区和市辖县内的，向所在区、县城建档案馆报送，其中市级以上重点建设工程及跨区县工程，同时向市城建档案馆报送"⟩
theorem rule_9c186aef0df5_15 (e : Evidence) (i : Position) :
    review check_9c186aef0df5_15 e i = .fulfilled ↔
    e.applies check_9c186aef0df5_15 i (words check_9c186aef0df5_15 i) = .yes ∧
    e.fact check_9c186aef0df5_15 i (words check_9c186aef0df5_15 i) = .yes :=
  positive_iff check_9c186aef0df5_15 e i
example : tests check_9c186aef0df5_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第三十三条（节选）　工业节能监察包括下列内容：（一）执行国家明令淘汰或者禁止使用的用能产品、设备和生产工艺等情况；（二）执行强制性单位产品能耗限额标准及其他强制性节能标准情况；
列举前两项归类核对
-/
def check_a705fd01a9b7_33 : Rule :=
  ⟨"工业节能监察包括下列内容", .member, "执行国家明令淘汰或者禁止使用的用能产品、设备和生产工艺等情况", "执行强制性单位产品能耗限额标准及其他强制性节能标准情况"⟩
theorem rule_a705fd01a9b7_33 (e : Evidence) (i : Position) :
    review check_a705fd01a9b7_33 e i = .listed ↔
    e.applies check_a705fd01a9b7_33 i (words check_a705fd01a9b7_33 i) = .yes ∧
    e.fact check_a705fd01a9b7_33 i (words check_a705fd01a9b7_33 i) = .yes :=
  positive_iff check_a705fd01a9b7_33 e i
example : tests check_a705fd01a9b7_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第四十六条（节选）　户外广告设置行政主管部门应当在其门户网站或者其他媒体上公开下列信息：（一）户外广告设置规划；（二）户外广告设施技术规范；
列举前两项分别核对
-/
def check_99a294d7202d_46 : Rule :=
  ⟨"户外广告设置行政主管部门应当在其门户网站或者其他媒体上公开下列信息", .must, "户外广告设置规划", "户外广告设施技术规范"⟩
theorem rule_99a294d7202d_46 (e : Evidence) (i : Position) :
    review check_99a294d7202d_46 e i = .fulfilled ↔
    e.applies check_99a294d7202d_46 i (words check_99a294d7202d_46 i) = .yes ∧
    e.fact check_99a294d7202d_46 i (words check_99a294d7202d_46 i) = .yes :=
  positive_iff check_99a294d7202d_46 e i
example : tests check_99a294d7202d_46 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第八条（节选）　市、区县档案主管部门的主要职责：（一）贯彻执行档案工作的有关法律法规和国家有关方针政策；（二）制定档案事业的发展规划、计划和档案工作制度、档案业务规范，并组织实施；
列举前两项归类核对
-/
def check_99e3e5a0c876_8 : Rule :=
  ⟨"市、区县档案主管部门的主要职责", .member, "贯彻执行档案工作的有关法律法规和国家有关方针政策", "制定档案事业的发展规划、计划和档案工作制度、档案业务规范，并组织实施"⟩
theorem rule_99e3e5a0c876_8 (e : Evidence) (i : Position) :
    review check_99e3e5a0c876_8 e i = .listed ↔
    e.applies check_99e3e5a0c876_8 i (words check_99e3e5a0c876_8 i) = .yes ∧
    e.fact check_99e3e5a0c876_8 i (words check_99e3e5a0c876_8 i) = .yes :=
  positive_iff check_99e3e5a0c876_8 e i
example : tests check_99e3e5a0c876_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第九条（节选）　市、区县综合档案馆是地方国家档案馆，是已公开现行文件集中向社会提供利用的中心和档案信息服务的中心，其主要职责：（一）接收规定范围内的档案资料和政府部门已公开的现行文件；（二）征集与本市、本区县有关的重要档案资料；
列举前两项归类核对
-/
def check_99e3e5a0c876_9 : Rule :=
  ⟨"市、区县综合档案馆是地方国家档案馆，是已公开现行文件集中向社会提供利用的中心和档案信息服务的中心，其主要职责", .member, "接收规定范围内的档案资料和政府部门已公开的现行文件", "征集与本市、本区县有关的重要档案资料"⟩
theorem rule_99e3e5a0c876_9 (e : Evidence) (i : Position) :
    review check_99e3e5a0c876_9 e i = .listed ↔
    e.applies check_99e3e5a0c876_9 i (words check_99e3e5a0c876_9 i) = .yes ∧
    e.fact check_99e3e5a0c876_9 i (words check_99e3e5a0c876_9 i) = .yes :=
  positive_iff check_99e3e5a0c876_9 e i
example : tests check_99e3e5a0c876_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第十一条（节选）　各单位档案机构的主要职责：（一）建立、健全本单位的档案工作制度；（二）指导本单位档案文件、资料的形成、积累和归档；
列举前两项归类核对
-/
def check_99e3e5a0c876_11 : Rule :=
  ⟨"各单位档案机构的主要职责", .member, "建立、健全本单位的档案工作制度", "指导本单位档案文件、资料的形成、积累和归档"⟩
theorem rule_99e3e5a0c876_11 (e : Evidence) (i : Position) :
    review check_99e3e5a0c876_11 e i = .listed ↔
    e.applies check_99e3e5a0c876_11 i (words check_99e3e5a0c876_11 i) = .yes ∧
    e.fact check_99e3e5a0c876_11 i (words check_99e3e5a0c876_11 i) = .yes :=
  positive_iff check_99e3e5a0c876_11 e i
example : tests check_99e3e5a0c876_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第四十八条（节选）　临时管理规约包括下列内容：（一）使用维护物业共有部分的规则；（二）使用物业专有部分的权利和义务；
列举前两项归类核对
-/
def check_299bd6a0a564_48 : Rule :=
  ⟨"临时管理规约包括下列内容", .member, "使用维护物业共有部分的规则", "使用物业专有部分的权利和义务"⟩
theorem rule_299bd6a0a564_48 (e : Evidence) (i : Position) :
    review check_299bd6a0a564_48 e i = .listed ↔
    e.applies check_299bd6a0a564_48 i (words check_299bd6a0a564_48 i) = .yes ∧
    e.fact check_299bd6a0a564_48 i (words check_299bd6a0a564_48 i) = .yes :=
  positive_iff check_299bd6a0a564_48 e i
example : tests check_299bd6a0a564_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第三条（节选）　本条例所称特种行业包括：（一）旅馆业；（二）典当业；
列举前两项归类核对
-/
def check_89ac5b2ca3da_3 : Rule :=
  ⟨"本条例所称特种行业包括", .member, "旅馆业", "典当业"⟩
theorem rule_89ac5b2ca3da_3 (e : Evidence) (i : Position) :
    review check_89ac5b2ca3da_3 e i = .listed ↔
    e.applies check_89ac5b2ca3da_3 i (words check_89ac5b2ca3da_3 i) = .yes ∧
    e.fact check_89ac5b2ca3da_3 i (words check_89ac5b2ca3da_3 i) = .yes :=
  positive_iff check_89ac5b2ca3da_3 e i
example : tests check_89ac5b2ca3da_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第十九条（节选）　股东大会是企业的权力机构，其职权是：（一）选举或者罢免董事会成员、监事会成员，决定其报酬事项；（二）审议批准董事会的报告、监事会的报告；
列举前两项归类核对
-/
def check_76c98eb6d021_19 : Rule :=
  ⟨"股东大会是企业的权力机构，其职权是", .member, "选举或者罢免董事会成员、监事会成员，决定其报酬事项", "审议批准董事会的报告、监事会的报告"⟩
theorem rule_76c98eb6d021_19 (e : Evidence) (i : Position) :
    review check_76c98eb6d021_19 e i = .listed ↔
    e.applies check_76c98eb6d021_19 i (words check_76c98eb6d021_19 i) = .yes ∧
    e.fact check_76c98eb6d021_19 i (words check_76c98eb6d021_19 i) = .yes :=
  positive_iff check_76c98eb6d021_19 e i
example : tests check_76c98eb6d021_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第二十一条（节选）　其职权是：（一）负责召集股东大会，执行股东大会的决议，向股东大会报告工作；（二）决定企业的经营计划、投资方案和内部管理机构的设置；
列举前两项归类核对
-/
def check_76c98eb6d021_21 : Rule :=
  ⟨"其职权是", .member, "负责召集股东大会，执行股东大会的决议，向股东大会报告工作", "决定企业的经营计划、投资方案和内部管理机构的设置"⟩
theorem rule_76c98eb6d021_21 (e : Evidence) (i : Position) :
    review check_76c98eb6d021_21 e i = .listed ↔
    e.applies check_76c98eb6d021_21 i (words check_76c98eb6d021_21 i) = .yes ∧
    e.fact check_76c98eb6d021_21 i (words check_76c98eb6d021_21 i) = .yes :=
  positive_iff check_76c98eb6d021_21 e i
example : tests check_76c98eb6d021_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第二十三条（节选）　其职权是：（一）检查企业的财务；（二）对董事、经理（厂长）执行企业职务时违反法律法规或者企业章程的行为进行监督；
列举前两项归类核对
-/
def check_76c98eb6d021_23 : Rule :=
  ⟨"其职权是", .member, "检查企业的财务", "对董事、经理（厂长）执行企业职务时违反法律法规或者企业章程的行为进行监督"⟩
theorem rule_76c98eb6d021_23 (e : Evidence) (i : Position) :
    review check_76c98eb6d021_23 e i = .listed ↔
    e.applies check_76c98eb6d021_23 i (words check_76c98eb6d021_23 i) = .yes ∧
    e.fact check_76c98eb6d021_23 i (words check_76c98eb6d021_23 i) = .yes :=
  positive_iff check_76c98eb6d021_23 e i
example : tests check_76c98eb6d021_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第十四条（节选）　监督的主要内容：（一）执行市人民代表大会关于预算决议的情况；（二）组织预算收入情况；
列举前两项归类核对
-/
def check_e4794d8d1fb3_14 : Rule :=
  ⟨"监督的主要内容", .member, "执行市人民代表大会关于预算决议的情况", "组织预算收入情况"⟩
theorem rule_e4794d8d1fb3_14 (e : Evidence) (i : Position) :
    review check_e4794d8d1fb3_14 e i = .listed ↔
    e.applies check_e4794d8d1fb3_14 i (words check_e4794d8d1fb3_14 i) = .yes ∧
    e.fact check_e4794d8d1fb3_14 i (words check_e4794d8d1fb3_14 i) = .yes :=
  positive_iff check_e4794d8d1fb3_14 e i
example : tests check_e4794d8d1fb3_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第二十三条（节选）　市水行政主管部门在黑河引水系统保护方面的主要职责是：（一）组织有关部门拟订黑河引水系统保护规划，报市人民政府批准后实施；（二）监督检查对黑河引水系统的保护工作；
列举前两项归类核对
-/
def check_f1c3fa3435d7_23 : Rule :=
  ⟨"市水行政主管部门在黑河引水系统保护方面的主要职责是", .member, "组织有关部门拟订黑河引水系统保护规划，报市人民政府批准后实施", "监督检查对黑河引水系统的保护工作"⟩
theorem rule_f1c3fa3435d7_23 (e : Evidence) (i : Position) :
    review check_f1c3fa3435d7_23 e i = .listed ↔
    e.applies check_f1c3fa3435d7_23 i (words check_f1c3fa3435d7_23 i) = .yes ∧
    e.fact check_f1c3fa3435d7_23 i (words check_f1c3fa3435d7_23 i) = .yes :=
  positive_iff check_f1c3fa3435d7_23 e i
example : tests check_f1c3fa3435d7_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
