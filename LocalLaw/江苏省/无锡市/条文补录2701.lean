import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第十五条（节选）　县级市、区教育行政部门应当按照办学规模标准和班级学生数标准，合理控制学校办学规模。
遵照依据核对
-/
def check_823bd5d3c5d8_15 : Rule := ⟨"县级市、区教育行政部门", .source, "按照", "办学规模标准和班级学生数标准", "合理控制学校办学规模"⟩
theorem rule_823bd5d3c5d8_15 (e : Evidence) :
    review check_823bd5d3c5d8_15 e = .met ↔ fulfilled check_823bd5d3c5d8_15 e :=
  met_iff check_823bd5d3c5d8_15 e
example : tests check_823bd5d3c5d8_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第五十三条（节选）　有关部门应当按照国家和省有关规定以及权责清单，编制监管事项清单，
遵照依据核对
-/
def check_fdb5285a6d90_53 : Rule := ⟨"有关部门", .source, "按照", "国家和省有关规定以及权责清单", "编制监管事项清单"⟩
theorem rule_fdb5285a6d90_53 (e : Evidence) :
    review check_fdb5285a6d90_53 e = .met ↔ fulfilled check_fdb5285a6d90_53 e :=
  met_iff check_fdb5285a6d90_53 e
example : tests check_fdb5285a6d90_53 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第十一条（节选）　市、县级市、区人民政府应当按照市域统筹、县区协同、集约高效、共建共享的原则，组织有关部门和单位按照低空飞行基础设施规划，
遵照依据核对
-/
def check_87fabaf35add_11 : Rule := ⟨"市、县级市、区人民政府", .source, "按照", "市域统筹、县区协同、集约高效、共建共享的原则", "组织有关部门和单位按照低空飞行基础设施规划"⟩
theorem rule_87fabaf35add_11 (e : Evidence) :
    review check_87fabaf35add_11 e = .met ↔ fulfilled check_87fabaf35add_11 e :=
  met_iff check_87fabaf35add_11 e
example : tests check_87fabaf35add_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第三十七条（节选）　市、县级市、区人民政府及其有关部门应当根据低空经济产业特点和需要，综合运用财政、金融、土地、科技、人才、知识产权等政策，
遵照依据核对
-/
def check_87fabaf35add_37 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .source, "根据", "低空经济产业特点和需要", "综合运用财政、金融、土地、科技、人才、知识产权等政策"⟩
theorem rule_87fabaf35add_37 (e : Evidence) :
    review check_87fabaf35add_37 e = .met ↔ fulfilled check_87fabaf35add_37 e :=
  met_iff check_87fabaf35add_37 e
example : tests check_87fabaf35add_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第十九条（节选）　饮用水水源保护区及饮用水水源准保护区的划定和保护，应当按照国家、省、市有关法律、法规的规定实施。
遵照依据核对
-/
def check_6c0c2b241c1d_19 : Rule := ⟨"饮用水水源保护区及饮用水水源准保护区的划定和保护，", .source, "按照", "国家、省、市有关法律、法规的规定", "实施"⟩
theorem rule_6c0c2b241c1d_19 (e : Evidence) :
    review check_6c0c2b241c1d_19 e = .met ↔ fulfilled check_6c0c2b241c1d_19 e :=
  met_iff check_6c0c2b241c1d_19 e
example : tests check_6c0c2b241c1d_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第五十三条（节选）　供水企业应当根据用水计划核定给建筑施工临时用水的用户接管接表供水。
遵照依据核对
-/
def check_6c0c2b241c1d_53 : Rule := ⟨"供水企业", .source, "根据", "用水计划", "核定给建筑施工临时用水的用户接管接表供水"⟩
theorem rule_6c0c2b241c1d_53 (e : Evidence) :
    review check_6c0c2b241c1d_53 e = .met ↔ fulfilled check_6c0c2b241c1d_53 e :=
  met_iff check_6c0c2b241c1d_53 e
example : tests check_6c0c2b241c1d_53 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第十一条（节选）　市、县级市、区人民政府应当采取措施支持社会资金参与投资中小企业，
明示途径核对
-/
def check_f3e718aa6b43_11 : Rule := ⟨"市、县级市、区人民政府", .means, "采取", "措施", "支持社会资金参与投资中小企业"⟩
theorem rule_f3e718aa6b43_11 (e : Evidence) :
    review check_f3e718aa6b43_11 e = .met ↔ fulfilled check_f3e718aa6b43_11 e :=
  met_iff check_f3e718aa6b43_11 e
example : tests check_f3e718aa6b43_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第三十六条（节选）　镇人民政府、街道办事处和村（居）民委员会应当通过新建、改建、扩建等方式，因地制宜优化日间照料中心、助餐服务中心、邻里互助点、老年活动站等农村养老服务设施供给。
明示途径核对
-/
def check_11cef00b7965_36 : Rule := ⟨"镇人民政府、街道办事处和村（居）民委员会", .means, "通过", "新建、改建、扩建等方式", "因地制宜优化日间照料中心、助餐服务中心、邻里互助点、老年活动站等农村养老服务设施供给"⟩
theorem rule_11cef00b7965_36 (e : Evidence) :
    review check_11cef00b7965_36 e = .met ↔ fulfilled check_11cef00b7965_36 e :=
  met_iff check_11cef00b7965_36 e
example : tests check_11cef00b7965_36 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第三十二条（节选）　因台风、雨雪、突发事故等因素，发生危及城市照明设施安全运行情况的，城市照明设施维护单位应当采取应急措施进行处理，
明示途径核对
-/
def check_40e31bcb6950_32 : Rule := ⟨"因台风、雨雪、突发事故等因素，发生危及城市照明设施安全运行情况的，城市照明设施维护单位", .means, "采取", "应急措施", "进行处理"⟩
theorem rule_40e31bcb6950_32 (e : Evidence) :
    review check_40e31bcb6950_32 e = .met ↔ fulfilled check_40e31bcb6950_32 e :=
  met_iff check_40e31bcb6950_32 e
example : tests check_40e31bcb6950_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第九条（节选）　城市绿化规划应当根据当地的特点，利用自然、人文条件，
遵照依据核对
-/
def check_de93a6ce8d7a_9 : Rule := ⟨"城市绿化规划", .source, "根据", "当地的特点", "利用自然、人文条件"⟩
theorem rule_de93a6ce8d7a_9 (e : Evidence) :
    review check_de93a6ce8d7a_9 e = .met ↔ fulfilled check_de93a6ce8d7a_9 e :=
  met_iff check_de93a6ce8d7a_9 e
example : tests check_de93a6ce8d7a_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第五条（节选）　市市政行政主管部门应当根据城市道路的类别，定期公布市、区所负责管理的城市道路范围。
遵照依据核对
-/
def check_c208b48f7dc5_5 : Rule := ⟨"市市政行政主管部门", .source, "根据", "城市道路的类别", "定期公布市、区所负责管理的城市道路范围"⟩
theorem rule_c208b48f7dc5_5 (e : Evidence) :
    review check_c208b48f7dc5_5 e = .met ↔ fulfilled check_c208b48f7dc5_5 e :=
  met_iff check_c208b48f7dc5_5 e
example : tests check_c208b48f7dc5_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第十条（节选）　城市供水、排水、燃气、热力、供电、通信、消防等依附于城市道路的各类管（杆）线设施的年度建设计划，应当与城市道路年度建设计划相协调，
协调关系核对
-/
def check_c208b48f7dc5_10 : Rule := ⟨"城市供水、排水、燃气、热力、供电、通信、消防等依附于城市道路的各类管（杆）线设施的年度建设计划，", .relation, "与", "城市道路年度建设计划", "相协调"⟩
theorem rule_c208b48f7dc5_10 (e : Evidence) :
    review check_c208b48f7dc5_10 e = .met ↔ fulfilled check_c208b48f7dc5_10 e :=
  met_iff check_c208b48f7dc5_10 e
example : tests check_c208b48f7dc5_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第十五条（节选）　滨水公共空间内的建设活动，应当按照专项规划要求，考虑生态环境承载能力以及防洪和通航安全，
遵照依据核对
-/
def check_411d801f030f_15 : Rule := ⟨"滨水公共空间内的建设活动，", .source, "按照", "专项规划要求", "考虑生态环境承载能力以及防洪和通航安全"⟩
theorem rule_411d801f030f_15 (e : Evidence) :
    review check_411d801f030f_15 e = .met ↔ fulfilled check_411d801f030f_15 e :=
  met_iff check_411d801f030f_15 e
example : tests check_411d801f030f_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第四十二条（节选）　在文物保护单位的建设控制地带内新建、改建、扩建建（构）筑物、城市家具及其他设施，其风格、高度、体量、色调应当与文物保护单位风貌相协调，
协调关系核对
-/
def check_411d801f030f_42 : Rule := ⟨"在文物保护单位的建设控制地带内新建、改建、扩建建（构）筑物、城市家具及其他设施，其风格、高度、体量、色调", .relation, "与", "文物保护单位风貌", "相协调"⟩
theorem rule_411d801f030f_42 (e : Evidence) :
    review check_411d801f030f_42 e = .met ↔ fulfilled check_411d801f030f_42 e :=
  met_iff check_411d801f030f_42 e
example : tests check_411d801f030f_42 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第二十八条（节选）　市、县级市、区人民政府应当按照环境卫生相关专项规划，合理布局、统筹建设垃圾分类转运、垃圾处理、公共厕所等公共环境卫生设施。
遵照依据核对
-/
def check_c19bf90261c5_28 : Rule := ⟨"市、县级市、区人民政府", .source, "按照", "环境卫生相关专项规划", "合理布局、统筹建设垃圾分类转运、垃圾处理、公共厕所等公共环境卫生设施"⟩
theorem rule_c19bf90261c5_28 (e : Evidence) :
    review check_c19bf90261c5_28 e = .met ↔ fulfilled check_c19bf90261c5_28 e :=
  met_iff check_c19bf90261c5_28 e
example : tests check_c19bf90261c5_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第三十二条（节选）　公共厕所维护管理责任人应当按照市容环卫责任要求，加强公共厕所维护管理，
遵照依据核对
-/
def check_c19bf90261c5_32 : Rule := ⟨"公共厕所维护管理责任人", .source, "按照", "市容环卫责任要求", "加强公共厕所维护管理"⟩
theorem rule_c19bf90261c5_32 (e : Evidence) :
    review check_c19bf90261c5_32 e = .met ↔ fulfilled check_c19bf90261c5_32 e :=
  met_iff check_c19bf90261c5_32 e
example : tests check_c19bf90261c5_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第三十四条（节选）　环卫一体化作业服务企业应当通过公开招标等公平竞争方式确定。
明示途径核对
-/
def check_c19bf90261c5_34 : Rule := ⟨"环卫一体化作业服务企业", .means, "通过", "公开招标等公平竞争方式", "确定"⟩
theorem rule_c19bf90261c5_34 (e : Evidence) :
    review check_c19bf90261c5_34 e = .met ↔ fulfilled check_c19bf90261c5_34 e :=
  met_iff check_c19bf90261c5_34 e
example : tests check_c19bf90261c5_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第十条（节选）　排水规划应当按照水环境保护的要求，
遵照依据核对
-/
def check_949201351e5f_10 : Rule := ⟨"排水规划", .source, "按照", "水环境", "保护的要求"⟩
theorem rule_949201351e5f_10 (e : Evidence) :
    review check_949201351e5f_10 e = .met ↔ fulfilled check_949201351e5f_10 e :=
  met_iff check_949201351e5f_10 e
example : tests check_949201351e5f_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第十七条（节选）　在公共排水设施覆盖范围内的排水单位和个人，应当按照排水行政主管部门规定的期限和要求，将自用排水设施接入公共排水设施。
遵照依据核对
-/
def check_949201351e5f_17 : Rule := ⟨"在公共排水设施覆盖范围内的排水单位和个人，", .source, "按照", "排水行政主管部门规定的期限和要求", "将自用排水设施接入公共排水设施"⟩
theorem rule_949201351e5f_17 (e : Evidence) :
    review check_949201351e5f_17 e = .met ↔ fulfilled check_949201351e5f_17 e :=
  met_iff check_949201351e5f_17 e
example : tests check_949201351e5f_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第二十三条（节选）　市、县级市、区人民政府及其有关部门应当通过服务指导、试点示范、政策支持等方式，推进工业互联网平台建设和应用，
明示途径核对
-/
def check_0274cc242b2c_23 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .means, "通过", "服务指导、试点示范、政策支持等方式", "推进工业互联网平台建设和应用"⟩
theorem rule_0274cc242b2c_23 (e : Evidence) :
    review check_0274cc242b2c_23 e = .met ↔ fulfilled check_0274cc242b2c_23 e :=
  met_iff check_0274cc242b2c_23 e
example : tests check_0274cc242b2c_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第二十四条（节选）　市、县级市、区人民政府及其有关部门应当通过培育服务业数字化转型试点等方式，推进研发设计、现代物流、检验检测服务、法律服务、商务咨询和人力资源服务等服务业数字化转型，
明示途径核对
-/
def check_0274cc242b2c_24 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .means, "通过", "培育服务业数字化转型试点等方式", "推进研发设计、现代物流、检验检测服务、法律服务、商务咨询和人力资源服务等服务业数字化转型"⟩
theorem rule_0274cc242b2c_24 (e : Evidence) :
    review check_0274cc242b2c_24 e = .met ↔ fulfilled check_0274cc242b2c_24 e :=
  met_iff check_0274cc242b2c_24 e
example : tests check_0274cc242b2c_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第二十八条（节选）　数据处理者开展个人信息相关数据流通活动的，应当采取相应的加密、去标识化等安全技术措施，防止未经授权的访问以及个人信息泄露、篡改、丢失。
明示途径核对
-/
def check_e2b87a45285a_28 : Rule := ⟨"数据处理者开展个人信息相关数据流通活动的，", .means, "采取", "相应的加密、去标识化等安全技术措施", "防止未经授权的访问以及个人信息泄露、篡改、丢失"⟩
theorem rule_e2b87a45285a_28 (e : Evidence) :
    review check_e2b87a45285a_28 e = .met ↔ fulfilled check_e2b87a45285a_28 e :=
  met_iff check_e2b87a45285a_28 e
example : tests check_e2b87a45285a_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第三十三条（节选）　商务行政主管部门、餐饮行业协会和餐饮服务单位应当通过推行餐桌礼仪、鼓励适量点餐、提供便利服务等方式，引导合理消费、文明用餐。
明示途径核对
-/
def check_f8e4ccbfedfb_33 : Rule := ⟨"商务行政主管部门、餐饮行业协会和餐饮服务单位", .means, "通过", "推行餐桌礼仪、鼓励适量点餐、提供便利服务等方式", "引导合理消费、文明用餐"⟩
theorem rule_f8e4ccbfedfb_33 (e : Evidence) :
    review check_f8e4ccbfedfb_33 e = .met ↔ fulfilled check_f8e4ccbfedfb_33 e :=
  met_iff check_f8e4ccbfedfb_33 e
example : tests check_f8e4ccbfedfb_33 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第四十七条（节选）　文化、体育、教育、人力资源社会保障、财政等部门和残疾人联合会应当采取措施，培育残疾人文化、艺术、体育后备人才，
明示途径核对
-/
def check_cd04728146cd_47 : Rule := ⟨"文化、体育、教育、人力资源社会保障、财政等部门和残疾人联合会", .means, "采取", "措施", "培育残疾人文化、艺术、体育后备人才"⟩
theorem rule_cd04728146cd_47 (e : Evidence) :
    review check_cd04728146cd_47 e = .met ↔ fulfilled check_cd04728146cd_47 e :=
  met_iff check_cd04728146cd_47 e
example : tests check_cd04728146cd_47 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第二十八条（节选）　钢铁、石油和化工、电力、造纸、纺织、食品等高耗水行业，应当采取循环用水、串联用水、再生水利用、一水多用等措施，提高水资源的重复利用率。
明示途径核对
-/
def check_27c77244cd8b_28 : Rule := ⟨"钢铁、石油和化工、电力、造纸、纺织、食品等高耗水行业，", .means, "采取", "循环用水、串联用水、再生水利用、一水多用等措施", "提高水资源的重复利用率"⟩
theorem rule_27c77244cd8b_28 (e : Evidence) :
    review check_27c77244cd8b_28 e = .met ↔ fulfilled check_27c77244cd8b_28 e :=
  met_iff check_27c77244cd8b_28 e
example : tests check_27c77244cd8b_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第六条（节选）　市、县级市、区人民政府应当根据国家和省海绵城市建设评价标准以及要求，对海绵城市建设成效开展绩效评价，
遵照依据核对
-/
def check_7af869af640b_6 : Rule := ⟨"市、县级市、区人民政府", .source, "根据", "国家和省海绵城市建设评价标准以及要求", "对海绵城市建设成效开展绩效评价"⟩
theorem rule_7af869af640b_6 (e : Evidence) :
    review check_7af869af640b_6 e = .met ↔ fulfilled check_7af869af640b_6 e :=
  met_iff check_7af869af640b_6 e
example : tests check_7af869af640b_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第十三条（节选）　市、县级市人民政府应当根据国家和省有关要求，制定海绵城市建设豁免清单。
遵照依据核对
-/
def check_7af869af640b_13 : Rule := ⟨"市、县级市人民政府", .source, "根据", "国家和省有关要求", "制定海绵城市建设豁免清单"⟩
theorem rule_7af869af640b_13 (e : Evidence) :
    review check_7af869af640b_13 e = .met ↔ fulfilled check_7af869af640b_13 e :=
  met_iff check_7af869af640b_13 e
example : tests check_7af869af640b_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第五十三条（节选）　火灾事故责任主体应当按照火灾事故调查报告的整改措施意见在规定期限内进行整改。
遵照依据核对
-/
def check_93335003cc38_53 : Rule := ⟨"火灾事故责任主体", .source, "按照", "火灾事故调查", "报告的整改措施意见在规定期限内进行整改"⟩
theorem rule_93335003cc38_53 (e : Evidence) :
    review check_93335003cc38_53 e = .met ↔ fulfilled check_93335003cc38_53 e :=
  met_iff check_93335003cc38_53 e
example : tests check_93335003cc38_53 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第四十七条（节选）　市、县级市、区人民政府应当按照生态补偿有关规定，对因承担重要湿地生态保护责任而使经济发展受到一定限制的区域内有关组织和个人给予补偿。
遵照依据核对
-/
def check_11af47361a40_47 : Rule := ⟨"市、县级市、区人民政府", .source, "按照", "生态补偿有关规定", "对因承担重要湿地生态保护责任而使经济发展受到一定限制的区域内有关组织和个人给予补偿"⟩
theorem rule_11af47361a40_47 (e : Evidence) :
    review check_11af47361a40_47 e = .met ↔ fulfilled check_11af47361a40_47 e :=
  met_iff check_11af47361a40_47 e
example : tests check_11af47361a40_47 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第三十五条（节选）　物业服务人应当按照物业服务合同提供物业服务，
遵照依据核对
-/
def check_0ff0fc08b1af_35 : Rule := ⟨"物业服务人", .source, "按照", "物业服务合同", "提供物业服务"⟩
theorem rule_0ff0fc08b1af_35 (e : Evidence) :
    review check_0ff0fc08b1af_35 e = .met ↔ fulfilled check_0ff0fc08b1af_35 e :=
  met_iff check_0ff0fc08b1af_35 e
example : tests check_0ff0fc08b1af_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第六十一条（节选）　建设单位应当按照设计和规范要求，将拆迁安置房小区的配套用房和公共设施设备完善到位，
遵照依据核对
-/
def check_0ff0fc08b1af_61 : Rule := ⟨"建设单位", .source, "按照", "设计和规范要求", "将拆迁安置房小区的配套用房和公共设施设备完善到位"⟩
theorem rule_0ff0fc08b1af_61 (e : Evidence) :
    review check_0ff0fc08b1af_61 e = .met ↔ fulfilled check_0ff0fc08b1af_61 e :=
  met_iff check_0ff0fc08b1af_61 e
example : tests check_0ff0fc08b1af_61 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第二十九条（节选）　市、县级市、区人民政府应当按照吸毒人员数量核定社区戒毒康复工作所需经费，
遵照依据核对
-/
def check_53e35a4c877b_29 : Rule := ⟨"市、县级市、区人民政府", .source, "按照", "吸毒人员数量", "核定社区戒毒康复工作所需经费"⟩
theorem rule_53e35a4c877b_29 (e : Evidence) :
    review check_53e35a4c877b_29 e = .met ↔ fulfilled check_53e35a4c877b_29 e :=
  met_iff check_53e35a4c877b_29 e
example : tests check_53e35a4c877b_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第二十四条（节选）　市、蠡湖景区所在地的区人民政府及其有关部门应当采取措施，加强对蠡湖景区水域的保护，
明示途径核对
-/
def check_1c39d13e45bf_24 : Rule := ⟨"市、蠡湖景区所在地的区人民政府及其有关部门", .means, "采取", "措施", "加强对蠡湖景区水域的保护"⟩
theorem rule_1c39d13e45bf_24 (e : Evidence) :
    review check_1c39d13e45bf_24 e = .met ↔ fulfilled check_1c39d13e45bf_24 e :=
  met_iff check_1c39d13e45bf_24 e
example : tests check_1c39d13e45bf_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
