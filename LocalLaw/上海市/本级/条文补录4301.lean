import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第十七条（节选）　供电企业不得实施下列损害电力用户权益的行为：（一）无法律、法规依据，拒绝向电力用户供电；（二）为电力用户指定电力设计、施工和设备材料供应单位；（三）未按照国家电能质量标准供电；（四）未按照国家和本市制定的电价标准计收电费；（五）其他损害电力用户权益的行为。
逐项禁令核对
-/
def check_bcdf40d25b74_17 : Rule := ⟨.prohibition, "供电企业不得实施下列损害电力用户权益的行为：", ["无法律、法规依据，拒绝向电力用户供电", "为电力用户指定电力设计、施工和设备材料供应单位", "未按照国家电能质量标准供电", "未按照国家和本市制定的电价标准计收电费", "其他损害电力用户权益的行为"]⟩
theorem rule_bcdf40d25b74_17 (e : Evidence) (k : Nat) (s : String) (h : check_bcdf40d25b74_17.items[k]? = some s) :
    (review check_bcdf40d25b74_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bcdf40d25b74_17 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_bcdf40d25b74_17 e k s h, applicable check_bcdf40d25b74_17 e k s h⟩
example : probes check_bcdf40d25b74_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第四条（节选）　多元化解矛盾纠纷工作应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，遵循下列原则：（一）公平、公正、便民、高效；（二）尊重当事人意愿；（三）不违背法律法规、国家政策，尊重公序良俗；（四）和解、调解优先；（五）预防与化解相结合，注重实质性解决争议。
逐项履行核对
-/
def check_6fc2556db1f8_4 : Rule := ⟨.duty, "多元化解矛盾纠纷工作应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，遵循下列原则：", ["公平、公正、便民、高效", "尊重当事人意愿", "不违背法律法规、国家政策，尊重公序良俗", "和解、调解优先", "预防与化解相结合，注重实质性解决争议"]⟩
theorem rule_6fc2556db1f8_4 (e : Evidence) (k : Nat) (s : String) (h : check_6fc2556db1f8_4.items[k]? = some s) :
    (review check_6fc2556db1f8_4 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6fc2556db1f8_4 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6fc2556db1f8_4 e k s h, applicable check_6fc2556db1f8_4 e k s h⟩
example : probes check_6fc2556db1f8_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文节选
第十五条（节选）　禁止任何单位和个人实施下列扰乱用电秩序的行为：（一）擅自改变用电类别；（二）擅自超过供用电合同约定的容量用电；（三）擅自使用已经在电力企业办理暂停手续的电力设备；（四）擅自操作电力企业的用电计量装置、电力负荷控制装置、供电设施或者约定由电力企业调度的电力用户受电设备；（五）擅自迁移、更动电力企业的计量装置或者加装其他影响计量的装置；（六）擅自引入、供出电源或者将自备电源擅自并网；（七）故意使电力企业的计量装置失准或者失效。
逐项禁令核对
-/
def check_6db54d7417f6_15 : Rule := ⟨.prohibition, "禁止任何单位和个人实施下列扰乱用电秩序的行为：", ["擅自改变用电类别", "擅自超过供用电合同约定的容量用电", "擅自使用已经在电力企业办理暂停手续的电力设备", "擅自操作电力企业的用电计量装置、电力负荷控制装置、供电设施或者约定由电力企业调度的电力用户受电设备", "擅自迁移、更动电力企业的计量装置或者加装其他影响计量的装置", "擅自引入、供出电源或者将自备电源擅自并网", "故意使电力企业的计量装置失准或者失效"]⟩
theorem rule_6db54d7417f6_15 (e : Evidence) (k : Nat) (s : String) (h : check_6db54d7417f6_15.items[k]? = some s) :
    (review check_6db54d7417f6_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6db54d7417f6_15 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_6db54d7417f6_15 e k s h, applicable check_6db54d7417f6_15 e k s h⟩
example : probes check_6db54d7417f6_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第二十九条（节选）　信访人可以向本市各级人民代表大会及其常务委员会提出下列信访事项：（一）对人民代表大会及其常务委员会颁布的地方性法规，通过的决议、决定的建议、意见；（二）对人民政府、人民法院、人民检察院工作的建议、意见；（三）对国家工作人员的申诉和意见；（四）依法可以向人民代表大会及其常务委员会提出的其他信访事项。
逐项权限核对
-/
def check_aed97cad5d74_29 : Rule := ⟨.option, "信访人可以向本市各级人民代表大会及其常务委员会提出下列信访事项：", ["对人民代表大会及其常务委员会颁布的地方性法规，通过的决议、决定的建议、意见", "对人民政府、人民法院、人民检察院工作的建议、意见", "对国家工作人员的申诉和意见", "依法可以向人民代表大会及其常务委员会提出的其他信访事项"]⟩
theorem rule_aed97cad5d74_29 (e : Evidence) (k : Nat) (s : String) (h : check_aed97cad5d74_29.items[k]? = some s) :
    (review check_aed97cad5d74_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_aed97cad5d74_29 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_aed97cad5d74_29 e k s h, applicable check_aed97cad5d74_29 e k s h⟩
example : probes check_aed97cad5d74_29 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第三十三条（节选）　信访人可以向人民政府及其工作部门提出下列信访事项：（一）对本行政区域的经济、文化和社会事务的建议、意见；（二）对人民政府及其工作部门作出的决定、制定的规范性文件的建议、意见；（三）对人民政府及其工作部门和所属工作人员职务行为的建议、意见或者不服其职务行为的投诉请求；（四）对法律、法规授权的具有管理公共事务职能的组织及其工作人员职务行为的建议、意见或者不服其职务行为的投诉请求；（五）对提供公共服务的企业、事业单位及其工作人员职务行为的建议、意见或者不服其职务行为的投诉请求；（六）对村民委员会、居民委员会及其成员职务行为的建议、意见或者不服其职务行为的投诉请求；（七）依法可以向行政机关提出的其他信访事项。
逐项权限核对
-/
def check_aed97cad5d74_33 : Rule := ⟨.option, "信访人可以向人民政府及其工作部门提出下列信访事项：", ["对本行政区域的经济、文化和社会事务的建议、意见", "对人民政府及其工作部门作出的决定、制定的规范性文件的建议、意见", "对人民政府及其工作部门和所属工作人员职务行为的建议、意见或者不服其职务行为的投诉请求", "对法律、法规授权的具有管理公共事务职能的组织及其工作人员职务行为的建议、意见或者不服其职务行为的投诉请求", "对提供公共服务的企业、事业单位及其工作人员职务行为的建议、意见或者不服其职务行为的投诉请求", "对村民委员会、居民委员会及其成员职务行为的建议、意见或者不服其职务行为的投诉请求", "依法可以向行政机关提出的其他信访事项"]⟩
theorem rule_aed97cad5d74_33 (e : Evidence) (k : Nat) (s : String) (h : check_aed97cad5d74_33.items[k]? = some s) :
    (review check_aed97cad5d74_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_aed97cad5d74_33 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_aed97cad5d74_33 e k s h, applicable check_aed97cad5d74_33 e k s h⟩
example : probes check_aed97cad5d74_33 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第二十四条（节选）　农村集体经济组织应当定期向其成员公示下列信息：（一）农村集体资产的运行情况；（二）农村集体经济组织设立企业的资产运行情况；（三）农村集体经济组织及其设立企业的管理人员工作报酬、经济责任审计情况；（四）农村集体资产的清查核实结果；（五）国家和本市规定应当公示的其他信息。
逐项履行核对
-/
def check_9bb66f7a66d1_24 : Rule := ⟨.duty, "农村集体经济组织应当定期向其成员公示下列信息：", ["农村集体资产的运行情况", "农村集体经济组织设立企业的资产运行情况", "农村集体经济组织及其设立企业的管理人员工作报酬、经济责任审计情况", "农村集体资产的清查核实结果", "国家和本市规定应当公示的其他信息"]⟩
theorem rule_9bb66f7a66d1_24 (e : Evidence) (k : Nat) (s : String) (h : check_9bb66f7a66d1_24.items[k]? = some s) :
    (review check_9bb66f7a66d1_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9bb66f7a66d1_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_9bb66f7a66d1_24 e k s h, applicable check_9bb66f7a66d1_24 e k s h⟩
example : probes check_9bb66f7a66d1_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第六十三条（节选）　长三角区域协同立法可以采取下列方式：（一）各方就法规草案文本的全部内容协商一致，在相同或者相近的时间分别审议通过，同一时间施行；（二）各方就法规草案文本的部分内容协商一致，在一定时间内分别审议通过和施行。
逐项权限核对
-/
def check_46784262d050_63 : Rule := ⟨.option, "长三角区域协同立法可以采取下列方式：", ["各方就法规草案文本的全部内容协商一致，在相同或者相近的时间分别审议通过，同一时间施行", "各方就法规草案文本的部分内容协商一致，在一定时间内分别审议通过和施行"]⟩
theorem rule_46784262d050_63 (e : Evidence) (k : Nat) (s : String) (h : check_46784262d050_63.items[k]? = some s) :
    (review check_46784262d050_63 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_46784262d050_63 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_46784262d050_63 e k s h, applicable check_46784262d050_63 e k s h⟩
example : probes check_46784262d050_63 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第二十六条（节选）　行业主管部门、行政执法部门按照市人民政府确定的职责分工开展监督检查时，可以采取下列措施：（一）进入经营者的经营场所进行检查；（二）要求经营者就有关检查事项作出说明；（三）检查相关业务处理系统；（四）调取、查阅、复制与检查事项有关的文件资料；（五）法律、法规规定的其他措施。
逐项权限核对
-/
def check_99fe222c87bb_26 : Rule := ⟨.option, "行业主管部门、行政执法部门按照市人民政府确定的职责分工开展监督检查时，可以采取下列措施：", ["进入经营者的经营场所进行检查", "要求经营者就有关检查事项作出说明", "检查相关业务处理系统", "调取、查阅、复制与检查事项有关的文件资料", "法律、法规规定的其他措施"]⟩
theorem rule_99fe222c87bb_26 (e : Evidence) (k : Nat) (s : String) (h : check_99fe222c87bb_26.items[k]? = some s) :
    (review check_99fe222c87bb_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_99fe222c87bb_26 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_99fe222c87bb_26 e k s h, applicable check_99fe222c87bb_26 e k s h⟩
example : probes check_99fe222c87bb_26 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第十四条（节选）　地方金融组织应当定期通过监管平台向地方金融管理部门报送下列材料：（一）业务经营情况报告、统计报表以及相关资料；（二）经会计师事务所审计的财务会计报告;（三）国家和本市规定的其他材料。
逐项履行核对
-/
def check_973b23b2ff80_14 : Rule := ⟨.duty, "地方金融组织应当定期通过监管平台向地方金融管理部门报送下列材料：", ["业务经营情况报告、统计报表以及相关资料", "经会计师事务所审计的财务会计报告", "国家和本市规定的其他材料"]⟩
theorem rule_973b23b2ff80_14 (e : Evidence) (k : Nat) (s : String) (h : check_973b23b2ff80_14.items[k]? = some s) :
    (review check_973b23b2ff80_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_973b23b2ff80_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_973b23b2ff80_14 e k s h, applicable check_973b23b2ff80_14 e k s h⟩
example : probes check_973b23b2ff80_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第二十七条（节选）　有关协会组织应当依照法律、法规和章程，加强行业自律，开展下列工作：（一）配合开展相关领域安全风险辨识、评估和监测；（二）组织制定相关安全生产团体标准，提出制定或者修订安全生产国家标准、行业标准的建议；（三）提供培训、技术咨询、指导服务；（四）推广应用安全生产的先进技术和最佳实践；（五）研究安全生产专业技术难点问题；（六）提升行业安全生产水平的其他工作。
逐项履行核对
-/
def check_52431c4bad2c_27 : Rule := ⟨.duty, "有关协会组织应当依照法律、法规和章程，加强行业自律，开展下列工作：", ["配合开展相关领域安全风险辨识、评估和监测", "组织制定相关安全生产团体标准，提出制定或者修订安全生产国家标准、行业标准的建议", "提供培训、技术咨询、指导服务", "推广应用安全生产的先进技术和最佳实践", "研究安全生产专业技术难点问题", "提升行业安全生产水平的其他工作"]⟩
theorem rule_52431c4bad2c_27 (e : Evidence) (k : Nat) (s : String) (h : check_52431c4bad2c_27.items[k]? = some s) :
    (review check_52431c4bad2c_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_52431c4bad2c_27 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_52431c4bad2c_27 e k s h, applicable check_52431c4bad2c_27 e k s h⟩
example : probes check_52431c4bad2c_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第七条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）参加本级人民代表大会闭会期间统一组织的履职活动；（七）获得依法履职所需的信息资料和各项保障；（八）法律、法规规定的其他权利。
逐项权利核对
-/
def check_862463fa6200_7 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "参加本级人民代表大会闭会期间统一组织的履职活动", "获得依法履职所需的信息资料和各项保障", "法律、法规规定的其他权利"]⟩
theorem rule_862463fa6200_7 (e : Evidence) (k : Nat) (s : String) (h : check_862463fa6200_7.items[k]? = some s) :
    (review check_862463fa6200_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_862463fa6200_7 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_862463fa6200_7 e k s h, applicable check_862463fa6200_7 e k s h⟩
example : probes check_862463fa6200_7 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第三十四条（节选）　家政服务行业组织可以依照章程开展下列工作：（一）向相关部门提出立法或者政策制定建议，反映本行业相关事项；（二）组织制定家政服务团体标准和行业规范，提出家政服务地方标准的制定建议；（三）开展家政服务质量监测；（四）组织家政服务机构开展家政服务人员体检、技能培训；（五）其他促进行业发展的服务事项。
逐项权限核对
-/
def check_473182527b7b_34 : Rule := ⟨.option, "家政服务行业组织可以依照章程开展下列工作：", ["向相关部门提出立法或者政策制定建议，反映本行业相关事项", "组织制定家政服务团体标准和行业规范，提出家政服务地方标准的制定建议", "开展家政服务质量监测", "组织家政服务机构开展家政服务人员体检、技能培训", "其他促进行业发展的服务事项"]⟩
theorem rule_473182527b7b_34 (e : Evidence) (k : Nat) (s : String) (h : check_473182527b7b_34.items[k]? = some s) :
    (review check_473182527b7b_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_473182527b7b_34 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_473182527b7b_34 e k s h, applicable check_473182527b7b_34 e k s h⟩
example : probes check_473182527b7b_34 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第五十四条（节选）　建设行政管理部门和其他有关部门应当履行下列建设工程质量和安全监督管理职责：（一）监督检查国家和本市有关建设工程质量和安全的法律、法规、规章和技术标准的执行情况；（二）监督检查建设工程各参与单位的质量和安全行为，以及质量和安全管理体系和责任制落实情况；（三）查处违反建设工程质量和安全法律、法规、规章和技术标准的行为；（四）法律、法规规定的其他监督管理职责。
逐项履行核对
-/
def check_d7062fcb715b_54 : Rule := ⟨.duty, "建设行政管理部门和其他有关部门应当履行下列建设工程质量和安全监督管理职责：", ["监督检查国家和本市有关建设工程质量和安全的法律、法规、规章和技术标准的执行情况", "监督检查建设工程各参与单位的质量和安全行为，以及质量和安全管理体系和责任制落实情况", "查处违反建设工程质量和安全法律、法规、规章和技术标准的行为", "法律、法规规定的其他监督管理职责"]⟩
theorem rule_d7062fcb715b_54 (e : Evidence) (k : Nat) (s : String) (h : check_d7062fcb715b_54.items[k]? = some s) :
    (review check_d7062fcb715b_54 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d7062fcb715b_54 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d7062fcb715b_54 e k s h, applicable check_d7062fcb715b_54 e k s h⟩
example : probes check_d7062fcb715b_54 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第五十一条（节选）　慈善信托的受托人应当在慈善信息平台上，依法向社会公开下列信息：（一）慈善信托设立情况；（二）信托事务处理情况报告、财产状况报告；（三）慈善信托变更、终止事由；（四）法律、法规、规章规定的其他信息。
逐项履行核对
-/
def check_c72788648042_51 : Rule := ⟨.duty, "慈善信托的受托人应当在慈善信息平台上，依法向社会公开下列信息：", ["慈善信托设立情况", "信托事务处理情况报告、财产状况报告", "慈善信托变更、终止事由", "法律、法规、规章规定的其他信息"]⟩
theorem rule_c72788648042_51 (e : Evidence) (k : Nat) (s : String) (h : check_c72788648042_51.items[k]? = some s) :
    (review check_c72788648042_51 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c72788648042_51 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c72788648042_51 e k s h, applicable check_c72788648042_51 e k s h⟩
example : probes check_c72788648042_51 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第三十七条（节选）　市标准化行政主管部门应当会同有关行政管理部门每年发布本市标准化工作白皮书，公布下列内容：（一）标准化工作总体情况；（二）地方标准的制定实施情况；（三）团体标准、企业标准的自我声明公开情况；（四）标准化技术委员会建设情况；（五）标准化区域合作情况；（六）参与国际、国家标准化活动情况；（七）其他需要公布的情况。
逐项履行核对
-/
def check_d4b3f4024383_37 : Rule := ⟨.duty, "市标准化行政主管部门应当会同有关行政管理部门每年发布本市标准化工作白皮书，公布下列内容：", ["标准化工作总体情况", "地方标准的制定实施情况", "团体标准、企业标准的自我声明公开情况", "标准化技术委员会建设情况", "标准化区域合作情况", "参与国际、国家标准化活动情况", "其他需要公布的情况"]⟩
theorem rule_d4b3f4024383_37 (e : Evidence) (k : Nat) (s : String) (h : check_d4b3f4024383_37.items[k]? = some s) :
    (review check_d4b3f4024383_37 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d4b3f4024383_37 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d4b3f4024383_37 e k s h, applicable check_d4b3f4024383_37 e k s h⟩
example : probes check_d4b3f4024383_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第三十二条（节选）　检验检测监督管理部门在监督检查过程中，可以行使下列职权：（一）进入检验检测经营活动场所进行现场检查；（二）向检验检测机构、委托人等有关单位及人员询问、调查有关情况；（三）查阅、复制有关的检验检测活动档案、合同、发票、账簿及其他相关资料；（四）根据已经取得的违法嫌疑证据或者投诉举报线索，对涉嫌出具虚假检验检测数据、结果的检验检测机构相关办公场所、仪器设备实施查封、扣押。
逐项职权核对
-/
def check_7efc45a17005_32 : Rule := ⟨.power, "检验检测监督管理部门在监督检查过程中，可以行使下列职权：", ["进入检验检测经营活动场所进行现场检查", "向检验检测机构、委托人等有关单位及人员询问、调查有关情况", "查阅、复制有关的检验检测活动档案、合同、发票、账簿及其他相关资料", "根据已经取得的违法嫌疑证据或者投诉举报线索，对涉嫌出具虚假检验检测数据、结果的检验检测机构相关办公场所、仪器设备实施查封、扣押"]⟩
theorem rule_7efc45a17005_32 (e : Evidence) (k : Nat) (s : String) (h : check_7efc45a17005_32.items[k]? = some s) :
    (review check_7efc45a17005_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7efc45a17005_32 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_7efc45a17005_32 e k s h, applicable check_7efc45a17005_32 e k s h⟩
example : probes check_7efc45a17005_32 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第三十一条（节选）　机场地区禁止下列违反绿化管理规定的行为：（一）擅自占用绿地；（二）擅自临时使用绿地；（三）调整公共绿地内部布局时，减少绿地面积或者擅自增设建筑物、构筑物；（四）损坏绿化和绿化设施；（五）擅自砍伐、迁移树木。
逐项禁令核对
-/
def check_a263785f8cf4_31 : Rule := ⟨.prohibition, "机场地区禁止下列违反绿化管理规定的行为：", ["擅自占用绿地", "擅自临时使用绿地", "调整公共绿地内部布局时，减少绿地面积或者擅自增设建筑物、构筑物", "损坏绿化和绿化设施", "擅自砍伐、迁移树木"]⟩
theorem rule_a263785f8cf4_31 (e : Evidence) (k : Nat) (s : String) (h : check_a263785f8cf4_31.items[k]? = some s) :
    (review check_a263785f8cf4_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a263785f8cf4_31 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_a263785f8cf4_31 e k s h, applicable check_a263785f8cf4_31 e k s h⟩
example : probes check_a263785f8cf4_31 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第三十三条（节选）　机场地区禁止下列违反环境卫生管理规定的行为：（一）随地吐痰，乱扔杂物，随地便溺，乱倒垃圾、污水、粪便等污物；（二）在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；（三）擅自占用道路、桥梁、人行天桥、地下通道及其他公共场所堆放物品，影响市容环境卫生；（四）未做好环境卫生责任区内的清扫保洁；（五）车辆在行驶中泄漏、散落货物、垃圾，或者装卸货物后未保持场地整洁；（六）擅自拆除、迁移、占用、损毁、封闭环境卫生设施或者擅自改变环境卫生设施使用性质；（七）建筑施工未采取相应措施，影响环境卫生；（八）任意倾倒建筑垃圾、工程渣土；（九）建设工程竣工后未按规定清除建筑垃圾或者工程渣土；（十）占用道路、广场从事经营性车辆清洗活动。
逐项禁令核对
-/
def check_a263785f8cf4_33 : Rule := ⟨.prohibition, "机场地区禁止下列违反环境卫生管理规定的行为：", ["随地吐痰，乱扔杂物，随地便溺，乱倒垃圾、污水、粪便等污物", "在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物", "擅自占用道路、桥梁、人行天桥、地下通道及其他公共场所堆放物品，影响市容环境卫生", "未做好环境卫生责任区内的清扫保洁", "车辆在行驶中泄漏、散落货物、垃圾，或者装卸货物后未保持场地整洁", "擅自拆除、迁移、占用、损毁、封闭环境卫生设施或者擅自改变环境卫生设施使用性质", "建筑施工未采取相应措施，影响环境卫生", "任意倾倒建筑垃圾、工程渣土", "建设工程竣工后未按规定清除建筑垃圾或者工程渣土", "占用道路、广场从事经营性车辆清洗活动"]⟩
theorem rule_a263785f8cf4_33 (e : Evidence) (k : Nat) (s : String) (h : check_a263785f8cf4_33.items[k]? = some s) :
    (review check_a263785f8cf4_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a263785f8cf4_33 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_a263785f8cf4_33 e k s h, applicable check_a263785f8cf4_33 e k s h⟩
example : probes check_a263785f8cf4_33 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第五十一条（节选）　市场监督管理部门可以行使下列职权：（一）对涉嫌侵害消费者合法权益的违法生产、销售活动场所实施现场检查；（二）向相关经营者的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌侵害消费者合法权益的违法生产、销售活动有关的情况；（三）查阅、复制有关的合同、发票、账簿以及其他相关资料；（四）对有根据认为危害消费者人身、财产安全的有严重缺陷的商品予以查封或者扣押。
逐项职权核对
-/
def check_f4f5dee5a30b_51 : Rule := ⟨.power, "市场监督管理部门可以行使下列职权：", ["对涉嫌侵害消费者合法权益的违法生产、销售活动场所实施现场检查", "向相关经营者的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌侵害消费者合法权益的违法生产、销售活动有关的情况", "查阅、复制有关的合同、发票、账簿以及其他相关资料", "对有根据认为危害消费者人身、财产安全的有严重缺陷的商品予以查封或者扣押"]⟩
theorem rule_f4f5dee5a30b_51 (e : Evidence) (k : Nat) (s : String) (h : check_f4f5dee5a30b_51.items[k]? = some s) :
    (review check_f4f5dee5a30b_51 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f4f5dee5a30b_51 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_f4f5dee5a30b_51 e k s h, applicable check_f4f5dee5a30b_51 e k s h⟩
example : probes check_f4f5dee5a30b_51 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第四十八条（节选）　产业园区管理机构应当建立园区环境保护责任制度，履行下列环境保护管理职责：（一）明确园区环境保护工作机构以及管理人员；（二）落实生态环境分区管控和生态环境准入有关规定；（三）做好园区环境基础设施规划，配套建设大气环境监测、污水收集处理、固体废物收集贮存转运、噪声防治等环境基础设施；（四）建立环境基础设施的运行、维护制度，并保障其正常运行；（五）对园区内排污单位开展环境保护巡查，发现环境违法行为的，及时向生态环境等有关行政管理部门报告；（六）国家和本市规定的其他环境保护管理职责。
逐项履行核对
-/
def check_5065a928fc91_48 : Rule := ⟨.duty, "产业园区管理机构应当建立园区环境保护责任制度，履行下列环境保护管理职责：", ["明确园区环境保护工作机构以及管理人员", "落实生态环境分区管控和生态环境准入有关规定", "做好园区环境基础设施规划，配套建设大气环境监测、污水收集处理、固体废物收集贮存转运、噪声防治等环境基础设施", "建立环境基础设施的运行、维护制度，并保障其正常运行", "对园区内排污单位开展环境保护巡查，发现环境违法行为的，及时向生态环境等有关行政管理部门报告", "国家和本市规定的其他环境保护管理职责"]⟩
theorem rule_5065a928fc91_48 (e : Evidence) (k : Nat) (s : String) (h : check_5065a928fc91_48.items[k]? = some s) :
    (review check_5065a928fc91_48 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5065a928fc91_48 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_5065a928fc91_48 e k s h, applicable check_5065a928fc91_48 e k s h⟩
example : probes check_5065a928fc91_48 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第十七条（节选）　行业协会商会会员享有下列权利：（一）选举权、被选举权和表决权；（二）知情权、建议权和监督权；（三）参加活动、接受服务；（四）自愿入会、自由退会；（五）法律、法规和章程规定的其他权利。
逐项权利核对
-/
def check_3795c534d58a_17 : Rule := ⟨.right, "行业协会商会会员享有下列权利：", ["选举权、被选举权和表决权", "知情权、建议权和监督权", "参加活动、接受服务", "自愿入会、自由退会", "法律、法规和章程规定的其他权利"]⟩
theorem rule_3795c534d58a_17 (e : Evidence) (k : Nat) (s : String) (h : check_3795c534d58a_17.items[k]? = some s) :
    (review check_3795c534d58a_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3795c534d58a_17 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_3795c534d58a_17 e k s h, applicable check_3795c534d58a_17 e k s h⟩
example : probes check_3795c534d58a_17 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第二十五条（节选）　行业协会商会应当建立内部信息公示制度，定期向会员公开下列事项：（一）经费收入和使用情况；（二）会费标准、依据和服务内容；（三）会员（会员代表）大会、理事会、监事会决议或者决定；（四）章程规定应当公开的其他事项。
逐项履行核对
-/
def check_3795c534d58a_25 : Rule := ⟨.duty, "行业协会商会应当建立内部信息公示制度，定期向会员公开下列事项：", ["经费收入和使用情况", "会费标准、依据和服务内容", "会员（会员代表）大会、理事会、监事会决议或者决定", "章程规定应当公开的其他事项"]⟩
theorem rule_3795c534d58a_25 (e : Evidence) (k : Nat) (s : String) (h : check_3795c534d58a_25.items[k]? = some s) :
    (review check_3795c534d58a_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3795c534d58a_25 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_3795c534d58a_25 e k s h, applicable check_3795c534d58a_25 e k s h⟩
example : probes check_3795c534d58a_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第十二条（节选）　禁止单位和个人从事下列行为：（一）拼装非机动车；（二）在非机动车上加装蓄电池、电动机等动力装置，加装座位、伞具、车篷（厢）、高分贝音响；（三）改变非机动车排气装置的尺寸，更换不符合出厂额定电压的蓄电池或者擅自更换电动机等动力装置；（四）拆除或者改动非机动车的消音、车速提示音、限速、尾气处理装置；（五）其他更改非机动车定型技术参数、影响非机动车通行安全的加装、改装行为。
逐项禁令核对
-/
def check_6ce655c35f24_12 : Rule := ⟨.prohibition, "禁止单位和个人从事下列行为：", ["拼装非机动车", "在非机动车上加装蓄电池、电动机等动力装置，加装座位、伞具、车篷（厢）、高分贝音响", "改变非机动车排气装置的尺寸，更换不符合出厂额定电压的蓄电池或者擅自更换电动机等动力装置", "拆除或者改动非机动车的消音、车速提示音、限速、尾气处理装置", "其他更改非机动车定型技术参数、影响非机动车通行安全的加装、改装行为"]⟩
theorem rule_6ce655c35f24_12 (e : Evidence) (k : Nat) (s : String) (h : check_6ce655c35f24_12.items[k]? = some s) :
    (review check_6ce655c35f24_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6ce655c35f24_12 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_6ce655c35f24_12 e k s h, applicable check_6ce655c35f24_12 e k s h⟩
example : probes check_6ce655c35f24_12 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第五十五条（节选）　网络食品交易第三方平台提供者应当按照国家和本市有关规定完善平台管理机制，建立食品安全管理制度，履行下列管理责任：（一）明确入网食品经营者的准入标准和食品安全责任；（二）对入网食品经营者进行实名登记；（三）通过与监管部门的许可信息进行比对、现场核查等方式，对入网食品经营者的许可证件进行审查；（四）对平台上的食品经营行为及信息进行检查，并公布检查结果；（五）公示入网食品经营者的食品安全信用状况；（六）及时制止入网食品经营者的食品安全违法行为，并向其所在地的区市场监督管理部门报告；（七）对平台上经营的食品进行抽样检验；（八）法律、法规、规章规定的其他管理责任。
逐项履行核对
-/
def check_aabc3adf7d85_55 : Rule := ⟨.duty, "网络食品交易第三方平台提供者应当按照国家和本市有关规定完善平台管理机制，建立食品安全管理制度，履行下列管理责任：", ["明确入网食品经营者的准入标准和食品安全责任", "对入网食品经营者进行实名登记", "通过与监管部门的许可信息进行比对、现场核查等方式，对入网食品经营者的许可证件进行审查", "对平台上的食品经营行为及信息进行检查，并公布检查结果", "公示入网食品经营者的食品安全信用状况", "及时制止入网食品经营者的食品安全违法行为，并向其所在地的区市场监督管理部门报告", "对平台上经营的食品进行抽样检验", "法律、法规、规章规定的其他管理责任"]⟩
theorem rule_aabc3adf7d85_55 (e : Evidence) (k : Nat) (s : String) (h : check_aabc3adf7d85_55.items[k]? = some s) :
    (review check_aabc3adf7d85_55 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_aabc3adf7d85_55 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_aabc3adf7d85_55 e k s h, applicable check_aabc3adf7d85_55 e k s h⟩
example : probes check_aabc3adf7d85_55 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
