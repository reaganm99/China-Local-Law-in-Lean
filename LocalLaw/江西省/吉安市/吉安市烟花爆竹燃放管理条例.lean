import Std

/- 《吉安市烟花爆竹燃放管理条例》
吉安市人民代表大会常务委员会 · 索引公布日 2020-12-22，施行日 2020-12-22
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd6113f162a6
-/

namespace LocalLaw.«江西省».«吉安市».«吉安市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放管理，减少大气污染，净化市容环境，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规规定，结合本市实际，制定本条例。
-/

/- 立法目的。大气污染减少与市容环境净化均为条文明列目的 -/
def article1Rule (purpose : Nat) : Bool := purpose == 0 || purpose == 1
theorem article1Positive : article1Rule 1 = true := by decide
example : article1Rule 1 = true := by decide
example : article1Rule 2 = false := by decide

/- 原文
第二条　本市行政区域内烟花爆竹燃放管理适用本条例。
-/

/- 地域范围。本市境内的燃放管理适用条例 -/
def article2Rule (inCity concernsManagement : Bool) : Bool := inCity && concernsManagement
theorem article2Positive : article2Rule true true = true := by decide
example : article2Rule true true = true := by decide
example : article2Rule false true = false := by decide

/- 原文
第三条　市、县（市）人民政府应当根据本辖区的实际情况依法合理确定禁止或者限制燃放烟花爆竹的区域、时段和种类，并向社会公布。
吉州区人民政府、青原区人民政府、井冈山经济技术开发区管委会、庐陵新区管委会应当根据本辖区的实际情况拟定禁止或者限制燃放烟花爆竹的区域、时段和种类，报市人民政府同意并公布。
-/

/- 辖区方案的报同意程序。所列区政府和管委会拟定的方案须报市政府同意并公布 -/
def article3Rule (cityApproved published : Bool) : Bool := cityApproved && published
theorem article3Positive : article3Rule true true = true := by decide
example : article3Rule true true = true := by decide
example : article3Rule false true = false := by decide

/- 原文
第四条　下列地点，任何时段禁止燃放烟花爆竹：
（一）机关办公场所；
（二）医疗机构、养老机构、儿童福利院、幼儿园、学校；
（三）商场、集贸市场、公园、室内公共娱乐场所等人员密集区域；
（四）车站、码头、机场等交通枢纽，高速公路、隧道、高架路、立交桥等交通设施以及铁路线路安全保护区；
（五）易燃易爆物品生产、经营、储存场所和输油（气）管线、输变电设施、通讯设施安全保护区；
（六）山林等重点防火区；
（七）文物保护单位；
（八）市、县（市、区）人民政府规定的禁止燃放烟花爆竹的其他地点。
前款规定禁止燃放烟花爆竹的地点，由市、县（市、区）人民政府设置警示标识。
-/

/- 警示标识职责。政府在本条所列禁止燃放地点设置警示标识 -/
def article4Rule (listedLocation governmentPlaced : Bool) : Bool := listedLocation && governmentPlaced
theorem article4Positive : article4Rule true true = true := by decide
example : article4Rule true true = true := by decide
example : article4Rule true false = false := by decide

/- 原文
第五条　在非禁止燃放烟花爆竹区域的公墓区，应当设置集中燃放的设施。
-/

/- 公墓区设施设置义务。公墓区不在禁止燃放区域内时触发集中设施设置义务 -/
def article5Rule (cemetery prohibitedArea : Bool) : Bool := cemetery && !prohibitedArea
theorem article5Positive : article5Rule true false = true := by decide
example : article5Rule true false = true := by decide
example : article5Rule true true = false := by decide

/- 原文
第六条　在非禁止燃放烟花爆竹的区域、地点和时段，不得以下列方式燃放烟花爆竹：
（一）在房屋楼道、走廊、阳台、窗台、楼顶燃放或者抛掷；
（二）向行人、车辆、建（构）筑物、公共绿地、地下管网等投掷；
（三）妨碍行人、影响道路交通安全；
（四）其他危害公共安全和人身、财产安全的方式。
-/

/- 管制适用前提。即使区域、地点和时段均非禁止，本条规定的方式仍受管制 -/
def article6Rule (areaAllowed placeAllowed timeAllowed restrictedManner : Bool) : Bool := areaAllowed && placeAllowed && timeAllowed && restrictedManner
theorem article6Positive : article6Rule true true true true = true := by decide
example : article6Rule true true true true = true := by decide
example : article6Rule true true true false = false := by decide

/- 原文
第七条　在重污染天气预警期间，本市行政区域全域禁止燃放烟花爆竹。
重污染天气预警信息由市人民政府按照规定程序向社会发布。
-/

/- 预警信息发布。预警信息须由市政府按规定程序向社会发布 -/
def article7Rule (cityGovernment requiredProcedure publicRelease : Bool) : Bool := cityGovernment && requiredProcedure && publicRelease
theorem article7Positive : article7Rule true true true = true := by decide
example : article7Rule true true true = true := by decide
example : article7Rule true false true = false := by decide

/- 原文
第九条　公安机关是烟花爆竹燃放管理工作的主管机关，负责烟花爆竹的公共安全管理，查处违法燃放烟花爆竹的行为。
应急管理部门是烟花爆竹生产销售管理工作的主管机关，负责烟花爆竹的安全生产经营监督管理。
生态环境、自然资源、住房和城乡建设、民政、城市管理、宣传、文化广电新闻出版旅游、教育体育等部门和供销社按照职责分工，共同做好烟花爆竹燃放监督管理工作。
-/

/- 部门职责分工。应急管理部门主管生产销售管理，公安机关主管燃放管理；编码0与1分别表示两组机关及其主管事项 -/
def article9Rule (agency task : Nat) : Bool := (agency == 0 && task == 0) || (agency == 1 && task == 1)
theorem article9Positive : article9Rule 1 1 = true := by decide
example : article9Rule 1 1 = true := by decide
example : article9Rule 1 0 = false := by decide

/- 原文
第十条　在禁止燃放烟花爆竹的区域、地点，禁止销售烟花爆竹。
本条例实施前，在禁止燃放烟花爆竹范围内已经核发、尚在有效期内的《烟花爆竹经营（零售）许可证》，由原发证部门在本条例实施后一个月内依法撤回，由此给已经取得许可销售烟花爆竹的经营者造成财产损失的，应当依法给予补偿。
-/

/- 零售许可撤回对象。实施前核发、仍有效且位于禁止燃放范围内的零售许可证属于撤回对象 -/
def article10Rule (issuedBefore valid inProhibitedArea : Bool) : Bool := issuedBefore && valid && inProhibitedArea
theorem article10Positive : article10Rule true true true = true := by decide
example : article10Rule true true true = true := by decide
example : article10Rule true false true = false := by decide

/- 原文
第十一条　因重大公共庆典等活动，需要举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当向市、县（市、区）公安机关提出申请，取得燃放许可证，按照燃放安全规程和作业方案进行燃放。
-/

/- 大型活动申请许可。适用本条的大型活动由主办单位向有权公安机关提出申请并取得许可证 -/
def article11Rule (organizerApplied appliedToPolice obtainedPermit : Bool) : Bool := organizerApplied && appliedToPolice && obtainedPermit
theorem article11Positive : article11Rule true true true = true := by decide
example : article11Rule true true true = true := by decide
example : article11Rule true true false = false := by decide

/- 原文
第十二条　广播、电视、报刊、网络等媒体应当开展烟花爆竹燃放管理和移风易俗的公益宣传，引导市民自觉遵守烟花爆竹燃放管理有关规定，对违法燃放烟花爆竹行为进行舆论监督。
-/

/- 媒体公益宣传。广播、电视、报刊、网络媒体承担所列公益宣传职责；按条文顺序编码0至3 -/
def article12Rule (mediaKind : Nat) : Bool := mediaKind < 4
theorem article12Positive : article12Rule 3 = true := by decide
example : article12Rule 3 = true := by decide
example : article12Rule 4 = false := by decide

/- 原文
第十三条　中小学校和未成年人监护人应当对未成年人进行依法、文明、安全燃放烟花爆竹的教育。
-/

/- 未成年人教育职责。中小学校和未成年人监护人承担面向未成年人的教育职责 -/
def article13Rule (school guardian minorAudience : Bool) : Bool := (school || guardian) && minorAudience
theorem article13Positive : article13Rule false true true = true := by decide
example : article13Rule false true true = true := by decide
example : article13Rule false true false = false := by decide

/- 原文
第十四条　行业主管部门应当对其管理服务对象开展的庆典、丧葬、祭祀等活动进行监督，告知不得违法燃放烟花爆竹的规定；对活动中违法燃放烟花爆竹的行为予以劝阻，不听劝阻的，及时向公安机关报告。
-/

/- 行业主管部门报告。活动中出现违法燃放且劝阻无效时，及时向公安机关报告 -/
def article14Rule (regulatedEvent violation warningIgnored : Bool) : Bool := regulatedEvent && violation && warningIgnored
theorem article14Positive : article14Rule true true true = true := by decide
example : article14Rule true true true = true := by decide
example : article14Rule true true false = false := by decide

/- 原文
第十五条　在禁止、限制燃放烟花爆竹区域和禁止燃放烟花爆竹地点提供婚庆、宴席等服务的经营者，应当在提供服务前告知服务对象不得违法燃放烟花爆竹的规定；对在其卫生责任区或者经营场所内违法燃放烟花爆竹的行为予以劝阻，不听劝阻的，及时向公安机关报告。
-/

/- 服务前告知。在规定区域或地点提供所列服务的经营者应当在提供服务前告知 -/
def article15Rule (coveredLocation coveredService informedBeforeService : Bool) : Bool := coveredLocation && coveredService && informedBeforeService
theorem article15Positive : article15Rule true true true = true := by decide
example : article15Rule true true true = true := by decide
example : article15Rule true true false = false := by decide

/- 原文
第十六条　在禁止、限制燃放烟花爆竹区域和禁止燃放烟花爆竹地点内的物业服务企业，应当书面告知服务对象不得违法燃放烟花爆竹的规定；对在其服务区域内违法燃放烟花爆竹的行为予以劝阻，不听劝阻的，及时向公安机关报告。
-/

/- 物业书面告知。规定区域或地点内的物业服务企业须书面告知服务对象 -/
def article16Rule (coveredLocation propertyProvider informedInWriting : Bool) : Bool := coveredLocation && propertyProvider && informedInWriting
theorem article16Positive : article16Rule true true true = true := by decide
example : article16Rule true true true = true := by decide
example : article16Rule true true false = false := by decide

/- 原文
第十八条　违反本条例规定，在禁止燃放烟花爆竹的区域、地点和时段燃放烟花爆竹的，由公安机关责令停止燃放，处二百元以上五百元以下罚款。
违反本条例第六条规定，在非禁止燃放烟花爆竹的区域、地点和时段，以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处二百元以上五百元以下罚款。
违反本条例第七条规定，在重污染天气预警期间燃放烟花爆竹的，由公安机关责令停止燃放，处五百元罚款。
-/

/- 处罚金额。在禁燃区域地点时段或以本条规定的危害方式燃放的罚款范围为200至500元，违反第七条为500元 -/
def article18Rule (warningViolation : Bool) (yuan : Nat) : Bool := if warningViolation then yuan == 500 else 200 <= yuan && yuan <= 500
theorem article18Positive : article18Rule true 500 = true := by decide
example : article18Rule true 500 = true := by decide
example : article18Rule true 499 = false := by decide

/- 原文
第二十条　违反本条例第十五条规定，在禁止、限制燃放烟花爆竹区域和禁止燃放烟花爆竹地点提供婚庆、宴席等服务的经营者，未履行提前告知、劝阻或者报告义务，并在其卫生责任区或者经营场所内发生违法燃放烟花爆竹行为的，由公安机关处二百元以上一千元以下罚款。
违反本条例第十六条规定，在禁止、限制燃放烟花爆竹区域和禁止燃放烟花爆竹地点内的物业服务企业，未履行书面告知、劝阻或者报告义务，并在其服务区域内发生违法燃放烟花爆竹行为的，由公安机关处二百元以上一千元以下罚款。
-/

/- 经营者和物业服务企业罚款条件。主体及发生地点符合本条范围，且有违法燃放并未履行相应义务，罚款200至1000元 -/
def article20Rule (coveredProvider coveredLocation violation dutyOmitted : Bool) (yuan : Nat) : Bool := coveredProvider && coveredLocation && violation && dutyOmitted && (200 <= yuan && yuan <= 1000)
theorem article20Positive : article20Rule true true true true 1000 = true := by decide
example : article20Rule true true true true 1000 = true := by decide
example : article20Rule true true true false 1000 = false := by decide

/- 原文
第二十四条　行政管理部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法依规给予问责处理；构成犯罪的，依法追究刑事责任：
（一）对非法经营和违法燃放烟花爆竹的行为不依法查处的；
（二）对不符合法定条件的烟花爆竹经营、燃放申请予以许可的；
（三）对举报人的举报不受理、不及时调查处理的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
-/

/- 直接责任人员问责。对直接责任人员，违反规定且存在未依法查处或不及时处理举报等列举行为时触发问责 -/
def article24Rule (directlyResponsible violatesRegulation listedConduct : Bool) : Bool := directlyResponsible && violatesRegulation && listedConduct
theorem article24Positive : article24Rule true true true = true := by decide
example : article24Rule true true true = true := by decide
example : article24Rule false true true = false := by decide

/- 原文
第二十五条　本条例自2019年1月1日起施行。
-/

/- 施行日。以年月日编码判断是否达到原文所定2019年1月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article25Rule (date : Nat) : Bool := date >= 20190101
theorem article25Positive : article25Rule 20190101 = true := by decide
example : article25Rule 20190101 = true := by decide
example : article25Rule 20181231 = false := by decide

end LocalLaw.«江西省».«吉安市».«吉安市烟花爆竹燃放管理条例»
