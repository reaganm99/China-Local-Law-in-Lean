import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第三十条（节选）　本条例规定由风景区管理机构审核的事项，应当符合以下规定：（一）风景区规划；（二）风景区安全管理规定；（三）建筑物、构筑物和设施与周围景观和环境相协调，不得破坏景观、污染环境、妨碍游览；（四）不得影响风景区自然资源和生态环境；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_1cd05361d3a9_30 : Rule := ⟨.duty, "本条例规定由风景区管理机构审核的事项，应当符合以下规定：", ["风景区规划", "风景区安全管理规定", "建筑物、构筑物和设施与周围景观和环境相协调，不得破坏景观、污染环境、妨碍游览", "不得影响风景区自然资源和生态环境", "法律、法规规定的其他条件"]⟩
theorem rule_1cd05361d3a9_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_1cd05361d3a9_30.items[k]? = some s) (a : eligible e s) :
    review check_1cd05361d3a9_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1cd05361d3a9_30 e k s h a
example : tests check_1cd05361d3a9_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第六条（节选）　市人大常委会有关工作机构负责下列工作：（一）起草执法检查工作方案；（二）联络、协调和安排执法检查活动；（三）组织对有关问题的调查研究；（四）起草执法检查报告；（五）有关执法检查的其他工作。
清单职责适用
-/
def check_a9f430f5395c_6 : Rule := ⟨.responsibility, "市人大常委会有关工作机构负责下列工作：", ["起草执法检查工作方案", "联络、协调和安排执法检查活动", "组织对有关问题的调查研究", "起草执法检查报告", "有关执法检查的其他工作"]⟩
theorem rule_a9f430f5395c_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_a9f430f5395c_6.items[k]? = some s) (a : eligible e s) :
    review check_a9f430f5395c_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_a9f430f5395c_6 e k s h a
example : tests check_a9f430f5395c_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第十七条（节选）　从事网约车经营的车辆，应当符合以下条件：（一）具有本市机动车号牌的七座及以下乘用车，车辆使用性质登记为预约出租汽车客运；（二）安装符合规定的具有行驶记录功能的车辆卫星定位装置、应急报警装置和视频监控系统，并接入交通运输主管部门监管系统；（三）车辆技术性能符合运营安全相关标准和要求；（四）法律、法规规定的其他条件。
清单义务适用
-/
def check_c6581baf50d3_17 : Rule := ⟨.duty, "从事网约车经营的车辆，应当符合以下条件：", ["具有本市机动车号牌的七座及以下乘用车，车辆使用性质登记为预约出租汽车客运", "安装符合规定的具有行驶记录功能的车辆卫星定位装置、应急报警装置和视频监控系统，并接入交通运输主管部门监管系统", "车辆技术性能符合运营安全相关标准和要求", "法律、法规规定的其他条件"]⟩
theorem rule_c6581baf50d3_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_c6581baf50d3_17.items[k]? = some s) (a : eligible e s) :
    review check_c6581baf50d3_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c6581baf50d3_17 e k s h a
example : tests check_c6581baf50d3_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第三十二条（节选）　巡游车驾驶员除遵守本条例第二十二条规定外，还应当遵守下列规定：（一）按照规定设置服务监督卡，保持正常显示、无遮挡；（二）按照规定使用计程计价设备，执行收费标准并按照乘客要求出具合法有效车费票据；（三）定期检定计程计价设备，不得擅自拆卸、调整、故意损坏计程计价设备或者加装影响计程计价设备计费功能的装置。
清单义务适用
-/
def check_c6581baf50d3_32 : Rule := ⟨.duty, "巡游车驾驶员除遵守本条例第二十二条规定外，还应当遵守下列规定：", ["按照规定设置服务监督卡，保持正常显示、无遮挡", "按照规定使用计程计价设备，执行收费标准并按照乘客要求出具合法有效车费票据", "定期检定计程计价设备，不得擅自拆卸、调整、故意损坏计程计价设备或者加装影响计程计价设备计费功能的装置"]⟩
theorem rule_c6581baf50d3_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_c6581baf50d3_32.items[k]? = some s) (a : eligible e s) :
    review check_c6581baf50d3_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c6581baf50d3_32 e k s h a
example : tests check_c6581baf50d3_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第二十三条（节选）　历史文化街区、名镇、名村、传统村落的保护责任人应当履行下列保护责任：（一）落实保护规划要求；（二）保持保护范围内的传统格局、历史风貌、街巷肌理、空间尺度和历史环境要素的完整性和原真性；（三）改善优化公共服务、交通、安全等设施以及人居环境；（四）发掘、展示历史文化和景观价值；（五）组织开展日常巡查，及时处置或者劝阻、制止危害保护对象的行为；（六）做好防火、防盗、防灾、防腐等工作，确保相关设备正常使用；（七）法律、法规规定的其他保护责任。
清单义务适用
-/
def check_ce53811ab09c_23 : Rule := ⟨.duty, "历史文化街区、名镇、名村、传统村落的保护责任人应当履行下列保护责任：", ["落实保护规划要求", "保持保护范围内的传统格局、历史风貌、街巷肌理、空间尺度和历史环境要素的完整性和原真性", "改善优化公共服务、交通、安全等设施以及人居环境", "发掘、展示历史文化和景观价值", "组织开展日常巡查，及时处置或者劝阻、制止危害保护对象的行为", "做好防火、防盗、防灾、防腐等工作，确保相关设备正常使用", "法律、法规规定的其他保护责任"]⟩
theorem rule_ce53811ab09c_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_ce53811ab09c_23.items[k]? = some s) (a : eligible e s) :
    review check_ce53811ab09c_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ce53811ab09c_23 e k s h a
example : tests check_ce53811ab09c_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第二十五条（节选）　历史建筑保护责任人应当履行下列保护责任：（一）对历史建筑进行日常维护和修缮，保持原有建筑外部造型、传统格局和历史风貌特征；（二）保障历史建筑安全，确保消防、防灾等设施和设备的正常使用，发现安全隐患、险情后及时采取排险措施，并向相关主管部门报告；（三）转让、出租、出借历史建筑时，书面告知受让人、承租人、使用人对历史建筑的保护要求；（四）法律、法规规定的其他保护责任。
清单义务适用
-/
def check_ce53811ab09c_25 : Rule := ⟨.duty, "历史建筑保护责任人应当履行下列保护责任：", ["对历史建筑进行日常维护和修缮，保持原有建筑外部造型、传统格局和历史风貌特征", "保障历史建筑安全，确保消防、防灾等设施和设备的正常使用，发现安全隐患、险情后及时采取排险措施，并向相关主管部门报告", "转让、出租、出借历史建筑时，书面告知受让人、承租人、使用人对历史建筑的保护要求", "法律、法规规定的其他保护责任"]⟩
theorem rule_ce53811ab09c_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_ce53811ab09c_25.items[k]? = some s) (a : eligible e s) :
    review check_ce53811ab09c_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ce53811ab09c_25 e k s h a
example : tests check_ce53811ab09c_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第十九条（节选）　在饮用水水源保护区内禁止以下行为：（一）围垦河道和滩地；（二）围网养殖；（三）设置集中式畜禽饲养场、屠宰场；（四）设置水上餐饮、娱乐设施；（五）采砂；（六）法律、法规规定的其他行为。
清单禁止适用
-/
def check_150bbff7aa16_19 : Rule := ⟨.prohibition, "在饮用水水源保护区内禁止以下行为：", ["围垦河道和滩地", "围网养殖", "设置集中式畜禽饲养场、屠宰场", "设置水上餐饮、娱乐设施", "采砂", "法律、法规规定的其他行为"]⟩
theorem rule_150bbff7aa16_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_150bbff7aa16_19.items[k]? = some s) (a : eligible e s) :
    review check_150bbff7aa16_19 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_150bbff7aa16_19 e k s h a
example : tests check_150bbff7aa16_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第四十五条（节选）　地下空间建设项目的产权人、使用人以及其他负有管理维护责任的单位和个人（以下简称管理维护责任人），应当按照法律、法规以及其他相关规定对地下空间进行日常管理和维护，承担下列责任：（一）做好地下空间标识和指引的设置、管理工作；（二）保持公共通道和出入口畅通、开放；（三）做好给排水、消防、通风、照明、监控、通信等设施设备的日常维护检查，保持正常运行；（四）开展经常性的安全隐患排查，及时消除安全隐患；（五）配合其他管理维护责任人的管理维护活动；（六）法律、法规规定的职责。
清单义务适用
-/
def check_54790fd5b64a_45 : Rule := ⟨.duty, "地下空间建设项目的产权人、使用人以及其他负有管理维护责任的单位和个人（以下简称管理维护责任人），应当按照法律、法规以及其他相关规定对地下空间进行日常管理和维护，承担下列责任：", ["做好地下空间标识和指引的设置、管理工作", "保持公共通道和出入口畅通、开放", "做好给排水、消防、通风、照明、监控、通信等设施设备的日常维护检查，保持正常运行", "开展经常性的安全隐患排查，及时消除安全隐患", "配合其他管理维护责任人的管理维护活动", "法律、法规规定的职责"]⟩
theorem rule_54790fd5b64a_45 (e : Evidence) (k : Nat) (s : String)
    (h : check_54790fd5b64a_45.items[k]? = some s) (a : eligible e s) :
    review check_54790fd5b64a_45 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_54790fd5b64a_45 e k s h a
example : tests check_54790fd5b64a_45 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第十一条（节选）　申请依法应当办理建设工程规划许可的大中型或者受保护的城市建筑外立面装修，应当向自然资源和规划部门提交下列材料：（一）申请书；（二）自有房屋所有权证明文件及附图复印件，或者房屋租赁合同及房屋所有权人同意装修的书面材料；（三）装修工程设计方案；（四）经审查符合国家设计规范的建设工程施工图设计文件；（五）法律、法规规定的其他材料。
清单义务适用
-/
def check_c7341430f932_11 : Rule := ⟨.duty, "申请依法应当办理建设工程规划许可的大中型或者受保护的城市建筑外立面装修，应当向自然资源和规划部门提交下列材料：", ["申请书", "自有房屋所有权证明文件及附图复印件，或者房屋租赁合同及房屋所有权人同意装修的书面材料", "装修工程设计方案", "经审查符合国家设计规范的建设工程施工图设计文件", "法律、法规规定的其他材料"]⟩
theorem rule_c7341430f932_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_c7341430f932_11.items[k]? = some s) (a : eligible e s) :
    review check_c7341430f932_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c7341430f932_11 e k s h a
example : tests check_c7341430f932_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第十七条（节选）　房屋建筑及其附属设施的建设施工，除遵守本条例第十六条的规定外，还应当采取下列扬尘污染防治措施：（一）建筑施工脚手架外侧按照规范设置有效抑尘的密目安全网，拆除脚手架清理残留灰渣时采取防尘措施；（二）从建筑上层清运易产生扬尘的物料或者废弃物的，应当采取密闭方式，禁止高空抛撒。
清单义务适用
-/
def check_daf7360b461e_17 : Rule := ⟨.duty, "房屋建筑及其附属设施的建设施工，除遵守本条例第十六条的规定外，还应当采取下列扬尘污染防治措施：", ["建筑施工脚手架外侧按照规范设置有效抑尘的密目安全网，拆除脚手架清理残留灰渣时采取防尘措施", "从建筑上层清运易产生扬尘的物料或者废弃物的，应当采取密闭方式，禁止高空抛撒"]⟩
theorem rule_daf7360b461e_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_daf7360b461e_17.items[k]? = some s) (a : eligible e s) :
    review check_daf7360b461e_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_daf7360b461e_17 e k s h a
example : tests check_daf7360b461e_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第二十三条（节选）　城市道路保洁和养护作业，应当采取下列扬尘污染防治措施：（一）结合天气状况，合理安排城市道路洒水以及冲洗频次，并保持作业车辆干净；（二）具备机械化作业条件的，实行机械化清扫保洁作业；（三）采用人工方式清扫的，符合市容环境卫生作业服务规范。
清单义务适用
-/
def check_daf7360b461e_23 : Rule := ⟨.duty, "城市道路保洁和养护作业，应当采取下列扬尘污染防治措施：", ["结合天气状况，合理安排城市道路洒水以及冲洗频次，并保持作业车辆干净", "具备机械化作业条件的，实行机械化清扫保洁作业", "采用人工方式清扫的，符合市容环境卫生作业服务规范"]⟩
theorem rule_daf7360b461e_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_daf7360b461e_23.items[k]? = some s) (a : eligible e s) :
    review check_daf7360b461e_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_daf7360b461e_23 e k s h a
example : tests check_daf7360b461e_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第四十六条（节选）　交通运输综合行政执法机构人员执行公务时，依法行使下列职权：（一）询问当事人和有关人员，要求其提供与调查事项有关的材料；（二）查询、复制与调查事项有关的证照、文件、账册以及资料；（三）证据可能灭失或者事后难以取得的，可以按照规定的程序先行登记保存；（四）法律、法规规定的其他职权。
清单职权适用
-/
def check_ce61188afabf_46 : Rule := ⟨.power, "交通运输综合行政执法机构人员执行公务时，依法行使下列职权：", ["询问当事人和有关人员，要求其提供与调查事项有关的材料", "查询、复制与调查事项有关的证照、文件、账册以及资料", "证据可能灭失或者事后难以取得的，可以按照规定的程序先行登记保存", "法律、法规规定的其他职权"]⟩
theorem rule_ce61188afabf_46 (e : Evidence) (k : Nat) (s : String)
    (h : check_ce61188afabf_46.items[k]? = some s) (a : eligible e s) :
    review check_ce61188afabf_46 e (k+1) = resolve .power (e.acted s) :=
  applicable check_ce61188afabf_46 e k s h a
example : tests check_ce61188afabf_46 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第八条（节选）　电梯制造单位对电梯安全性能负责，并承担以下义务：（一）明确质量保证期限，在质量保证期内电梯出现质量问题的，予以免费修理或者更换相关零部件；（二）向电梯使用单位提供必需的电梯备品备件、技术培训和其他技术帮助；（三）对电梯安全运行情况进行跟踪调查和了解，对运行中存在的问题提出改进建议；（四）因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、主动召回，及时告知使用单位，并向特种设备安全监督管理部门报告。
清单义务适用
-/
def check_5df0436db855_8 : Rule := ⟨.duty, "电梯制造单位对电梯安全性能负责，并承担以下义务：", ["明确质量保证期限，在质量保证期内电梯出现质量问题的，予以免费修理或者更换相关零部件", "向电梯使用单位提供必需的电梯备品备件、技术培训和其他技术帮助", "对电梯安全运行情况进行跟踪调查和了解，对运行中存在的问题提出改进建议", "因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、主动召回，及时告知使用单位，并向特种设备安全监督管理部门报告"]⟩
theorem rule_5df0436db855_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_5df0436db855_8.items[k]? = some s) (a : eligible e s) :
    review check_5df0436db855_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5df0436db855_8 e k s h a
example : tests check_5df0436db855_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第二十一条（节选）　电梯使用单位应当履行下列安全管理义务：（一）设置电梯安全管理机构或者配备相应资格的电梯安全管理人员；（二）建立并严格执行电梯安全运行管理制度；（三）建立电梯安全技术档案并长期保存，使用单位变更时应当将电梯安全技术档案完整移交给变更后的电梯使用单位；（四）制定电梯事故应急预案，并组织演练；（五）在电梯显著位置张贴特种设备使用标志、安全注意事项、警示标志和统一应急救援标识；（六）保证电梯紧急报警装置和紧急呼救系统能够正常使用；（七）发现电梯存在事故隐患的，暂停使用，并在电梯入口处进行公告；（八）发生乘客被困故障时，迅速采取救援措施，并按照规定及时报告；（九）协助做好电梯的改造、修理、维护保养和检验、检测工作；（十）对使用电梯运载建筑材料、建筑垃圾以及易造成电梯损坏的家具、家用电器等物品的，采取有效的安全防护技术措施或者派员进行现场管理；（十一）按照规定保管和使用电梯层门钥匙、机房钥匙及安全提示牌；（十二）法律、法规规定的其他安全管理义务。
清单义务适用
-/
def check_5df0436db855_21 : Rule := ⟨.duty, "电梯使用单位应当履行下列安全管理义务：", ["设置电梯安全管理机构或者配备相应资格的电梯安全管理人员", "建立并严格执行电梯安全运行管理制度", "建立电梯安全技术档案并长期保存，使用单位变更时应当将电梯安全技术档案完整移交给变更后的电梯使用单位", "制定电梯事故应急预案，并组织演练", "在电梯显著位置张贴特种设备使用标志、安全注意事项、警示标志和统一应急救援标识", "保证电梯紧急报警装置和紧急呼救系统能够正常使用", "发现电梯存在事故隐患的，暂停使用，并在电梯入口处进行公告", "发生乘客被困故障时，迅速采取救援措施，并按照规定及时报告", "协助做好电梯的改造、修理、维护保养和检验、检测工作", "对使用电梯运载建筑材料、建筑垃圾以及易造成电梯损坏的家具、家用电器等物品的，采取有效的安全防护技术措施或者派员进行现场管理", "按照规定保管和使用电梯层门钥匙、机房钥匙及安全提示牌", "法律、法规规定的其他安全管理义务"]⟩
theorem rule_5df0436db855_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_5df0436db855_21.items[k]? = some s) (a : eligible e s) :
    review check_5df0436db855_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5df0436db855_21 e k s h a
example : tests check_5df0436db855_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第二十九条（节选）　电梯检验机构依法从事电梯检验工作，并履行下列义务：（一）发现使用单位逾期未申请检验的，应当及时报告电梯所在县（市、区）的特种设备安全监督管理部门；（二）在检验活动中，对电梯生产、使用单位落实电梯安全管理责任的相关工作质量情况进行核查；（三）将检验结果报送电梯所在县（市、区）的特种设备安全监督管理部门；（四）按照国家有关特种设备动态监管的要求，实现检验与安全监督管理之间的网络数据传输。
清单义务适用
-/
def check_5df0436db855_29 : Rule := ⟨.duty, "电梯检验机构依法从事电梯检验工作，并履行下列义务：", ["发现使用单位逾期未申请检验的，应当及时报告电梯所在县（市、区）的特种设备安全监督管理部门", "在检验活动中，对电梯生产、使用单位落实电梯安全管理责任的相关工作质量情况进行核查", "将检验结果报送电梯所在县（市、区）的特种设备安全监督管理部门", "按照国家有关特种设备动态监管的要求，实现检验与安全监督管理之间的网络数据传输"]⟩
theorem rule_5df0436db855_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_5df0436db855_29.items[k]? = some s) (a : eligible e s) :
    review check_5df0436db855_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5df0436db855_29 e k s h a
example : tests check_5df0436db855_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第四条（节选）　矛盾纠纷预防化解工作应当遵循下列基本原则：（一）诚实守信、合法公正、高效便捷；（二）当事人平等自愿；（三）非诉讼化解优先，多方衔接联动；（四）预防与化解相结合，注重实质性解决争议。
清单义务适用
-/
def check_a94ebaa7eec6_4 : Rule := ⟨.duty, "矛盾纠纷预防化解工作应当遵循下列基本原则：", ["诚实守信、合法公正、高效便捷", "当事人平等自愿", "非诉讼化解优先，多方衔接联动", "预防与化解相结合，注重实质性解决争议"]⟩
theorem rule_a94ebaa7eec6_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_a94ebaa7eec6_4.items[k]? = some s) (a : eligible e s) :
    review check_a94ebaa7eec6_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a94ebaa7eec6_4 e k s h a
example : tests check_a94ebaa7eec6_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第二十三条（节选）　非居民用水户应当采取下列措施加强节约用水管理：（一）建立健全节约用水责任制，明确节约用水目标和措施；（二）确定具体负责节约用水工作的机构或者人员；（三）建立用水记录和用水统计分析制度；（四）加强用水设施的日常维护管理；（五）开展节约用水宣传。
清单义务适用
-/
def check_0ff0dd7d5023_23 : Rule := ⟨.duty, "非居民用水户应当采取下列措施加强节约用水管理：", ["建立健全节约用水责任制，明确节约用水目标和措施", "确定具体负责节约用水工作的机构或者人员", "建立用水记录和用水统计分析制度", "加强用水设施的日常维护管理", "开展节约用水宣传"]⟩
theorem rule_0ff0dd7d5023_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_0ff0dd7d5023_23.items[k]? = some s) (a : eligible e s) :
    review check_0ff0dd7d5023_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0ff0dd7d5023_23 e k s h a
example : tests check_0ff0dd7d5023_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第八条（节选）　企事业单位应当发挥质量主体作用，履行下列责任：（一）建立运用先进质量管理技术和方法的质量管理体系；（二）推进技术创新和科技成果转化，提供具有核心竞争力、高附加值和自主知识产权的产品、工程、服务；（三）实施以国内外先进水平为目标的标准化和品牌战略；（四）信守质量承诺，履行社会责任，保障质量安全；（五）根据国家和省有关规定及时上报质量安全事故。
清单义务适用
-/
def check_aa4c9ac8c224_8 : Rule := ⟨.duty, "企事业单位应当发挥质量主体作用，履行下列责任：", ["建立运用先进质量管理技术和方法的质量管理体系", "推进技术创新和科技成果转化，提供具有核心竞争力、高附加值和自主知识产权的产品、工程、服务", "实施以国内外先进水平为目标的标准化和品牌战略", "信守质量承诺，履行社会责任，保障质量安全", "根据国家和省有关规定及时上报质量安全事故"]⟩
theorem rule_aa4c9ac8c224_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_aa4c9ac8c224_8.items[k]? = some s) (a : eligible e s) :
    review check_aa4c9ac8c224_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_aa4c9ac8c224_8 e k s h a
example : tests check_aa4c9ac8c224_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
