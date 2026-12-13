import Std

/- 《肇庆市城市市容和环境卫生管理条例》
肇庆市人民代表大会常务委员会 · 索引公布日 2022-10-08，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
-/

namespace LocalLaw.«广东省».«肇庆市».«肇庆市城市市容和环境卫生管理条例»

/- 原文
第三条　市容和环境卫生工作，实行统一领导、分级负责、专业服务、公众参与、社会监督的原则。
-/

/- 组织管理原则中的公众参与和社会监督。市容和环境卫生工作实行公众参与、社会监督。 -/
def meetsPublicParticipationPrinciples (allowsPublicParticipation allowsSocialOversight : Bool) : Bool :=
  allowsPublicParticipation && allowsSocialOversight
theorem participationPrinciplesIncludeOversight (allowsPublicParticipation allowsSocialOversight : Bool) (h : meetsPublicParticipationPrinciples allowsPublicParticipation allowsSocialOversight = true) : allowsSocialOversight = true := by
  cases allowsPublicParticipation <;> cases allowsSocialOversight <;> simp_all [meetsPublicParticipationPrinciples]
example : meetsPublicParticipationPrinciples true true = true := by decide
example : meetsPublicParticipationPrinciples true false = false := by decide

/- 原文
第五条　市人民政府市容环境卫生行政主管部门负责全市市容和环境卫生管理工作。其主要职责是：
（一）组织实施有关市容和环境卫生方面的法律、法规和政策；
（二）对市容和环境卫生工作进行指导、监督、考核；
（三）组织编制市容和环境卫生专项规划；
（四）运用现代信息技术，推进城市运行服务管理平台建设，提高科学化、精细化、智能化管理水平。
县（市、区）人民政府市容环境卫生行政主管部门负责本辖区内的市容和环境卫生管理工作。
发展和改革、公安、财政、自然资源、交通运输、住房和城乡建设、卫生健康、生态环境、商务、市场监督管理等部门按照各自职责，共同做好有关市容和环境卫生管理工作。 
-/

/- 市级主管部门的指导、监督和考核职责。将监督和考核合为一个输入，检验市级主管部门是否完成该项指导、监督和考核职责。 -/
def performsGuidanceDuty (givesGuidance supervisesAndEvaluates : Bool) : Bool :=
  givesGuidance && supervisesAndEvaluates
theorem guidanceDutyIncludesSupervision (givesGuidance supervisesAndEvaluates : Bool) (h : performsGuidanceDuty givesGuidance supervisesAndEvaluates = true) : supervisesAndEvaluates = true := by
  cases givesGuidance <;> cases supervisesAndEvaluates <;> simp_all [performsGuidanceDuty]
example : performsGuidanceDuty true true = true := by decide
example : performsGuidanceDuty true false = false := by decide

/- 原文
第十二条　实行物业管理的区域，物业服务人为市容和环境卫生责任人；物业服务合同对市容和环境卫生责任人另有约定的，从其约定。
未实行物业管理的区域，市容和环境卫生责任人按照下列规定确定并公布：
（一）城市道路、公路、铁路沿线、桥梁、隧道、人行过街通道（桥）、轨道交通车站、机场、港口、码头、火车站、长途客运站、公交场站等场所，责任人为经营管理单位；
（二）公园、广场、旅游景点，责任人为经营管理单位；
（三）国家机关、部队、企事业单位、社会团体及其他组织的办公场所，责任人为本单位；
（四）临街店铺、临街办公场所，责任人为店铺经营者、办公场所使用者；
（五）建设项目的施工现场，责任人为施工单位；待建地块，责任人为产权人或者管理单位；
（六）集贸市场、临时疏导区（点）、商场、展览展销、宾馆、餐饮服务、文体、娱乐场馆等经营场所，责任人为经营管理单位；
（七）公共厕所、垃圾中转站及其他环境卫生设施，责任人为管理单位； 
（八）公共候车亭、广告等户外设施，责任人为所有权人或者经营管理单位；
（九）电力、照明、供气、供水、排水、通信等公共设施，责任人为经营管理单位；
（十）城市范围内的河道、湖泊等水域及沿岸管理范围，责任人为管理单位；
按照前款规定不能确定市容和环境卫生责任区的责任人的，由所在地县（市、区）人民政府市容环境卫生行政主管部门确定；跨县（市、区）行政区域的，由市人民政府市容环境卫生行政主管部门确定。
-/

/- 物业管理区域的合同约定优先。在实行物业管理的区域，有另行约定时选取合同约定责任人，否则选取物业服务人。 -/
def isDesignatedPropertyParty (manager candidate : Nat) (contractParty : Option Nat) : Bool :=
  candidate == contractParty.getD manager
theorem contractDesignationTakesPrecedence (manager candidate : Nat) (contractParty : Option Nat) (agreed : Nat) (h : contractParty = some agreed) (selected : isDesignatedPropertyParty manager candidate contractParty = true) : candidate = agreed := by
  simpa [isDesignatedPropertyParty, h] using selected
example : isDesignatedPropertyParty 1 2 (some 2) = true := by decide
example : isDesignatedPropertyParty 1 1 (some 2) = false := by decide

/- 原文
第十九条　城市道路应当保持完好，出现损坏的，城市道路维护管理单位应当及时组织修复。
因工程建设需要挖掘城市道路的，应当事先征得县（市、区）人民政府市政工程行政主管部门的同意；影响交通安全的，还应当征得县（市、区）公安机关交通管理部门的同意。
城市道路挖掘实行季度统筹管理和全过程信息公示。县（市、区）人民政府市政工程行政主管部门、公安机关交通管理部门在办理因工程建设需要挖掘城市道路的事项时，应当加强统筹协调，按季度安排需要在同一路段进行施工的多个施工主体集中施工，并提前将施工路段、时长、交通疏导方案等信息提前向社会公布。施工单位应当按照计划规定的时间段进行施工。除需要紧急抢修外，不得在计划外擅自挖掘城市道路。
经依法同意挖掘城市道路的，应当在施工现场设置明显标志和安全防围设施。施工作业完毕，应当迅速清除道路上的障碍物，消除安全隐患，经市政工程行政主管部门和公安机关交通管理部门验收合格，符合通行要求后，方可恢复通行。
-/

/- 影响交通安全的工程建设挖掘审批。工程建设挖掘城市道路且影响交通安全时，须取得市政工程主管部门和公安机关交通管理部门同意。 -/
def hasRequiredExcavationConsent (municipalConsent trafficConsent : Bool) : Bool :=
  municipalConsent && trafficConsent
theorem trafficAffectingExcavationNeedsTrafficConsent (municipalConsent trafficConsent : Bool) (h : hasRequiredExcavationConsent municipalConsent trafficConsent = true) : trafficConsent = true := by
  cases municipalConsent <;> cases trafficConsent <;> simp_all [hasRequiredExcavationConsent]
example : hasRequiredExcavationConsent true true = true := by decide
example : hasRequiredExcavationConsent true false = false := by decide

/- 原文
第四十一条　违反市容管理的行为，按下列规定予以处罚：
（一）违反本条例第十七条第三款规定，临街建（构）筑物设置或者安装设施不符合城市容貌标准，影响市容市貌的，责令有关单位和个人限期改造或者拆除；逾期未改造或者未拆除的，经县级以上人民政府批准，由市、县（市、区）人民政府市容环境卫生行政主管部门组织强制拆除，并可处五百元以上五千元以下罚款；违反第四款规定，临街建（构）筑物的阳台、窗外吊挂或者堆放有碍市容物品的，责令限期改正、采取补救措施，可以并处警告或者二百元以上二千元以下罚款。
（二）违反本条例第十八条规定，在城市道路两侧和广场周围的店铺超门窗、外墙占用户外场地进行室外生产、施工、作业、经营、展示、宣传等活动，责令改正；拒不改正的，处二百元以上二千元以下罚款。
（三）违反本条例第二十条第二款规定，对城市道路上的井盖、沟盖未及时更换、修复、补缺、正位的，责令限期改正，可以处二万元以下罚款，造成损失的，应当依法承担赔偿责任。
（四）违反本条例第二十二条第（二）项规定，攀、折、钉、拴树木，采摘花草，践踏地被，丢弃废弃物的，处一百元以上五百元以下罚款；违反第（一）项、第（四）项、第（五）项规定，倾倒、排放有毒有害物质，堆放、焚烧物料，以树承重、就树搭建，采石取土、建坟的，处五百元以上一千元以下罚款；违反第（三）项规定，损坏绿化进行商业、娱乐活动的，对组织者处二千元以上五千元以下罚款；以上违法行为造成损失的，由责任单位和责任人承担赔偿责任；应当给予治安管理处罚的，由公安机关给予处罚；构成犯罪的，依法追究刑事责任。
（五）违反本条例第二十三条第一款规定，未按规定设置户外广告设施和招牌，不符合城市容貌标准的，责令有关单位和个人限期改造或者拆除；逾期未改造或者未拆除的，经县级以上人民政府批准，由市、县（市、区）人民政府市容环境卫生行政主管部门组织强制拆除，可以处五百元以上五千元以下罚款；违反第二款规定，未按规定进行日常维护保养，影响市容市貌的，责令限期改正；逾期未改正的，处二百元以上二千元以下罚款。
（六）违反本条例第二十五条第一款、第二款规定，在建（构）筑物、设施及树木涂写、刻画的，擅自在建（构）筑物、设施上张挂、张贴宣传品的，责令限期改正、采取补救措施，可以并处警告，一百元以上一千元以下罚款。
（七）违反本条例第二十六条第三款规定，在城市道路和其他公共区域设置障碍物，妨碍他人停车的，责令限期改正，逾期不改正的，处警告或者二百元以上一千元以下罚款。
（八）违反本条例第二十八条规定，未将相关信息准确、完整、实时接入共享交通工具监管平台的，责令限期改正，逾期不改正的，处五千元以上五万元以下罚款；未按规定时限整理违规停放车辆，未及时回收故障、破损车辆的，责令改正，按每一车辆五十元予以处罚。共享交通工具违规停放已经或者即将危害交通安全，符合《中华人民共和国行政强制法》规定的代履行情形的，市容环境卫生行政主管部门或者公安机关交通管理部门可以依法实施代履行，或者委托无利害关系的第三人实施代履行。委托第三人代履行的，所需费用按照成本合理确定并由运营企业承担。
（九）违反本条例第二十九条第一款规定，擅自在城市街道两侧和公共场地堆放物料，搭建建（构）筑物或者其他设施，影响市容的，责令停止违法行为，限期清理、拆除或者采取其他补救措施，逾期未清理、拆除的，经县级以上人民政府批准，由市、县（市、区）人民政府市容环境卫生行政主管部门组织强制拆除，并可以处五千元以上二万元以下罚款。违反第二款规定，经批准临时占用街道两侧和公共场地，在建设或者活动结束后没有在规定期限拆除、清理临时设置的设施和产生的废弃物的，可以处五百元以上二千元以下罚款。违反第三款规定，擅自占用城市道路、桥梁、人行天桥、地下通道等公共场所摆摊设点、兜售物品，影响市容的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
-/

/- 超门窗、外墙占用户外场地且拒不改正的罚款幅度。该分支的罚款为二百元以上二千元以下，包含两个端点。 -/
def inOutdoorOccupationFineRange (yuan : Nat) : Bool :=
  decide (200 ≤ yuan ∧ yuan ≤ 2000)
theorem outdoorOccupationFineHasUpperBound (yuan : Nat) (h : inOutdoorOccupationFineRange yuan = true) : yuan ≤ 2000 := by
  exact (of_decide_eq_true h).2
example : inOutdoorOccupationFineRange 2000 = true := by decide
example : inOutdoorOccupationFineRange 2001 = false := by decide

end LocalLaw.«广东省».«肇庆市».«肇庆市城市市容和环境卫生管理条例»
