import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第十七条（节选）　历史城区涵盖西安城墙区域及其以内的完整片区，应当重点保护下列内容：（一）西安城墙墙体、城门，城墙内侧二十米以内区域，城墙外侧至护城河外沿的区域和长乐门、安定门、永宁门、安远门城门内外侧的广场、绿地；（二）“棋盘式”路网格局；（三）“安远门—钟楼—永宁门”“安定门—钟楼—长乐门”“唐承天门遗址—北广济街—南广济街—朱雀门”三条历史轴线；（四）北院门、三学街、七贤庄等历史文化街区；（五）德福巷、竹笆市、正学街、下马陵等历史地段；（六）解放路、和平路、建国路、尚勤路等历史道路；（七）大麦市街、大皮院、开通巷、化觉巷等历史街巷；（八）由钟楼分别向长乐门、安定门、永宁门、安远门城楼形成的通视走廊；（九）古树名木、古井等历史环境要素；（十）冰窖巷、习武园、甜水井街、药王洞等地名文化遗产。
清单义务适用
-/
def check_d27836e9ba4b_17 : Rule := ⟨.duty, "历史城区涵盖西安城墙区域及其以内的完整片区，应当重点保护下列内容：", ["西安城墙墙体、城门，城墙内侧二十米以内区域，城墙外侧至护城河外沿的区域和长乐门、安定门、永宁门、安远门城门内外侧的广场、绿地", "“棋盘式”路网格局", "“安远门—钟楼—永宁门”“安定门—钟楼—长乐门”“唐承天门遗址—北广济街—南广济街—朱雀门”三条历史轴线", "北院门、三学街、七贤庄等历史文化街区", "德福巷、竹笆市、正学街、下马陵等历史地段", "解放路、和平路、建国路、尚勤路等历史道路", "大麦市街、大皮院、开通巷、化觉巷等历史街巷", "由钟楼分别向长乐门、安定门、永宁门、安远门城楼形成的通视走廊", "古树名木、古井等历史环境要素", "冰窖巷、习武园、甜水井街、药王洞等地名文化遗产"]⟩
theorem rule_d27836e9ba4b_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_d27836e9ba4b_17.items[k]? = some s) (a : eligible e s) :
    review check_d27836e9ba4b_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d27836e9ba4b_17 e k s h a
example : tests check_d27836e9ba4b_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第十八条（节选）　北院门、三学街、七贤庄历史文化街区，应当重点保护下列内容：（一）北院门历史文化街区重点保护长街短巷的街巷肌理、组团聚居的传统格局，体现多元文化交融的历史遗存，传承传统市井文化的老字号、传统饮食、民俗活动；（二）三学街历史文化街区重点保护由文庙与西安府学、长安县学、咸宁县学组成的传统格局，承载儒学、关学等优秀传统文化的文庙、书院、名人故居，传承书院文化的传统商业、生活习俗；（三）七贤庄历史文化街区重点保护以八路军西安办事处旧址、革命公园为代表的革命文化遗存，传承红色文化与革命精神的人文要素。
清单义务适用
-/
def check_d27836e9ba4b_18 : Rule := ⟨.duty, "北院门、三学街、七贤庄历史文化街区，应当重点保护下列内容：", ["北院门历史文化街区重点保护长街短巷的街巷肌理、组团聚居的传统格局，体现多元文化交融的历史遗存，传承传统市井文化的老字号、传统饮食、民俗活动", "三学街历史文化街区重点保护由文庙与西安府学、长安县学、咸宁县学组成的传统格局，承载儒学、关学等优秀传统文化的文庙、书院、名人故居，传承书院文化的传统商业、生活习俗", "七贤庄历史文化街区重点保护以八路军西安办事处旧址、革命公园为代表的革命文化遗存，传承红色文化与革命精神的人文要素"]⟩
theorem rule_d27836e9ba4b_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_d27836e9ba4b_18.items[k]? = some s) (a : eligible e s) :
    review check_d27836e9ba4b_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d27836e9ba4b_18 e k s h a
example : tests check_d27836e9ba4b_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第二十条（节选）　秦岭山脉、河湖水系、台塬地貌等历史地形地貌以及地理环境构成的自然山水格局，应当重点保护下列内容：（一）秦岭山脉等自然山体；（二）渭河、泾河、灞河、浐河、沣河、滈河、涝河和潏河等河湖水系；（三）乐游塬、龙首塬、凤栖塬、少陵塬、白鹿塬、铜人塬、洪庆塬、高阳塬和细柳塬等台塬地形地貌。
清单义务适用
-/
def check_d27836e9ba4b_20 : Rule := ⟨.duty, "秦岭山脉、河湖水系、台塬地貌等历史地形地貌以及地理环境构成的自然山水格局，应当重点保护下列内容：", ["秦岭山脉等自然山体", "渭河、泾河、灞河、浐河、沣河、滈河、涝河和潏河等河湖水系", "乐游塬、龙首塬、凤栖塬、少陵塬、白鹿塬、铜人塬、洪庆塬、高阳塬和细柳塬等台塬地形地貌"]⟩
theorem rule_d27836e9ba4b_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_d27836e9ba4b_20.items[k]? = some s) (a : eligible e s) :
    review check_d27836e9ba4b_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d27836e9ba4b_20 e k s h a
example : tests check_d27836e9ba4b_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第三十二条（节选）　历史城区、历史文化街区、历史地段的保护责任人应当履行下列保护责任：（一）整体保护传统格局、历史风貌、街巷肌理、空间尺度以及与其相互依存的自然景观和环境；（二）完善政策措施，落实保护要求，组织日常巡查，及时处置危害保护对象的行为；（三）严格控制建设规模和建筑高度、体量、风格、色彩，整治保护范围内与历史风貌不协调的建筑物、构筑物和景观小品；（四）对濒危或者有损毁危险的保护对象组织抢救性修缮；（五）完善基础设施和公共服务设施，改善人居环境，促进历史文化资源活化利用；（六）组织有关部门做好安全管理和防灾减灾工作；（七）优化城市功能，推动城市有机更新与历史文化传承相融合；（八）法律法规规定和市人民政府确定的其他保护责任。
清单义务适用
-/
def check_d27836e9ba4b_32 : Rule := ⟨.duty, "历史城区、历史文化街区、历史地段的保护责任人应当履行下列保护责任：", ["整体保护传统格局、历史风貌、街巷肌理、空间尺度以及与其相互依存的自然景观和环境", "完善政策措施，落实保护要求，组织日常巡查，及时处置危害保护对象的行为", "严格控制建设规模和建筑高度、体量、风格、色彩，整治保护范围内与历史风貌不协调的建筑物、构筑物和景观小品", "对濒危或者有损毁危险的保护对象组织抢救性修缮", "完善基础设施和公共服务设施，改善人居环境，促进历史文化资源活化利用", "组织有关部门做好安全管理和防灾减灾工作", "优化城市功能，推动城市有机更新与历史文化传承相融合", "法律法规规定和市人民政府确定的其他保护责任"]⟩
theorem rule_d27836e9ba4b_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_d27836e9ba4b_32.items[k]? = some s) (a : eligible e s) :
    review check_d27836e9ba4b_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d27836e9ba4b_32 e k s h a
example : tests check_d27836e9ba4b_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第三十三条（节选）　历史文化名镇、名村、传统村落的保护责任人应当履行下列保护责任：（一）保持保护范围内建筑物、构筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性；（二）发现危害保护对象的行为，及时制止，并按照管理权限向有关部门报告；（三）保持保护范围内整洁美观；（四）协助有关部门做好安全管理、防灾减灾等工作；（五）按照要求落实基础设施、公共服务设施和人居环境改善工作；（六）法律法规规定和市、区县人民政府确定的其他保护责任。
清单义务适用
-/
def check_d27836e9ba4b_33 : Rule := ⟨.duty, "历史文化名镇、名村、传统村落的保护责任人应当履行下列保护责任：", ["保持保护范围内建筑物、构筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性", "发现危害保护对象的行为，及时制止，并按照管理权限向有关部门报告", "保持保护范围内整洁美观", "协助有关部门做好安全管理、防灾减灾等工作", "按照要求落实基础设施、公共服务设施和人居环境改善工作", "法律法规规定和市、区县人民政府确定的其他保护责任"]⟩
theorem rule_d27836e9ba4b_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_d27836e9ba4b_33.items[k]? = some s) (a : eligible e s) :
    review check_d27836e9ba4b_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d27836e9ba4b_33 e k s h a
example : tests check_d27836e9ba4b_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第三十四条（节选）　历史建筑的保护责任人应当履行下列保护责任：（一）按照保护方案维护修缮和使用历史建筑，保持其原有高度、体量、外观形象、色彩等风貌特征；（二）开展日常管理，重点保护体现历史建筑核心价值的外观、结构和构件、历史环境要素等；（三）保障历史建筑安全，发现安全隐患或者险情及时采取排除措施，并向市资源规划主管部门报告；（四）确保防灾减灾等设施、设备的正常使用；（五）转让、出租、出借历史建筑时，书面告知受让人、承租人、使用人保护要求；（六）法律法规规定的其他保护责任。
清单义务适用
-/
def check_d27836e9ba4b_34 : Rule := ⟨.duty, "历史建筑的保护责任人应当履行下列保护责任：", ["按照保护方案维护修缮和使用历史建筑，保持其原有高度、体量、外观形象、色彩等风貌特征", "开展日常管理，重点保护体现历史建筑核心价值的外观、结构和构件、历史环境要素等", "保障历史建筑安全，发现安全隐患或者险情及时采取排除措施，并向市资源规划主管部门报告", "确保防灾减灾等设施、设备的正常使用", "转让、出租、出借历史建筑时，书面告知受让人、承租人、使用人保护要求", "法律法规规定的其他保护责任"]⟩
theorem rule_d27836e9ba4b_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_d27836e9ba4b_34.items[k]? = some s) (a : eligible e s) :
    review check_d27836e9ba4b_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d27836e9ba4b_34 e k s h a
example : tests check_d27836e9ba4b_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第三十五条（节选）　工业遗产的保护责任人应当履行下列保护责任：（一）监测工业遗产保存状况，划定保护范围，采取保护措施，保持工业遗产的格局、结构、样式和风貌等历史特征；（二）建立工业遗产档案，记录核心物项保护、遗存收集、维护修缮、发展利用、资助支持等情况；（三）在遗产区域内设立标志和相应的展陈设施；（四）保障核心物项安全，发现安全隐患或者损毁危险及时采取排除措施，核心物项损毁的及时修复，并按照管理权限向有关部门报告；（五）法律法规规定和有关规定要求的其他保护责任。
清单义务适用
-/
def check_d27836e9ba4b_35 : Rule := ⟨.duty, "工业遗产的保护责任人应当履行下列保护责任：", ["监测工业遗产保存状况，划定保护范围，采取保护措施，保持工业遗产的格局、结构、样式和风貌等历史特征", "建立工业遗产档案，记录核心物项保护、遗存收集、维护修缮、发展利用、资助支持等情况", "在遗产区域内设立标志和相应的展陈设施", "保障核心物项安全，发现安全隐患或者损毁危险及时采取排除措施，核心物项损毁的及时修复，并按照管理权限向有关部门报告", "法律法规规定和有关规定要求的其他保护责任"]⟩
theorem rule_d27836e9ba4b_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_d27836e9ba4b_35.items[k]? = some s) (a : eligible e s) :
    review check_d27836e9ba4b_35 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d27836e9ba4b_35 e k s h a
example : tests check_d27836e9ba4b_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第二十一条（节选）　企业职工代表大会行使下列职权：（一）听取关于企业生产经营管理及发展规划等情况的报告；（二）讨论企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等涉及职工切身利益的规章制度或者重大事项，提出意见和建议；（三）审议通过集体合同草案以及劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同草案；（四）选举或者罢免参加集体协商的职工一方代表和公司制企业中的职工董事、职工监事；（五）监督企业执行劳动法律、法规，履行集体合同和劳动合同的情况；（六）监督企业实行厂务公开，执行职工代表大会决议、决定以及办理职工代表大会提案的情况；（七）法律、法规规定的其他职权。
清单职权适用
-/
def check_fbb1087d55a0_21 : Rule := ⟨.power, "企业职工代表大会行使下列职权：", ["听取关于企业生产经营管理及发展规划等情况的报告", "讨论企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等涉及职工切身利益的规章制度或者重大事项，提出意见和建议", "审议通过集体合同草案以及劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同草案", "选举或者罢免参加集体协商的职工一方代表和公司制企业中的职工董事、职工监事", "监督企业执行劳动法律、法规，履行集体合同和劳动合同的情况", "监督企业实行厂务公开，执行职工代表大会决议、决定以及办理职工代表大会提案的情况", "法律、法规规定的其他职权"]⟩
theorem rule_fbb1087d55a0_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_fbb1087d55a0_21.items[k]? = some s) (a : eligible e s) :
    review check_fbb1087d55a0_21 e (k+1) = resolve .power (e.acted s) :=
  applicable check_fbb1087d55a0_21 e k s h a
example : tests check_fbb1087d55a0_21 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第二十二条（节选）　国有及国有控股企业职工代表大会除行使本条例第二十一条规定的职权外，还行使下列职权：（一）听取和审议企业负责人关于企业生产经营发展规划，改革、改制方案，兼并、破产方案，重大技术改造等方案的报告；（二）听取和审议企业年度生产经营目标及完成情况、财务预决算、企业担保、工程建设项目的招投标、产品销售和盈亏情况、重要规章制度的制定等重大事项的报告；（三）听取和审议企业中层管理人员的选聘和任用情况、企业年度预算及执行情况；（四）审议通过涉及职工切身利益的规章制度及企业改制、重组、破产时职工安置方案等重大事项；（五）评议监督企业高级和中级管理人员，提出奖惩建议；（六）法律、法规规定的其他职权。
清单职权适用
-/
def check_fbb1087d55a0_22 : Rule := ⟨.power, "国有及国有控股企业职工代表大会除行使本条例第二十一条规定的职权外，还行使下列职权：", ["听取和审议企业负责人关于企业生产经营发展规划，改革、改制方案，兼并、破产方案，重大技术改造等方案的报告", "听取和审议企业年度生产经营目标及完成情况、财务预决算、企业担保、工程建设项目的招投标、产品销售和盈亏情况、重要规章制度的制定等重大事项的报告", "听取和审议企业中层管理人员的选聘和任用情况、企业年度预算及执行情况", "审议通过涉及职工切身利益的规章制度及企业改制、重组、破产时职工安置方案等重大事项", "评议监督企业高级和中级管理人员，提出奖惩建议", "法律、法规规定的其他职权"]⟩
theorem rule_fbb1087d55a0_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_fbb1087d55a0_22.items[k]? = some s) (a : eligible e s) :
    review check_fbb1087d55a0_22 e (k+1) = resolve .power (e.acted s) :=
  applicable check_fbb1087d55a0_22 e k s h a
example : tests check_fbb1087d55a0_22 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第二十三条（节选）　集体及集体控股企业职工代表大会除行使本条例第二十一条规定的职权外，还行使下列职权：（一）制定、修改企业章程和其他重要规章制度；（二）依法选举、罢免、聘用、解聘企业负责人；（三）审议决定企业经营管理的重大事项；（四）审议决定职工奖惩办法；（五）法律、法规规定的其他职权。
清单职权适用
-/
def check_fbb1087d55a0_23 : Rule := ⟨.power, "集体及集体控股企业职工代表大会除行使本条例第二十一条规定的职权外，还行使下列职权：", ["制定、修改企业章程和其他重要规章制度", "依法选举、罢免、聘用、解聘企业负责人", "审议决定企业经营管理的重大事项", "审议决定职工奖惩办法", "法律、法规规定的其他职权"]⟩
theorem rule_fbb1087d55a0_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_fbb1087d55a0_23.items[k]? = some s) (a : eligible e s) :
    review check_fbb1087d55a0_23 e (k+1) = resolve .power (e.acted s) :=
  applicable check_fbb1087d55a0_23 e k s h a
example : tests check_fbb1087d55a0_23 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第二十九条（节选）　企业应当向职工公开下列事项：（一）企业章程和各项规章制度；（二）除商业和技术秘密外的企业发展规划和生产经营情况；（三）有关职工劳动报酬、劳动安全卫生、保险福利、职工培训等涉及职工切身利益的情况；（四）集体合同草案及履行、变更和终止集体合同的情况；（五）职工奖惩、解除劳动合同情况以及裁员方案；（六）经企业与企业工会协商确定的其他事项。
清单义务适用
-/
def check_fbb1087d55a0_29 : Rule := ⟨.duty, "企业应当向职工公开下列事项：", ["企业章程和各项规章制度", "除商业和技术秘密外的企业发展规划和生产经营情况", "有关职工劳动报酬、劳动安全卫生、保险福利、职工培训等涉及职工切身利益的情况", "集体合同草案及履行、变更和终止集体合同的情况", "职工奖惩、解除劳动合同情况以及裁员方案", "经企业与企业工会协商确定的其他事项"]⟩
theorem rule_fbb1087d55a0_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_fbb1087d55a0_29.items[k]? = some s) (a : eligible e s) :
    review check_fbb1087d55a0_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fbb1087d55a0_29 e k s h a
example : tests check_fbb1087d55a0_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第三十条（节选）　厂务公开可以采取下列形式：（一）向职工代表大会通报或者报告；（二）设立固定的厂务公开栏公布；（三）通过网络、广播、报刊等企业内部媒体公布；（四）便于职工知晓的其他形式。
清单许可适用
-/
def check_fbb1087d55a0_30 : Rule := ⟨.option, "厂务公开可以采取下列形式：", ["向职工代表大会通报或者报告", "设立固定的厂务公开栏公布", "通过网络、广播、报刊等企业内部媒体公布", "便于职工知晓的其他形式"]⟩
theorem rule_fbb1087d55a0_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_fbb1087d55a0_30.items[k]? = some s) (a : eligible e s) :
    review check_fbb1087d55a0_30 e (k+1) = resolve .option (e.acted s) :=
  applicable check_fbb1087d55a0_30 e k s h a
example : tests check_fbb1087d55a0_30 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第十五条（节选）　餐饮服务经营者应当采取下列反餐饮浪费措施：（一）建立健全食品采购、存储、加工、销售管理制度,完善反餐饮浪费服务流程和操作规范；（二）将防止食品浪费理念纳入菜单设计；（三）加强从业人员厉行节约、反对餐饮浪费培训；（四）提升餐饮供给质量，按照标准规范制作食品，合理确定数量、分量，提供半份餐、小份餐、小量组合等不同规格选择；（五）主动对消费者进行防止食品浪费提示提醒，在醒目位置张贴或者摆放反食品浪费标识，或者由服务人员提示说明，引导消费者按需适量点餐；（六）配备公勺公筷；（七）提示消费者餐后打包剩余饭菜，提供打包服务；（八）提供团体用餐服务或者宴席服务的，科学设计菜单、套餐，根据用餐人数和预订需求提出点餐建议，合理配置菜品、主食，引导消费者理性订餐；（九）提供自助餐服务的，主动告知消费规则和防止食品浪费要求，提供不同规格餐具，提醒消费者按需、少量、多次取餐；（十）法律、法规规定的其他应当采取的措施。
清单义务适用
-/
def check_c8d13dc5f9ba_15 : Rule := ⟨.duty, "餐饮服务经营者应当采取下列反餐饮浪费措施：", ["建立健全食品采购、存储、加工、销售管理制度,完善反餐饮浪费服务流程和操作规范", "将防止食品浪费理念纳入菜单设计", "加强从业人员厉行节约、反对餐饮浪费培训", "提升餐饮供给质量，按照标准规范制作食品，合理确定数量、分量，提供半份餐、小份餐、小量组合等不同规格选择", "主动对消费者进行防止食品浪费提示提醒，在醒目位置张贴或者摆放反食品浪费标识，或者由服务人员提示说明，引导消费者按需适量点餐", "配备公勺公筷", "提示消费者餐后打包剩余饭菜，提供打包服务", "提供团体用餐服务或者宴席服务的，科学设计菜单、套餐，根据用餐人数和预订需求提出点餐建议，合理配置菜品、主食，引导消费者理性订餐", "提供自助餐服务的，主动告知消费规则和防止食品浪费要求，提供不同规格餐具，提醒消费者按需、少量、多次取餐", "法律、法规规定的其他应当采取的措施"]⟩
theorem rule_c8d13dc5f9ba_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_c8d13dc5f9ba_15.items[k]? = some s) (a : eligible e s) :
    review check_c8d13dc5f9ba_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c8d13dc5f9ba_15 e k s h a
example : tests check_c8d13dc5f9ba_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循以下原则：（一）城乡统筹、合理布局、促进经济社会全面协调可持续发展；（二）节约土地、集约发展，保护基本农田、改善生态环境，促进资源、能源节约和综合利用；（三）保护历史文化遗产和自然景观，保持地方特色和传统风貌；（四）保障社会公共利益，符合城市消防、抗震、防洪、防灾减灾、人民防空等要求，维护公共安全、公共医疗卫生，改善城市交通和市容景观；（五）先规划后建设，实施规划许可制度。
清单义务适用
-/
def check_c9ea1e6622f2_3 : Rule := ⟨.duty, "制定和实施城乡规划，应当遵循以下原则：", ["城乡统筹、合理布局、促进经济社会全面协调可持续发展", "节约土地、集约发展，保护基本农田、改善生态环境，促进资源、能源节约和综合利用", "保护历史文化遗产和自然景观，保持地方特色和传统风貌", "保障社会公共利益，符合城市消防、抗震、防洪、防灾减灾、人民防空等要求，维护公共安全、公共医疗卫生，改善城市交通和市容景观", "先规划后建设，实施规划许可制度"]⟩
theorem rule_c9ea1e6622f2_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_c9ea1e6622f2_3.items[k]? = some s) (a : eligible e s) :
    review check_c9ea1e6622f2_3 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c9ea1e6622f2_3 e k s h a
example : tests check_c9ea1e6622f2_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第二十六条（节选）　以出让方式提供国有土地使用权或者公共开敞空间的地下空间使用权的建设项目，建设单位申请建设用地规划许可证时应当提供以下材料：（一）建设项目批准、核准或者备案文件；（二）国有土地使用权出让合同及规划条件；（三）测绘单位按照规划要求确定的建设用地范围成果和依成果绘制的规定比例尺地形图；（四）法律、法规规定的其他材料。
清单义务适用
-/
def check_c9ea1e6622f2_26 : Rule := ⟨.duty, "以出让方式提供国有土地使用权或者公共开敞空间的地下空间使用权的建设项目，建设单位申请建设用地规划许可证时应当提供以下材料：", ["建设项目批准、核准或者备案文件", "国有土地使用权出让合同及规划条件", "测绘单位按照规划要求确定的建设用地范围成果和依成果绘制的规定比例尺地形图", "法律、法规规定的其他材料"]⟩
theorem rule_c9ea1e6622f2_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_c9ea1e6622f2_26.items[k]? = some s) (a : eligible e s) :
    review check_c9ea1e6622f2_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c9ea1e6622f2_26 e k s h a
example : tests check_c9ea1e6622f2_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第十一条（节选）　房屋使用安全责任人应当承担下列房屋使用安全责任：（一）检查、维修、养护等日常管理；（二）委托房屋安全鉴定；（三）白蚁防治；（四）安全隐患排除；（五）危险房屋治理；（六）其他保障房屋使用安全的必要措施。
清单义务适用
-/
def check_6308d9e71cf0_11 : Rule := ⟨.duty, "房屋使用安全责任人应当承担下列房屋使用安全责任：", ["检查、维修、养护等日常管理", "委托房屋安全鉴定", "白蚁防治", "安全隐患排除", "危险房屋治理", "其他保障房屋使用安全的必要措施"]⟩
theorem rule_6308d9e71cf0_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_6308d9e71cf0_11.items[k]? = some s) (a : eligible e s) :
    review check_6308d9e71cf0_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6308d9e71cf0_11 e k s h a
example : tests check_6308d9e71cf0_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第二十九条（节选）　委托房屋安全鉴定，应当向房屋安全鉴定机构提供下列材料：（一）房屋安全鉴定委托书；（二）委托人身份证明；（三）房屋权属证明、租赁合同或者能够证明与鉴定房屋有相关权利的有效证件；（四）法律、法规规定的其他材料。
清单义务适用
-/
def check_6308d9e71cf0_29 : Rule := ⟨.duty, "委托房屋安全鉴定，应当向房屋安全鉴定机构提供下列材料：", ["房屋安全鉴定委托书", "委托人身份证明", "房屋权属证明、租赁合同或者能够证明与鉴定房屋有相关权利的有效证件", "法律、法规规定的其他材料"]⟩
theorem rule_6308d9e71cf0_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_6308d9e71cf0_29.items[k]? = some s) (a : eligible e s) :
    review check_6308d9e71cf0_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6308d9e71cf0_29 e k s h a
example : tests check_6308d9e71cf0_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第四十三条（节选）　房屋使用安全行政主管部门应当履行下列房屋使用安全监督管理职责：（一）监督检查房屋使用安全管理工作；（二）制定房屋使用安全管理制度；（三）监督、指导房屋安全鉴定；（四）督促、指导危险房屋治理；（五）组织房屋使用安全培训；（六）依法查处房屋使用安全违法行为。
清单义务适用
-/
def check_6308d9e71cf0_43 : Rule := ⟨.duty, "房屋使用安全行政主管部门应当履行下列房屋使用安全监督管理职责：", ["监督检查房屋使用安全管理工作", "制定房屋使用安全管理制度", "监督、指导房屋安全鉴定", "督促、指导危险房屋治理", "组织房屋使用安全培训", "依法查处房屋使用安全违法行为"]⟩
theorem rule_6308d9e71cf0_43 (e : Evidence) (k : Nat) (s : String)
    (h : check_6308d9e71cf0_43.items[k]? = some s) (a : eligible e s) :
    review check_6308d9e71cf0_43 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6308d9e71cf0_43 e k s h a
example : tests check_6308d9e71cf0_43 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第十六条（节选）　城管执法部门在查处违法行为时，可以采取以下措施：（一）询问案件当事人、证人，制作询问笔录或者调查笔录；（二）进入正在发生违法行为的场所实施现场检查，收集违法证据，制止违法行为；（三）查阅、调取、复印与违法行为有关的文件资料；（四）对违法行为采用录音、拍照、摄像等方式，现场调查取证；（五）法律、法规、规章规定的其他措施。
清单许可适用
-/
def check_48651fa8bb4e_16 : Rule := ⟨.option, "城管执法部门在查处违法行为时，可以采取以下措施：", ["询问案件当事人、证人，制作询问笔录或者调查笔录", "进入正在发生违法行为的场所实施现场检查，收集违法证据，制止违法行为", "查阅、调取、复印与违法行为有关的文件资料", "对违法行为采用录音、拍照、摄像等方式，现场调查取证", "法律、法规、规章规定的其他措施"]⟩
theorem rule_48651fa8bb4e_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_48651fa8bb4e_16.items[k]? = some s) (a : eligible e s) :
    review check_48651fa8bb4e_16 e (k+1) = resolve .option (e.acted s) :=
  applicable check_48651fa8bb4e_16 e k s h a
example : tests check_48651fa8bb4e_16 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第十七条（节选）　从事建筑垃圾运输车辆的驾驶人应当符合以下条件：（一）取得相应准驾车型驾驶证并具有三年以上驾驶经历；（二）最近连续三个记分周期内没有被记满分记录；（三）无致人死亡或者重伤的交通责任事故；（四）无饮酒或者醉酒后驾驶记录，最近一年内无超速等严重交通违法行为；（五）经考试合格，取得相应的道路运输从业资格证件。
清单义务适用
-/
def check_d115a318d2bd_17 : Rule := ⟨.duty, "从事建筑垃圾运输车辆的驾驶人应当符合以下条件：", ["取得相应准驾车型驾驶证并具有三年以上驾驶经历", "最近连续三个记分周期内没有被记满分记录", "无致人死亡或者重伤的交通责任事故", "无饮酒或者醉酒后驾驶记录，最近一年内无超速等严重交通违法行为", "经考试合格，取得相应的道路运输从业资格证件"]⟩
theorem rule_d115a318d2bd_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_d115a318d2bd_17.items[k]? = some s) (a : eligible e s) :
    review check_d115a318d2bd_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d115a318d2bd_17 e k s h a
example : tests check_d115a318d2bd_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第十条（节选）　开发区管理委员会行使下列职权：（一）负责开发区的财政、国有资产管理；（二）按照规定权限审批开发区内的企业及项目；（三）负责组织、协调、管理开发区的科技创新、科技企业孵化及经国家批准的出口加工区；（四）负责开发区内的国土资源、规划、建设、房屋、市容、市政公用、环境保护、园林绿化的管理；（五）负责开发区内发展和改革、统计、人力资源和社会保障、科技、教育、文化、卫生、物价、商务等工作的管理；（六）负责开发区内的民政、社区、计划生育等工作的管理；（七）市人民政府授予的其他职权。
清单职权适用
-/
def check_55d766e71e23_10 : Rule := ⟨.power, "开发区管理委员会行使下列职权：", ["负责开发区的财政、国有资产管理", "按照规定权限审批开发区内的企业及项目", "负责组织、协调、管理开发区的科技创新、科技企业孵化及经国家批准的出口加工区", "负责开发区内的国土资源、规划、建设、房屋、市容、市政公用、环境保护、园林绿化的管理", "负责开发区内发展和改革、统计、人力资源和社会保障、科技、教育、文化、卫生、物价、商务等工作的管理", "负责开发区内的民政、社区、计划生育等工作的管理", "市人民政府授予的其他职权"]⟩
theorem rule_55d766e71e23_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_55d766e71e23_10.items[k]? = some s) (a : eligible e s) :
    review check_55d766e71e23_10 e (k+1) = resolve .power (e.acted s) :=
  applicable check_55d766e71e23_10 e k s h a
example : tests check_55d766e71e23_10 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第四十三条（节选）　户外广告设置行政主管部门应当履行下列监督检查职责：（一）建立健全户外广告设置监督检查制度；（二）督促设置权人履行维护管理、安全保障责任，限期采取有效措施排除安全隐患；（三）对委托事项进行监督检查；（四）其他应当履行的监督检查职责。
清单义务适用
-/
def check_99a294d7202d_43 : Rule := ⟨.duty, "户外广告设置行政主管部门应当履行下列监督检查职责：", ["建立健全户外广告设置监督检查制度", "督促设置权人履行维护管理、安全保障责任，限期采取有效措施排除安全隐患", "对委托事项进行监督检查", "其他应当履行的监督检查职责"]⟩
theorem rule_99a294d7202d_43 (e : Evidence) (k : Nat) (s : String)
    (h : check_99a294d7202d_43.items[k]? = some s) (a : eligible e s) :
    review check_99a294d7202d_43 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_99a294d7202d_43 e k s h a
example : tests check_99a294d7202d_43 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第四十八条（节选）　户外广告设置行政主管部门在对户外广告设置情况进行监督检查时，可以采取下列措施：（一）要求有关单位和人员提供相关文件、资料，并作出说明；（二）根据需要进行现场勘测；（三）责令设置权人履行相关责任。
清单许可适用
-/
def check_99a294d7202d_48 : Rule := ⟨.option, "户外广告设置行政主管部门在对户外广告设置情况进行监督检查时，可以采取下列措施：", ["要求有关单位和人员提供相关文件、资料，并作出说明", "根据需要进行现场勘测", "责令设置权人履行相关责任"]⟩
theorem rule_99a294d7202d_48 (e : Evidence) (k : Nat) (s : String)
    (h : check_99a294d7202d_48.items[k]? = some s) (a : eligible e s) :
    review check_99a294d7202d_48 e (k+1) = resolve .option (e.acted s) :=
  applicable check_99a294d7202d_48 e k s h a
example : tests check_99a294d7202d_48 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第二十三条（节选）　道路和管线敷设施工，应当符合下列扬尘污染防治要求：（一）实施路面切割、破碎等作业时，采取洒水、喷雾等抑尘措施；（二）采取分段开挖、分段回填的方式施工，已回填后的沟槽，采取覆盖或者洒水等抑尘措施；（三）使用风钻挖掘地面和清扫施工现场时，进行洒水降尘。
清单义务适用
-/
def check_725e4391ea74_23 : Rule := ⟨.duty, "道路和管线敷设施工，应当符合下列扬尘污染防治要求：", ["实施路面切割、破碎等作业时，采取洒水、喷雾等抑尘措施", "采取分段开挖、分段回填的方式施工，已回填后的沟槽，采取覆盖或者洒水等抑尘措施", "使用风钻挖掘地面和清扫施工现场时，进行洒水降尘"]⟩
theorem rule_725e4391ea74_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_725e4391ea74_23.items[k]? = some s) (a : eligible e s) :
    review check_725e4391ea74_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_725e4391ea74_23 e k s h a
example : tests check_725e4391ea74_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市授予荣誉市民称号规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a98dc352fd
原文节选
第七条（节选）　西安市荣誉市民可以享受下列礼遇和待遇：（一）应邀参加本市举行的重大庆典等活动，享受贵宾礼遇；（二）在本市停留、居住期间，享受有关部门和单位提供的便利和服务；（三）市人民政府规定的其他礼遇和优惠待遇。
清单许可适用
-/
def check_890ec2f34624_7 : Rule := ⟨.option, "西安市荣誉市民可以享受下列礼遇和待遇：", ["应邀参加本市举行的重大庆典等活动，享受贵宾礼遇", "在本市停留、居住期间，享受有关部门和单位提供的便利和服务", "市人民政府规定的其他礼遇和优惠待遇"]⟩
theorem rule_890ec2f34624_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_890ec2f34624_7.items[k]? = some s) (a : eligible e s) :
    review check_890ec2f34624_7 e (k+1) = resolve .option (e.acted s) :=
  applicable check_890ec2f34624_7 e k s h a
example : tests check_890ec2f34624_7 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第十条（节选）　气象灾害防御规划应当包括以下内容：（一）气象灾害防御的指导思想、原则和目标；（二）气象灾害现状、发展趋势预测和评估；（三）气象灾害易发区域和重点防御区域；（四）气象灾害防御主要任务；（五）气象灾害防御的建设项目；（六）气象灾害防御的保障措施；（七）法律、法规规定的其他内容。
清单义务适用
-/
def check_d54a50f9525d_10 : Rule := ⟨.duty, "气象灾害防御规划应当包括以下内容：", ["气象灾害防御的指导思想、原则和目标", "气象灾害现状、发展趋势预测和评估", "气象灾害易发区域和重点防御区域", "气象灾害防御主要任务", "气象灾害防御的建设项目", "气象灾害防御的保障措施", "法律、法规规定的其他内容"]⟩
theorem rule_d54a50f9525d_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_d54a50f9525d_10.items[k]? = some s) (a : eligible e s) :
    review check_d54a50f9525d_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d54a50f9525d_10 e k s h a
example : tests check_d54a50f9525d_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第二十五条（节选）　负有知识产权保护职责的部门应当按照国家规定加强知识产权领域信用体系建设，建立知识产权领域信用分级分类监督管理工作制度，依法履行以下职责：（一）归集在履行法定职责、提供公共服务过程中产生和获取的信用信息；（二）开展失信行为认定，公示失信信息；（三）开展信用承诺、信用评价、守信激励、失信惩戒、信用修复等工作；（四）开展信用信息共享、诚信宣传教育等工作。
清单义务适用
-/
def check_37092a90541d_25 : Rule := ⟨.duty, "负有知识产权保护职责的部门应当按照国家规定加强知识产权领域信用体系建设，建立知识产权领域信用分级分类监督管理工作制度，依法履行以下职责：", ["归集在履行法定职责、提供公共服务过程中产生和获取的信用信息", "开展失信行为认定，公示失信信息", "开展信用承诺、信用评价、守信激励、失信惩戒、信用修复等工作", "开展信用信息共享、诚信宣传教育等工作"]⟩
theorem rule_37092a90541d_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_37092a90541d_25.items[k]? = some s) (a : eligible e s) :
    review check_37092a90541d_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_37092a90541d_25 e k s h a
example : tests check_37092a90541d_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第三十六条（节选）　秦岭范围内，禁止下列活动：（一）房地产开发；（二）开山采石；（三）新建宗教活动场所；（四）新建、扩建经营性公墓；（五）新建高尔夫球场；（六）法律法规禁止的其他活动。
清单禁止适用
-/
def check_d3c2dd0ec7f5_36 : Rule := ⟨.prohibition, "秦岭范围内，禁止下列活动：", ["房地产开发", "开山采石", "新建宗教活动场所", "新建、扩建经营性公墓", "新建高尔夫球场", "法律法规禁止的其他活动"]⟩
theorem rule_d3c2dd0ec7f5_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_d3c2dd0ec7f5_36.items[k]? = some s) (a : eligible e s) :
    review check_d3c2dd0ec7f5_36 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_d3c2dd0ec7f5_36 e k s h a
example : tests check_d3c2dd0ec7f5_36 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第十四条（节选）　经纪人在经纪活动中应履行下列义务：（一）如实介绍与交易有关情况；（二）为当事人保守商业秘密；（三）接受国家有关机关的监督管理；（四）依法缴纳税费。
清单义务适用
-/
def check_4aaf1f404228_14 : Rule := ⟨.duty, "经纪人在经纪活动中应履行下列义务：", ["如实介绍与交易有关情况", "为当事人保守商业秘密", "接受国家有关机关的监督管理", "依法缴纳税费"]⟩
theorem rule_4aaf1f404228_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_4aaf1f404228_14.items[k]? = some s) (a : eligible e s) :
    review check_4aaf1f404228_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4aaf1f404228_14 e k s h a
example : tests check_4aaf1f404228_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第十五条（节选）　经纪人不得从事下列活动：（一）为法律、法规禁止的交易提供中介服务；（二）采取欺诈、胁迫、商业贿赂和恶意串通等手段促成交易；（三）在经纪活动中与交易双方或其一方就委托事项进行直接交易。
清单禁止适用
-/
def check_4aaf1f404228_15 : Rule := ⟨.prohibition, "经纪人不得从事下列活动：", ["为法律、法规禁止的交易提供中介服务", "采取欺诈、胁迫、商业贿赂和恶意串通等手段促成交易", "在经纪活动中与交易双方或其一方就委托事项进行直接交易"]⟩
theorem rule_4aaf1f404228_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_4aaf1f404228_15.items[k]? = some s) (a : eligible e s) :
    review check_4aaf1f404228_15 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_4aaf1f404228_15 e k s h a
example : tests check_4aaf1f404228_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第三条（节选）　股份合作制企业应当遵循以下原则：（一）职工全员入股、同股同利、利益共享、风险共担；（二）有一定比例的集体成员共同共有的财产；（三）实行民主管理，职工享有平等权利；（四）自主经营、独立核算、自负盈亏；（五）实行按劳分配与按股分红相结合。
清单义务适用
-/
def check_76c98eb6d021_3 : Rule := ⟨.duty, "股份合作制企业应当遵循以下原则：", ["职工全员入股、同股同利、利益共享、风险共担", "有一定比例的集体成员共同共有的财产", "实行民主管理，职工享有平等权利", "自主经营、独立核算、自负盈亏", "实行按劳分配与按股分红相结合"]⟩
theorem rule_76c98eb6d021_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_76c98eb6d021_3.items[k]? = some s) (a : eligible e s) :
    review check_76c98eb6d021_3 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_76c98eb6d021_3 e k s h a
example : tests check_76c98eb6d021_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第十八条（节选）　黑河引水系统水源二级保护区内，除遵守准保护区的禁止性规定外，同时禁止以下行为：（一）设置排污口；（二）新建、改建、扩建向水源排放污染物的建设项目；（三）开采加工金矿、铁矿及其他矿产和石料；（四）放养畜禽；（五）修建墓地；（六）法律法规禁止的其他行为。
清单禁止适用
-/
def check_f1c3fa3435d7_18 : Rule := ⟨.prohibition, "黑河引水系统水源二级保护区内，除遵守准保护区的禁止性规定外，同时禁止以下行为：", ["设置排污口", "新建、改建、扩建向水源排放污染物的建设项目", "开采加工金矿、铁矿及其他矿产和石料", "放养畜禽", "修建墓地", "法律法规禁止的其他行为"]⟩
theorem rule_f1c3fa3435d7_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_f1c3fa3435d7_18.items[k]? = some s) (a : eligible e s) :
    review check_f1c3fa3435d7_18 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_f1c3fa3435d7_18 e k s h a
example : tests check_f1c3fa3435d7_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第十九条（节选）　黑河引水系统水源一级保护区内，除遵守准保护区、二级保护区的禁止性规定外，同时禁止以下行为：（一）露营、野餐、旅游、游泳等游乐活动；（二）洗刷车辆、衣物及其他物品；（三）垂钓、从事养殖业；（四）向水体抛撒杂物；（五）进行与取水和保护水源无关的建设及其他可能污染水源的活动；（六）法律法规禁止的其他行为。
清单禁止适用
-/
def check_f1c3fa3435d7_19 : Rule := ⟨.prohibition, "黑河引水系统水源一级保护区内，除遵守准保护区、二级保护区的禁止性规定外，同时禁止以下行为：", ["露营、野餐、旅游、游泳等游乐活动", "洗刷车辆、衣物及其他物品", "垂钓、从事养殖业", "向水体抛撒杂物", "进行与取水和保护水源无关的建设及其他可能污染水源的活动", "法律法规禁止的其他行为"]⟩
theorem rule_f1c3fa3435d7_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_f1c3fa3435d7_19.items[k]? = some s) (a : eligible e s) :
    review check_f1c3fa3435d7_19 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_f1c3fa3435d7_19 e k s h a
example : tests check_f1c3fa3435d7_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
