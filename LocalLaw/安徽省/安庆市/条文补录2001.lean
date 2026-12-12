import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第五条（节选）　传统村落所在地乡镇人民政府、街道办事处履行以下职责：（一）编制传统村落保护规划，制定保护实施方案，组织实施保护发展项目；（二）完善传统村落基础设施、公共服务设施，合理利用村落资源，改善人居环境；（三）指导在传统村落内适度有序地开展旅游、休闲度假、传统手工艺和传统技艺加工制作等生产经营活动；（四）指导村（居）民委员会做好传统村落保护工作；（五）履行法律、法规规定的其他职责。
清单职责适用
-/
def check_1e79e6de61e2_5 : Rule := ⟨.responsibility, "传统村落所在地乡镇人民政府、街道办事处履行以下职责：", ["编制传统村落保护规划，制定保护实施方案，组织实施保护发展项目", "完善传统村落基础设施、公共服务设施，合理利用村落资源，改善人居环境", "指导在传统村落内适度有序地开展旅游、休闲度假、传统手工艺和传统技艺加工制作等生产经营活动", "指导村（居）民委员会做好传统村落保护工作", "履行法律、法规规定的其他职责"]⟩
theorem rule_1e79e6de61e2_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_1e79e6de61e2_5.items[k]? = some s) (a : eligible e s) :
    review check_1e79e6de61e2_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_1e79e6de61e2_5 e k s h a
example : tests check_1e79e6de61e2_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第五条（节选）　市物业管理行政主管部门负责本行政区域内住宅小区物业管理活动的监督管理，并应当做好下列工作：（一）制定并组织实施物业管理相关政策措施；（二）指导县（市）、区依法开展物业管理相关工作；（三）指导、监督建筑物及其附属设施的维修资金（以下简称专项维修资金）的管理和使用；（四）建立物业管理信用档案；（五）指导、监督物业服务行业协会开展行业自律和服务工作；（六）指导制定管理规约、业主大会议事规则、物业服务合同、承接查验协议、房屋装饰装修管理服务协议等示范文本；（七）法律、法规规定的其他工作。
清单义务适用
-/
def check_469875f9e9c1_5 : Rule := ⟨.duty, "市物业管理行政主管部门负责本行政区域内住宅小区物业管理活动的监督管理，并应当做好下列工作：", ["制定并组织实施物业管理相关政策措施", "指导县（市）、区依法开展物业管理相关工作", "指导、监督建筑物及其附属设施的维修资金（以下简称专项维修资金）的管理和使用", "建立物业管理信用档案", "指导、监督物业服务行业协会开展行业自律和服务工作", "指导制定管理规约、业主大会议事规则、物业服务合同、承接查验协议、房屋装饰装修管理服务协议等示范文本", "法律、法规规定的其他工作"]⟩
theorem rule_469875f9e9c1_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_469875f9e9c1_5.items[k]? = some s) (a : eligible e s) :
    review check_469875f9e9c1_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_469875f9e9c1_5 e k s h a
example : tests check_469875f9e9c1_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第六条（节选）　县（市）、区物业管理行政主管部门负责辖区内住宅小区物业管理活动的监督管理，并应当做好下列工作：（一）指导乡镇人民政府、街道办事处依法开展物业管理相关工作；（二）负责物业管理区域的划分；（三）监督、管理专项维修资金的使用；（四）采集、查验物业服务企业信用信息，建立相关物业管理档案；（五）建立住宅小区物业管理投诉处理机制；（六）指导、监督物业管理招投标活动；（七）组织开展物业管理相关工作人员的培训；（八）法律、法规规定的其他工作。
清单义务适用
-/
def check_469875f9e9c1_6 : Rule := ⟨.duty, "县（市）、区物业管理行政主管部门负责辖区内住宅小区物业管理活动的监督管理，并应当做好下列工作：", ["指导乡镇人民政府、街道办事处依法开展物业管理相关工作", "负责物业管理区域的划分", "监督、管理专项维修资金的使用", "采集、查验物业服务企业信用信息，建立相关物业管理档案", "建立住宅小区物业管理投诉处理机制", "指导、监督物业管理招投标活动", "组织开展物业管理相关工作人员的培训", "法律、法规规定的其他工作"]⟩
theorem rule_469875f9e9c1_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_469875f9e9c1_6.items[k]? = some s) (a : eligible e s) :
    review check_469875f9e9c1_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_469875f9e9c1_6 e k s h a
example : tests check_469875f9e9c1_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第九条（节选）　业主在物业管理活动中享有以下权利：（一）按照物业服务合同的约定，接受物业服务企业提供的服务；（二）依法提议召开业主大会，参与制定和修改管理规约、业主大会议事规则；（三）向业主委员会、物业服务企业、有关管理部门提出意见建议；（四）参加业主大会，行使表决权，推选业主代表和业主委员会委员，并享有被推选权；（五）依法享有物业管理区域公共收益、车位出租和出售情况等应当公开事项的知情权、监督权；（六）劝阻、制止、投诉、举报物业管理区域内发生的违法犯罪行为；（七）法律、法规规定的其他权利。
清单权利适用
-/
def check_469875f9e9c1_9 : Rule := ⟨.right, "业主在物业管理活动中享有以下权利：", ["按照物业服务合同的约定，接受物业服务企业提供的服务", "依法提议召开业主大会，参与制定和修改管理规约、业主大会议事规则", "向业主委员会、物业服务企业、有关管理部门提出意见建议", "参加业主大会，行使表决权，推选业主代表和业主委员会委员，并享有被推选权", "依法享有物业管理区域公共收益、车位出租和出售情况等应当公开事项的知情权、监督权", "劝阻、制止、投诉、举报物业管理区域内发生的违法犯罪行为", "法律、法规规定的其他权利"]⟩
theorem rule_469875f9e9c1_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_469875f9e9c1_9.items[k]? = some s) (a : eligible e s) :
    review check_469875f9e9c1_9 e (k+1) = resolve .right (e.acted s) :=
  applicable check_469875f9e9c1_9 e k s h a
example : tests check_469875f9e9c1_9 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第十条（节选）　业主在物业管理活动中履行以下义务：（一）遵守物业服务合同约定、管理规约、业主大会议事规则，执行业主大会的决定和业主大会授权业主委员会作出的决定；（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）按照国家有关规定交纳专项维修资金；（四）按照物业服务合同约定交纳物业服务费用；（五）配合、支持物业服务企业、有关部门开展应急管理活动；（六）按照不动产权属证书载明用途使用物业；（七）法律、法规规定的其他义务。
清单义务适用
-/
def check_469875f9e9c1_10 : Rule := ⟨.duty, "业主在物业管理活动中履行以下义务：", ["遵守物业服务合同约定、管理规约、业主大会议事规则，执行业主大会的决定和业主大会授权业主委员会作出的决定", "遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度", "按照国家有关规定交纳专项维修资金", "按照物业服务合同约定交纳物业服务费用", "配合、支持物业服务企业、有关部门开展应急管理活动", "按照不动产权属证书载明用途使用物业", "法律、法规规定的其他义务"]⟩
theorem rule_469875f9e9c1_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_469875f9e9c1_10.items[k]? = some s) (a : eligible e s) :
    review check_469875f9e9c1_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_469875f9e9c1_10 e k s h a
example : tests check_469875f9e9c1_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第六条（节选）　居民委员会、村民委员会、小区业主委员会、物业服务企业应当做好下列养犬管理工作：（一）协助收集、登记辖区内养犬相关信息；（二）引导、督促养犬人遵守养犬行为规范；（三）劝阻违法养犬行为，调解因养犬引发的纠纷，劝阻或者调解无效的，应当及时向有关部门报告；（四）制定文明养犬规约并监督执行；（五）配合乡级人民政府、街道办事处做好本辖区流浪犬的控制和处置，防止疫病传播。
清单义务适用
-/
def check_0c9fa7fb8606_6 : Rule := ⟨.duty, "居民委员会、村民委员会、小区业主委员会、物业服务企业应当做好下列养犬管理工作：", ["协助收集、登记辖区内养犬相关信息", "引导、督促养犬人遵守养犬行为规范", "劝阻违法养犬行为，调解因养犬引发的纠纷，劝阻或者调解无效的，应当及时向有关部门报告", "制定文明养犬规约并监督执行", "配合乡级人民政府、街道办事处做好本辖区流浪犬的控制和处置，防止疫病传播"]⟩
theorem rule_0c9fa7fb8606_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_0c9fa7fb8606_6.items[k]? = some s) (a : eligible e s) :
    review check_0c9fa7fb8606_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0c9fa7fb8606_6 e k s h a
example : tests check_0c9fa7fb8606_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第十一条（节选）　公民应当遵守下列乡村文明行为规范：（一）遵守村规民约；（二）维护村容村貌，保持房前屋后卫生、整洁，不随意堆放垃圾、土石、柴草等杂物；（三）遵守道路交通安全规定，不利用公路打场晒粮；（四）妥善处理秸秆、垃圾和其他杂物；（五）法律、法规的其他规定。
清单义务适用
-/
def check_85609d084b91_11 : Rule := ⟨.duty, "公民应当遵守下列乡村文明行为规范：", ["遵守村规民约", "维护村容村貌，保持房前屋后卫生、整洁，不随意堆放垃圾、土石、柴草等杂物", "遵守道路交通安全规定，不利用公路打场晒粮", "妥善处理秸秆、垃圾和其他杂物", "法律、法规的其他规定"]⟩
theorem rule_85609d084b91_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_85609d084b91_11.items[k]? = some s) (a : eligible e s) :
    review check_85609d084b91_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_85609d084b91_11 e k s h a
example : tests check_85609d084b91_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第二十一条（节选）　物业服务企业或者其他管理人应当遵守下列物业管理规范：（一）保持道路、楼梯、电梯等业主共有区域清洁；（二）维持疏散通道、安全出口、消防车通道畅通；（三）对随意倾倒垃圾、在电梯和楼梯间内张贴广告、电动车违规停放、充电等不文明行为及时予以劝阻、制止，劝阻、制止无效的，及时向有关部门报告；（四）法律、法规及物业服务合同的其他规定、约定。
清单义务适用
-/
def check_85609d084b91_21 : Rule := ⟨.duty, "物业服务企业或者其他管理人应当遵守下列物业管理规范：", ["保持道路、楼梯、电梯等业主共有区域清洁", "维持疏散通道、安全出口、消防车通道畅通", "对随意倾倒垃圾、在电梯和楼梯间内张贴广告、电动车违规停放、充电等不文明行为及时予以劝阻、制止，劝阻、制止无效的，及时向有关部门报告", "法律、法规及物业服务合同的其他规定、约定"]⟩
theorem rule_85609d084b91_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_85609d084b91_21.items[k]? = some s) (a : eligible e s) :
    review check_85609d084b91_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_85609d084b91_21 e k s h a
example : tests check_85609d084b91_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安庆市长江江豚保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
原文节选
第九条（节选）　长江安庆段长江江豚就地保护，应当实施下列主要栖息地保护措施：（一）闸口、支流与长江交汇水域及洲尾等长江江豚冬季索饵场的保护与修复；（二）洲头、边滩等浅水水域长江江豚繁育场的保护与修复；（三）长江干堤内湿地的保护与修复。
清单义务适用
-/
def check_e3b24f71ce2e_9 : Rule := ⟨.duty, "长江安庆段长江江豚就地保护，应当实施下列主要栖息地保护措施：", ["闸口、支流与长江交汇水域及洲尾等长江江豚冬季索饵场的保护与修复", "洲头、边滩等浅水水域长江江豚繁育场的保护与修复", "长江干堤内湿地的保护与修复"]⟩
theorem rule_e3b24f71ce2e_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_e3b24f71ce2e_9.items[k]? = some s) (a : eligible e s) :
    review check_e3b24f71ce2e_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e3b24f71ce2e_9 e k s h a
example : tests check_e3b24f71ce2e_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
