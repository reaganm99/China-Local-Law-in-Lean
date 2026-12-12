import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第四十一条（节选）　秘书长的主要职责：（一）负责自治区人民代表大会会议、常务委员会会议、主任会议的会务组织工作；（二）负责常务委员会会议、主任会议决定事项的督促、检查工作；
列举前两项归类核对
-/
def check_3f6593e7d9cb_41 : Rule :=
  ⟨"秘书长的主要职责", .member, "负责自治区人民代表大会会议、常务委员会会议、主任会议的会务组织工作", "负责常务委员会会议、主任会议决定事项的督促、检查工作"⟩
theorem rule_3f6593e7d9cb_41 (e : Evidence) (i : Position) :
    review check_3f6593e7d9cb_41 e i = .listed ↔
    e.applies check_3f6593e7d9cb_41 i (words check_3f6593e7d9cb_41 i) = .yes ∧
    e.fact check_3f6593e7d9cb_41 i (words check_3f6593e7d9cb_41 i) = .yes :=
  positive_iff check_3f6593e7d9cb_41 e i
example : tests check_3f6593e7d9cb_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第四十七条（节选）　各工作委员会的主要职责：（一）办理常务委员会交付的议案，并提出报告；（二）编制常务委员会立法规划和年度立法计划草案；
列举前两项归类核对
-/
def check_3f6593e7d9cb_47 : Rule :=
  ⟨"各工作委员会的主要职责", .member, "办理常务委员会交付的议案，并提出报告", "编制常务委员会立法规划和年度立法计划草案"⟩
theorem rule_3f6593e7d9cb_47 (e : Evidence) (i : Position) :
    review check_3f6593e7d9cb_47 e i = .listed ↔
    e.applies check_3f6593e7d9cb_47 i (words check_3f6593e7d9cb_47 i) = .yes ∧
    e.fact check_3f6593e7d9cb_47 i (words check_3f6593e7d9cb_47 i) = .yes :=
  positive_iff check_3f6593e7d9cb_47 e i
example : tests check_3f6593e7d9cb_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第九条（节选）　元上都文化遗产管理机构的主要职责：（一）具体组织实施《元上都遗址保护总体规划》和《元上都遗址保护管理规划》；（二）组织编制各类专项规划；
列举前两项归类核对
-/
def check_853764cc5acd_9 : Rule :=
  ⟨"元上都文化遗产管理机构的主要职责", .member, "具体组织实施《元上都遗址保护总体规划》和《元上都遗址保护管理规划》", "组织编制各类专项规划"⟩
theorem rule_853764cc5acd_9 (e : Evidence) (i : Position) :
    review check_853764cc5acd_9 e i = .listed ↔
    e.applies check_853764cc5acd_9 i (words check_853764cc5acd_9 i) = .yes ∧
    e.fact check_853764cc5acd_9 i (words check_853764cc5acd_9 i) = .yes :=
  positive_iff check_853764cc5acd_9 e i
example : tests check_853764cc5acd_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第十二条（节选）　基础信息是指用以识别信息主体身份和记载信息主体基本情况的信息，包括下列内容：（一）自然人的姓名、身份证号码、出入境证件号码等身份识别信息，法人和非法人组织登记或者注册事项信息；（二）行政许可信息；
列举前两项归类核对
-/
def check_d3c87271b1e8_12 : Rule :=
  ⟨"基础信息是指用以识别信息主体身份和记载信息主体基本情况的信息，包括下列内容", .member, "自然人的姓名、身份证号码、出入境证件号码等身份识别信息，法人和非法人组织登记或者注册事项信息", "行政许可信息"⟩
theorem rule_d3c87271b1e8_12 (e : Evidence) (i : Position) :
    review check_d3c87271b1e8_12 e i = .listed ↔
    e.applies check_d3c87271b1e8_12 i (words check_d3c87271b1e8_12 i) = .yes ∧
    e.fact check_d3c87271b1e8_12 i (words check_d3c87271b1e8_12 i) = .yes :=
  positive_iff check_d3c87271b1e8_12 e i
example : tests check_d3c87271b1e8_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第十四条（节选）　一般失信信息是指情节轻微、社会危害程度较轻的失信行为信息，包括下列内容：（一）以提供虚假材料等不正当手段取得行政许可、行政确认、行政给付、行政奖励的信息；（二）在法定期限内未提起行政复议、行政诉讼或者经行政复议、行政诉讼最终维持原决定的行政处罚信息；
列举前两项归类核对
-/
def check_d3c87271b1e8_14 : Rule :=
  ⟨"一般失信信息是指情节轻微、社会危害程度较轻的失信行为信息，包括下列内容", .member, "以提供虚假材料等不正当手段取得行政许可、行政确认、行政给付、行政奖励的信息", "在法定期限内未提起行政复议、行政诉讼或者经行政复议、行政诉讼最终维持原决定的行政处罚信息"⟩
theorem rule_d3c87271b1e8_14 (e : Evidence) (i : Position) :
    review check_d3c87271b1e8_14 e i = .listed ↔
    e.applies check_d3c87271b1e8_14 i (words check_d3c87271b1e8_14 i) = .yes ∧
    e.fact check_d3c87271b1e8_14 i (words check_d3c87271b1e8_14 i) = .yes :=
  positive_iff check_d3c87271b1e8_14 e i
example : tests check_d3c87271b1e8_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第十六条（节选）　风险提示信息是指对信息主体的信用状况可能产生负面影响的信息，包括下列内容：（一）欠缴税款信息；（二）欠缴社会保险费信息；
列举前两项归类核对
-/
def check_d3c87271b1e8_16 : Rule :=
  ⟨"风险提示信息是指对信息主体的信用状况可能产生负面影响的信息，包括下列内容", .member, "欠缴税款信息", "欠缴社会保险费信息"⟩
theorem rule_d3c87271b1e8_16 (e : Evidence) (i : Position) :
    review check_d3c87271b1e8_16 e i = .listed ↔
    e.applies check_d3c87271b1e8_16 i (words check_d3c87271b1e8_16 i) = .yes ∧
    e.fact check_d3c87271b1e8_16 i (words check_d3c87271b1e8_16 i) = .yes :=
  positive_iff check_d3c87271b1e8_16 e i
example : tests check_d3c87271b1e8_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第二十四条（节选）　对规范性文件进行审查，应当重点审查以下内容：（一）是否符合党中央的重大决策部署和国家重大改革方向；（二）是否符合铸牢中华民族共同体意识的工作主线；
列举前两项分别核对
-/
def check_db7642a8880c_24 : Rule :=
  ⟨"对规范性文件进行审查，应当重点审查以下内容", .must, "是否符合党中央的重大决策部署和国家重大改革方向", "是否符合铸牢中华民族共同体意识的工作主线"⟩
theorem rule_db7642a8880c_24 (e : Evidence) (i : Position) :
    review check_db7642a8880c_24 e i = .fulfilled ↔
    e.applies check_db7642a8880c_24 i (words check_db7642a8880c_24 i) = .yes ∧
    e.fact check_db7642a8880c_24 i (words check_db7642a8880c_24 i) = .yes :=
  positive_iff check_db7642a8880c_24 e i
example : tests check_db7642a8880c_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第二十七条（节选）　代表小组活动的内容主要包括：（一）学习宣传宪法和法律、法规，贯彻本级和上级人民代表大会及其常务委员会的决议、决定；（二）了解各项法律、法规的贯彻实施情况和本级或者下级国家机关及其所属部门的工作情况，提出意见；
列举前两项归类核对
-/
def check_527de15b9cc5_27 : Rule :=
  ⟨"代表小组活动的内容主要包括", .member, "学习宣传宪法和法律、法规，贯彻本级和上级人民代表大会及其常务委员会的决议、决定", "了解各项法律、法规的贯彻实施情况和本级或者下级国家机关及其所属部门的工作情况，提出意见"⟩
theorem rule_527de15b9cc5_27 (e : Evidence) (i : Position) :
    review check_527de15b9cc5_27 e i = .listed ↔
    e.applies check_527de15b9cc5_27 i (words check_527de15b9cc5_27 i) = .yes ∧
    e.fact check_527de15b9cc5_27 i (words check_527de15b9cc5_27 i) = .yes :=
  positive_iff check_527de15b9cc5_27 e i
example : tests check_527de15b9cc5_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第十二条（节选）　嘎查村民委员会换届时，各级人民政府应当成立嘎查村民委员会选举工作机构，指导本行政区域内嘎查村民委员会选举工作，其职责是：（一）宣传宪法、法律、法规和国家政策；（二）制定并组织实施选举工作计划，规范选举委托书、预选票、选票式样等选举文书；
列举前两项归类核对
-/
def check_701d4899eb57_12 : Rule :=
  ⟨"嘎查村民委员会换届时，各级人民政府应当成立嘎查村民委员会选举工作机构，指导本行政区域内嘎查村民委员会选举工作，其职责是", .member, "宣传宪法、法律、法规和国家政策", "制定并组织实施选举工作计划，规范选举委托书、预选票、选票式样等选举文书"⟩
theorem rule_701d4899eb57_12 (e : Evidence) (i : Position) :
    review check_701d4899eb57_12 e i = .listed ↔
    e.applies check_701d4899eb57_12 i (words check_701d4899eb57_12 i) = .yes ∧
    e.fact check_701d4899eb57_12 i (words check_701d4899eb57_12 i) = .yes :=
  positive_iff check_701d4899eb57_12 e i
example : tests check_701d4899eb57_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第六十条（节选）　嘎查村民委员会成员实行任期和离任经济责任审计，审计包括下列事项：（一）本嘎查村财务收支情况；（二）本嘎查村债权债务情况；
列举前两项归类核对
-/
def check_701d4899eb57_60 : Rule :=
  ⟨"嘎查村民委员会成员实行任期和离任经济责任审计，审计包括下列事项", .member, "本嘎查村财务收支情况", "本嘎查村债权债务情况"⟩
theorem rule_701d4899eb57_60 (e : Evidence) (i : Position) :
    review check_701d4899eb57_60 e i = .listed ↔
    e.applies check_701d4899eb57_60 i (words check_701d4899eb57_60 i) = .yes ∧
    e.fact check_701d4899eb57_60 i (words check_701d4899eb57_60 i) = .yes :=
  positive_iff check_701d4899eb57_60 e i
example : tests check_701d4899eb57_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第二十五条（节选）　各级防汛指挥机构的主要职责：（一）在上级防汛指挥机构和本级人民政府的领导下，统一指挥本地区的防汛抗洪工作，协调处理有关问题；（二）部署和组织本地区的防汛检查和各项准备工作，督促检查水毁工程修复，依法清除阻水障碍及处理影响安全度汛的有关问题；
列举前两项归类核对
-/
def check_0f110ce352aa_25 : Rule :=
  ⟨"各级防汛指挥机构的主要职责", .member, "在上级防汛指挥机构和本级人民政府的领导下，统一指挥本地区的防汛抗洪工作，协调处理有关问题", "部署和组织本地区的防汛检查和各项准备工作，督促检查水毁工程修复，依法清除阻水障碍及处理影响安全度汛的有关问题"⟩
theorem rule_0f110ce352aa_25 (e : Evidence) (i : Position) :
    review check_0f110ce352aa_25 e i = .listed ↔
    e.applies check_0f110ce352aa_25 i (words check_0f110ce352aa_25 i) = .yes ∧
    e.fact check_0f110ce352aa_25 i (words check_0f110ce352aa_25 i) = .yes :=
  positive_iff check_0f110ce352aa_25 e i
example : tests check_0f110ce352aa_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第四十六条（节选）　常务委员会各工作委员会的主要职责：（一）为常务委员会实行法律监督和工作监督服务；（二）对属于本委员会工作范围内的重大事项，进行调查研究，并向主任会议或者常务委员会提出报告；
列举前两项归类核对
-/
def check_af4a7468d5b3_46 : Rule :=
  ⟨"常务委员会各工作委员会的主要职责", .member, "为常务委员会实行法律监督和工作监督服务", "对属于本委员会工作范围内的重大事项，进行调查研究，并向主任会议或者常务委员会提出报告"⟩
theorem rule_af4a7468d5b3_46 (e : Evidence) (i : Position) :
    review check_af4a7468d5b3_46 e i = .listed ↔
    e.applies check_af4a7468d5b3_46 i (words check_af4a7468d5b3_46 i) = .yes ∧
    e.fact check_af4a7468d5b3_46 i (words check_af4a7468d5b3_46 i) = .yes :=
  positive_iff check_af4a7468d5b3_46 e i
example : tests check_af4a7468d5b3_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第三十三条（节选）　自治区人民政府标准化行政主管部门应当会同有关行政主管部门定期发布自治区标准化工作白皮书，内容包括：（一）标准化工作总体情况；（二）标准体系建设情况；
列举前两项归类核对
-/
def check_b8d13eb8ca14_33 : Rule :=
  ⟨"自治区人民政府标准化行政主管部门应当会同有关行政主管部门定期发布自治区标准化工作白皮书，内容包括", .member, "标准化工作总体情况", "标准体系建设情况"⟩
theorem rule_b8d13eb8ca14_33 (e : Evidence) (i : Position) :
    review check_b8d13eb8ca14_33 e i = .listed ↔
    e.applies check_b8d13eb8ca14_33 i (words check_b8d13eb8ca14_33 i) = .yes ∧
    e.fact check_b8d13eb8ca14_33 i (words check_b8d13eb8ca14_33 i) = .yes :=
  positive_iff check_b8d13eb8ca14_33 e i
example : tests check_b8d13eb8ca14_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第七条（节选）　地方气象事业包括：（一）专为地方服务的气象台站和气象探测、气象通信、气象灾害监测与防御、气象预警报、气象信息、气象科研教育等工作及其基础设施建设；（二）为农牧业综合开发、生态环境保护、城乡建设、城市大气污染防治和气候资源开发利用等开展应用气候工作；
列举前两项归类核对
-/
def check_eb56db333575_7 : Rule :=
  ⟨"地方气象事业包括", .member, "专为地方服务的气象台站和气象探测、气象通信、气象灾害监测与防御、气象预警报、气象信息、气象科研教育等工作及其基础设施建设", "为农牧业综合开发、生态环境保护、城乡建设、城市大气污染防治和气候资源开发利用等开展应用气候工作"⟩
theorem rule_eb56db333575_7 (e : Evidence) (i : Position) :
    review check_eb56db333575_7 e i = .listed ↔
    e.applies check_eb56db333575_7 i (words check_eb56db333575_7 i) = .yes ∧
    e.fact check_eb56db333575_7 i (words check_eb56db333575_7 i) = .yes :=
  positive_iff check_eb56db333575_7 e i
example : tests check_eb56db333575_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第二十八条（节选）　包括：（一）专业、专项气象预报、警报，气象情报；（二）为诉讼、保险等的技术鉴定提供气象资料；
列举前两项归类核对
-/
def check_eb56db333575_28 : Rule :=
  ⟨"包括", .member, "专业、专项气象预报、警报，气象情报", "为诉讼、保险等的技术鉴定提供气象资料"⟩
theorem rule_eb56db333575_28 (e : Evidence) (i : Position) :
    review check_eb56db333575_28 e i = .listed ↔
    e.applies check_eb56db333575_28 i (words check_eb56db333575_28 i) = .yes ∧
    e.fact check_eb56db333575_28 i (words check_eb56db333575_28 i) = .yes :=
  positive_iff check_eb56db333575_28 e i
example : tests check_eb56db333575_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第十条（节选）　自治区级基础测绘包括：（一）自治区统一的三、四等平面控制网、高程控制网和空间定位网的建立与复测；（二）1∶10000基本比例尺地形图、影像图和数字化产品的测制及相应的基础地理信息数据的采集与更新；
列举前两项归类核对
-/
def check_4b2772e0d3f8_10 : Rule :=
  ⟨"自治区级基础测绘包括", .member, "自治区统一的三、四等平面控制网、高程控制网和空间定位网的建立与复测", "1∶10000基本比例尺地形图、影像图和数字化产品的测制及相应的基础地理信息数据的采集与更新"⟩
theorem rule_4b2772e0d3f8_10 (e : Evidence) (i : Position) :
    review check_4b2772e0d3f8_10 e i = .listed ↔
    e.applies check_4b2772e0d3f8_10 i (words check_4b2772e0d3f8_10 i) = .yes ∧
    e.fact check_4b2772e0d3f8_10 i (words check_4b2772e0d3f8_10 i) = .yes :=
  positive_iff check_4b2772e0d3f8_10 e i
example : tests check_4b2772e0d3f8_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第十条（节选）　行政执法监督的主要内容：（一）检查法律、法规的实施情况；（二）检查行政执法责任制落实情况；
列举前两项归类核对
-/
def check_b978bc9677f3_10 : Rule :=
  ⟨"行政执法监督的主要内容", .member, "检查法律、法规的实施情况", "检查行政执法责任制落实情况"⟩
theorem rule_b978bc9677f3_10 (e : Evidence) (i : Position) :
    review check_b978bc9677f3_10 e i = .listed ↔
    e.applies check_b978bc9677f3_10 i (words check_b978bc9677f3_10 i) = .yes ∧
    e.fact check_b978bc9677f3_10 i (words check_b978bc9677f3_10 i) = .yes :=
  positive_iff check_b978bc9677f3_10 e i
example : tests check_b978bc9677f3_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
