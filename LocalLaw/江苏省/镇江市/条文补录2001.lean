import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第六十九条（节选）　居（村）民委员会承担下列工作：（一）指导和监督业主自治，协助和配合街道办镇政府，建立健全物业管理工作机制；（二）牵头建立由业主、业主委员会、物业服务企业、居（村）民委员会组成的日常沟通、协商机制；（三）建立物业纠纷调解机制，及时协调、处理本社区内的物业管理矛盾纠纷；（四）参与监督住宅专项维修资金和公共收益的管理和使用；（五）法律、法规规定的其他工作。
清单职责适用
-/
def check_d7f796a17a9e_69 : Rule := ⟨.responsibility, "居（村）民委员会承担下列工作：", ["指导和监督业主自治，协助和配合街道办镇政府，建立健全物业管理工作机制", "牵头建立由业主、业主委员会、物业服务企业、居（村）民委员会组成的日常沟通、协商机制", "建立物业纠纷调解机制，及时协调、处理本社区内的物业管理矛盾纠纷", "参与监督住宅专项维修资金和公共收益的管理和使用", "法律、法规规定的其他工作"]⟩
theorem rule_d7f796a17a9e_69 (e : Evidence) (k : Nat) (s : String)
    (h : check_d7f796a17a9e_69.items[k]? = some s) (a : eligible e s) :
    review check_d7f796a17a9e_69 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_d7f796a17a9e_69 e k s h a
example : tests check_d7f796a17a9e_69 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第十九条（节选）　农贸市场开办者应当履行下列市容和环境卫生管理责任：（一）设置符合要求的垃圾分类收集容器，按照规定实行垃圾分类，制止违规倾倒垃圾等行为；（二）落实市容环卫责任人有关规定，及时清除场内污水、垃圾和废弃物，督促场内经营者保持场内环境整洁卫生；（三）规范设置摊位、商铺等，及时制止占道经营、乱堆乱放、摊位外溢等行为；（四）法律、法规规定的其他市容和环境卫生管理责任。
清单义务适用
-/
def check_2b7ce37ec522_19 : Rule := ⟨.duty, "农贸市场开办者应当履行下列市容和环境卫生管理责任：", ["设置符合要求的垃圾分类收集容器，按照规定实行垃圾分类，制止违规倾倒垃圾等行为", "落实市容环卫责任人有关规定，及时清除场内污水、垃圾和废弃物，督促场内经营者保持场内环境整洁卫生", "规范设置摊位、商铺等，及时制止占道经营、乱堆乱放、摊位外溢等行为", "法律、法规规定的其他市容和环境卫生管理责任"]⟩
theorem rule_2b7ce37ec522_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_2b7ce37ec522_19.items[k]? = some s) (a : eligible e s) :
    review check_2b7ce37ec522_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2b7ce37ec522_19 e k s h a
example : tests check_2b7ce37ec522_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第二十一条（节选）　历史城区保护范围内，建设行为应当遵循以下要求：（一）不得新建架空线路，已有架空线路应当逐步埋入地下；（二）新建建设项目实行雨污分流；（三）广场、人行道、传统街巷的地面铺装采用传统风貌的建筑材料。
清单义务适用
-/
def check_cb9e1d1b3a21_21 : Rule := ⟨.duty, "历史城区保护范围内，建设行为应当遵循以下要求：", ["不得新建架空线路，已有架空线路应当逐步埋入地下", "新建建设项目实行雨污分流", "广场、人行道、传统街巷的地面铺装采用传统风貌的建筑材料"]⟩
theorem rule_cb9e1d1b3a21_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_cb9e1d1b3a21_21.items[k]? = some s) (a : eligible e s) :
    review check_cb9e1d1b3a21_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cb9e1d1b3a21_21 e k s h a
example : tests check_cb9e1d1b3a21_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第四十一条（节选）　保护对象所在地的镇人民政府、街道办事处，应当履行下列保护责任：（一）开展日常巡查，及时发现并制止危害、破坏历史文化名城的行为；（二）发现保护对象受到损坏或者需要修缮的，及时报告上级人民政府；（三）保持保护范围内环境的整洁、美观；（四）市、县级市（区）人民政府确定的其他保护责任。
清单义务适用
-/
def check_cb9e1d1b3a21_41 : Rule := ⟨.duty, "保护对象所在地的镇人民政府、街道办事处，应当履行下列保护责任：", ["开展日常巡查，及时发现并制止危害、破坏历史文化名城的行为", "发现保护对象受到损坏或者需要修缮的，及时报告上级人民政府", "保持保护范围内环境的整洁、美观", "市、县级市（区）人民政府确定的其他保护责任"]⟩
theorem rule_cb9e1d1b3a21_41 (e : Evidence) (k : Nat) (s : String)
    (h : check_cb9e1d1b3a21_41.items[k]? = some s) (a : eligible e s) :
    review check_cb9e1d1b3a21_41 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cb9e1d1b3a21_41 e k s h a
example : tests check_cb9e1d1b3a21_41 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第四十三条（节选）　保护责任人应当履行以下义务：（一）负责保护对象的日常维护和保养；（二）及时修缮有损毁危险的保护对象；（三）接受所在地镇人民政府、街道办事处以及文物、应急管理等部门的检查和指导；（四）其他应当履行的保护责任。
清单义务适用
-/
def check_cb9e1d1b3a21_43 : Rule := ⟨.duty, "保护责任人应当履行以下义务：", ["负责保护对象的日常维护和保养", "及时修缮有损毁危险的保护对象", "接受所在地镇人民政府、街道办事处以及文物、应急管理等部门的检查和指导", "其他应当履行的保护责任"]⟩
theorem rule_cb9e1d1b3a21_43 (e : Evidence) (k : Nat) (s : String)
    (h : check_cb9e1d1b3a21_43.items[k]? = some s) (a : eligible e s) :
    review check_cb9e1d1b3a21_43 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cb9e1d1b3a21_43 e k s h a
example : tests check_cb9e1d1b3a21_43 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第十一条（节选）　房屋安全责任人应当承担下列房屋安全责任：（一）按照房屋权属证明记载的用途或者经依法批准的用途，合理使用房屋；（二）检查、维修房屋，及时消除安全隐患；（三）改建、扩建、装饰装修房屋符合有关规定；（四）按照规定委托房屋安全鉴定；（五）防治白蚁；（六）及时治理危险房屋；（七）监督房屋使用人安全使用房屋；（八）配合有关部门、镇人民政府、街道办事处开展房屋安全监督管理工作；（九）法律、法规规定的其他房屋安全责任。
清单义务适用
-/
def check_c5fafa6f8ab2_11 : Rule := ⟨.duty, "房屋安全责任人应当承担下列房屋安全责任：", ["按照房屋权属证明记载的用途或者经依法批准的用途，合理使用房屋", "检查、维修房屋，及时消除安全隐患", "改建、扩建、装饰装修房屋符合有关规定", "按照规定委托房屋安全鉴定", "防治白蚁", "及时治理危险房屋", "监督房屋使用人安全使用房屋", "配合有关部门、镇人民政府、街道办事处开展房屋安全监督管理工作", "法律、法规规定的其他房屋安全责任"]⟩
theorem rule_c5fafa6f8ab2_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_c5fafa6f8ab2_11.items[k]? = some s) (a : eligible e s) :
    review check_c5fafa6f8ab2_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c5fafa6f8ab2_11 e k s h a
example : tests check_c5fafa6f8ab2_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
原文节选
第十条（节选）　城市道路保洁应当采取下列扬尘污染防治措施：（一）城区主要道路实行机械化湿法低尘清扫，其他道路逐步实行机械化清扫；（二）在高温、干燥、静稳等容易产生扬尘污染的气象条件下，增加洒水以及冲洗频次，加大道路保洁力度。
清单义务适用
-/
def check_1e7b3b9168d1_10 : Rule := ⟨.duty, "城市道路保洁应当采取下列扬尘污染防治措施：", ["城区主要道路实行机械化湿法低尘清扫，其他道路逐步实行机械化清扫", "在高温、干燥、静稳等容易产生扬尘污染的气象条件下，增加洒水以及冲洗频次，加大道路保洁力度"]⟩
theorem rule_1e7b3b9168d1_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_1e7b3b9168d1_10.items[k]? = some s) (a : eligible e s) :
    review check_1e7b3b9168d1_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1e7b3b9168d1_10 e k s h a
example : tests check_1e7b3b9168d1_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
原文节选
第十一条（节选）　易产生扬尘污染的建材、化工、火电等工业企业，港口、码头、车站、停车场等场所，混凝土（沥青）搅拌站、预拌砂浆站、水稳拌和站等物料堆场和装卸作业，应当采取下列扬尘污染防治措施：（一）划分物料堆放区域和道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁；（二）物料堆放采用密闭仓储设备，或者采取设置不低于堆放高度的严密围挡、遮盖、喷淋、防风抑尘网等有效防尘措施；（三）装卸物料采取密闭、喷淋、洒水等有效防尘措施；（四）采取密闭输送设备作业的，在装料和卸料处加装除尘装置，并保证其正常使用；（五）场坪、路面进行硬化处理，配备车辆冲洗设施，保持出场车辆洁净。
清单义务适用
-/
def check_1e7b3b9168d1_11 : Rule := ⟨.duty, "易产生扬尘污染的建材、化工、火电等工业企业，港口、码头、车站、停车场等场所，混凝土（沥青）搅拌站、预拌砂浆站、水稳拌和站等物料堆场和装卸作业，应当采取下列扬尘污染防治措施：", ["划分物料堆放区域和道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁", "物料堆放采用密闭仓储设备，或者采取设置不低于堆放高度的严密围挡、遮盖、喷淋、防风抑尘网等有效防尘措施", "装卸物料采取密闭、喷淋、洒水等有效防尘措施", "采取密闭输送设备作业的，在装料和卸料处加装除尘装置，并保证其正常使用", "场坪、路面进行硬化处理，配备车辆冲洗设施，保持出场车辆洁净"]⟩
theorem rule_1e7b3b9168d1_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_1e7b3b9168d1_11.items[k]? = some s) (a : eligible e s) :
    review check_1e7b3b9168d1_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1e7b3b9168d1_11 e k s h a
example : tests check_1e7b3b9168d1_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第九条（节选）　市长江岸线保护规划应当明确下列内容：（一）长江岸线资源保护和利用的原则、目标和任务；（二）长江岸线资源的布局和功能区划；（三）长江岸线资源的具体区域和红线范围；（四）重点保护的长江岸线资源区域；（五）长江岸线资源的保护措施；（六）法律、法规规定应当纳入市长江岸线保护规划的其他内容。
清单义务适用
-/
def check_6e25e1714a0c_9 : Rule := ⟨.duty, "市长江岸线保护规划应当明确下列内容：", ["长江岸线资源保护和利用的原则、目标和任务", "长江岸线资源的布局和功能区划", "长江岸线资源的具体区域和红线范围", "重点保护的长江岸线资源区域", "长江岸线资源的保护措施", "法律、法规规定应当纳入市长江岸线保护规划的其他内容"]⟩
theorem rule_6e25e1714a0c_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_6e25e1714a0c_9.items[k]? = some s) (a : eligible e s) :
    review check_6e25e1714a0c_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6e25e1714a0c_9 e k s h a
example : tests check_6e25e1714a0c_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第十五条（节选）　长江岸线资源保留区内不得从事下列活动：（一）在饮用水水源二级保护区内新建、改建、扩建排放污染物的项目；（二）在水产种质资源保护区实验区内围垦、建设排污口；（三）法律、法规禁止的其他活动。
清单禁止适用
-/
def check_6e25e1714a0c_15 : Rule := ⟨.prohibition, "长江岸线资源保留区内不得从事下列活动：", ["在饮用水水源二级保护区内新建、改建、扩建排放污染物的项目", "在水产种质资源保护区实验区内围垦、建设排污口", "法律、法规禁止的其他活动"]⟩
theorem rule_6e25e1714a0c_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_6e25e1714a0c_15.items[k]? = some s) (a : eligible e s) :
    review check_6e25e1714a0c_15 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_6e25e1714a0c_15 e k s h a
example : tests check_6e25e1714a0c_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
