import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第十九条（节选）　市、县级人民政府应当组织和引导建立与桂林喀斯特景观资源可持续利用相适应的产业发展模式，优化产业结构和规划布局，构建绿色、低碳、循环发展的经济体系，支持环境友好型项目和企业，推动产业绿色转型发展。
并列五项任务
-/
def check_1b515a7a18f3_19 : Rule := ⟨"市、县级人民政府", "组织和引导建立与桂林喀斯特景观资源可持续利用相适应的产业发展模式", "优化产业结构和规划布局", ["构建绿色、低碳、循环发展的经济体系", "支持环境友好型项目和企业", "推动产业绿色转型发展"]⟩
theorem rule_1b515a7a18f3_19 (x : Record) :
    review check_1b515a7a18f3_19 x = .missing ↔ gap check_1b515a7a18f3_19 x :=
  missing_iff check_1b515a7a18f3_19 x
example : tests check_1b515a7a18f3_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第二十四条（节选）　市、县级人民政府应当加强喀斯特景观资源保护范围内的旅游基础设施、信息化服务设施和公共服务体系建设，构建与国际接轨的旅游供给和保障机制，统筹推进生态旅游业发展。
并列三项任务
-/
def check_1b515a7a18f3_24 : Rule := ⟨"市、县级人民政府", "加强喀斯特景观资源保护范围内的旅游基础设施、信息化服务设施和公共服务体系建设", "构建与国际接轨的旅游供给和保障机制", ["统筹推进生态旅游业发展"]⟩
theorem rule_1b515a7a18f3_24 (x : Record) :
    review check_1b515a7a18f3_24 x = .missing ↔ gap check_1b515a7a18f3_24 x :=
  missing_iff check_1b515a7a18f3_24 x
example : tests check_1b515a7a18f3_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第二十五条（节选）　市、县级人民政府应当采取措施，鼓励和支持喀斯特景观资源保护范围内农村居民以多种形式参与旅游业，扶持农村居民开发观光、民俗、休闲等具有地方特色的乡村旅游项目。
并列三项任务
-/
def check_1b515a7a18f3_25 : Rule := ⟨"市、县级人民政府", "采取措施", "鼓励和支持喀斯特景观资源保护范围内农村居民以多种形式参与旅游业", ["扶持农村居民开发观光、民俗、休闲等具有地方特色的乡村旅游项目"]⟩
theorem rule_1b515a7a18f3_25 (x : Record) :
    review check_1b515a7a18f3_25 x = .missing ↔ gap check_1b515a7a18f3_25 x :=
  missing_iff check_1b515a7a18f3_25 x
example : tests check_1b515a7a18f3_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第十七条（节选）　城市绿化行政主管部门应当制定城市绿地管理养护有关标准和技术规范，并组织实施；
并列两项任务
-/
def check_745aa61d92a0_17 : Rule := ⟨"城市绿化行政主管部门", "制定城市绿地管理养护有关标准和技术规范", "并组织实施", []⟩
theorem rule_745aa61d92a0_17 (x : Record) :
    review check_745aa61d92a0_17 x = .missing ↔ gap check_745aa61d92a0_17 x :=
  missing_iff check_745aa61d92a0_17 x
example : tests check_745aa61d92a0_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第二十六条（节选）　政务服务监督管理部门应当加强政务服务监督，组织政务服务部门建立健全与市场主体和人民群众的沟通机制。
并列两项任务
-/
def check_52a04dfa5f88_26 : Rule := ⟨"政务服务监督管理部门", "加强政务服务监督", "组织政务服务部门建立健全与市场主体和人民群众的沟通机制", []⟩
theorem rule_52a04dfa5f88_26 (x : Record) :
    review check_52a04dfa5f88_26 x = .missing ↔ gap check_52a04dfa5f88_26 x :=
  missing_iff check_52a04dfa5f88_26 x
example : tests check_52a04dfa5f88_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立由网信、价格、公安、劳动、生态环境、交通运输、商务、旅游、市场监管、城市管理、税务、消防等主管部门和漓江风景名胜区管理机构组成的联席会议制度，协调处理旅游市场秩序综合监督管理工作。
并列两项任务
-/
def check_21f5f5333ce7_8 : Rule := ⟨"市、县（市、区）人民政府", "建立由网信、价格、公安、劳动、生态环境、交通运输、商务、旅游、市场监管、城市管理、税务、消防等主管部门和漓江风景名胜区管理机构组成的联席会议制度", "协调处理旅游市场秩序综合监督管理工作", []⟩
theorem rule_21f5f5333ce7_8 (x : Record) :
    review check_21f5f5333ce7_8 x = .missing ↔ gap check_21f5f5333ce7_8 x :=
  missing_iff check_21f5f5333ce7_8 x
example : tests check_21f5f5333ce7_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第十条（节选）　市、县级人民政府工业和信息化、商务、财政等主管部门应当推动制定财政、创新、人才、土地、金融、产业等政策，支持桂林米粉产业园区、特色街区等产业集聚区建设，支持鲜湿米粉、干米粉、辅料、卤水等加工基地和相关设施、设备、器皿、餐具等制造基地建设，推动即食米粉和预包装米粉实现规模化生产，培育壮大桂林米粉产业集群。
并列五项任务
-/
def check_5b2b4ccb410b_10 : Rule := ⟨"市、县级人民政府工业和信息化、商务、财政等主管部门", "推动制定财政、创新、人才、土地、金融、产业等政策", "支持桂林米粉产业园区、特色街区等产业集聚区建设", ["支持鲜湿米粉、干米粉、辅料、卤水等加工基地和相关设施、设备、器皿、餐具等制造基地建设", "推动即食米粉和预包装米粉实现规模化生产", "培育壮大桂林米粉产业集群"]⟩
theorem rule_5b2b4ccb410b_10 (x : Record) :
    review check_5b2b4ccb410b_10 x = .missing ↔ gap check_5b2b4ccb410b_10 x :=
  missing_iff check_5b2b4ccb410b_10 x
example : tests check_5b2b4ccb410b_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第十三条（节选）　市、县级人民政府工业和信息化、商务、文化广电和旅游等主管部门应当制定相关政策措施，支持桂林米粉产业生产经营者通过建设桂林米粉交易中心，参加大型展会、交易会，开展网络经营、连锁经营等途径跨区域拓展市场。
并列四项任务
-/
def check_5b2b4ccb410b_13 : Rule := ⟨"市、县级人民政府工业和信息化、商务、文化广电和旅游等主管部门", "制定相关政策措施", "支持桂林米粉产业生产经营者通过建设桂林米粉交易中心", ["参加大型展会、交易会", "开展网络经营、连锁经营等途径跨区域拓展市场"]⟩
theorem rule_5b2b4ccb410b_13 (x : Record) :
    review check_5b2b4ccb410b_13 x = .missing ↔ gap check_5b2b4ccb410b_13 x :=
  missing_iff check_5b2b4ccb410b_13 x
example : tests check_5b2b4ccb410b_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第十九条（节选）　市、县级人民政府市场监督管理部门应当加强桂林米粉地理标志证明商标使用情况的监督管理，支持和推动桂林米粉产业生产经营者申请、使用桂林米粉地理标志证明商标，建立健全维权保护机制，保护注册人和使用人的合法权益。
并列四项任务
-/
def check_5b2b4ccb410b_19 : Rule := ⟨"市、县级人民政府市场监督管理部门", "加强桂林米粉地理标志证明商标使用情况的监督管理", "支持和推动桂林米粉产业生产经营者申请、使用桂林米粉地理标志证明商标", ["建立健全维权保护机制", "保护注册人和使用人的合法权益"]⟩
theorem rule_5b2b4ccb410b_19 (x : Record) :
    review check_5b2b4ccb410b_19 x = .missing ↔ gap check_5b2b4ccb410b_19 x :=
  missing_iff check_5b2b4ccb410b_19 x
example : tests check_5b2b4ccb410b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第二十条（节选）　漓江风景名胜区管理机构应当建立健全安全保障制度，加强安全管理，保障游览安全，并督促风景名胜区内的经营单位接受有关部门依照法律、法规进行的监督检查；
并列四项任务
-/
def check_fdd725fcc9f1_20 : Rule := ⟨"漓江风景名胜区管理机构", "建立健全安全保障制度", "加强安全管理", ["保障游览安全", "并督促风景名胜区内的经营单位接受有关部门依照法律、法规进行的监督检查"]⟩
theorem rule_fdd725fcc9f1_20 (x : Record) :
    review check_fdd725fcc9f1_20 x = .missing ↔ gap check_fdd725fcc9f1_20 x :=
  missing_iff check_fdd725fcc9f1_20 x
example : tests check_fdd725fcc9f1_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第六条（节选）　市人民政府应当建立灵渠保护协调机制，统筹协调解决灵渠保护、管理、利用和文化交流的重大事项。
并列两项任务
-/
def check_7d08e748f54f_6 : Rule := ⟨"市人民政府", "建立灵渠保护协调机制", "统筹协调解决灵渠保护、管理、利用和文化交流的重大事项", []⟩
theorem rule_7d08e748f54f_6 (x : Record) :
    review check_7d08e748f54f_6 x = .missing ↔ gap check_7d08e748f54f_6 x :=
  missing_iff check_7d08e748f54f_6 x
example : tests check_7d08e748f54f_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第三十条（节选）　兴安县人民政府文物行政主管部门应当做好灵渠利用的监督管理工作，提供指导和服务。
并列两项任务
-/
def check_7d08e748f54f_30 : Rule := ⟨"兴安县人民政府文物行政主管部门", "做好灵渠利用的监督管理工作", "提供指导和服务", []⟩
theorem rule_7d08e748f54f_30 (x : Record) :
    review check_7d08e748f54f_30 x = .missing ↔ gap check_7d08e748f54f_30 x :=
  missing_iff check_7d08e748f54f_30 x
example : tests check_7d08e748f54f_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第八条（节选）　市、县级人民政府及其相关部门应当开展石刻保护的宣传教育，提高公民的石刻保护意识。
并列两项任务
-/
def check_3054a57c1cae_8 : Rule := ⟨"市、县级人民政府及其相关部门", "开展石刻保护的宣传教育", "提高公民的石刻保护意识", []⟩
theorem rule_3054a57c1cae_8 (x : Record) :
    review check_3054a57c1cae_8 x = .missing ↔ gap check_3054a57c1cae_8 x :=
  missing_iff check_3054a57c1cae_8 x
example : tests check_3054a57c1cae_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第三十二条（节选）　市、县级人民政府应当支持石刻博物馆、石刻数据库共享平台及石刻数字化展示系统建设，采取多种形式促进石刻文化走进大众文化生活。
并列两项任务
-/
def check_3054a57c1cae_32 : Rule := ⟨"市、县级人民政府", "支持石刻博物馆、石刻数据库共享平台及石刻数字化展示系统建设", "采取多种形式促进石刻文化走进大众文化生活", []⟩
theorem rule_3054a57c1cae_32 (x : Record) :
    review check_3054a57c1cae_32 x = .missing ↔ gap check_3054a57c1cae_32 x :=
  missing_iff check_3054a57c1cae_32 x
example : tests check_3054a57c1cae_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第八条（节选）　市、县级红军长征湘江战役文化保护传承机构应当做好红军长征精神传承和弘扬工作，落实红军长征湘江战役烈士纪念设施建设保护总体规划，做好红军长征湘江战役红色资源的收集挖掘、整理、研究和利用等工作。
并列三项任务
-/
def check_dc4a1faa0598_8 : Rule := ⟨"市、县级红军长征湘江战役文化保护传承机构", "做好红军长征精神传承和弘扬工作", "落实红军长征湘江战役烈士纪念设施建设保护总体规划", ["做好红军长征湘江战役红色资源的收集挖掘、整理、研究和利用等工作"]⟩
theorem rule_dc4a1faa0598_8 (x : Record) :
    review check_dc4a1faa0598_8 x = .missing ↔ gap check_dc4a1faa0598_8 x :=
  missing_iff check_dc4a1faa0598_8 x
example : tests check_dc4a1faa0598_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第十条（节选）　市、县级红军长征湘江战役文化保护传承机构和红色资源管理部门应当加强本行政区域内红军长征湘江战役红色资源的调查、认定、调整工作，实行动态管理。
并列两项任务
-/
def check_dc4a1faa0598_10 : Rule := ⟨"市、县级红军长征湘江战役文化保护传承机构和红色资源管理部门", "加强本行政区域内红军长征湘江战役红色资源的调查、认定、调整工作", "实行动态管理", []⟩
theorem rule_dc4a1faa0598_10 (x : Record) :
    review check_dc4a1faa0598_10 x = .missing ↔ gap check_dc4a1faa0598_10 x :=
  missing_iff check_dc4a1faa0598_10 x
example : tests check_dc4a1faa0598_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1
原文节选
第三条（节选）　市、县级人民政府应当加强对销售、燃放烟花爆竹管理工作的组织领导，统筹协调销售、燃放烟花爆竹管理工作中的有关事项。
并列两项任务
-/
def check_a10ba7c18188_3 : Rule := ⟨"市、县级人民政府", "加强对销售、燃放烟花爆竹管理工作的组织领导", "统筹协调销售、燃放烟花爆竹管理工作中的有关事项", []⟩
theorem rule_a10ba7c18188_3 (x : Record) :
    review check_a10ba7c18188_3 x = .missing ↔ gap check_a10ba7c18188_3 x :=
  missing_iff check_a10ba7c18188_3 x
example : tests check_a10ba7c18188_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文节选
第四条（节选）　市人民政府、灵川县人民政府应当建立青狮潭水库饮用水水源保护联席会议制度和应急联动、联合执法等联防联控工作机制，协调有关行政主管部门解决有关重大事项。
并列两项任务
-/
def check_d6a1c16629ae_4 : Rule := ⟨"市人民政府、灵川县人民政府", "建立青狮潭水库饮用水水源保护联席会议制度和应急联动、联合执法等联防联控工作机制", "协调有关行政主管部门解决有关重大事项", []⟩
theorem rule_d6a1c16629ae_4 (x : Record) :
    review check_d6a1c16629ae_4 x = .missing ↔ gap check_d6a1c16629ae_4 x :=
  missing_iff check_d6a1c16629ae_4 x
example : tests check_d6a1c16629ae_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
