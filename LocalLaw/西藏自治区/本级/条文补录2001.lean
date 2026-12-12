import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第七条（节选）　自治区人民代表大会会议举行前，自治区人民代表大会常务委员会应当做好下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）确认新选出的自治区人民代表大会代表的资格；（四）决定列席会议人员名单；（五）会议的其他准备事项。
清单义务适用
-/
def check_e0f536742ce6_7 : Rule := ⟨.duty, "自治区人民代表大会会议举行前，自治区人民代表大会常务委员会应当做好下列准备工作：", ["提出会议议程草案", "提出主席团和秘书长名单草案", "确认新选出的自治区人民代表大会代表的资格", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_e0f536742ce6_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_e0f536742ce6_7.items[k]? = some s) (a : eligible e s) :
    review check_e0f536742ce6_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e0f536742ce6_7 e k s h a
example : tests check_e0f536742ce6_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第四十条（节选）　当事人在人民调解活动中履行下列义务：（一）如实陈述纠纷事实；（二）遵守调解现场秩序，尊重人民调解员；（三）尊重对方当事人行使权利。
清单义务适用
-/
def check_396b79cd5006_40 : Rule := ⟨.duty, "当事人在人民调解活动中履行下列义务：", ["如实陈述纠纷事实", "遵守调解现场秩序，尊重人民调解员", "尊重对方当事人行使权利"]⟩
theorem rule_396b79cd5006_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_396b79cd5006_40.items[k]? = some s) (a : eligible e s) :
    review check_396b79cd5006_40 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_396b79cd5006_40 e k s h a
example : tests check_396b79cd5006_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第三十三条（节选）　培育生态文化应当加强以下内容的学习宣传教育：（一）习近平新时代中国特色社会主义思想特别是习近平生态文明思想和习近平总书记关于西藏工作的重要论述；（二）新时代党的治藏方略，特别是“必须坚持生态保护第一，保护好青藏高原生态就是对中华民族生存和发展的最大贡献”；（三）社会主义核心价值观，中华民族共同体意识，中华优秀传统文化和青藏高原各民族共同生态价值观；（四）节约资源和保护环境的基本国策，生态文明建设相关法律法规；（五）生态系统、环境保护、污染防治、公共卫生安全、野生动植物保护、垃圾分类、灾害预防和治理等科学文化知识；（六）生态文明建设其他相关内容。
清单义务适用
-/
def check_a6481f2fc140_33 : Rule := ⟨.duty, "培育生态文化应当加强以下内容的学习宣传教育：", ["习近平新时代中国特色社会主义思想特别是习近平生态文明思想和习近平总书记关于西藏工作的重要论述", "新时代党的治藏方略，特别是“必须坚持生态保护第一，保护好青藏高原生态就是对中华民族生存和发展的最大贡献”", "社会主义核心价值观，中华民族共同体意识，中华优秀传统文化和青藏高原各民族共同生态价值观", "节约资源和保护环境的基本国策，生态文明建设相关法律法规", "生态系统、环境保护、污染防治、公共卫生安全、野生动植物保护、垃圾分类、灾害预防和治理等科学文化知识", "生态文明建设其他相关内容"]⟩
theorem rule_a6481f2fc140_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_a6481f2fc140_33.items[k]? = some s) (a : eligible e s) :
    review check_a6481f2fc140_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a6481f2fc140_33 e k s h a
example : tests check_a6481f2fc140_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第二十四条（节选）　人民防空工程维护必须达到下列标准：（一）工程结构完好；（二）工程内部整洁、无渗漏水、空气新鲜、饮水符合卫生标准；（三）防护密闭设施设备性能良好，风、水、电系统工作正常；（四）金属、木质部件无锈蚀损坏；（五）进出口道路畅通，孔口伪装设施完好。
清单义务适用
-/
def check_06ea8b6e57bf_24 : Rule := ⟨.duty, "人民防空工程维护必须达到下列标准：", ["工程结构完好", "工程内部整洁、无渗漏水、空气新鲜、饮水符合卫生标准", "防护密闭设施设备性能良好，风、水、电系统工作正常", "金属、木质部件无锈蚀损坏", "进出口道路畅通，孔口伪装设施完好"]⟩
theorem rule_06ea8b6e57bf_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_06ea8b6e57bf_24.items[k]? = some s) (a : eligible e s) :
    review check_06ea8b6e57bf_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_06ea8b6e57bf_24 e k s h a
example : tests check_06ea8b6e57bf_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第四十四条（节选）　选举市辖区、县、乡、民族乡、镇人民代表大会的代表前，应当做好下列准备工作：（一）在选举日的五日之前，各选区再次公布选举日期、投票时间、投票地点；（二）统一印制选票，并加盖选举委员会印章，选票上的代表候选人名次按照姓名藏文字根的字母顺序或者国家通用文字笔画排序；（三）选举日之前，各选区应当核实选民人数，选举日能够参加投票的人数、代为投票的人数和不能参加投票的人数；（四）设置会场、投票站；（五）组织选民推选监票人、计票人若干；（六）制定选举投票方法及注意事项；（七）其他准备工作。
清单义务适用
-/
def check_758e72528b0c_44 : Rule := ⟨.duty, "选举市辖区、县、乡、民族乡、镇人民代表大会的代表前，应当做好下列准备工作：", ["在选举日的五日之前，各选区再次公布选举日期、投票时间、投票地点", "统一印制选票，并加盖选举委员会印章，选票上的代表候选人名次按照姓名藏文字根的字母顺序或者国家通用文字笔画排序", "选举日之前，各选区应当核实选民人数，选举日能够参加投票的人数、代为投票的人数和不能参加投票的人数", "设置会场、投票站", "组织选民推选监票人、计票人若干", "制定选举投票方法及注意事项", "其他准备工作"]⟩
theorem rule_758e72528b0c_44 (e : Evidence) (k : Nat) (s : String)
    (h : check_758e72528b0c_44.items[k]? = some s) (a : eligible e s) :
    review check_758e72528b0c_44 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_758e72528b0c_44 e k s h a
example : tests check_758e72528b0c_44 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第三十五条（节选）　跟踪检查应当包括下列重点内容：（一）执法检查中发现的重大问题解决情况；（二）审议意见中提出的重要问题解决情况；（三）有关部门整改措施不力未达到要求的；（四）其他问题。
清单义务适用
-/
def check_f88e84215aea_35 : Rule := ⟨.duty, "跟踪检查应当包括下列重点内容：", ["执法检查中发现的重大问题解决情况", "审议意见中提出的重要问题解决情况", "有关部门整改措施不力未达到要求的", "其他问题"]⟩
theorem rule_f88e84215aea_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_f88e84215aea_35.items[k]? = some s) (a : eligible e s) :
    review check_f88e84215aea_35 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f88e84215aea_35 e k s h a
example : tests check_f88e84215aea_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第二十四条（节选）　国家机关应当收集下列文件材料并进行归档：（一）反映本机关主要职能活动和历史沿革的；（二）机关工作活动中形成的对维护国家、集体和公民权益等方面具有凭证价值的；（三）本机关需要贯彻执行的上级机关、同级机关的文件材料；（四）下级机关报送的重要文件材料；（五）对本机关工作、国家建设和历史研究具有利用价值的；（六）其他应当归档的文件材料。
清单义务适用
-/
def check_2baa97a9bbce_24 : Rule := ⟨.duty, "国家机关应当收集下列文件材料并进行归档：", ["反映本机关主要职能活动和历史沿革的", "机关工作活动中形成的对维护国家、集体和公民权益等方面具有凭证价值的", "本机关需要贯彻执行的上级机关、同级机关的文件材料", "下级机关报送的重要文件材料", "对本机关工作、国家建设和历史研究具有利用价值的", "其他应当归档的文件材料"]⟩
theorem rule_2baa97a9bbce_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_2baa97a9bbce_24.items[k]? = some s) (a : eligible e s) :
    review check_2baa97a9bbce_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2baa97a9bbce_24 e k s h a
example : tests check_2baa97a9bbce_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第二十五条（节选）　企业应当收集下列文件材料并进行归档：（一）党群工作形成的；（二）行政管理工作形成的；（三）经营管理工作形成的；（四）生产技术管理工作形成的；（五）产品生产或者业务开发管理工作形成的；（六）科学技术研究管理工作形成的；（七）基本建设和技术改造工作形成的；（八）设备仪器管理工作形成的；（九）会计工作形成的；（十）职工个人管理形成的；（十一）其他应当归档的文件材料。
清单义务适用
-/
def check_2baa97a9bbce_25 : Rule := ⟨.duty, "企业应当收集下列文件材料并进行归档：", ["党群工作形成的", "行政管理工作形成的", "经营管理工作形成的", "生产技术管理工作形成的", "产品生产或者业务开发管理工作形成的", "科学技术研究管理工作形成的", "基本建设和技术改造工作形成的", "设备仪器管理工作形成的", "会计工作形成的", "职工个人管理形成的", "其他应当归档的文件材料"]⟩
theorem rule_2baa97a9bbce_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_2baa97a9bbce_25.items[k]? = some s) (a : eligible e s) :
    review check_2baa97a9bbce_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2baa97a9bbce_25 e k s h a
example : tests check_2baa97a9bbce_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第二十六条（节选）　宗教活动场所应当收集下列文件材料并进行归档：（一）历史沿革；（二）僧尼情况；（三）宗教活动情况；（四）文物保管工作情况；（五）宗教活动场所文物修缮情况；（六）其他应当归档的文件材料。
清单义务适用
-/
def check_2baa97a9bbce_26 : Rule := ⟨.duty, "宗教活动场所应当收集下列文件材料并进行归档：", ["历史沿革", "僧尼情况", "宗教活动情况", "文物保管工作情况", "宗教活动场所文物修缮情况", "其他应当归档的文件材料"]⟩
theorem rule_2baa97a9bbce_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_2baa97a9bbce_26.items[k]? = some s) (a : eligible e s) :
    review check_2baa97a9bbce_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2baa97a9bbce_26 e k s h a
example : tests check_2baa97a9bbce_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第二十七条（节选）　重大活动的举办单位应当收集下列文件材料并进行归档：（一）在自治区召开的全国性和国际性会议形成的；（二）对本行政区域具有重大影响的政治、经济、教育、科技、文化、体育、外事活动形成的；（三）具有重大影响的其他活动形成的。
清单义务适用
-/
def check_2baa97a9bbce_27 : Rule := ⟨.duty, "重大活动的举办单位应当收集下列文件材料并进行归档：", ["在自治区召开的全国性和国际性会议形成的", "对本行政区域具有重大影响的政治、经济、教育、科技、文化、体育、外事活动形成的", "具有重大影响的其他活动形成的"]⟩
theorem rule_2baa97a9bbce_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_2baa97a9bbce_27.items[k]? = some s) (a : eligible e s) :
    review check_2baa97a9bbce_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2baa97a9bbce_27 e k s h a
example : tests check_2baa97a9bbce_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第四十条（节选）　矿业企业主管部门对矿山安全工作行使下列管理职责：（一）宣传贯彻安全生产方针政策，检查矿山安全法律、法规执行情况；（二）审查批准矿山建设工程安全设施的设计；（三）负责矿山建设工程安全设施的竣工验收；（四）检查落实矿山开采安全保障的实施情况；（五）组织矿长和矿山企业管理人员的培训工作；（六）调查和处理重大矿山事故；（七）法律、法规规定的其他管理职责。
清单职责适用
-/
def check_6dd67b2d6b66_40 : Rule := ⟨.responsibility, "矿业企业主管部门对矿山安全工作行使下列管理职责：", ["宣传贯彻安全生产方针政策，检查矿山安全法律、法规执行情况", "审查批准矿山建设工程安全设施的设计", "负责矿山建设工程安全设施的竣工验收", "检查落实矿山开采安全保障的实施情况", "组织矿长和矿山企业管理人员的培训工作", "调查和处理重大矿山事故", "法律、法规规定的其他管理职责"]⟩
theorem rule_6dd67b2d6b66_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_6dd67b2d6b66_40.items[k]? = some s) (a : eligible e s) :
    review check_6dd67b2d6b66_40 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_6dd67b2d6b66_40 e k s h a
example : tests check_6dd67b2d6b66_40 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第五十条（节选）　县级以上人民政府抗震救灾指挥机构应当按照国家有关法律、法规规定组织有关部门和单位迅速调查灾情、提出地震应急救援力量的配置方案，除采取国家规定紧急措施外，还应当采取以下紧急措施：（一）公告震情、灾情、抗震救灾动态信息；（二）组织调配志愿者队伍和有专长的公民有序参加抗震救灾活动；（三）组织协调运输经营单位，优先运送抗震救灾所需物资、设备、工具、应急救援人员和灾区伤病人员；（四）组织工业和信息化主管部门、基础电信运营企业优先保障抗震救灾指挥机构及地震、民政、卫生、建设等部门的通讯畅通；（五）其他应急措施。
清单义务适用
-/
def check_c8a4fd7ea7a5_50 : Rule := ⟨.duty, "县级以上人民政府抗震救灾指挥机构应当按照国家有关法律、法规规定组织有关部门和单位迅速调查灾情、提出地震应急救援力量的配置方案，除采取国家规定紧急措施外，还应当采取以下紧急措施：", ["公告震情、灾情、抗震救灾动态信息", "组织调配志愿者队伍和有专长的公民有序参加抗震救灾活动", "组织协调运输经营单位，优先运送抗震救灾所需物资、设备、工具、应急救援人员和灾区伤病人员", "组织工业和信息化主管部门、基础电信运营企业优先保障抗震救灾指挥机构及地震、民政、卫生、建设等部门的通讯畅通", "其他应急措施"]⟩
theorem rule_c8a4fd7ea7a5_50 (e : Evidence) (k : Nat) (s : String)
    (h : check_c8a4fd7ea7a5_50.items[k]? = some s) (a : eligible e s) :
    review check_c8a4fd7ea7a5_50 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c8a4fd7ea7a5_50 e k s h a
example : tests check_c8a4fd7ea7a5_50 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第十四条（节选）　建设单位在申请领取施工许可证件时，应当向住房和城乡建设主管部门提供下列安全施工措施的资料：（一）施工现场总平面布置图；（二）工程概算确定的安全作业环境以及满足安全施工进度需要的安全防护、文明施工措施费用以及先期拨付计划；（三）经工程监理单位审查同意的施工组织设计和专项施工方案；（四）拟使用的施工起重机械设备相关资料；（五）工程项目负责人、技术负责人、专职安全生产管理人员、特种作业人员和工程监理单位总监理工程师等人员的有效证件复印件（加盖企业公章）；（六）国家和自治区规定的其他资料。
清单义务适用
-/
def check_0fc350cb0dbe_14 : Rule := ⟨.duty, "建设单位在申请领取施工许可证件时，应当向住房和城乡建设主管部门提供下列安全施工措施的资料：", ["施工现场总平面布置图", "工程概算确定的安全作业环境以及满足安全施工进度需要的安全防护、文明施工措施费用以及先期拨付计划", "经工程监理单位审查同意的施工组织设计和专项施工方案", "拟使用的施工起重机械设备相关资料", "工程项目负责人、技术负责人、专职安全生产管理人员、特种作业人员和工程监理单位总监理工程师等人员的有效证件复印件（加盖企业公章）", "国家和自治区规定的其他资料"]⟩
theorem rule_0fc350cb0dbe_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_0fc350cb0dbe_14.items[k]? = some s) (a : eligible e s) :
    review check_0fc350cb0dbe_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0fc350cb0dbe_14 e k s h a
example : tests check_0fc350cb0dbe_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第二十一条（节选）　工程监理单位应当依法履行下列安全监理职责：（一）根据工程特点编制包括安全生产监督管理内容的监理规划和细则；（二）检查施工现场安全生产条件以及安全职责履行情况；（三）审核施工组织设计中的安全技术措施和专项施工方案是否符合工程建设强制性标准，并检查执行情况；（四）对深基坑施工、起重机械安装拆卸和整体提升脚手架升降作业实施巡视检查，关键部位、关键工序实施旁站监理；（五）监督施工单位建设工程安全项目作业环境以及安全防护、文明施工措施费的使用情况；（六）法律、法规规定的其他安全监理职责。
清单义务适用
-/
def check_0fc350cb0dbe_21 : Rule := ⟨.duty, "工程监理单位应当依法履行下列安全监理职责：", ["根据工程特点编制包括安全生产监督管理内容的监理规划和细则", "检查施工现场安全生产条件以及安全职责履行情况", "审核施工组织设计中的安全技术措施和专项施工方案是否符合工程建设强制性标准，并检查执行情况", "对深基坑施工、起重机械安装拆卸和整体提升脚手架升降作业实施巡视检查，关键部位、关键工序实施旁站监理", "监督施工单位建设工程安全项目作业环境以及安全防护、文明施工措施费的使用情况", "法律、法规规定的其他安全监理职责"]⟩
theorem rule_0fc350cb0dbe_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_0fc350cb0dbe_21.items[k]? = some s) (a : eligible e s) :
    review check_0fc350cb0dbe_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0fc350cb0dbe_21 e k s h a
example : tests check_0fc350cb0dbe_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第二十五条（节选）　志愿服务协议应当包括以下内容：（一）志愿服务内容、时间和地点；（二）参加志愿服务应具备的条件；（三）志愿者、志愿者组织的权利和义务；（四）志愿服务的物质保障；（五）风险防范措施；（六）相关责任条款；（七）协议的变更和解除；（八）争议解决方式；（九）需要明确的其他事项。
清单义务适用
-/
def check_4981980315b6_25 : Rule := ⟨.duty, "志愿服务协议应当包括以下内容：", ["志愿服务内容、时间和地点", "参加志愿服务应具备的条件", "志愿者、志愿者组织的权利和义务", "志愿服务的物质保障", "风险防范措施", "相关责任条款", "协议的变更和解除", "争议解决方式", "需要明确的其他事项"]⟩
theorem rule_4981980315b6_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_4981980315b6_25.items[k]? = some s) (a : eligible e s) :
    review check_4981980315b6_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4981980315b6_25 e k s h a
example : tests check_4981980315b6_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第二十三条（节选）　发生严重干旱和特大干旱，除采取本条例第二十二条规定的措施外，县级以上人民政府还可以采取下列措施：（一）压减供水指标；（二）限制或暂停高耗水行业用水；（三）缩小农业供水范围或者减少农业供水量；（四）限时或者限量供应城镇居民生活用水；（五）开辟新水源，实施跨行政区域、跨流域调水；（六）其他抗旱应急措施。
清单许可适用
-/
def check_cc96109000b4_23 : Rule := ⟨.option, "发生严重干旱和特大干旱，除采取本条例第二十二条规定的措施外，县级以上人民政府还可以采取下列措施：", ["压减供水指标", "限制或暂停高耗水行业用水", "缩小农业供水范围或者减少农业供水量", "限时或者限量供应城镇居民生活用水", "开辟新水源，实施跨行政区域、跨流域调水", "其他抗旱应急措施"]⟩
theorem rule_cc96109000b4_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_cc96109000b4_23.items[k]? = some s) (a : eligible e s) :
    review check_cc96109000b4_23 e (k+1) = resolve .option (e.acted s) :=
  applicable check_cc96109000b4_23 e k s h a
example : tests check_cc96109000b4_23 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第三条（节选）　实施教育督导应当坚持以下原则：（一）坚持中国共产党的领导，坚持社会主义办学方向；（二）以提高教育教学质量为中心，落实立德树人根本任务；（三）遵守教育法律、法规、规章和国家教育方针、政策以及自治区教育政策的规定；（四）对政府履行教育工作相关职责的督导与对学校教育教学工作的督导并重，监督与指导并重；（五）实事求是、客观公正；（六）分级督导、分工负责。
清单义务适用
-/
def check_23ef6a56e9fa_3 : Rule := ⟨.duty, "实施教育督导应当坚持以下原则：", ["坚持中国共产党的领导，坚持社会主义办学方向", "以提高教育教学质量为中心，落实立德树人根本任务", "遵守教育法律、法规、规章和国家教育方针、政策以及自治区教育政策的规定", "对政府履行教育工作相关职责的督导与对学校教育教学工作的督导并重，监督与指导并重", "实事求是、客观公正", "分级督导、分工负责"]⟩
theorem rule_23ef6a56e9fa_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_23ef6a56e9fa_3.items[k]? = some s) (a : eligible e s) :
    review check_23ef6a56e9fa_3 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_23ef6a56e9fa_3 e k s h a
example : tests check_23ef6a56e9fa_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第十二条（节选）　司法行政部门是本行政区域法治宣传教育工作的主管部门，承担下列职责：（一）贯彻执行有关法治宣传教育决议决定等，研究起草本级法治宣传教育工作制度；（二）拟定本行政区域法治宣传教育规划、年度计划并组织实施，汇总审查本级普法责任清单并向社会公布；（三）组织协调、监督指导、督促检查法治宣传教育工作，开展法治宣传教育规划中期检查和终期总结验收工作；（四）推动依法治理，开展法治示范创建活动；（五）指导社会主义法治文化建设；（六）开展法治宣传教育考核评估、表彰奖励等工作；（七）示范带动法治宣传教育，开展法治宣传教育培训及理论研究，总结推广法治宣传教育先进经验和典型做法；（八）其他法治宣传教育工作。
清单职责适用
-/
def check_ea614c42eb4b_12 : Rule := ⟨.responsibility, "司法行政部门是本行政区域法治宣传教育工作的主管部门，承担下列职责：", ["贯彻执行有关法治宣传教育决议决定等，研究起草本级法治宣传教育工作制度", "拟定本行政区域法治宣传教育规划、年度计划并组织实施，汇总审查本级普法责任清单并向社会公布", "组织协调、监督指导、督促检查法治宣传教育工作，开展法治宣传教育规划中期检查和终期总结验收工作", "推动依法治理，开展法治示范创建活动", "指导社会主义法治文化建设", "开展法治宣传教育考核评估、表彰奖励等工作", "示范带动法治宣传教育，开展法治宣传教育培训及理论研究，总结推广法治宣传教育先进经验和典型做法", "其他法治宣传教育工作"]⟩
theorem rule_ea614c42eb4b_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_ea614c42eb4b_12.items[k]? = some s) (a : eligible e s) :
    review check_ea614c42eb4b_12 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_ea614c42eb4b_12 e k s h a
example : tests check_ea614c42eb4b_12 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第十三条（节选）　县级以上人民政府应当履行下列消防工作职责：（一）贯彻实施消防法律法规、方针政策；（二）制定消防事业发展规划和年度工作计划，并组织实施；（三）建立健全并落实消防安全责任制和火灾事故责任追究制；（四）建立多种形式的消防组织，加强消防技术人才培养，增强火灾预防、扑救和应急救援能力；（五）组织消防安全评估，排查整治重大火灾隐患；（六）定期研究解决消防安全保障、消防安全管理、火灾扑救以及应急救援、消防监督检查等事宜；（七）其他依法应当履行的消防安全职责。
清单义务适用
-/
def check_a62c00e7ea04_13 : Rule := ⟨.duty, "县级以上人民政府应当履行下列消防工作职责：", ["贯彻实施消防法律法规、方针政策", "制定消防事业发展规划和年度工作计划，并组织实施", "建立健全并落实消防安全责任制和火灾事故责任追究制", "建立多种形式的消防组织，加强消防技术人才培养，增强火灾预防、扑救和应急救援能力", "组织消防安全评估，排查整治重大火灾隐患", "定期研究解决消防安全保障、消防安全管理、火灾扑救以及应急救援、消防监督检查等事宜", "其他依法应当履行的消防安全职责"]⟩
theorem rule_a62c00e7ea04_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_a62c00e7ea04_13.items[k]? = some s) (a : eligible e s) :
    review check_a62c00e7ea04_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a62c00e7ea04_13 e k s h a
example : tests check_a62c00e7ea04_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第十五条（节选）　县级以上人民政府消防救援机构应当履行下列消防工作职责：（一）贯彻落实消防法律法规、方针政策，开展消防安全知识宣传教育和专业培训；（二）监督、指导单位和个人做好火灾预防；（三）统一组织和指挥火灾扑救；（四）参加以抢救人员生命为主的应急救援；（五）参加火灾事故的调查处理；（六）其他依法应当履行的消防安全职责。
清单义务适用
-/
def check_a62c00e7ea04_15 : Rule := ⟨.duty, "县级以上人民政府消防救援机构应当履行下列消防工作职责：", ["贯彻落实消防法律法规、方针政策，开展消防安全知识宣传教育和专业培训", "监督、指导单位和个人做好火灾预防", "统一组织和指挥火灾扑救", "参加以抢救人员生命为主的应急救援", "参加火灾事故的调查处理", "其他依法应当履行的消防安全职责"]⟩
theorem rule_a62c00e7ea04_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_a62c00e7ea04_15.items[k]? = some s) (a : eligible e s) :
    review check_a62c00e7ea04_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a62c00e7ea04_15 e k s h a
example : tests check_a62c00e7ea04_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第二十一条（节选）　登山附带科学考察的，登山活动发起单位应当向自治区人民政府科学技术主管部门无偿提供下列样品和资料：（一）采集的标本、样品和化石清单；（二）发现的动植物新种或者特殊动植物类群；（三）采集的动植物新种正模式标本、特缺动植物类群标本；（四）标本、样品、化石的室内分析结果；（五）登山附带科学考察的音像资料复制品；（六）其他需要提供的样品和资料。
清单义务适用
-/
def check_f134837770a5_21 : Rule := ⟨.duty, "登山附带科学考察的，登山活动发起单位应当向自治区人民政府科学技术主管部门无偿提供下列样品和资料：", ["采集的标本、样品和化石清单", "发现的动植物新种或者特殊动植物类群", "采集的动植物新种正模式标本、特缺动植物类群标本", "标本、样品、化石的室内分析结果", "登山附带科学考察的音像资料复制品", "其他需要提供的样品和资料"]⟩
theorem rule_f134837770a5_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_f134837770a5_21.items[k]? = some s) (a : eligible e s) :
    review check_f134837770a5_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f134837770a5_21 e k s h a
example : tests check_f134837770a5_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第十四条（节选）　探矿权申请人申请探矿权时，应当向登记管理机关提交下列资料：（一）勘查单位的地质勘查资格证件；（二）勘查项目资金来源证明；（三）申请登记书和申请的区块范围图；（四）勘查工作计划、勘查合同或者委托勘查的证明文件；（五）勘查实施方案及附件；（六）国家和自治区地质矿产主管部门规定提交的其他资料。
清单义务适用
-/
def check_94352a7cabee_14 : Rule := ⟨.duty, "探矿权申请人申请探矿权时，应当向登记管理机关提交下列资料：", ["勘查单位的地质勘查资格证件", "勘查项目资金来源证明", "申请登记书和申请的区块范围图", "勘查工作计划、勘查合同或者委托勘查的证明文件", "勘查实施方案及附件", "国家和自治区地质矿产主管部门规定提交的其他资料"]⟩
theorem rule_94352a7cabee_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_94352a7cabee_14.items[k]? = some s) (a : eligible e s) :
    review check_94352a7cabee_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_94352a7cabee_14 e k s h a
example : tests check_94352a7cabee_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第二十八条（节选）　采矿权申请人申请办理采矿许可证时，应当向登记管理机关提交下列资料：（一）申请登记书和矿区范围图；（二）采矿权申请人的资质条件证明；（三）矿产资源开发利用方案；（四）依法设立矿山企业的批准文件；（五）开采矿产资源的环境影响评价报告和水土保持方案；（六）国家和自治区地质矿产主管部门规定提交的其他资料。
清单义务适用
-/
def check_94352a7cabee_28 : Rule := ⟨.duty, "采矿权申请人申请办理采矿许可证时，应当向登记管理机关提交下列资料：", ["申请登记书和矿区范围图", "采矿权申请人的资质条件证明", "矿产资源开发利用方案", "依法设立矿山企业的批准文件", "开采矿产资源的环境影响评价报告和水土保持方案", "国家和自治区地质矿产主管部门规定提交的其他资料"]⟩
theorem rule_94352a7cabee_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_94352a7cabee_28.items[k]? = some s) (a : eligible e s) :
    review check_94352a7cabee_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_94352a7cabee_28 e k s h a
example : tests check_94352a7cabee_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第三十六条（节选）　探矿权人、采矿权人在申请转让探矿权、采矿权时，应当向自治区人民政府地质矿产主管部门提交下列资料：（一）转让申请书；（二）转让人与受让人签订的转让合同；（三）受让人资质条件的证明文件；（四）自治区人民政府地质矿产主管部门要求提交的其他有关资料。
清单义务适用
-/
def check_94352a7cabee_36 : Rule := ⟨.duty, "探矿权人、采矿权人在申请转让探矿权、采矿权时，应当向自治区人民政府地质矿产主管部门提交下列资料：", ["转让申请书", "转让人与受让人签订的转让合同", "受让人资质条件的证明文件", "自治区人民政府地质矿产主管部门要求提交的其他有关资料"]⟩
theorem rule_94352a7cabee_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_94352a7cabee_36.items[k]? = some s) (a : eligible e s) :
    review check_94352a7cabee_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_94352a7cabee_36 e k s h a
example : tests check_94352a7cabee_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第二十条（节选）　国有及国有控股企业职工代表大会行使下列职权：（一）听取和审议企业工作报告、经营方针、发展规划、年度计划及执行情况，听取和审议重大投资方案、重大技术改造方案，基本建设方案、职工培训计划、工资集体协商、签订和履行集体合同、劳动合同情况以及依法缴纳社会保险费、住房公积金等情况的报告，听取和审议财务工作报告、业务招待费使用情况、实行厂务公开、企业领导人廉洁自律等情况的报告；（二）审议通过企业经济责任制方案、企业改革改制方案、企业裁员、企业破产及职工分流和安置方案、职工收入分配方案、企业领导人员年薪制实施方案、劳动用工方案、集体合同草案、工资集体协议草案、劳动安全卫生和厂务公开实施细则、女职工特殊保护措施、职工奖惩办法及其他重要规章制度；（三）审议决定职工福利基金、公益金使用方案、困难职工补助办法等有关职工生活福利和对违纪职工解除劳动关系等重大事项；（四）评议、监督企业领导班子及其成员，并向有关部门提出奖惩及任免建议；（五）依法选举、罢免、调整职工董事、职工监事以及参加平等协商、劳动争议调解组织中的职工代表；（六）向政府和有关部门推荐劳动模范和先进工作者；（七）依照法律、法规规定，或者经企业与工会委员会协商确定需由职工代表大会行使的其他职权。
清单职权适用
-/
def check_573444d651a1_20 : Rule := ⟨.power, "国有及国有控股企业职工代表大会行使下列职权：", ["听取和审议企业工作报告、经营方针、发展规划、年度计划及执行情况，听取和审议重大投资方案、重大技术改造方案，基本建设方案、职工培训计划、工资集体协商、签订和履行集体合同、劳动合同情况以及依法缴纳社会保险费、住房公积金等情况的报告，听取和审议财务工作报告、业务招待费使用情况、实行厂务公开、企业领导人廉洁自律等情况的报告", "审议通过企业经济责任制方案、企业改革改制方案、企业裁员、企业破产及职工分流和安置方案、职工收入分配方案、企业领导人员年薪制实施方案、劳动用工方案、集体合同草案、工资集体协议草案、劳动安全卫生和厂务公开实施细则、女职工特殊保护措施、职工奖惩办法及其他重要规章制度", "审议决定职工福利基金、公益金使用方案、困难职工补助办法等有关职工生活福利和对违纪职工解除劳动关系等重大事项", "评议、监督企业领导班子及其成员，并向有关部门提出奖惩及任免建议", "依法选举、罢免、调整职工董事、职工监事以及参加平等协商、劳动争议调解组织中的职工代表", "向政府和有关部门推荐劳动模范和先进工作者", "依照法律、法规规定，或者经企业与工会委员会协商确定需由职工代表大会行使的其他职权"]⟩
theorem rule_573444d651a1_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_573444d651a1_20.items[k]? = some s) (a : eligible e s) :
    review check_573444d651a1_20 e (k+1) = resolve .power (e.acted s) :=
  applicable check_573444d651a1_20 e k s h a
example : tests check_573444d651a1_20 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第二十一条（节选）　集体及集体控股企业职工代表大会行使下列职权：（一）制定、修改职工奖惩办法等涉及职工切身利益的其他重要规章制度；（二）听取和审议企业依法缴纳各项社会保险费、业务招待费使用情况及签订和履行集体合同、劳动合同、工资集体协商等情况的报告；（三）审议通过企业发展规划、年度经营计划和投资方案、财务预决算报告、企业改革、改制及破产方案、职工培训计划、集体合同草案、厂务公开实施细则、经济责任制方案、劳动用工方案、劳动安全卫生和女职工特殊保护措施；（四）审议决定企业经营管理方面的重大事项以及职工收入分配方案、职工福利基金和公益金的使用方案等涉及职工切身利益的重大事项和企业提交的其他议案；（五）依法选举、罢免、聘用、解聘企业领导人员，以及依照企业章程选举、罢免、更换职工董事、职工监事及参加平等协商、劳动争议调解组织中的职工代表；（六）向政府和有关部门推荐劳动模范和先进工作者；（七）法律、法规和企业章程规定的其他职权。
清单职权适用
-/
def check_573444d651a1_21 : Rule := ⟨.power, "集体及集体控股企业职工代表大会行使下列职权：", ["制定、修改职工奖惩办法等涉及职工切身利益的其他重要规章制度", "听取和审议企业依法缴纳各项社会保险费、业务招待费使用情况及签订和履行集体合同、劳动合同、工资集体协商等情况的报告", "审议通过企业发展规划、年度经营计划和投资方案、财务预决算报告、企业改革、改制及破产方案、职工培训计划、集体合同草案、厂务公开实施细则、经济责任制方案、劳动用工方案、劳动安全卫生和女职工特殊保护措施", "审议决定企业经营管理方面的重大事项以及职工收入分配方案、职工福利基金和公益金的使用方案等涉及职工切身利益的重大事项和企业提交的其他议案", "依法选举、罢免、聘用、解聘企业领导人员，以及依照企业章程选举、罢免、更换职工董事、职工监事及参加平等协商、劳动争议调解组织中的职工代表", "向政府和有关部门推荐劳动模范和先进工作者", "法律、法规和企业章程规定的其他职权"]⟩
theorem rule_573444d651a1_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_573444d651a1_21.items[k]? = some s) (a : eligible e s) :
    review check_573444d651a1_21 e (k+1) = resolve .power (e.acted s) :=
  applicable check_573444d651a1_21 e k s h a
example : tests check_573444d651a1_21 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第二十三条（节选）　事业单位职工代表大会行使下列职权：（一）听取和审议单位工作报告及本单位发展规划、重大改制、改革方案、财务工作、事务公开等情况的报告；（二）审议通过本单位制定的与职工权益有关的重要规章制度、事务公开实施细则及集体合同草案等相关制度；（三）审议决定福利费管理使用以及职工生活福利安排方面的重要事项；（四）对职工参加社会保险及本单位缴纳各项社会保险费用的情况进行监督；（五）民主评议和监督本单位中层以上管理人员，并向有关部门提出奖惩和任免建议；（六）向政府和有关部门推荐劳动模范和先进工作者。
清单职权适用
-/
def check_573444d651a1_23 : Rule := ⟨.power, "事业单位职工代表大会行使下列职权：", ["听取和审议单位工作报告及本单位发展规划、重大改制、改革方案、财务工作、事务公开等情况的报告", "审议通过本单位制定的与职工权益有关的重要规章制度、事务公开实施细则及集体合同草案等相关制度", "审议决定福利费管理使用以及职工生活福利安排方面的重要事项", "对职工参加社会保险及本单位缴纳各项社会保险费用的情况进行监督", "民主评议和监督本单位中层以上管理人员，并向有关部门提出奖惩和任免建议", "向政府和有关部门推荐劳动模范和先进工作者"]⟩
theorem rule_573444d651a1_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_573444d651a1_23.items[k]? = some s) (a : eligible e s) :
    review check_573444d651a1_23 e (k+1) = resolve .power (e.acted s) :=
  applicable check_573444d651a1_23 e k s h a
example : tests check_573444d651a1_23 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第四十二条（节选）　行政执法监督机关实施监督时，可以采取下列措施：（一）要求被监督机关报告有关执法情况；（二）询问被监督机关有关工作人员、行政相对人和其他有关人员；（三）查阅、复制、调取行政执法案卷或者有关文字、音像资料、电子数据和其他有关材料；（四）组织实地调查、勘验或者进行必要的录音、录像、拍照、抽样等；（五）委托符合法定条件的社会组织进行鉴定、评估、检测、勘验；（六）组织召开听证会、专家论证会；（七）暂扣行政执法证件；（八）法律、法规、规章规定的其他监督措施。
清单许可适用
-/
def check_d6e4d08b4c84_42 : Rule := ⟨.option, "行政执法监督机关实施监督时，可以采取下列措施：", ["要求被监督机关报告有关执法情况", "询问被监督机关有关工作人员、行政相对人和其他有关人员", "查阅、复制、调取行政执法案卷或者有关文字、音像资料、电子数据和其他有关材料", "组织实地调查、勘验或者进行必要的录音、录像、拍照、抽样等", "委托符合法定条件的社会组织进行鉴定、评估、检测、勘验", "组织召开听证会、专家论证会", "暂扣行政执法证件", "法律、法规、规章规定的其他监督措施"]⟩
theorem rule_d6e4d08b4c84_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_d6e4d08b4c84_42.items[k]? = some s) (a : eligible e s) :
    review check_d6e4d08b4c84_42 e (k+1) = resolve .option (e.acted s) :=
  applicable check_d6e4d08b4c84_42 e k s h a
example : tests check_d6e4d08b4c84_42 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第十八条（节选）　申报确认见义勇为或者举荐见义勇为人员的，应当提供以下材料：（一）见义勇为事迹材料；（二）受益人、证人或者相关组织、个人提供的证明。
清单义务适用
-/
def check_9964549933cd_18 : Rule := ⟨.duty, "申报确认见义勇为或者举荐见义勇为人员的，应当提供以下材料：", ["见义勇为事迹材料", "受益人、证人或者相关组织、个人提供的证明"]⟩
theorem rule_9964549933cd_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_9964549933cd_18.items[k]? = some s) (a : eligible e s) :
    review check_9964549933cd_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9964549933cd_18 e k s h a
example : tests check_9964549933cd_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第十八条（节选）　财政监督检查报告应当包括以下内容：（一）检查的范围、内容、方式、时间；（二）被检查单位的基本情况；（三）检查认定的事实及依据；（四）检查处理意见；（五）被检查单位的意见；（六）检查组组长及成员签名；（七）报告日期。
清单义务适用
-/
def check_0ca0e597db78_18 : Rule := ⟨.duty, "财政监督检查报告应当包括以下内容：", ["检查的范围、内容、方式、时间", "被检查单位的基本情况", "检查认定的事实及依据", "检查处理意见", "被检查单位的意见", "检查组组长及成员签名", "报告日期"]⟩
theorem rule_0ca0e597db78_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_0ca0e597db78_18.items[k]? = some s) (a : eligible e s) :
    review check_0ca0e597db78_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0ca0e597db78_18 e k s h a
example : tests check_0ca0e597db78_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第二十三条（节选）　县级以上人民代表大会常务委员会对预算执行应当重点审查下列内容：（一）执行有关法律、法规和本级人民代表大会及其常务委员会决议情况；（二）重点支出预算和支出政策执行情况；（三）财政专户资金情况；（四）重大政府投资计划和重大投资项目实施情况；（五）部门预算执行情况；（六）政府债务的举借及其规模、结构、用途以及当年偿还债务情况；（七）上级转移支付资金的安排和使用、对下级转移支付情况；（八）预算稳定调节基金、预算超收收入、预备费、结转结余资金使用情况；（九）预算公开的情况；（十）应当重点监督的其他事项。
清单义务适用
-/
def check_fff913ea8e78_23 : Rule := ⟨.duty, "县级以上人民代表大会常务委员会对预算执行应当重点审查下列内容：", ["执行有关法律、法规和本级人民代表大会及其常务委员会决议情况", "重点支出预算和支出政策执行情况", "财政专户资金情况", "重大政府投资计划和重大投资项目实施情况", "部门预算执行情况", "政府债务的举借及其规模、结构、用途以及当年偿还债务情况", "上级转移支付资金的安排和使用、对下级转移支付情况", "预算稳定调节基金、预算超收收入、预备费、结转结余资金使用情况", "预算公开的情况", "应当重点监督的其他事项"]⟩
theorem rule_fff913ea8e78_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_fff913ea8e78_23.items[k]? = some s) (a : eligible e s) :
    review check_fff913ea8e78_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fff913ea8e78_23 e k s h a
example : tests check_fff913ea8e78_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第四十三条（节选）　报告应当包含下列内容：（一）本级人民代表大会常务委员会有关决议及审议意见的落实情况；（二）审计查出问题的整改情况以及整改清单；（三）审计移送涉嫌违纪违法问题线索的处理情况；（四）尚未完成整改的问题及其原因；（五）进一步落实整改的措施及建议。
清单义务适用
-/
def check_fff913ea8e78_43 : Rule := ⟨.duty, "报告应当包含下列内容：", ["本级人民代表大会常务委员会有关决议及审议意见的落实情况", "审计查出问题的整改情况以及整改清单", "审计移送涉嫌违纪违法问题线索的处理情况", "尚未完成整改的问题及其原因", "进一步落实整改的措施及建议"]⟩
theorem rule_fff913ea8e78_43 (e : Evidence) (k : Nat) (s : String)
    (h : check_fff913ea8e78_43.items[k]? = some s) (a : eligible e s) :
    review check_fff913ea8e78_43 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fff913ea8e78_43 e k s h a
example : tests check_fff913ea8e78_43 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
