import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当采取以下措施强化科技金融保障：（一）健全产业科技创新基金体系，发挥基金支持重点产业科创项目和引导社会资本投资重点产业领域的作用，按照规定合理设置政府资金出资比例，支持建立基金管理容错机制，完善政府投资退出机制；（二）鼓励和引导金融机构和地方金融组织面向科技型企业开展知识产权质押贷款、信用贷款、投贷联动、融资租赁等服务；（三）鼓励保险、担保机构为科技型企业产品研发、自主创新成果转化和产业化以及数据安全、知识产权保护、技术设备首购首用等提供保险、担保服务；（四）加强分类指导，鼓励和支持符合条件的科技型企业在境内外多层次资本市场挂牌上市；（五）建立科技创新政策信息沟通机制，定期发布科技型企业创新能力评估结果，鼓励商业银行设立科技支行、科技金融专营机构，提供适应科技型企业需求的金融产品和服务。
清单义务适用
-/
def check_a3dfeb309317_28 : Rule := ⟨.duty, "市、县（市、区）人民政府应当采取以下措施强化科技金融保障：", ["健全产业科技创新基金体系，发挥基金支持重点产业科创项目和引导社会资本投资重点产业领域的作用，按照规定合理设置政府资金出资比例，支持建立基金管理容错机制，完善政府投资退出机制", "鼓励和引导金融机构和地方金融组织面向科技型企业开展知识产权质押贷款、信用贷款、投贷联动、融资租赁等服务", "鼓励保险、担保机构为科技型企业产品研发、自主创新成果转化和产业化以及数据安全、知识产权保护、技术设备首购首用等提供保险、担保服务", "加强分类指导，鼓励和支持符合条件的科技型企业在境内外多层次资本市场挂牌上市", "建立科技创新政策信息沟通机制，定期发布科技型企业创新能力评估结果，鼓励商业银行设立科技支行、科技金融专营机构，提供适应科技型企业需求的金融产品和服务"]⟩
theorem rule_a3dfeb309317_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_a3dfeb309317_28.items[k]? = some s) (a : eligible e s) :
    review check_a3dfeb309317_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a3dfeb309317_28 e k s h a
example : tests check_a3dfeb309317_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第十二条（节选）　电梯制造单位对电梯安全性能负责，对产品质量安全承担主体责任，并履行下列义务：（一）应当向电梯使用单位提供电梯备品备件，明示备品备件、维修价格、主要部件和安全保护装置的质量保证期限，在质量保证期限内存在质量问题的，予以免费修理或者更换；（二）不得采用任何技术手段限制电梯正常的修理、维护保养或者影响电梯正常使用；（三）应当配备、开放视频监控、远程监测和一键救援通话等相关数据接口，数据接口应当符合公共数据标准。
清单义务适用
-/
def check_a3a0b2eb69ac_12 : Rule := ⟨.duty, "电梯制造单位对电梯安全性能负责，对产品质量安全承担主体责任，并履行下列义务：", ["应当向电梯使用单位提供电梯备品备件，明示备品备件、维修价格、主要部件和安全保护装置的质量保证期限，在质量保证期限内存在质量问题的，予以免费修理或者更换", "不得采用任何技术手段限制电梯正常的修理、维护保养或者影响电梯正常使用", "应当配备、开放视频监控、远程监测和一键救援通话等相关数据接口，数据接口应当符合公共数据标准"]⟩
theorem rule_a3a0b2eb69ac_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_a3a0b2eb69ac_12.items[k]? = some s) (a : eligible e s) :
    review check_a3a0b2eb69ac_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a3a0b2eb69ac_12 e k s h a
example : tests check_a3a0b2eb69ac_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第二十条（节选）　电梯使用单位是电梯使用安全的责任主体，应当履行下列日常管理义务：（一）按照国家和省有关规定设置电梯安全管理机构或者配备安全管理人员；（二）确保电梯的使用、维护保养、修理和改造符合相关法律、法规、技术规范的要求；（三）电梯需要停止使用的，应当采取规范的防护措施，并公告停止使用情况；（四）确保已安装的电梯应急照明设备、紧急报警装置、电梯运行远程监测装置、电梯机房温度调节装置、断电自动平层装置、智能识别阻拦系统、公共安全视频监控设施和通话装置等有效运行；（五）对维护保养进行现场监督和确认，配合做好现场安全工作；（六）在电梯轿厢内显著位置张贴使用标志、统一的应急救援标志，以及安全注意事项和警示标志等，并保持其完好；（七）运载易造成电梯损坏的物品时，采取有效的安全防护技术措施或者安排人员进行现场管理；（八）在电梯内安装广告设施不得影响电梯使用安全；（九）开展安全、文明乘梯宣传教育，发现不文明乘梯行为，采取有效措施予以劝阻；（十）购买产品质量可追溯的电梯主要部件和安全保护装置，不得采购国家明令淘汰或者已经报废的零部件用于电梯修理；（十一）不得改变或者影响电梯的消防联动控制功能，不得改变或者影响消防电梯消防控制模式的优先级；（十二）法律、法规以及安全技术规范规定的其他义务。
清单义务适用
-/
def check_a3a0b2eb69ac_20 : Rule := ⟨.duty, "电梯使用单位是电梯使用安全的责任主体，应当履行下列日常管理义务：", ["按照国家和省有关规定设置电梯安全管理机构或者配备安全管理人员", "确保电梯的使用、维护保养、修理和改造符合相关法律、法规、技术规范的要求", "电梯需要停止使用的，应当采取规范的防护措施，并公告停止使用情况", "确保已安装的电梯应急照明设备、紧急报警装置、电梯运行远程监测装置、电梯机房温度调节装置、断电自动平层装置、智能识别阻拦系统、公共安全视频监控设施和通话装置等有效运行", "对维护保养进行现场监督和确认，配合做好现场安全工作", "在电梯轿厢内显著位置张贴使用标志、统一的应急救援标志，以及安全注意事项和警示标志等，并保持其完好", "运载易造成电梯损坏的物品时，采取有效的安全防护技术措施或者安排人员进行现场管理", "在电梯内安装广告设施不得影响电梯使用安全", "开展安全、文明乘梯宣传教育，发现不文明乘梯行为，采取有效措施予以劝阻", "购买产品质量可追溯的电梯主要部件和安全保护装置，不得采购国家明令淘汰或者已经报废的零部件用于电梯修理", "不得改变或者影响电梯的消防联动控制功能，不得改变或者影响消防电梯消防控制模式的优先级", "法律、法规以及安全技术规范规定的其他义务"]⟩
theorem rule_a3a0b2eb69ac_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_a3a0b2eb69ac_20.items[k]? = some s) (a : eligible e s) :
    review check_a3a0b2eb69ac_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a3a0b2eb69ac_20 e k s h a
example : tests check_a3a0b2eb69ac_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第二十五条（节选）　市、县（市、区）人民政府以及民政、教育、医疗保障、住房和城乡建设、共产主义青年团、妇女联合会、残疾人联合会、关心下一代工作委员会等部门、单位应当按照各自职责做好下列儿童福利保障工作：（一）开设儿童救助保护热线电话，提供政策咨询、权益维护、心理疏导等服务；（二）按照家庭尽责、政府主导、全民关爱、标本兼治的原则完善农村留守儿童关爱服务体系，建立健全强制报告、应急处置、评估帮扶、监护干预等救助保护机制，切实保障农村留守儿童合法权益。
清单义务适用
-/
def check_f52c6c48e12c_25 : Rule := ⟨.duty, "市、县（市、区）人民政府以及民政、教育、医疗保障、住房和城乡建设、共产主义青年团、妇女联合会、残疾人联合会、关心下一代工作委员会等部门、单位应当按照各自职责做好下列儿童福利保障工作：", ["开设儿童救助保护热线电话，提供政策咨询、权益维护、心理疏导等服务", "按照家庭尽责、政府主导、全民关爱、标本兼治的原则完善农村留守儿童关爱服务体系，建立健全强制报告、应急处置、评估帮扶、监护干预等救助保护机制，切实保障农村留守儿童合法权益"]⟩
theorem rule_f52c6c48e12c_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_f52c6c48e12c_25.items[k]? = some s) (a : eligible e s) :
    review check_f52c6c48e12c_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f52c6c48e12c_25 e k s h a
example : tests check_f52c6c48e12c_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第十条（节选）　扬州市大运河文化遗产保护规划应当明确下列内容：（一）保护目标和原则；（二）文化遗产构成要素；（三）文化遗产综合评估；（四）保护范围和建设控制地带；（五）保护重点、标准和具体措施；（六）传承和利用措施；（七）其他需要纳入保护规划的内容。
清单义务适用
-/
def check_cf5176a3d232_10 : Rule := ⟨.duty, "扬州市大运河文化遗产保护规划应当明确下列内容：", ["保护目标和原则", "文化遗产构成要素", "文化遗产综合评估", "保护范围和建设控制地带", "保护重点、标准和具体措施", "传承和利用措施", "其他需要纳入保护规划的内容"]⟩
theorem rule_cf5176a3d232_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_cf5176a3d232_10.items[k]? = some s) (a : eligible e s) :
    review check_cf5176a3d232_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cf5176a3d232_10 e k s h a
example : tests check_cf5176a3d232_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第十五条（节选）　房屋建筑及其附属设施的建设施工，除遵守本条例第十三条的规定外，还应当采取下列扬尘污染防治措施：（一）对施工工地的作业区、生活区进行硬化处理，道路满足安全通行、卫生保洁的需要；（二）建筑施工脚手架外侧按照规范设置有效抑尘的密目防尘网，拆除脚手架清理残留灰渣时采取防尘措施；（三）清扫楼层内、高空平台的建筑垃圾时采取洒水抑尘等防尘措施，禁止高空抛撒建筑垃圾。
清单义务适用
-/
def check_6a78c034ec17_15 : Rule := ⟨.duty, "房屋建筑及其附属设施的建设施工，除遵守本条例第十三条的规定外，还应当采取下列扬尘污染防治措施：", ["对施工工地的作业区、生活区进行硬化处理，道路满足安全通行、卫生保洁的需要", "建筑施工脚手架外侧按照规范设置有效抑尘的密目防尘网，拆除脚手架清理残留灰渣时采取防尘措施", "清扫楼层内、高空平台的建筑垃圾时采取洒水抑尘等防尘措施，禁止高空抛撒建筑垃圾"]⟩
theorem rule_6a78c034ec17_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_6a78c034ec17_15.items[k]? = some s) (a : eligible e s) :
    review check_6a78c034ec17_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6a78c034ec17_15 e k s h a
example : tests check_6a78c034ec17_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第十六条（节选）　装饰装修施工，除遵守本条例第十三条的规定外，还应当采取下列扬尘污染防治措施：（一）易产生扬尘的装饰装修材料采取覆盖措施，粉末状材料密封存放；（二）墙体拆改、机械开槽作业时采取局部封闭等防尘措施；（三）清扫装饰装修垃圾时采取洒水抑尘等防尘措施；（四）装饰装修垃圾及时清理、密闭清运，并投放到指定地点，不得随意倾倒、抛撒、堆放。
清单义务适用
-/
def check_6a78c034ec17_16 : Rule := ⟨.duty, "装饰装修施工，除遵守本条例第十三条的规定外，还应当采取下列扬尘污染防治措施：", ["易产生扬尘的装饰装修材料采取覆盖措施，粉末状材料密封存放", "墙体拆改、机械开槽作业时采取局部封闭等防尘措施", "清扫装饰装修垃圾时采取洒水抑尘等防尘措施", "装饰装修垃圾及时清理、密闭清运，并投放到指定地点，不得随意倾倒、抛撒、堆放"]⟩
theorem rule_6a78c034ec17_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_6a78c034ec17_16.items[k]? = some s) (a : eligible e s) :
    review check_6a78c034ec17_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6a78c034ec17_16 e k s h a
example : tests check_6a78c034ec17_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第十七条（节选）　城市道路、地下管线等市政基础设施工程施工，除遵守本条例第十三条的规定外，还应当采取下列扬尘污染防治措施：（一）实施路面切割、破碎等作业时，采取洒水、喷淋等防尘措施；（二）采取分段作业的，及时进行土方回填，回填后的沟槽采取覆盖、洒水抑尘等防尘措施；（三）使用风钻挖掘地面和清扫施工现场时，进行洒水抑尘；（四）道路路面严重破损的，及时修复并整洁清理。
清单义务适用
-/
def check_6a78c034ec17_17 : Rule := ⟨.duty, "城市道路、地下管线等市政基础设施工程施工，除遵守本条例第十三条的规定外，还应当采取下列扬尘污染防治措施：", ["实施路面切割、破碎等作业时，采取洒水、喷淋等防尘措施", "采取分段作业的，及时进行土方回填，回填后的沟槽采取覆盖、洒水抑尘等防尘措施", "使用风钻挖掘地面和清扫施工现场时，进行洒水抑尘", "道路路面严重破损的，及时修复并整洁清理"]⟩
theorem rule_6a78c034ec17_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_6a78c034ec17_17.items[k]? = some s) (a : eligible e s) :
    review check_6a78c034ec17_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6a78c034ec17_17 e k s h a
example : tests check_6a78c034ec17_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第十九条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当采取下列扬尘污染防治措施防止物料遗撒造成扬尘污染：（一）采取密闭或者其他有效措施防止物料遗撒，并按照规定路线行驶；（二）及时冲洗，上路行驶过程中保持清洁；（三）法律、法规的其他相关规定。
清单义务适用
-/
def check_6a78c034ec17_19 : Rule := ⟨.duty, "运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当采取下列扬尘污染防治措施防止物料遗撒造成扬尘污染：", ["采取密闭或者其他有效措施防止物料遗撒，并按照规定路线行驶", "及时冲洗，上路行驶过程中保持清洁", "法律、法规的其他相关规定"]⟩
theorem rule_6a78c034ec17_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_6a78c034ec17_19.items[k]? = some s) (a : eligible e s) :
    review check_6a78c034ec17_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6a78c034ec17_19 e k s h a
example : tests check_6a78c034ec17_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第二十二条（节选）　城市道路保洁和养护作业，应当采取下列扬尘污染防治措施：（一）结合天气状况，合理安排城市道路洒水以及冲洗频次，并保持作业车辆干净；（二）具备机械化作业条件的，实行机械化清扫保洁作业；（三）采用人工方式清扫的，符合市容环境卫生作业服务规范；（四）法律、法规的其他相关规定。
清单义务适用
-/
def check_6a78c034ec17_22 : Rule := ⟨.duty, "城市道路保洁和养护作业，应当采取下列扬尘污染防治措施：", ["结合天气状况，合理安排城市道路洒水以及冲洗频次，并保持作业车辆干净", "具备机械化作业条件的，实行机械化清扫保洁作业", "采用人工方式清扫的，符合市容环境卫生作业服务规范", "法律、法规的其他相关规定"]⟩
theorem rule_6a78c034ec17_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_6a78c034ec17_22.items[k]? = some s) (a : eligible e s) :
    review check_6a78c034ec17_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6a78c034ec17_22 e k s h a
example : tests check_6a78c034ec17_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
