import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第九条（节选）　市人民代表大会会议举行前，市人民代表大会常务委员会应当做好下列准备工作：（一）决定会议召开的日期；（二）提出会议议程草案；（三）提出主席团和秘书长名单草案；（四）决定列席会议人员名单；（五）确认新选出的市人民代表大会代表的资格；（六）准备会议审议的议案和有关报告；（七）会议的其他准备事项。
清单义务适用
-/
def check_ebd26707a46a_9 : Rule := ⟨.duty, "市人民代表大会会议举行前，市人民代表大会常务委员会应当做好下列准备工作：", ["决定会议召开的日期", "提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "确认新选出的市人民代表大会代表的资格", "准备会议审议的议案和有关报告", "会议的其他准备事项"]⟩
theorem rule_ebd26707a46a_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_ebd26707a46a_9.items[k]? = some s) (a : eligible e s) :
    review check_ebd26707a46a_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ebd26707a46a_9 e k s h a
example : tests check_ebd26707a46a_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第八条（节选）　古村落所在地乡（镇）人民政府（街道办事处）根据所辖县（区）人民政府古村落保护规划履行以下职责：（一）按照相关法律、法规和古村落保护专项规划，做好古村落保护的宣传工作；（二）落实古村落保护实施方案，组织制定保护项目计划；（三）做好古村落资源的普查和申报工作；（四）协助消防部门落实消防安全责任；（五）指导、督促村（居）民委员会做好古村落保护工作。
清单职责适用
-/
def check_726544264685_8 : Rule := ⟨.responsibility, "古村落所在地乡（镇）人民政府（街道办事处）根据所辖县（区）人民政府古村落保护规划履行以下职责：", ["按照相关法律、法规和古村落保护专项规划，做好古村落保护的宣传工作", "落实古村落保护实施方案，组织制定保护项目计划", "做好古村落资源的普查和申报工作", "协助消防部门落实消防安全责任", "指导、督促村（居）民委员会做好古村落保护工作"]⟩
theorem rule_726544264685_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_726544264685_8.items[k]? = some s) (a : eligible e s) :
    review check_726544264685_8 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_726544264685_8 e k s h a
example : tests check_726544264685_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第十三条（节选）　古村落保护规划应当包括下列主要内容：（一）保护原则、保护内容和保护范围；（二）核心保护区域、风貌协调区域和保护控制区域划定；（三）保护措施、开发强度和建设控制要求；（四）传统格局和历史风貌保护要求；（五）历史建筑分类保护措施；（六）文化生态传承、乡村旅游发展方案；（七）保护规划实施方案；（八）基础设施更新改造和消防安全保护方案；（九）其他需要包括的内容。
清单义务适用
-/
def check_726544264685_13 : Rule := ⟨.duty, "古村落保护规划应当包括下列主要内容：", ["保护原则、保护内容和保护范围", "核心保护区域、风貌协调区域和保护控制区域划定", "保护措施、开发强度和建设控制要求", "传统格局和历史风貌保护要求", "历史建筑分类保护措施", "文化生态传承、乡村旅游发展方案", "保护规划实施方案", "基础设施更新改造和消防安全保护方案", "其他需要包括的内容"]⟩
theorem rule_726544264685_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_726544264685_13.items[k]? = some s) (a : eligible e s) :
    review check_726544264685_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_726544264685_13 e k s h a
example : tests check_726544264685_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第二十五条（节选）　水行政主管部门依法负责水源地日常的监督管理，组织水源地管理单位履行下列义务：（一）对一级保护区实行定期巡查，对二级保护区实行不定期巡查；（二）在水源地取水口安装水质自动在线监测系统，并与生态环境主管部门联网，保障在线监测系统正常运行；（三）在水源地安装视频设施，实行在线监控。
清单义务适用
-/
def check_5dca7e863091_25 : Rule := ⟨.duty, "水行政主管部门依法负责水源地日常的监督管理，组织水源地管理单位履行下列义务：", ["对一级保护区实行定期巡查，对二级保护区实行不定期巡查", "在水源地取水口安装水质自动在线监测系统，并与生态环境主管部门联网，保障在线监测系统正常运行", "在水源地安装视频设施，实行在线监控"]⟩
theorem rule_5dca7e863091_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_5dca7e863091_25.items[k]? = some s) (a : eligible e s) :
    review check_5dca7e863091_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5dca7e863091_25 e k s h a
example : tests check_5dca7e863091_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第三十三条（节选）　负有城市管理职责的部门查处违法行为时，可以采取下列措施：（一）进入相关场所实施现场检查；（二）以勘验、拍照、录音、摄像等方式进行现场取证；（三）在现场设置警示标志；（四）询问案件当事人、证人等；（五）查阅、调取、复制与违法行为有关的文件资料等；（六）依法查封、扣押与违法行为有关的场所、设施、财物；（七）法律、法规规定的其他措施。
清单许可适用
-/
def check_4cba56d63f79_33 : Rule := ⟨.option, "负有城市管理职责的部门查处违法行为时，可以采取下列措施：", ["进入相关场所实施现场检查", "以勘验、拍照、录音、摄像等方式进行现场取证", "在现场设置警示标志", "询问案件当事人、证人等", "查阅、调取、复制与违法行为有关的文件资料等", "依法查封、扣押与违法行为有关的场所、设施、财物", "法律、法规规定的其他措施"]⟩
theorem rule_4cba56d63f79_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_4cba56d63f79_33.items[k]? = some s) (a : eligible e s) :
    review check_4cba56d63f79_33 e (k+1) = resolve .option (e.acted s) :=
  applicable check_4cba56d63f79_33 e k s h a
example : tests check_4cba56d63f79_33 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第十三条（节选）　市政市容主管部门应当履行以下职责：（一）编制本行政区域内的市容环境卫生计划；（二）制定环境卫生专业作业标准和规范；（三）组织、落实市容环境卫生的具体工作；（四）对本行政区域内的市容环境卫生工作进行监督检查；（五）法律规定的其它职责。
清单义务适用
-/
def check_bd5b83cfad63_13 : Rule := ⟨.duty, "市政市容主管部门应当履行以下职责：", ["编制本行政区域内的市容环境卫生计划", "制定环境卫生专业作业标准和规范", "组织、落实市容环境卫生的具体工作", "对本行政区域内的市容环境卫生工作进行监督检查", "法律规定的其它职责"]⟩
theorem rule_bd5b83cfad63_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_bd5b83cfad63_13.items[k]? = some s) (a : eligible e s) :
    review check_bd5b83cfad63_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bd5b83cfad63_13 e k s h a
example : tests check_bd5b83cfad63_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第二十六条（节选）　经有关部门批准设置户外广告设施的应当符合以下规定：（一）符合城市总体规划，与城市区域规划功能相适应，合理布局，规范设置；（二）保持户外广告设施的安全、牢固、完好、整洁，并与周围环境协调，符合市容观瞻的要求；（三）霓虹灯、电子显示屏（牌）、灯箱等载体应当保持显示完整。
清单义务适用
-/
def check_bd5b83cfad63_26 : Rule := ⟨.duty, "经有关部门批准设置户外广告设施的应当符合以下规定：", ["符合城市总体规划，与城市区域规划功能相适应，合理布局，规范设置", "保持户外广告设施的安全、牢固、完好、整洁，并与周围环境协调，符合市容观瞻的要求", "霓虹灯、电子显示屏（牌）、灯箱等载体应当保持显示完整"]⟩
theorem rule_bd5b83cfad63_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_bd5b83cfad63_26.items[k]? = some s) (a : eligible e s) :
    review check_bd5b83cfad63_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bd5b83cfad63_26 e k s h a
example : tests check_bd5b83cfad63_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第三十九条（节选）　在公共场所禁止以下影响市容环境卫生的行为：（一）吸烟、随地吐痰、随地大小便；（二）乱丢瓜果皮核、烟头、纸屑、口香糖、包装物等废弃物；（三）乱倒污水、垃圾，焚烧树叶等其它可燃物；（四）其他影响市容环境卫生的行为。
清单禁止适用
-/
def check_bd5b83cfad63_39 : Rule := ⟨.prohibition, "在公共场所禁止以下影响市容环境卫生的行为：", ["吸烟、随地吐痰、随地大小便", "乱丢瓜果皮核、烟头、纸屑、口香糖、包装物等废弃物", "乱倒污水、垃圾，焚烧树叶等其它可燃物", "其他影响市容环境卫生的行为"]⟩
theorem rule_bd5b83cfad63_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_bd5b83cfad63_39.items[k]? = some s) (a : eligible e s) :
    review check_bd5b83cfad63_39 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_bd5b83cfad63_39 e k s h a
example : tests check_bd5b83cfad63_39 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第三十二条（节选）　在村庄建设管理方面，村民委员会在乡（镇）人民政府指导下履行以下职责：（一）决定村庄管理中的重大事项；（二）制定村庄管理办法；（三）保护村庄内的公共设施、公共饮用水源、文物古迹、古树名木、风景名胜和生态环境等；（四）制止违规建设的行为。
清单职责适用
-/
def check_b75d8a82e50c_32 : Rule := ⟨.responsibility, "在村庄建设管理方面，村民委员会在乡（镇）人民政府指导下履行以下职责：", ["决定村庄管理中的重大事项", "制定村庄管理办法", "保护村庄内的公共设施、公共饮用水源、文物古迹、古树名木、风景名胜和生态环境等", "制止违规建设的行为"]⟩
theorem rule_b75d8a82e50c_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_b75d8a82e50c_32.items[k]? = some s) (a : eligible e s) :
    review check_b75d8a82e50c_32 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_b75d8a82e50c_32 e k s h a
example : tests check_b75d8a82e50c_32 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第十六条（节选）　业主在物业管理活动中，履行下列义务：（一）自觉维护物业服务区域内的和谐稳定，加强民族团结；（二）遵守管理规约、业主大会议事规则；（三）遵守物业服务区域内物业共有部分和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度；（四）执行业主大会的决定和业主大会授权业主委员会作出的决定；（五）按照国家和自治区有关规定交纳专项维修资金；（六）按时交纳物业服务费用；（七）法律、法规规定的其他义务。
清单义务适用
-/
def check_6ce3c5d2fad8_16 : Rule := ⟨.duty, "业主在物业管理活动中，履行下列义务：", ["自觉维护物业服务区域内的和谐稳定，加强民族团结", "遵守管理规约、业主大会议事规则", "遵守物业服务区域内物业共有部分和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度", "执行业主大会的决定和业主大会授权业主委员会作出的决定", "按照国家和自治区有关规定交纳专项维修资金", "按时交纳物业服务费用", "法律、法规规定的其他义务"]⟩
theorem rule_6ce3c5d2fad8_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_6ce3c5d2fad8_16.items[k]? = some s) (a : eligible e s) :
    review check_6ce3c5d2fad8_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6ce3c5d2fad8_16 e k s h a
example : tests check_6ce3c5d2fad8_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第三十四条（节选）　业主委员会应当向全体业主公布下列情况和资料：（一）管理规约、业主大会议事规则；（二）业主大会和业主委员会的决定；（三）物业服务合同；（四）专项维修资金的筹集、使用、管理情况；（五）物业共有部分、共用设施设备的使用和收益情况；（六）业主大会和业主委员会工作经费的收支情况；（七）业主委员会委员的姓名、职务、联系方式等信息；（八）其他应当向业主公开的情况和资料。
清单义务适用
-/
def check_6ce3c5d2fad8_34 : Rule := ⟨.duty, "业主委员会应当向全体业主公布下列情况和资料：", ["管理规约、业主大会议事规则", "业主大会和业主委员会的决定", "物业服务合同", "专项维修资金的筹集、使用、管理情况", "物业共有部分、共用设施设备的使用和收益情况", "业主大会和业主委员会工作经费的收支情况", "业主委员会委员的姓名、职务、联系方式等信息", "其他应当向业主公开的情况和资料"]⟩
theorem rule_6ce3c5d2fad8_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_6ce3c5d2fad8_34.items[k]? = some s) (a : eligible e s) :
    review check_6ce3c5d2fad8_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6ce3c5d2fad8_34 e k s h a
example : tests check_6ce3c5d2fad8_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第五十三条（节选）　物业服务合同终止后，物业服务人应当按照法律、法规和合同约定办理交接事宜，除向业主委员会移交本条例第四十三条规定的资料外，还应当履行下列交接义务：（一）移交物业管理用房、业主共有的场地和设施设备；（二）移交服务期间的物业服务和财务档案；（三）撤出物业服务区域内的物业服务人员；（四）清退预收的物业服务费、场地占用费和收取的利用物业共有部分、设施和场地经营所得的收益余额；（五）法律、法规规定的其他义务。
清单义务适用
-/
def check_6ce3c5d2fad8_53 : Rule := ⟨.duty, "物业服务合同终止后，物业服务人应当按照法律、法规和合同约定办理交接事宜，除向业主委员会移交本条例第四十三条规定的资料外，还应当履行下列交接义务：", ["移交物业管理用房、业主共有的场地和设施设备", "移交服务期间的物业服务和财务档案", "撤出物业服务区域内的物业服务人员", "清退预收的物业服务费、场地占用费和收取的利用物业共有部分、设施和场地经营所得的收益余额", "法律、法规规定的其他义务"]⟩
theorem rule_6ce3c5d2fad8_53 (e : Evidence) (k : Nat) (s : String)
    (h : check_6ce3c5d2fad8_53.items[k]? = some s) (a : eligible e s) :
    review check_6ce3c5d2fad8_53 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6ce3c5d2fad8_53 e k s h a
example : tests check_6ce3c5d2fad8_53 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第十二条（节选）　各类建设项目的绿化用地比例，应当达到下列标准：（一）新建居住区绿地率不低于35%，老旧小区、棚户区改建绿地率不低于25%；（二）新建、扩建、改建城市道路，绿地率应当符合国家和本市规定的标准。
清单义务适用
-/
def check_e4e2300e5ea0_12 : Rule := ⟨.duty, "各类建设项目的绿化用地比例，应当达到下列标准：", ["新建居住区绿地率不低于35%，老旧小区、棚户区改建绿地率不低于25%", "新建、扩建、改建城市道路，绿地率应当符合国家和本市规定的标准"]⟩
theorem rule_e4e2300e5ea0_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_e4e2300e5ea0_12.items[k]? = some s) (a : eligible e s) :
    review check_e4e2300e5ea0_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e4e2300e5ea0_12 e k s h a
example : tests check_e4e2300e5ea0_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
