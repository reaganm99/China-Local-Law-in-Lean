import Std

/- 《吉安市住宅物业管理条例》
吉安市人民代表大会常务委员会 · 索引公布日 2024-06-13，施行日 2024-06-13
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
-/

namespace LocalLaw.«江西省».«吉安市».«吉安市住宅物业管理条例»

/- 原文
第三条　将物业管理纳入城乡社区治理体系，鼓励符合条件的物业服务企业和业主委员会成立基层党组织，构建党建引领下的居（村）民委员会、业主委员会（物业管理委员会）、业主、物业服务企业等共同参与的治理机制。
-/

/- 设立基层党组织的鼓励条件。鼓励符合条件的物业服务企业和业主委员会成立基层党组织 -/
def article3Rule (eligible provider ownersCommittee : Bool) : Bool := eligible && (provider || ownersCommittee)
theorem article3Positive : article3Rule true false true = true := by decide
example : article3Rule true false true = true := by decide
example : article3Rule false true false = false := by decide

/- 原文
第十一条　物业服务区域内的下列部分属于业主共有：
（一）物业服务区域内除城镇公共道路以外的其他道路，除城镇公共绿地或者明示属于个人以外的其他绿地；
（二）共用部位，即房屋的基础、承重墙体、柱、梁、楼板、屋顶以及户外的墙面，门厅、楼梯间、电梯间、走廊通道、管道井等根据法律、法规、规章和房屋买卖合同，由单幢住宅内业主或者单幢住宅内业主及与之结构相连的非住宅业主共有的部位；
（三）共用设施设备，即电梯、天线、照明、消防设施、路灯、沟渠、池、湖、井、非经营性车场车库、公益性文体设施和共用设施设备使用的房屋等根据法律、法规、规章和房屋买卖合同，由住宅业主或者住宅业主及有关非住宅业主共有的附属设施设备；
（四）建设单位以房屋买卖合同或者其他书面形式承诺归全体业主共有的物业；
（五）其他不属于业主专有部分，也不属于市政公用部分或者其他权利人所有的场所及设施设备；
（六）法律、法规规定的其他共有部分。
-/

/- 道路绿地共有。物业服务区域内的道路排除城镇公共道路，绿地排除城镇公共绿地及明示个人所有的绿地 -/
def article11Rule (inside road publicRoad greenSpace publicGreenSpace designatedIndividual : Bool) : Bool := inside && ((road && !publicRoad) || (greenSpace && !publicGreenSpace && !designatedIndividual))
theorem article11Positive : article11Rule true false false true false false = true := by decide
example : article11Rule true false false true false false = true := by decide
example : article11Rule true false false true false true = false := by decide

/- 原文
第三十一条　前期住宅物业服务合同双方可以约定履约保证金，专项用于前期物业服务企业擅自退出后的临时接管以及影响居民正常生活的重大突发事件应急处置等情况。
-/

/- 履约保证金约定及列举用途。前期住宅物业服务合同双方可以约定履约保证金，用途包括擅自退出后的临时接管和法条所列重大突发事件应急处置 -/
def article31Rule (preliminaryContract mutualAgreement temporaryTakeover qualifyingEmergency : Bool) : Bool := preliminaryContract && mutualAgreement && (temporaryTakeover || qualifyingEmergency)
theorem article31Positive : article31Rule true true false true = true := by decide
example : article31Rule true true false true = true := by decide
example : article31Rule true false true false = false := by decide

/- 原文
第三十八条　物业服务企业一般提供下列基本服务项目：
（一）物业共用部位和共用设施设备的使用、管理和维护以及车位、车库、电梯、变配电房、视频监控系统、防雷装置、消防设施和器材的日常安全管理；
（二）公共绿地、林木以及绿化设施设备的养护、管理；
（三）公共卫生维护；
（四）进出人员和车辆登记、定期巡逻，以及管理视频监控装置等维护公共秩序、安全防范事项；
（五）车辆行驶和停放秩序的服务、管理；
（六）物业装饰装修管理，对物业使用纠纷进行调解；
（七）物业及其附属设施设备维修、更新、改造、检测、检验和养护费用的账务管理；
（八）物业服务、财务档案和物业档案的保管。
物业服务企业可以将前款规定的基本服务项目中的专项服务事项委托给专业性服务组织或者其他第三人。
电梯、消防、视频监控系统等涉及人身、财产安全以及其他有特定要求的设施设备，物业服务企业应当委托专业机构进行维修、养护。
-/

/- 专项服务委托。物业服务企业可将基本服务项目中的专项服务事项委托专业服务组织或其他第三人 -/
def article38Rule (specializedBasicService professionalOrganization otherThirdParty : Bool) : Bool := specializedBasicService && (professionalOrganization || otherThirdParty)
theorem article38Positive : article38Rule true false true = true := by decide
example : article38Rule true false true = true := by decide
example : article38Rule false true false = false := by decide

/- 原文
第五十七条　县（市、区）人民政府物业管理、城市管理、自然资源、发展改革、公安、人民防空、应急管理、消防救援、市场监管等部门，应当按照各自职责，加强物业服务区域内公共秩序、物业服务收费、房屋使用、治安秩序、消防、环境卫生、园林绿化等方面的监督管理，并由物业管理主管部门统一制作公示牌在物业服务区域内显著位置公布工作职责、举报投诉方式。
前款规定的部门应当及时受理业主和相关单位的投诉，依法对举报投诉的违法行为进行调查处理，并自收到举报、投诉之日起十五个工作日之内将调查或者处理结果答复举报、投诉人。
-/

/- 投诉举报结果答复期限。自收到举报投诉之日起十五个工作日之内答复举报投诉人 -/
def article57Rule (receivedComplaintOrReport responseToSubmitter : Bool) (workdays : Nat) : Bool := receivedComplaintOrReport && responseToSubmitter && workdays <= 15
theorem article57Positive : article57Rule true true 15 = true := by decide
example : article57Rule true true 15 = true := by decide
example : article57Rule true true 16 = false := by decide

/- 原文
第六十九条　本条例自2020年6月1日起施行。
-/

/- 施行日。以年月日编码判断是否达到原文所定2020年6月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article69Rule (date : Nat) : Bool := date >= 20200601
theorem article69Positive : article69Rule 20200601 = true := by decide
example : article69Rule 20200601 = true := by decide
example : article69Rule 20200531 = false := by decide

end LocalLaw.«江西省».«吉安市».«吉安市住宅物业管理条例»
