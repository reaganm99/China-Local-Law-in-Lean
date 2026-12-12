import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第二十九条（节选）　乡镇人民代表大会主席、副主席的职责是：（一）负责处理主席团的日常工作，召集主席团会议；（二）负责组织召开本级人民代表大会会议的准备工作；
列举前两项归类核对
-/
def check_3a51a5bc3d4f_29 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席的职责是", .member, "负责处理主席团的日常工作，召集主席团会议", "负责组织召开本级人民代表大会会议的准备工作"⟩
theorem rule_3a51a5bc3d4f_29 (e : Evidence) (i : Position) :
    review check_3a51a5bc3d4f_29 e i = .listed ↔
    e.applies check_3a51a5bc3d4f_29 i (words check_3a51a5bc3d4f_29 i) = .yes ∧
    e.fact check_3a51a5bc3d4f_29 i (words check_3a51a5bc3d4f_29 i) = .yes :=
  positive_iff check_3a51a5bc3d4f_29 e i
example : tests check_3a51a5bc3d4f_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文节选
第十一条（节选）　提请省人民代表大会常务委员会讨论、决定的重大事项的议案、报告，一般包括以下内容：（一）重大事项的基本情况、决策方案以及必要性、可行性说明，相关决策的参考资料；（二）与重大事项有关的法律、法规、规章、政策依据，需要解决的主要问题和解决方案等；
列举前两项归类核对
-/
def check_27f331869016_11 : Rule :=
  ⟨"提请省人民代表大会常务委员会讨论、决定的重大事项的议案、报告，一般包括以下内容", .member, "重大事项的基本情况、决策方案以及必要性、可行性说明，相关决策的参考资料", "与重大事项有关的法律、法规、规章、政策依据，需要解决的主要问题和解决方案等"⟩
theorem rule_27f331869016_11 (e : Evidence) (i : Position) :
    review check_27f331869016_11 e i = .listed ↔
    e.applies check_27f331869016_11 i (words check_27f331869016_11 i) = .yes ∧
    e.fact check_27f331869016_11 i (words check_27f331869016_11 i) = .yes :=
  positive_iff check_27f331869016_11 e i
example : tests check_27f331869016_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第十六条（节选）　〔企业基本信息〕公共信用信息工作机构征集的企业基本信息由有关行政机关、行使管理公共事务职能的组织依据《企业信用数据项规范》国家标准提供，包括下列信息：（一）企业工商登记信息、税务登记信息、组织机构代码登记信息；（二）股权结构信息，董事、监事、经理及其他主要经营管理者信息，分支机构信息，进出口信息；
列举前两项归类核对
-/
def check_dc5012fa6e24_16 : Rule :=
  ⟨"〔企业基本信息〕公共信用信息工作机构征集的企业基本信息由有关行政机关、行使管理公共事务职能的组织依据《企业信用数据项规范》国家标准提供，包括下列信息", .member, "企业工商登记信息、税务登记信息、组织机构代码登记信息", "股权结构信息，董事、监事、经理及其他主要经营管理者信息，分支机构信息，进出口信息"⟩
theorem rule_dc5012fa6e24_16 (e : Evidence) (i : Position) :
    review check_dc5012fa6e24_16 e i = .listed ↔
    e.applies check_dc5012fa6e24_16 i (words check_dc5012fa6e24_16 i) = .yes ∧
    e.fact check_dc5012fa6e24_16 i (words check_dc5012fa6e24_16 i) = .yes :=
  positive_iff check_dc5012fa6e24_16 e i
example : tests check_dc5012fa6e24_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第十七条（节选）　〔企业提示信息〕公共信用信息工作机构征集的企业提示信息由有关机关和组织依据《企业信用数据项规范》国家标准提供，包括下列信息：（一）法院生效的判决、裁定、调解和执行信息；（二）欠缴税收信息；
列举前两项归类核对
-/
def check_dc5012fa6e24_17 : Rule :=
  ⟨"〔企业提示信息〕公共信用信息工作机构征集的企业提示信息由有关机关和组织依据《企业信用数据项规范》国家标准提供，包括下列信息", .member, "法院生效的判决、裁定、调解和执行信息", "欠缴税收信息"⟩
theorem rule_dc5012fa6e24_17 (e : Evidence) (i : Position) :
    review check_dc5012fa6e24_17 e i = .listed ↔
    e.applies check_dc5012fa6e24_17 i (words check_dc5012fa6e24_17 i) = .yes ∧
    e.fact check_dc5012fa6e24_17 i (words check_dc5012fa6e24_17 i) = .yes :=
  positive_iff check_dc5012fa6e24_17 e i
example : tests check_dc5012fa6e24_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第六条（节选）　公路管理机构的路政管理职责是：（一）宣传、贯彻公路路政管理的法律、法规和规章；（二）管理和保护公路路产，检查、督促公路养护单位及时修复受损公路，维护公路及其标志、标线的完好；
列举前两项归类核对
-/
def check_ac112346eb59_6 : Rule :=
  ⟨"公路管理机构的路政管理职责是", .member, "宣传、贯彻公路路政管理的法律、法规和规章", "管理和保护公路路产，检查、督促公路养护单位及时修复受损公路，维护公路及其标志、标线的完好"⟩
theorem rule_ac112346eb59_6 (e : Evidence) (i : Position) :
    review check_ac112346eb59_6 e i = .listed ↔
    e.applies check_ac112346eb59_6 i (words check_ac112346eb59_6 i) = .yes ∧
    e.fact check_ac112346eb59_6 i (words check_ac112346eb59_6 i) = .yes :=
  positive_iff check_ac112346eb59_6 e i
example : tests check_ac112346eb59_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第二十三条（节选）　居家社区养老服务主要包括下列内容：（一）生活照料、餐饮配送、保洁、助浴、辅助出行等日常生活服务；（二）健康体检、康复护理、安宁疗护等健康护理服务；
列举前两项归类核对
-/
def check_a2b3d4085241_23 : Rule :=
  ⟨"居家社区养老服务主要包括下列内容", .member, "生活照料、餐饮配送、保洁、助浴、辅助出行等日常生活服务", "健康体检、康复护理、安宁疗护等健康护理服务"⟩
theorem rule_a2b3d4085241_23 (e : Evidence) (i : Position) :
    review check_a2b3d4085241_23 e i = .listed ↔
    e.applies check_a2b3d4085241_23 i (words check_a2b3d4085241_23 i) = .yes ∧
    e.fact check_a2b3d4085241_23 i (words check_a2b3d4085241_23 i) = .yes :=
  positive_iff check_a2b3d4085241_23 e i
example : tests check_a2b3d4085241_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第七条（节选）　县级以上农业农村主管部门的主要职责是：（一）负责宣传、贯彻有关农业机械的法律、法规；（二）制定辖区内农业机械化发展规划并组织实施，指导农业机械化服务体系建设；
列举前两项归类核对
-/
def check_711a5c838513_7 : Rule :=
  ⟨"县级以上农业农村主管部门的主要职责是", .member, "负责宣传、贯彻有关农业机械的法律、法规", "制定辖区内农业机械化发展规划并组织实施，指导农业机械化服务体系建设"⟩
theorem rule_711a5c838513_7 (e : Evidence) (i : Position) :
    review check_711a5c838513_7 e i = .listed ↔
    e.applies check_711a5c838513_7 i (words check_711a5c838513_7 i) = .yes ∧
    e.fact check_711a5c838513_7 i (words check_711a5c838513_7 i) = .yes :=
  positive_iff check_711a5c838513_7 e i
example : tests check_711a5c838513_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第八条（节选）　乡镇人民政府、街道办事处的职责是：（一）宣传、示范和推广农业机械先进机具及使用技术；（二）指导农业机械服务组织（户）开展社会化服务；
列举前两项归类核对
-/
def check_711a5c838513_8 : Rule :=
  ⟨"乡镇人民政府、街道办事处的职责是", .member, "宣传、示范和推广农业机械先进机具及使用技术", "指导农业机械服务组织（户）开展社会化服务"⟩
theorem rule_711a5c838513_8 (e : Evidence) (i : Position) :
    review check_711a5c838513_8 e i = .listed ↔
    e.applies check_711a5c838513_8 i (words check_711a5c838513_8 i) = .yes ∧
    e.fact check_711a5c838513_8 i (words check_711a5c838513_8 i) = .yes :=
  positive_iff check_711a5c838513_8 e i
example : tests check_711a5c838513_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第十八条（节选）　司法鉴定人执业享有以下权利：（一）查阅与司法鉴定事项有关的资料，询问有关当事人、证人等；（二）要求司法鉴定委托人无偿提供司法鉴定所需的鉴定材料；
列举前两项归类核对
-/
def check_081fce7e2528_18 : Rule :=
  ⟨"司法鉴定人执业享有以下权利", .member, "查阅与司法鉴定事项有关的资料，询问有关当事人、证人等", "要求司法鉴定委托人无偿提供司法鉴定所需的鉴定材料"⟩
theorem rule_081fce7e2528_18 (e : Evidence) (i : Position) :
    review check_081fce7e2528_18 e i = .listed ↔
    e.applies check_081fce7e2528_18 i (words check_081fce7e2528_18 i) = .yes ∧
    e.fact check_081fce7e2528_18 i (words check_081fce7e2528_18 i) = .yes :=
  positive_iff check_081fce7e2528_18 e i
example : tests check_081fce7e2528_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第十九条（节选）　司法鉴定人执业应当履行以下义务：（一）受所在司法鉴定机构指派，按时完成司法鉴定事项，出具司法鉴定意见并签名；（二）对鉴定意见负责；
列举前两项分别核对
-/
def check_081fce7e2528_19 : Rule :=
  ⟨"司法鉴定人执业应当履行以下义务", .must, "受所在司法鉴定机构指派，按时完成司法鉴定事项，出具司法鉴定意见并签名", "对鉴定意见负责"⟩
theorem rule_081fce7e2528_19 (e : Evidence) (i : Position) :
    review check_081fce7e2528_19 e i = .fulfilled ↔
    e.applies check_081fce7e2528_19 i (words check_081fce7e2528_19 i) = .yes ∧
    e.fact check_081fce7e2528_19 i (words check_081fce7e2528_19 i) = .yes :=
  positive_iff check_081fce7e2528_19 e i
example : tests check_081fce7e2528_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第二十七条（节选）　概预算执行审计的主要内容包括：（一）基本建设程序执行情况；（二）项目资本金、资金来源及资金到位情况；
列举前两项归类核对
-/
def check_17f1625481ff_27 : Rule :=
  ⟨"概预算执行审计的主要内容包括", .member, "基本建设程序执行情况", "项目资本金、资金来源及资金到位情况"⟩
theorem rule_17f1625481ff_27 (e : Evidence) (i : Position) :
    review check_17f1625481ff_27 e i = .listed ↔
    e.applies check_17f1625481ff_27 i (words check_17f1625481ff_27 i) = .yes ∧
    e.fact check_17f1625481ff_27 i (words check_17f1625481ff_27 i) = .yes :=
  positive_iff check_17f1625481ff_27 e i
example : tests check_17f1625481ff_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第二十八条（节选）　竣工决算审计的主要内容包括：（一）竣工项目概况表、竣工财务决算表、交付使用资产总表、交付使用资产明细表的真实、合法情况；（二）项目的建筑安装工程投资、设备投资、待摊投资的内容和分摊、其他投资的真实、合法情况；
列举前两项归类核对
-/
def check_17f1625481ff_28 : Rule :=
  ⟨"竣工决算审计的主要内容包括", .member, "竣工项目概况表、竣工财务决算表、交付使用资产总表、交付使用资产明细表的真实、合法情况", "项目的建筑安装工程投资、设备投资、待摊投资的内容和分摊、其他投资的真实、合法情况"⟩
theorem rule_17f1625481ff_28 (e : Evidence) (i : Position) :
    review check_17f1625481ff_28 e i = .listed ↔
    e.applies check_17f1625481ff_28 i (words check_17f1625481ff_28 i) = .yes ∧
    e.fact check_17f1625481ff_28 i (words check_17f1625481ff_28 i) = .yes :=
  positive_iff check_17f1625481ff_28 e i
example : tests check_17f1625481ff_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第二十一条（节选）　房地产转让，应当签订书面转让合同，并载明下列主要内容：（一）双方当事人的姓名或者名称、住所；（二）房地产权属证书名称和编号；
列举前两项归类核对
-/
def check_08a127f5685d_21 : Rule :=
  ⟨"房地产转让，应当签订书面转让合同，并载明下列主要内容", .member, "双方当事人的姓名或者名称、住所", "房地产权属证书名称和编号"⟩
theorem rule_08a127f5685d_21 (e : Evidence) (i : Position) :
    review check_08a127f5685d_21 e i = .listed ↔
    e.applies check_08a127f5685d_21 i (words check_08a127f5685d_21 i) = .yes ∧
    e.fact check_08a127f5685d_21 i (words check_08a127f5685d_21 i) = .yes :=
  positive_iff check_08a127f5685d_21 e i
example : tests check_08a127f5685d_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第三十二条（节选）　房屋租赁，应当签订书面租赁合同，并载明下列主要内容：（一）当事人姓名或者名称及住所；（二）房屋的坐落、面积、装修及设施状况；
列举前两项归类核对
-/
def check_08a127f5685d_32 : Rule :=
  ⟨"房屋租赁，应当签订书面租赁合同，并载明下列主要内容", .member, "当事人姓名或者名称及住所", "房屋的坐落、面积、装修及设施状况"⟩
theorem rule_08a127f5685d_32 (e : Evidence) (i : Position) :
    review check_08a127f5685d_32 e i = .listed ↔
    e.applies check_08a127f5685d_32 i (words check_08a127f5685d_32 i) = .yes ∧
    e.fact check_08a127f5685d_32 i (words check_08a127f5685d_32 i) = .yes :=
  positive_iff check_08a127f5685d_32 e i
example : tests check_08a127f5685d_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第二十条（节选）　职工基本养老保险个人账户按本人缴费工资的百分之十一建立，其个人账户储存额包括：（一）职工个人缴纳的全部基本养老保险费；（二）企业缴纳的基本养老保险费的划入部分；
列举前两项归类核对
-/
def check_2445d4f8a228_20 : Rule :=
  ⟨"职工基本养老保险个人账户按本人缴费工资的百分之十一建立，其个人账户储存额包括", .member, "职工个人缴纳的全部基本养老保险费", "企业缴纳的基本养老保险费的划入部分"⟩
theorem rule_2445d4f8a228_20 (e : Evidence) (i : Position) :
    review check_2445d4f8a228_20 e i = .listed ↔
    e.applies check_2445d4f8a228_20 i (words check_2445d4f8a228_20 i) = .yes ∧
    e.fact check_2445d4f8a228_20 i (words check_2445d4f8a228_20 i) = .yes :=
  positive_iff check_2445d4f8a228_20 e i
example : tests check_2445d4f8a228_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第四十二条（节选）　县级以上林业行政主管部门应当对下列天然林保护修复工作情况实施监督检查：（一）天然林保护修复实施方案执行情况；（二）管护设施建设和管护任务完成情况；
列举前两项分别核对
-/
def check_06f6b2a2872b_42 : Rule :=
  ⟨"县级以上林业行政主管部门应当对下列天然林保护修复工作情况实施监督检查", .must, "天然林保护修复实施方案执行情况", "管护设施建设和管护任务完成情况"⟩
theorem rule_06f6b2a2872b_42 (e : Evidence) (i : Position) :
    review check_06f6b2a2872b_42 e i = .fulfilled ↔
    e.applies check_06f6b2a2872b_42 i (words check_06f6b2a2872b_42 i) = .yes ∧
    e.fact check_06f6b2a2872b_42 i (words check_06f6b2a2872b_42 i) = .yes :=
  positive_iff check_06f6b2a2872b_42 e i
example : tests check_06f6b2a2872b_42 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第九条（节选）　县（市、区）见义勇为工作机构接到举荐、申报或者发现有本条例第七条所列的行为，应当对下列事项进行调查、核实：（一）本人的身份证明和基本情况；（二）举荐、申报是否征得本人同意；
列举前两项分别核对
-/
def check_4ca281ff9f8d_9 : Rule :=
  ⟨"县（市、区）见义勇为工作机构接到举荐、申报或者发现有本条例第七条所列的行为，应当对下列事项进行调查、核实", .must, "本人的身份证明和基本情况", "举荐、申报是否征得本人同意"⟩
theorem rule_4ca281ff9f8d_9 (e : Evidence) (i : Position) :
    review check_4ca281ff9f8d_9 e i = .fulfilled ↔
    e.applies check_4ca281ff9f8d_9 i (words check_4ca281ff9f8d_9 i) = .yes ∧
    e.fact check_4ca281ff9f8d_9 i (words check_4ca281ff9f8d_9 i) = .yes :=
  positive_iff check_4ca281ff9f8d_9 e i
example : tests check_4ca281ff9f8d_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第七条（节选）　县级以上农业技术推广机构的职责是：（一）参与制订农业技术推广规划、计划并组织实施；（二）组织农业技术培训和普及农业科技知识；
列举前两项归类核对
-/
def check_62363bf19671_7 : Rule :=
  ⟨"县级以上农业技术推广机构的职责是", .member, "参与制订农业技术推广规划、计划并组织实施", "组织农业技术培训和普及农业科技知识"⟩
theorem rule_62363bf19671_7 (e : Evidence) (i : Position) :
    review check_62363bf19671_7 e i = .listed ↔
    e.applies check_62363bf19671_7 i (words check_62363bf19671_7 i) = .yes ∧
    e.fact check_62363bf19671_7 i (words check_62363bf19671_7 i) = .yes :=
  positive_iff check_62363bf19671_7 e i
example : tests check_62363bf19671_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第八条（节选）　乡（镇）农业技术推广机构的主要职责是：（一）向农业劳动者和农业生产经营组织宣传、示范和推广农业先进技术；（二）管理、指导村农业技术推广服务组织、农民技术人员和科技示范户的科技推广工作；
列举前两项归类核对
-/
def check_62363bf19671_8 : Rule :=
  ⟨"乡（镇）农业技术推广机构的主要职责是", .member, "向农业劳动者和农业生产经营组织宣传、示范和推广农业先进技术", "管理、指导村农业技术推广服务组织、农民技术人员和科技示范户的科技推广工作"⟩
theorem rule_62363bf19671_8 (e : Evidence) (i : Position) :
    review check_62363bf19671_8 e i = .listed ↔
    e.applies check_62363bf19671_8 i (words check_62363bf19671_8 i) = .yes ∧
    e.fact check_62363bf19671_8 i (words check_62363bf19671_8 i) = .yes :=
  positive_iff check_62363bf19671_8 e i
example : tests check_62363bf19671_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第十五条（节选）　农业技术推广人员有以下权利：（一）依法从事农业技术推广工作，提出技术建议；（二）参加业务培训、进修和学术讨论；
列举前两项归类核对
-/
def check_62363bf19671_15 : Rule :=
  ⟨"农业技术推广人员有以下权利", .member, "依法从事农业技术推广工作，提出技术建议", "参加业务培训、进修和学术讨论"⟩
theorem rule_62363bf19671_15 (e : Evidence) (i : Position) :
    review check_62363bf19671_15 e i = .listed ↔
    e.applies check_62363bf19671_15 i (words check_62363bf19671_15 i) = .yes ∧
    e.fact check_62363bf19671_15 i (words check_62363bf19671_15 i) = .yes :=
  positive_iff check_62363bf19671_15 e i
example : tests check_62363bf19671_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第十六条（节选）　农业技术推广人员有以下义务：（一）宣传贯彻农业法律、法规和政策；（二）承担和完成农业技术推广计划和项目；
列举前两项归类核对
-/
def check_62363bf19671_16 : Rule :=
  ⟨"农业技术推广人员有以下义务", .member, "宣传贯彻农业法律、法规和政策", "承担和完成农业技术推广计划和项目"⟩
theorem rule_62363bf19671_16 (e : Evidence) (i : Position) :
    review check_62363bf19671_16 e i = .listed ↔
    e.applies check_62363bf19671_16 i (words check_62363bf19671_16 i) = .yes ∧
    e.fact check_62363bf19671_16 i (words check_62363bf19671_16 i) = .yes :=
  positive_iff check_62363bf19671_16 e i
example : tests check_62363bf19671_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第十八条（节选）　禁止占用耕地从事下列行为：（一）建窑、建坟或者擅自建房、挖砂、采石、采矿、取土等；（二）违反规定绿化造林；
列举前两项禁止核对
-/
def check_1882bff3fd14_18 : Rule :=
  ⟨"禁止占用耕地从事下列行为", .ban, "建窑、建坟或者擅自建房、挖砂、采石、采矿、取土等", "违反规定绿化造林"⟩
theorem rule_1882bff3fd14_18 (e : Evidence) (i : Position) :
    review check_1882bff3fd14_18 e i = .prohibited ↔
    e.applies check_1882bff3fd14_18 i (words check_1882bff3fd14_18 i) = .yes ∧
    e.fact check_1882bff3fd14_18 i (words check_1882bff3fd14_18 i) = .yes :=
  positive_iff check_1882bff3fd14_18 e i
example : tests check_1882bff3fd14_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第七条（节选）　关系社会公共利益、公众安全的基础设施项目的范围包括：（一）煤炭、石油、天然气、电力、新能源等能源项目；（二）铁路、公路、管道、水运、航空以及其他交通运输业等交通运输项目；
列举前两项归类核对
-/
def check_cea0dbc5abea_7 : Rule :=
  ⟨"关系社会公共利益、公众安全的基础设施项目的范围包括", .member, "煤炭、石油、天然气、电力、新能源等能源项目", "铁路、公路、管道、水运、航空以及其他交通运输业等交通运输项目"⟩
theorem rule_cea0dbc5abea_7 (e : Evidence) (i : Position) :
    review check_cea0dbc5abea_7 e i = .listed ↔
    e.applies check_cea0dbc5abea_7 i (words check_cea0dbc5abea_7 i) = .yes ∧
    e.fact check_cea0dbc5abea_7 i (words check_cea0dbc5abea_7 i) = .yes :=
  positive_iff check_cea0dbc5abea_7 e i
example : tests check_cea0dbc5abea_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第八条（节选）　关系社会公共利益、公众安全的公用事业项目的范围包括：（一）供水、供电、供气、供热等市政工程项目；（二）科技、教育、文化等项目；
列举前两项归类核对
-/
def check_cea0dbc5abea_8 : Rule :=
  ⟨"关系社会公共利益、公众安全的公用事业项目的范围包括", .member, "供水、供电、供气、供热等市政工程项目", "科技、教育、文化等项目"⟩
theorem rule_cea0dbc5abea_8 (e : Evidence) (i : Position) :
    review check_cea0dbc5abea_8 e i = .listed ↔
    e.applies check_cea0dbc5abea_8 i (words check_cea0dbc5abea_8 i) = .yes ∧
    e.fact check_cea0dbc5abea_8 i (words check_cea0dbc5abea_8 i) = .yes :=
  positive_iff check_cea0dbc5abea_8 e i
example : tests check_cea0dbc5abea_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第九条（节选）　使用国有资金投资项目的范围包括：（一）使用各级财政预算资金的项目；（二）使用纳入财政管理的各种政府专项建设基金的项目；
列举前两项归类核对
-/
def check_cea0dbc5abea_9 : Rule :=
  ⟨"使用国有资金投资项目的范围包括", .member, "使用各级财政预算资金的项目", "使用纳入财政管理的各种政府专项建设基金的项目"⟩
theorem rule_cea0dbc5abea_9 (e : Evidence) (i : Position) :
    review check_cea0dbc5abea_9 e i = .listed ↔
    e.applies check_cea0dbc5abea_9 i (words check_cea0dbc5abea_9 i) = .yes ∧
    e.fact check_cea0dbc5abea_9 i (words check_cea0dbc5abea_9 i) = .yes :=
  positive_iff check_cea0dbc5abea_9 e i
example : tests check_cea0dbc5abea_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第十条（节选）　国家融资项目的范围包括：（一）使用国家发行债券所筹资金的项目；（二）使用国家对外借款或者担保所筹资金的项目；
列举前两项归类核对
-/
def check_cea0dbc5abea_10 : Rule :=
  ⟨"国家融资项目的范围包括", .member, "使用国家发行债券所筹资金的项目", "使用国家对外借款或者担保所筹资金的项目"⟩
theorem rule_cea0dbc5abea_10 (e : Evidence) (i : Position) :
    review check_cea0dbc5abea_10 e i = .listed ↔
    e.applies check_cea0dbc5abea_10 i (words check_cea0dbc5abea_10 i) = .yes ∧
    e.fact check_cea0dbc5abea_10 i (words check_cea0dbc5abea_10 i) = .yes :=
  positive_iff check_cea0dbc5abea_10 e i
example : tests check_cea0dbc5abea_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第十一条（节选）　使用国际组织或者外国政府资金的项目的范围包括：（一）使用世界银行、亚洲开发银行等国际组织贷款资金的项目；（二）使用外国政府及其机构贷款资金的项目；
列举前两项归类核对
-/
def check_cea0dbc5abea_11 : Rule :=
  ⟨"使用国际组织或者外国政府资金的项目的范围包括", .member, "使用世界银行、亚洲开发银行等国际组织贷款资金的项目", "使用外国政府及其机构贷款资金的项目"⟩
theorem rule_cea0dbc5abea_11 (e : Evidence) (i : Position) :
    review check_cea0dbc5abea_11 e i = .listed ↔
    e.applies check_cea0dbc5abea_11 i (words check_cea0dbc5abea_11 i) = .yes ∧
    e.fact check_cea0dbc5abea_11 i (words check_cea0dbc5abea_11 i) = .yes :=
  positive_iff check_cea0dbc5abea_11 e i
example : tests check_cea0dbc5abea_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第二十条（节选）　依法必须招标的下列项目应当公开招标：（一）国家和省、设区的市重点建设项目；（二）全部使用国有资金投资或者国有资金投资占控股或者主导地位的项目；
列举前两项分别核对
-/
def check_cea0dbc5abea_20 : Rule :=
  ⟨"依法必须招标的下列项目应当公开招标", .must, "国家和省、设区的市重点建设项目", "全部使用国有资金投资或者国有资金投资占控股或者主导地位的项目"⟩
theorem rule_cea0dbc5abea_20 (e : Evidence) (i : Position) :
    review check_cea0dbc5abea_20 e i = .fulfilled ↔
    e.applies check_cea0dbc5abea_20 i (words check_cea0dbc5abea_20 i) = .yes ∧
    e.fact check_cea0dbc5abea_20 i (words check_cea0dbc5abea_20 i) = .yes :=
  positive_iff check_cea0dbc5abea_20 e i
example : tests check_cea0dbc5abea_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第二十五条（节选）　招标人应当编制项目招标实施方案，招标实施方案的主要内容包括：（一）建设项目的勘察、设计、施工、监理以及设备、材料等采购活动的具体招标范围；（二）建设项目的勘察、设计、施工、监理以及设备、材料等采购活动拟采用的招标方式、招标组织形式；
列举前两项归类核对
-/
def check_cea0dbc5abea_25 : Rule :=
  ⟨"招标人应当编制项目招标实施方案，招标实施方案的主要内容包括", .member, "建设项目的勘察、设计、施工、监理以及设备、材料等采购活动的具体招标范围", "建设项目的勘察、设计、施工、监理以及设备、材料等采购活动拟采用的招标方式、招标组织形式"⟩
theorem rule_cea0dbc5abea_25 (e : Evidence) (i : Position) :
    review check_cea0dbc5abea_25 e i = .listed ↔
    e.applies check_cea0dbc5abea_25 i (words check_cea0dbc5abea_25 i) = .yes ∧
    e.fact check_cea0dbc5abea_25 i (words check_cea0dbc5abea_25 i) = .yes :=
  positive_iff check_cea0dbc5abea_25 e i
example : tests check_cea0dbc5abea_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第九条（节选）　村民委员会负责组织村民依法开展自治活动，其主要职责包括：（一）编制和组织实施本村发展规划、年度计划和村庄建设规划；（二）负责本村自治管理制度建设，拟订村民自治章程、村规民约草案；
列举前两项归类核对
-/
def check_30bb1f1dd100_9 : Rule :=
  ⟨"村民委员会负责组织村民依法开展自治活动，其主要职责包括", .member, "编制和组织实施本村发展规划、年度计划和村庄建设规划", "负责本村自治管理制度建设，拟订村民自治章程、村规民约草案"⟩
theorem rule_30bb1f1dd100_9 (e : Evidence) (i : Position) :
    review check_30bb1f1dd100_9 e i = .listed ↔
    e.applies check_30bb1f1dd100_9 i (words check_30bb1f1dd100_9 i) = .yes ∧
    e.fact check_30bb1f1dd100_9 i (words check_30bb1f1dd100_9 i) = .yes :=
  positive_iff check_30bb1f1dd100_9 e i
example : tests check_30bb1f1dd100_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第三十七条（节选）　村民委员会成员实行任期和离任经济责任审计,审计包括下列事项：（一）财务收支情况；（二）债权债务情况；
列举前两项归类核对
-/
def check_30bb1f1dd100_37 : Rule :=
  ⟨"村民委员会成员实行任期和离任经济责任审计,审计包括下列事项", .member, "财务收支情况", "债权债务情况"⟩
theorem rule_30bb1f1dd100_37 (e : Evidence) (i : Position) :
    review check_30bb1f1dd100_37 e i = .listed ↔
    e.applies check_30bb1f1dd100_37 i (words check_30bb1f1dd100_37 i) = .yes ∧
    e.fact check_30bb1f1dd100_37 i (words check_30bb1f1dd100_37 i) = .yes :=
  positive_iff check_30bb1f1dd100_37 e i
example : tests check_30bb1f1dd100_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第十四条（节选）　封山禁牧区域管护单位、人员的主要职责：（一）宣传国家和本省有关封山禁牧的法律、法规、规章和政策；（二）巡逻管护；
列举前两项归类核对
-/
def check_75cde207c4a6_14 : Rule :=
  ⟨"封山禁牧区域管护单位、人员的主要职责", .member, "宣传国家和本省有关封山禁牧的法律、法规、规章和政策", "巡逻管护"⟩
theorem rule_75cde207c4a6_14 (e : Evidence) (i : Position) :
    review check_75cde207c4a6_14 e i = .listed ↔
    e.applies check_75cde207c4a6_14 i (words check_75cde207c4a6_14 i) = .yes ∧
    e.fact check_75cde207c4a6_14 i (words check_75cde207c4a6_14 i) = .yes :=
  positive_iff check_75cde207c4a6_14 e i
example : tests check_75cde207c4a6_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第二十二条（节选）　重点保护建筑档案包括下列内容：（一）历史沿革和价值评价；（二）技术资料；
列举前两项归类核对
-/
def check_08393770acca_22 : Rule :=
  ⟨"重点保护建筑档案包括下列内容", .member, "历史沿革和价值评价", "技术资料"⟩
theorem rule_08393770acca_22 (e : Evidence) (i : Position) :
    review check_08393770acca_22 e i = .listed ↔
    e.applies check_08393770acca_22 i (words check_08393770acca_22 i) = .yes ∧
    e.fact check_08393770acca_22 i (words check_08393770acca_22 i) = .yes :=
  positive_iff check_08393770acca_22 e i
example : tests check_08393770acca_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第八条（节选）　县级以上住房和城乡建设主管部门管理建筑市场的主要职责是：（一）依据法律、法规和本条例的规定，建立健全建筑市场管理制度，规范市场交易行为；（二）对建筑市场的发包方、承包方和中介方进行资质管理；
列举前两项归类核对
-/
def check_7e62a9b07b49_8 : Rule :=
  ⟨"县级以上住房和城乡建设主管部门管理建筑市场的主要职责是", .member, "依据法律、法规和本条例的规定，建立健全建筑市场管理制度，规范市场交易行为", "对建筑市场的发包方、承包方和中介方进行资质管理"⟩
theorem rule_7e62a9b07b49_8 (e : Evidence) (i : Position) :
    review check_7e62a9b07b49_8 e i = .listed ↔
    e.applies check_7e62a9b07b49_8 i (words check_7e62a9b07b49_8 i) = .yes ∧
    e.fact check_7e62a9b07b49_8 i (words check_7e62a9b07b49_8 i) = .yes :=
  positive_iff check_7e62a9b07b49_8 e i
example : tests check_7e62a9b07b49_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第五十七条（节选）　建设工程质量安全监督机构对建设工程质量和安全生产实施监督管理的主要职责是：（一）宣传贯彻有关建设工程质量和安全方面的法律、法规；（二）监督检查建设工程的质量和安全生产工作；
列举前两项归类核对
-/
def check_942a65b11222_57 : Rule :=
  ⟨"建设工程质量安全监督机构对建设工程质量和安全生产实施监督管理的主要职责是", .member, "宣传贯彻有关建设工程质量和安全方面的法律、法规", "监督检查建设工程的质量和安全生产工作"⟩
theorem rule_942a65b11222_57 (e : Evidence) (i : Position) :
    review check_942a65b11222_57 e i = .listed ↔
    e.applies check_942a65b11222_57 i (words check_942a65b11222_57 i) = .yes ∧
    e.fact check_942a65b11222_57 i (words check_942a65b11222_57 i) = .yes :=
  positive_iff check_942a65b11222_57 e i
example : tests check_942a65b11222_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第二十八条（节选）　志愿服务组织和志愿服务活动的经费来源包括：（一）政府财政支持；（二）依法获得的社会捐赠、资助；
列举前两项归类核对
-/
def check_9a8640773da2_28 : Rule :=
  ⟨"志愿服务组织和志愿服务活动的经费来源包括", .member, "政府财政支持", "依法获得的社会捐赠、资助"⟩
theorem rule_9a8640773da2_28 (e : Evidence) (i : Position) :
    review check_9a8640773da2_28 e i = .listed ↔
    e.applies check_9a8640773da2_28 i (words check_9a8640773da2_28 i) = .yes ∧
    e.fact check_9a8640773da2_28 i (words check_9a8640773da2_28 i) = .yes :=
  positive_iff check_9a8640773da2_28 e i
example : tests check_9a8640773da2_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第七条（节选）　其主要职责：（一）宣传贯彻有关村民委员会选举的法律、法规；（二）制定指导村民委员会换届选举工作方案，确定选举工作步骤和日期；
列举前两项归类核对
-/
def check_9aa1d2537adf_7 : Rule :=
  ⟨"其主要职责", .member, "宣传贯彻有关村民委员会选举的法律、法规", "制定指导村民委员会换届选举工作方案，确定选举工作步骤和日期"⟩
theorem rule_9aa1d2537adf_7 (e : Evidence) (i : Position) :
    review check_9aa1d2537adf_7 e i = .listed ↔
    e.applies check_9aa1d2537adf_7 i (words check_9aa1d2537adf_7 i) = .yes ∧
    e.fact check_9aa1d2537adf_7 i (words check_9aa1d2537adf_7 i) = .yes :=
  positive_iff check_9aa1d2537adf_7 e i
example : tests check_9aa1d2537adf_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第十条（节选）　各级各类档案馆业务受本级和上级档案行政管理部门的监督和指导，主要职责是：（一）综合档案馆负责收集和管理本级机关、团体、社会组织及有关企业事业单位属于国家所有的各种门类的档案和公开的政府信息，并向社会提供服务；（二）专门档案馆负责收集和管理某一专门领域或者某种特殊载体的档案，并向社会提供服务；
列举前两项归类核对
-/
def check_39788490fa08_10 : Rule :=
  ⟨"各级各类档案馆业务受本级和上级档案行政管理部门的监督和指导，主要职责是", .member, "综合档案馆负责收集和管理本级机关、团体、社会组织及有关企业事业单位属于国家所有的各种门类的档案和公开的政府信息，并向社会提供服务", "专门档案馆负责收集和管理某一专门领域或者某种特殊载体的档案，并向社会提供服务"⟩
theorem rule_39788490fa08_10 (e : Evidence) (i : Position) :
    review check_39788490fa08_10 e i = .listed ↔
    e.applies check_39788490fa08_10 i (words check_39788490fa08_10 i) = .yes ∧
    e.fact check_39788490fa08_10 i (words check_39788490fa08_10 i) = .yes :=
  positive_iff check_39788490fa08_10 e i
example : tests check_39788490fa08_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第七条（节选）　地方气象事业包括：（一）为当地服务的气象探测、气象通信、气象情报、气象预报、气象服务、气象科学技术研究及其基础设施建设；（二）为当地防汛抗旱、防大风（沙尘暴）、防大雾和防御其他气象灾害服务的气象预警系统；
列举前两项归类核对
-/
def check_b8f78d49542e_7 : Rule :=
  ⟨"地方气象事业包括", .member, "为当地服务的气象探测、气象通信、气象情报、气象预报、气象服务、气象科学技术研究及其基础设施建设", "为当地防汛抗旱、防大风（沙尘暴）、防大雾和防御其他气象灾害服务的气象预警系统"⟩
theorem rule_b8f78d49542e_7 (e : Evidence) (i : Position) :
    review check_b8f78d49542e_7 e i = .listed ↔
    e.applies check_b8f78d49542e_7 i (words check_b8f78d49542e_7 i) = .yes ∧
    e.fact check_b8f78d49542e_7 i (words check_b8f78d49542e_7 i) = .yes :=
  positive_iff check_b8f78d49542e_7 e i
example : tests check_b8f78d49542e_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第七条（节选）　各级水行政主管部门对水工程管理的职责是：（一）负责有关水工程管理的法律、法规的宣传、贯彻和实施；（二）组织培训水工程管理人员，总结、推广水工程管理经验；
列举前两项归类核对
-/
def check_7b5cea3799a4_7 : Rule :=
  ⟨"各级水行政主管部门对水工程管理的职责是", .member, "负责有关水工程管理的法律、法规的宣传、贯彻和实施", "组织培训水工程管理人员，总结、推广水工程管理经验"⟩
theorem rule_7b5cea3799a4_7 (e : Evidence) (i : Position) :
    review check_7b5cea3799a4_7 e i = .listed ↔
    e.applies check_7b5cea3799a4_7 i (words check_7b5cea3799a4_7 i) = .yes ∧
    e.fact check_7b5cea3799a4_7 i (words check_7b5cea3799a4_7 i) = .yes :=
  positive_iff check_7b5cea3799a4_7 e i
example : tests check_7b5cea3799a4_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第六条（节选）　法制宣传教育包括以下基本内容：（一）社会主义民主与法制的基本理论和基本制度；（二）宪法和国家基本法律；
列举前两项归类核对
-/
def check_c5a4f7aee71e_6 : Rule :=
  ⟨"法制宣传教育包括以下基本内容", .member, "社会主义民主与法制的基本理论和基本制度", "宪法和国家基本法律"⟩
theorem rule_c5a4f7aee71e_6 (e : Evidence) (i : Position) :
    review check_c5a4f7aee71e_6 e i = .listed ↔
    e.applies check_c5a4f7aee71e_6 i (words check_c5a4f7aee71e_6 i) = .yes ∧
    e.fact check_c5a4f7aee71e_6 i (words check_c5a4f7aee71e_6 i) = .yes :=
  positive_iff check_c5a4f7aee71e_6 e i
example : tests check_c5a4f7aee71e_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第十三条（节选）　省基础测绘包括下列项目：（一）建立、维护和更新全省统一的平面控制网、高程控制网、重力控制网和卫星大地控制网等省级测绘基准体系；（二）测制和更新1∶5000、1∶10000国家基本比例尺地图、影像图和数字化产品；
列举前两项归类核对
-/
def check_e5abfe534a05_13 : Rule :=
  ⟨"省基础测绘包括下列项目", .member, "建立、维护和更新全省统一的平面控制网、高程控制网、重力控制网和卫星大地控制网等省级测绘基准体系", "测制和更新1∶5000、1∶10000国家基本比例尺地图、影像图和数字化产品"⟩
theorem rule_e5abfe534a05_13 (e : Evidence) (i : Position) :
    review check_e5abfe534a05_13 e i = .listed ↔
    e.applies check_e5abfe534a05_13 i (words check_e5abfe534a05_13 i) = .yes ∧
    e.fact check_e5abfe534a05_13 i (words check_e5abfe534a05_13 i) = .yes :=
  positive_iff check_e5abfe534a05_13 e i
example : tests check_e5abfe534a05_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第二十二条（节选）　网络交易平台经营者应当对进入平台销售商品或者提供服务的经营者进行身份信息审查和登记，入网经营者应当在其从事经营活动主页面的醒目位置标明下列信息：（一）营业执照和相关许可证信息，或者营业执照的电子链接标识；（二）自然人身份信息经审查真实、合法的标识。
列举前两项分别核对
-/
def check_79513a30ca8f_22 : Rule :=
  ⟨"网络交易平台经营者应当对进入平台销售商品或者提供服务的经营者进行身份信息审查和登记，入网经营者应当在其从事经营活动主页面的醒目位置标明下列信息", .must, "营业执照和相关许可证信息，或者营业执照的电子链接标识", "自然人身份信息经审查真实、合法的标识"⟩
theorem rule_79513a30ca8f_22 (e : Evidence) (i : Position) :
    review check_79513a30ca8f_22 e i = .fulfilled ↔
    e.applies check_79513a30ca8f_22 i (words check_79513a30ca8f_22 i) = .yes ∧
    e.fact check_79513a30ca8f_22 i (words check_79513a30ca8f_22 i) = .yes :=
  positive_iff check_79513a30ca8f_22 e i
example : tests check_79513a30ca8f_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第十七条（节选）　石峁遗址的保护对象包括：（一）皇城台、内城、外城以及城址外相关遗址；（二）城墙、道路、房址、墓葬、祭祀坑、窑址、窖穴等遗迹；
列举前两项归类核对
-/
def check_e26d9d33de57_17 : Rule :=
  ⟨"石峁遗址的保护对象包括", .member, "皇城台、内城、外城以及城址外相关遗址", "城墙、道路、房址、墓葬、祭祀坑、窑址、窖穴等遗迹"⟩
theorem rule_e26d9d33de57_17 (e : Evidence) (i : Position) :
    review check_e26d9d33de57_17 e i = .listed ↔
    e.applies check_e26d9d33de57_17 i (words check_e26d9d33de57_17 i) = .yes ∧
    e.fact check_e26d9d33de57_17 i (words check_e26d9d33de57_17 i) = .yes :=
  positive_iff check_e26d9d33de57_17 e i
example : tests check_e26d9d33de57_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第十条（节选）　其科普工作的主要职责是：（一）参与制定科普工作总体规划和年度计划；（二）管理所属团体和单位，指导基层科学技术协会和农村专业技术协会、研究会的科普工作；
列举前两项归类核对
-/
def check_e3264b2340ff_10 : Rule :=
  ⟨"其科普工作的主要职责是", .member, "参与制定科普工作总体规划和年度计划", "管理所属团体和单位，指导基层科学技术协会和农村专业技术协会、研究会的科普工作"⟩
theorem rule_e3264b2340ff_10 (e : Evidence) (i : Position) :
    review check_e3264b2340ff_10 e i = .listed ↔
    e.applies check_e3264b2340ff_10 i (words check_e3264b2340ff_10 i) = .yes ∧
    e.fact check_e3264b2340ff_10 i (words check_e3264b2340ff_10 i) = .yes :=
  positive_iff check_e3264b2340ff_10 e i
example : tests check_e3264b2340ff_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第七条（节选）　行政执法监督内容主要包括：（一）行政执法责任制度、行政裁量权基准制度、行政执法公示制度、行政执法全过程记录制度、重大执法决定法制审核制度等执行情况；（二）案件办理过程中严格规范公正文明执法情况；
列举前两项归类核对
-/
def check_7a14496b584e_7 : Rule :=
  ⟨"行政执法监督内容主要包括", .member, "行政执法责任制度、行政裁量权基准制度、行政执法公示制度、行政执法全过程记录制度、重大执法决定法制审核制度等执行情况", "案件办理过程中严格规范公正文明执法情况"⟩
theorem rule_7a14496b584e_7 (e : Evidence) (i : Position) :
    review check_7a14496b584e_7 e i = .listed ↔
    e.applies check_7a14496b584e_7 i (words check_7a14496b584e_7 i) = .yes ∧
    e.fact check_7a14496b584e_7 i (words check_7a14496b584e_7 i) = .yes :=
  positive_iff check_7a14496b584e_7 e i
example : tests check_7a14496b584e_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第五条（节选）　审计部门对预算执行情况进行审计监督的主要内容：（一）财政部门按照本级人民代表大会批准的本级预算，向本级各部门批复、下达预算的情况，预算执行中的调整和预算收支的变化情况；（二）地方税务部门税收计划的完成情况，税收政策的执行情况，税收征管及各项税收的提退情况，其他收入的执行情况；
列举前两项归类核对
-/
def check_e77297139ef6_5 : Rule :=
  ⟨"审计部门对预算执行情况进行审计监督的主要内容", .member, "财政部门按照本级人民代表大会批准的本级预算，向本级各部门批复、下达预算的情况，预算执行中的调整和预算收支的变化情况", "地方税务部门税收计划的完成情况，税收政策的执行情况，税收征管及各项税收的提退情况，其他收入的执行情况"⟩
theorem rule_e77297139ef6_5 (e : Evidence) (i : Position) :
    review check_e77297139ef6_5 e i = .listed ↔
    e.applies check_e77297139ef6_5 i (words check_e77297139ef6_5 i) = .yes ∧
    e.fact check_e77297139ef6_5 i (words check_e77297139ef6_5 i) = .yes :=
  positive_iff check_e77297139ef6_5 e i
example : tests check_e77297139ef6_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第六条（节选）　审计部门对其他财政收支进行审计监督的主要内容：（一）财政部门依照有关法律、法规、规章的规定，管理和使用预算外资金的情况；（二）其他预算执行部门依照有关法律、法规、规章的规定，管理和使用预算外资金的情况。
列举前两项归类核对
-/
def check_e77297139ef6_6 : Rule :=
  ⟨"审计部门对其他财政收支进行审计监督的主要内容", .member, "财政部门依照有关法律、法规、规章的规定，管理和使用预算外资金的情况", "其他预算执行部门依照有关法律、法规、规章的规定，管理和使用预算外资金的情况"⟩
theorem rule_e77297139ef6_6 (e : Evidence) (i : Position) :
    review check_e77297139ef6_6 e i = .listed ↔
    e.applies check_e77297139ef6_6 i (words check_e77297139ef6_6 i) = .yes ∧
    e.fact check_e77297139ef6_6 i (words check_e77297139ef6_6 i) = .yes :=
  positive_iff check_e77297139ef6_6 e i
example : tests check_e77297139ef6_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第四十四条（节选）　已经建成的下列建设工程，未采取抗震设防措施或者经抗震性能鉴定抗震设防措施未达到抗震设防要求的，应当采取必要的抗震加固措施：（一）重大建设工程；（二）可能发生严重次生灾害的建设工程；
列举前两项分别核对
-/
def check_0e4ea36d8450_44 : Rule :=
  ⟨"已经建成的下列建设工程，未采取抗震设防措施或者经抗震性能鉴定抗震设防措施未达到抗震设防要求的，应当采取必要的抗震加固措施", .must, "重大建设工程", "可能发生严重次生灾害的建设工程"⟩
theorem rule_0e4ea36d8450_44 (e : Evidence) (i : Position) :
    review check_0e4ea36d8450_44 e i = .fulfilled ↔
    e.applies check_0e4ea36d8450_44 i (words check_0e4ea36d8450_44 i) = .yes ∧
    e.fact check_0e4ea36d8450_44 i (words check_0e4ea36d8450_44 i) = .yes :=
  positive_iff check_0e4ea36d8450_44 e i
example : tests check_0e4ea36d8450_44 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第十四条（节选）　省、设区的市人民代表大会财政经济委员会、县（市、区）人民代表大会常务委员会对预算草案初步方案及上一年度预算执行情况进行初步审查的主要内容：（一）上一年度预算执行情况是否符合本级人民代表大会批准预算决议的要求；（二）预算安排是否符合有关法律、法规的规定；
列举前两项归类核对
-/
def check_6fa6cdae210a_14 : Rule :=
  ⟨"省、设区的市人民代表大会财政经济委员会、县（市、区）人民代表大会常务委员会对预算草案初步方案及上一年度预算执行情况进行初步审查的主要内容", .member, "上一年度预算执行情况是否符合本级人民代表大会批准预算决议的要求", "预算安排是否符合有关法律、法规的规定"⟩
theorem rule_6fa6cdae210a_14 (e : Evidence) (i : Position) :
    review check_6fa6cdae210a_14 e i = .listed ↔
    e.applies check_6fa6cdae210a_14 i (words check_6fa6cdae210a_14 i) = .yes ∧
    e.fact check_6fa6cdae210a_14 i (words check_6fa6cdae210a_14 i) = .yes :=
  positive_iff check_6fa6cdae210a_14 e i
example : tests check_6fa6cdae210a_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第三十一条（节选）　县级以上人民代表大会常务委员会对预算调整方案审查的主要内容：（一）是否符合有关法律、法规的规定；（二）是否符合当地经济社会发展实际，调整的理由和依据是否充分，农业、教育、科技、文化、卫生、社会保障等资金需要调减的，是否符合行业特点和规律；
列举前两项归类核对
-/
def check_6fa6cdae210a_31 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对预算调整方案审查的主要内容", .member, "是否符合有关法律、法规的规定", "是否符合当地经济社会发展实际，调整的理由和依据是否充分，农业、教育、科技、文化、卫生、社会保障等资金需要调减的，是否符合行业特点和规律"⟩
theorem rule_6fa6cdae210a_31 (e : Evidence) (i : Position) :
    review check_6fa6cdae210a_31 e i = .listed ↔
    e.applies check_6fa6cdae210a_31 i (words check_6fa6cdae210a_31 i) = .yes ∧
    e.fact check_6fa6cdae210a_31 i (words check_6fa6cdae210a_31 i) = .yes :=
  positive_iff check_6fa6cdae210a_31 e i
example : tests check_6fa6cdae210a_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第六条（节选）　其具体职责是：（一）宣传、执行有关风景名胜区管理的法律、法规和规章；（二）组织实施风景名胜区规划；
列举前两项归类核对
-/
def check_d47ff023e80b_6 : Rule :=
  ⟨"其具体职责是", .member, "宣传、执行有关风景名胜区管理的法律、法规和规章", "组织实施风景名胜区规划"⟩
theorem rule_d47ff023e80b_6 (e : Evidence) (i : Position) :
    review check_d47ff023e80b_6 e i = .listed ↔
    e.applies check_d47ff023e80b_6 i (words check_d47ff023e80b_6 i) = .yes ∧
    e.fact check_d47ff023e80b_6 i (words check_d47ff023e80b_6 i) = .yes :=
  positive_iff check_d47ff023e80b_6 e i
example : tests check_d47ff023e80b_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第七条（节选）　申请设立风景名胜区，应当提交包含下列内容的有关材料：（一）风景名胜资源的基本状况；（二）拟设立风景名胜区的范围以及核心景区的范围；
列举前两项分别核对
-/
def check_d47ff023e80b_7 : Rule :=
  ⟨"申请设立风景名胜区，应当提交包含下列内容的有关材料", .must, "风景名胜资源的基本状况", "拟设立风景名胜区的范围以及核心景区的范围"⟩
theorem rule_d47ff023e80b_7 (e : Evidence) (i : Position) :
    review check_d47ff023e80b_7 e i = .fulfilled ↔
    e.applies check_d47ff023e80b_7 i (words check_d47ff023e80b_7 i) = .yes ∧
    e.fact check_d47ff023e80b_7 i (words check_d47ff023e80b_7 i) = .yes :=
  positive_iff check_d47ff023e80b_7 e i
example : tests check_d47ff023e80b_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
