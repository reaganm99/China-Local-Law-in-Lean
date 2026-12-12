import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第十一条（节选）　市和县、区人民政府应当推动计量技术机构创新发展，引导企业完善计量管理制度和保障体系。
并列两项任务
-/
def check_59c390957df4_11 : Rule := ⟨"市和县、区人民政府", "推动计量技术机构创新发展", "引导企业完善计量管理制度和保障体系", []⟩
theorem rule_59c390957df4_11 (x : Record) :
    review check_59c390957df4_11 x = .missing ↔ gap check_59c390957df4_11 x :=
  missing_iff check_59c390957df4_11 x
example : tests check_59c390957df4_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第十三条（节选）　市和县、区人民政府应当完善知识产权激励机制，健全知识产权纠纷行政裁决、商业秘密保护工作制度，推进知识产权运用示范，加快培育一批专利密集型产品。
并列四项任务
-/
def check_59c390957df4_13 : Rule := ⟨"市和县、区人民政府", "完善知识产权激励机制", "健全知识产权纠纷行政裁决、商业秘密保护工作制度", ["推进知识产权运用示范", "加快培育一批专利密集型产品"]⟩
theorem rule_59c390957df4_13 (x : Record) :
    review check_59c390957df4_13 x = .missing ↔ gap check_59c390957df4_13 x :=
  missing_iff check_59c390957df4_13 x
example : tests check_59c390957df4_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第十六条（节选）　市和县、区人民政府应当实施品牌战略，培育拥有自主知识产权、核心技术和市场竞争力的产品品牌。
并列两项任务
-/
def check_59c390957df4_16 : Rule := ⟨"市和县、区人民政府", "实施品牌战略", "培育拥有自主知识产权、核心技术和市场竞争力的产品品牌", []⟩
theorem rule_59c390957df4_16 (x : Record) :
    review check_59c390957df4_16 x = .missing ↔ gap check_59c390957df4_16 x :=
  missing_iff check_59c390957df4_16 x
example : tests check_59c390957df4_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第二十条（节选）　市和县、区人民政府应当建立相关保障机制，组织开展首席质量官学习培训。
并列两项任务
-/
def check_59c390957df4_20 : Rule := ⟨"市和县、区人民政府", "建立相关保障机制", "组织开展首席质量官学习培训", []⟩
theorem rule_59c390957df4_20 (x : Record) :
    review check_59c390957df4_20 x = .missing ↔ gap check_59c390957df4_20 x :=
  missing_iff check_59c390957df4_20 x
example : tests check_59c390957df4_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第二十六条（节选）　市和县、区人民政府应当加强食品安全监管，建立健全协同监管机制，强化全链条监管合力。
并列三项任务
-/
def check_59c390957df4_26 : Rule := ⟨"市和县、区人民政府", "加强食品安全监管", "建立健全协同监管机制", ["强化全链条监管合力"]⟩
theorem rule_59c390957df4_26 (x : Record) :
    review check_59c390957df4_26 x = .missing ↔ gap check_59c390957df4_26 x :=
  missing_iff check_59c390957df4_26 x
example : tests check_59c390957df4_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第二十条（节选）　市、县、区人民政府应当建立行政审批违法行为举报投诉制度，公开举报投诉电话、邮箱，并健全举报、投诉、查处机制和保护举报人制度。
并列三项任务
-/
def check_0e9bc235eedd_20 : Rule := ⟨"市、县、区人民政府", "建立行政审批违法行为举报投诉制度", "公开举报投诉电话、邮箱", ["并健全举报、投诉、查处机制和保护举报人制度"]⟩
theorem rule_0e9bc235eedd_20 (x : Record) :
    review check_0e9bc235eedd_20 x = .missing ↔ gap check_0e9bc235eedd_20 x :=
  missing_iff check_0e9bc235eedd_20 x
example : tests check_0e9bc235eedd_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第四条（节选）　市和县、区人民政府应当加强对住宅小区物业管理工作的领导，建立住宅小区物业管理联席会议制度，协调解决物业管理中的重大问题。
并列三项任务
-/
def check_07db8bafcc31_4 : Rule := ⟨"市和县、区人民政府", "加强对住宅小区物业管理工作的领导", "建立住宅小区物业管理联席会议制度", ["协调解决物业管理中的重大问题"]⟩
theorem rule_07db8bafcc31_4 (x : Record) :
    review check_07db8bafcc31_4 x = .missing ↔ gap check_07db8bafcc31_4 x :=
  missing_iff check_07db8bafcc31_4 x
example : tests check_07db8bafcc31_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第三十六条（节选）　物业服务企业应当加强对业主住宅装饰装修活动的巡查，及时制止违规装修行为；
并列两项任务
-/
def check_07db8bafcc31_36 : Rule := ⟨"物业服务企业", "加强对业主住宅装饰装修活动的巡查", "及时制止违规装修行为", []⟩
theorem rule_07db8bafcc31_36 (x : Record) :
    review check_07db8bafcc31_36 x = .missing ↔ gap check_07db8bafcc31_36 x :=
  missing_iff check_07db8bafcc31_36 x
example : tests check_07db8bafcc31_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第四条（节选）　各级国家机关、社会团体、企事业单位和其他社会组织应当鼓励见义勇为行为，保护见义勇为人员。
并列两项任务
-/
def check_9043f43d9c55_4 : Rule := ⟨"各级国家机关、社会团体、企事业单位和其他社会组织", "鼓励见义勇为行为", "保护见义勇为人员", []⟩
theorem rule_9043f43d9c55_4 (x : Record) :
    review check_9043f43d9c55_4 x = .missing ↔ gap check_9043f43d9c55_4 x :=
  missing_iff check_9043f43d9c55_4 x
example : tests check_9043f43d9c55_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第七条（节选）　市和县、区人民政府应当制定优惠政策，引导和鼓励社会力量投资建设停车楼、地下停车场、机械式立体停车库等集约化的公共停车场。
并列两项任务
-/
def check_6c355f97f29f_7 : Rule := ⟨"市和县、区人民政府", "制定优惠政策", "引导和鼓励社会力量投资建设停车楼、地下停车场、机械式立体停车库等集约化的公共停车场", []⟩
theorem rule_6c355f97f29f_7 (x : Record) :
    review check_6c355f97f29f_7 x = .missing ↔ gap check_6c355f97f29f_7 x :=
  missing_iff check_6c355f97f29f_7 x
example : tests check_6c355f97f29f_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第二十四条（节选）　市场监督管理部门应当加强停车场价格等监督管理，依法查处违法经营行为。
并列两项任务
-/
def check_6c355f97f29f_24 : Rule := ⟨"市场监督管理部门", "加强停车场价格等监督管理", "依法查处违法经营行为", []⟩
theorem rule_6c355f97f29f_24 (x : Record) :
    review check_6c355f97f29f_24 x = .missing ↔ gap check_6c355f97f29f_24 x :=
  missing_iff check_6c355f97f29f_24 x
example : tests check_6c355f97f29f_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第二十四条（节选）　公园管理单位应当建立健全安全管理制度，加强安全管理，维护游览秩序；
并列三项任务
-/
def check_418d09fd4e43_24 : Rule := ⟨"公园管理单位", "建立健全安全管理制度", "加强安全管理", ["维护游览秩序"]⟩
theorem rule_418d09fd4e43_24 (x : Record) :
    review check_418d09fd4e43_24 x = .missing ↔ gap check_418d09fd4e43_24 x :=
  missing_iff check_418d09fd4e43_24 x
example : tests check_418d09fd4e43_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第四条（节选）　市和县、区人民政府应当加强对养犬管理工作的领导，建立由公安、城市管理、农业农村（畜牧兽医）、市场监管、卫生健康等部门组成的养犬管理协调工作机制，协调解决养犬管理工作中的重大问题。
并列三项任务
-/
def check_78121957ff9c_4 : Rule := ⟨"市和县、区人民政府", "加强对养犬管理工作的领导", "建立由公安、城市管理、农业农村（畜牧兽医）、市场监管、卫生健康等部门组成的养犬管理协调工作机制", ["协调解决养犬管理工作中的重大问题"]⟩
theorem rule_78121957ff9c_4 (x : Record) :
    review check_78121957ff9c_4 x = .missing ↔ gap check_78121957ff9c_4 x :=
  missing_iff check_78121957ff9c_4 x
example : tests check_78121957ff9c_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第六条（节选）　生态环境主管部门及其他负有扬尘污染防治监督管理职责的部门应当建立日常巡查制度，加强对扬尘污染的日常监督；
并列两项任务
-/
def check_a2f3a4273e43_6 : Rule := ⟨"生态环境主管部门及其他负有扬尘污染防治监督管理职责的部门", "建立日常巡查制度", "加强对扬尘污染的日常监督", []⟩
theorem rule_a2f3a4273e43_6 (x : Record) :
    review check_a2f3a4273e43_6 x = .missing ↔ gap check_a2f3a4273e43_6 x :=
  missing_iff check_a2f3a4273e43_6 x
example : tests check_a2f3a4273e43_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第三十条（节选）　市、县、区人民政府应当加强对退役士兵自主就业的指导和服务，采取组织职业介绍、就业推荐、专场招聘会等方式，扶持退役士兵自主就业。
并列三项任务
-/
def check_1733519e77a0_30 : Rule := ⟨"市、县、区人民政府", "加强对退役士兵自主就业的指导和服务", "采取组织职业介绍、就业推荐、专场招聘会等方式", ["扶持退役士兵自主就业"]⟩
theorem rule_1733519e77a0_30 (x : Record) :
    review check_1733519e77a0_30 x = .missing ↔ gap check_1733519e77a0_30 x :=
  missing_iff check_1733519e77a0_30 x
example : tests check_1733519e77a0_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第三十一条（节选）　市和县、区人民政府及有关单位应当引导社会组织参与社会文明建设，发挥社会公益、慈善组织在文明行为促进工作中的作用。
并列两项任务
-/
def check_8331c10064b1_31 : Rule := ⟨"市和县、区人民政府及有关单位", "引导社会组织参与社会文明建设", "发挥社会公益、慈善组织在文明行为促进工作中的作用", []⟩
theorem rule_8331c10064b1_31 (x : Record) :
    review check_8331c10064b1_31 x = .missing ↔ gap check_8331c10064b1_31 x :=
  missing_iff check_8331c10064b1_31 x
example : tests check_8331c10064b1_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第七条（节选）　市、县生态环境行政主管部门应当建立投诉举报制度，公布受理方式。
并列两项任务
-/
def check_f7d4b1485ddf_7 : Rule := ⟨"市、县生态环境行政主管部门", "建立投诉举报制度", "公布受理方式", []⟩
theorem rule_f7d4b1485ddf_7 (x : Record) :
    review check_f7d4b1485ddf_7 x = .missing ↔ gap check_f7d4b1485ddf_7 x :=
  missing_iff check_f7d4b1485ddf_7 x
example : tests check_f7d4b1485ddf_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第十三条（节选）　市和县、区人民政府应当推进再生水利用设施建设，提高污水再生利用率。
并列两项任务
-/
def check_7faa80535d7c_13 : Rule := ⟨"市和县、区人民政府", "推进再生水利用设施建设", "提高污水再生利用率", []⟩
theorem rule_7faa80535d7c_13 (x : Record) :
    review check_7faa80535d7c_13 x = .missing ↔ gap check_7faa80535d7c_13 x :=
  missing_iff check_7faa80535d7c_13 x
example : tests check_7faa80535d7c_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第十八条（节选）　市和县、区人民政府及其有关部门应当加强淮南牛肉汤食品安全监测体系建设，落实食品安全风险监测、检验检测、抽查抽检、应急处置等机制，指导和督促淮南牛肉汤生产经营主体落实食品安全主体责任。
并列三项任务
-/
def check_ee3e9f77467a_18 : Rule := ⟨"市和县、区人民政府及其有关部门", "加强淮南牛肉汤食品安全监测体系建设", "落实食品安全风险监测、检验检测、抽查抽检、应急处置等机制", ["指导和督促淮南牛肉汤生产经营主体落实食品安全主体责任"]⟩
theorem rule_ee3e9f77467a_18 (x : Record) :
    review check_ee3e9f77467a_18 x = .missing ↔ gap check_ee3e9f77467a_18 x :=
  missing_iff check_ee3e9f77467a_18 x
example : tests check_ee3e9f77467a_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第二十四条（节选）　农业农村、市场监督管理等有关部门应当加强淮南牛肉汤集体商标、区域公用品牌、地理标志的宣传、运用和保护，支持行业社会组织依法申请注册淮南牛肉汤国际商标，鼓励淮南牛肉汤生产经营主体加强品牌创建、宣传和运用。
并列三项任务
-/
def check_ee3e9f77467a_24 : Rule := ⟨"农业农村、市场监督管理等有关部门", "加强淮南牛肉汤集体商标、区域公用品牌、地理标志的宣传、运用和保护", "支持行业社会组织依法申请注册淮南牛肉汤国际商标", ["鼓励淮南牛肉汤生产经营主体加强品牌创建、宣传和运用"]⟩
theorem rule_ee3e9f77467a_24 (x : Record) :
    review check_ee3e9f77467a_24 x = .missing ↔ gap check_ee3e9f77467a_24 x :=
  missing_iff check_ee3e9f77467a_24 x
example : tests check_ee3e9f77467a_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第二十五条（节选）　市和县、区人民政府及其有关部门应当支持淮南牛肉汤行业社会组织、生产经营主体举办淮南牛肉汤美食节、展示展销推介等活动，提升淮南牛肉汤的影响力和吸引力。
并列两项任务
-/
def check_ee3e9f77467a_25 : Rule := ⟨"市和县、区人民政府及其有关部门", "支持淮南牛肉汤行业社会组织、生产经营主体举办淮南牛肉汤美食节、展示展销推介等活动", "提升淮南牛肉汤的影响力和吸引力", []⟩
theorem rule_ee3e9f77467a_25 (x : Record) :
    review check_ee3e9f77467a_25 x = .missing ↔ gap check_ee3e9f77467a_25 x :=
  missing_iff check_ee3e9f77467a_25 x
example : tests check_ee3e9f77467a_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第二十六条（节选）　企业、高等院校、科研机构应当建立科技人员的科研诚信档案制度，记录本单位科技人员违反科研诚信的行为。
并列两项任务
-/
def check_f6f7d46389e4_26 : Rule := ⟨"企业、高等院校、科研机构", "建立科技人员的科研诚信档案制度", "记录本单位科技人员违反科研诚信的行为", []⟩
theorem rule_f6f7d46389e4_26 (x : Record) :
    review check_f6f7d46389e4_26 x = .missing ↔ gap check_f6f7d46389e4_26 x :=
  missing_iff check_f6f7d46389e4_26 x
example : tests check_f6f7d46389e4_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
