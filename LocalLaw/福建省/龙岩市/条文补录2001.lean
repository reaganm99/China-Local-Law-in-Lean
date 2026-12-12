import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第四条（节选）　制定地方性法规应当遵循以下原则：（一）严格遵循《中华人民共和国立法法》规定的各项基本原则，不得与宪法、法律、行政法规和本省地方性法规相抵触；（二）依照法定权限和程序，从本市的具体情况和实际需要出发，坚持立法与改革发展决策相衔接，主动适应经济社会发展需要；（三）坚持问题导向、实践导向、目标导向，体现地方特色，内容明确、具体，具有针对性和可执行性，对上位法已经明确的内容，一般不作重复性规定。
清单义务适用
-/
def check_b974e8d83f89_4 : Rule := ⟨.duty, "制定地方性法规应当遵循以下原则：", ["严格遵循《中华人民共和国立法法》规定的各项基本原则，不得与宪法、法律、行政法规和本省地方性法规相抵触", "依照法定权限和程序，从本市的具体情况和实际需要出发，坚持立法与改革发展决策相衔接，主动适应经济社会发展需要", "坚持问题导向、实践导向、目标导向，体现地方特色，内容明确、具体，具有针对性和可执行性，对上位法已经明确的内容，一般不作重复性规定"]⟩
theorem rule_b974e8d83f89_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_b974e8d83f89_4.items[k]? = some s) (a : eligible e s) :
    review check_b974e8d83f89_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b974e8d83f89_4 e k s h a
example : tests check_b974e8d83f89_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第五十二条（节选）　任何单位和个人不得实施下列影响村容村貌的行为：（一）随处便溺、随意抛弃杂物、随意堆放畜禽粪便；（二）随处张贴和喷涂广告；（三）在村庄内违规堆放柴草垛、杂物堆；（四）违规停放车辆、农用机械；（五）违规搭建生产生活用房和畜禽养殖棚圈；（六）侵占、损毁公共绿地、广场、道路及其配套设施；（七）损害或者擅自砍伐农村古树名木、景观林；（八）其他影响村容村貌的行为。
清单禁止适用
-/
def check_3599a8bb4526_52 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列影响村容村貌的行为：", ["随处便溺、随意抛弃杂物、随意堆放畜禽粪便", "随处张贴和喷涂广告", "在村庄内违规堆放柴草垛、杂物堆", "违规停放车辆、农用机械", "违规搭建生产生活用房和畜禽养殖棚圈", "侵占、损毁公共绿地、广场、道路及其配套设施", "损害或者擅自砍伐农村古树名木、景观林", "其他影响村容村貌的行为"]⟩
theorem rule_3599a8bb4526_52 (e : Evidence) (k : Nat) (s : String)
    (h : check_3599a8bb4526_52.items[k]? = some s) (a : eligible e s) :
    review check_3599a8bb4526_52 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_3599a8bb4526_52 e k s h a
example : tests check_3599a8bb4526_52 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第十二条（节选）　市、县（市、区）林长制工作机构履行以下职责：（一）制定林长制工作计划和相关制度；（二）承担林长制相关会议，落实林长会议决策部署；（三）向同级林长报告责任区域内森林资源保护发展情况，提请研究、协调解决责任区域内的重点难点问题；（四）组织开展林长制工作调研、监督、检查、考核、培训、宣传等工作；（五）其他林长制工作相关职责。
清单职责适用
-/
def check_76674ea6bbe2_12 : Rule := ⟨.responsibility, "市、县（市、区）林长制工作机构履行以下职责：", ["制定林长制工作计划和相关制度", "承担林长制相关会议，落实林长会议决策部署", "向同级林长报告责任区域内森林资源保护发展情况，提请研究、协调解决责任区域内的重点难点问题", "组织开展林长制工作调研、监督、检查、考核、培训、宣传等工作", "其他林长制工作相关职责"]⟩
theorem rule_76674ea6bbe2_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_76674ea6bbe2_12.items[k]? = some s) (a : eligible e s) :
    review check_76674ea6bbe2_12 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_76674ea6bbe2_12 e k s h a
example : tests check_76674ea6bbe2_12 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第十一条（节选）　施工单位应当遵守下列扬尘污染防治规定：（一）编制扬尘污染防治专项方案和扬尘污染防治费用使用计划，保证扬尘污染防治费用专款专用；（二）在施工主出入口外墙上或者其他显著位置公示扬尘污染防治责任主体及责任人、防治措施、扬尘监督管理主管部门以及投诉举报电话等信息，接受社会和公众监督；（三）办理建筑垃圾处置核准手续，并与具备相应资格的运输企业、建筑废弃物处置场所签订处置协议，及时清运建筑土方和建筑废弃物；（四）实行施工总承包管理的工程，施工总承包单位应当对分包单位的扬尘污染防治工作负总责，并与分包单位签订相关管理协议，督促分包单位全面落实各项扬尘污染防治措施。
清单义务适用
-/
def check_87d2ab12bcb9_11 : Rule := ⟨.duty, "施工单位应当遵守下列扬尘污染防治规定：", ["编制扬尘污染防治专项方案和扬尘污染防治费用使用计划，保证扬尘污染防治费用专款专用", "在施工主出入口外墙上或者其他显著位置公示扬尘污染防治责任主体及责任人、防治措施、扬尘监督管理主管部门以及投诉举报电话等信息，接受社会和公众监督", "办理建筑垃圾处置核准手续，并与具备相应资格的运输企业、建筑废弃物处置场所签订处置协议，及时清运建筑土方和建筑废弃物", "实行施工总承包管理的工程，施工总承包单位应当对分包单位的扬尘污染防治工作负总责，并与分包单位签订相关管理协议，督促分包单位全面落实各项扬尘污染防治措施"]⟩
theorem rule_87d2ab12bcb9_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_87d2ab12bcb9_11.items[k]? = some s) (a : eligible e s) :
    review check_87d2ab12bcb9_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_87d2ab12bcb9_11 e k s h a
example : tests check_87d2ab12bcb9_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第十三条（节选）　建筑工程施工除符合本条例第十二条规定外，还应当遵守下列扬尘污染防治规定：（一）建筑施工脚手架外侧应当设置符合标准的密目防尘安全网，网间连接应当严密；（二）建筑施工脚手架外侧应当按照规定安装喷淋系统；（三）楼层内、高空平台的建筑垃圾清理，应当采取洒水、喷淋等防尘抑尘措施，并密封清运，禁止高空抛撒。
清单义务适用
-/
def check_87d2ab12bcb9_13 : Rule := ⟨.duty, "建筑工程施工除符合本条例第十二条规定外，还应当遵守下列扬尘污染防治规定：", ["建筑施工脚手架外侧应当设置符合标准的密目防尘安全网，网间连接应当严密", "建筑施工脚手架外侧应当按照规定安装喷淋系统", "楼层内、高空平台的建筑垃圾清理，应当采取洒水、喷淋等防尘抑尘措施，并密封清运，禁止高空抛撒"]⟩
theorem rule_87d2ab12bcb9_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_87d2ab12bcb9_13.items[k]? = some s) (a : eligible e s) :
    review check_87d2ab12bcb9_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_87d2ab12bcb9_13 e k s h a
example : tests check_87d2ab12bcb9_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第十四条（节选）　建（构）筑物拆除工程施工除符合本条例第十二条规定外，还应当遵守下列扬尘污染防治规定：（一）人口密集区及临街区域拆除作业，应当设置防护排架并外挂密闭式防尘网；（二）在不影响施工安全的前提下，应当全程采取持续加压洒水或者喷淋等防尘措施。
清单义务适用
-/
def check_87d2ab12bcb9_14 : Rule := ⟨.duty, "建（构）筑物拆除工程施工除符合本条例第十二条规定外，还应当遵守下列扬尘污染防治规定：", ["人口密集区及临街区域拆除作业，应当设置防护排架并外挂密闭式防尘网", "在不影响施工安全的前提下，应当全程采取持续加压洒水或者喷淋等防尘措施"]⟩
theorem rule_87d2ab12bcb9_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_87d2ab12bcb9_14.items[k]? = some s) (a : eligible e s) :
    review check_87d2ab12bcb9_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_87d2ab12bcb9_14 e k s h a
example : tests check_87d2ab12bcb9_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第十六条（节选）　城市绿化作业除符合本条例第十二条规定外，还应当遵守下列扬尘污染防治规定：（一）绿化作业种植土在四十八小时内未使用或者无法及时清运的，应当采取覆盖、洒水等防尘措施；（二）道路中心隔离带、分车带以及路边实施绿化时，回填土边缘应当低于路缘石至少三厘米。
清单义务适用
-/
def check_87d2ab12bcb9_16 : Rule := ⟨.duty, "城市绿化作业除符合本条例第十二条规定外，还应当遵守下列扬尘污染防治规定：", ["绿化作业种植土在四十八小时内未使用或者无法及时清运的，应当采取覆盖、洒水等防尘措施", "道路中心隔离带、分车带以及路边实施绿化时，回填土边缘应当低于路缘石至少三厘米"]⟩
theorem rule_87d2ab12bcb9_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_87d2ab12bcb9_16.items[k]? = some s) (a : eligible e s) :
    review check_87d2ab12bcb9_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_87d2ab12bcb9_16 e k s h a
example : tests check_87d2ab12bcb9_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第十七条（节选）　室内装饰装修施工应当遵守下列扬尘污染防治规定：（一）易产生扬尘的装饰装修材料应当采取覆盖措施，粉末状材料密封存放；（二）墙体拆改、机械开槽作业时应当采取局部覆盖、喷淋等防尘措施；（三）装饰装修垃圾应当及时清理、密闭清运，并投放到指定地点，不得随意倾倒、抛撒、堆放。
清单义务适用
-/
def check_87d2ab12bcb9_17 : Rule := ⟨.duty, "室内装饰装修施工应当遵守下列扬尘污染防治规定：", ["易产生扬尘的装饰装修材料应当采取覆盖措施，粉末状材料密封存放", "墙体拆改、机械开槽作业时应当采取局部覆盖、喷淋等防尘措施", "装饰装修垃圾应当及时清理、密闭清运，并投放到指定地点，不得随意倾倒、抛撒、堆放"]⟩
theorem rule_87d2ab12bcb9_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_87d2ab12bcb9_17.items[k]? = some s) (a : eligible e s) :
    review check_87d2ab12bcb9_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_87d2ab12bcb9_17 e k s h a
example : tests check_87d2ab12bcb9_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
