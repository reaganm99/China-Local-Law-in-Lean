import Std

/- 《乐山市扬尘污染防治条例》
乐山市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
-/

namespace LocalLaw.«四川省».«乐山市».«乐山市扬尘污染防治条例»

/- 原文
第五条　生态环境主管部门对扬尘污染防治实施统一监督管理。
城市管理行政执法、住房城乡建设、发展改革、经济信息化、教育、公安、财政、自然资源、交通运输、水行政、农业农村、商务、文化广电旅游、应急管理、市场监督管理、林业园林等有关部门在法律、法规规定和本级人民政府依法确定的职责范围内，协同做好扬尘污染防治监督管理工作。
-/

/- 扬尘污染防治行政监督。生态环境主管部门实行统一监督，其他有关部门在职责范围内协同。 -/
def art5Rule (relatedDepartment withinRemit : Bool) : Bool :=
  relatedDepartment && withinRemit

theorem relatedDepartmentCoordinatesWithinRemit (relatedDepartment withinRemit : Bool)
    (h : (relatedDepartment && withinRemit) = true) : art5Rule relatedDepartment withinRemit = true := by
  exact h

example : art5Rule true true = true := by decide
example : art5Rule true false = false := by decide

/- 原文
第十条　城镇建成区和其他人口集中地区，以及公路两侧一定范围等需要重点保护的区域内的房屋建筑、交通、水利等建设工程施工，应当采取下列措施防治扬尘污染：
（一）施工单位在施工工地公示扬尘污染防治措施、负责人、监督管理主管部门以及举报电话等信息；
（二）施工工地按照规范要求设置围墙或者硬质密闭围挡，并安装喷淋等防尘设施，围挡应当坚固、稳定、整洁、美观；
（三）对施工现场进出口通道、场内道路、材料存放区、加工区等场所地坪硬化，或者铺设其他功能相当的材料，并采取洒水、冲洗等防尘措施；对施工作业以外的其他裸露地面进行覆盖或者临时绿化；
（四）施工现场出入口设置车辆冲洗设施，出场前对车身及车轮进行清理；
（五）施工脚手架外侧设置符合标准的密目防尘网（布），拆除时采取洒水等防尘措施；
（六）土方施工、主体施工、总坪施工以及拆除、爆破、切割、钻孔、凿槽等易产生扬尘的作业，采取洒水或者喷淋等防尘措施；
（七）使用预拌混凝土、预拌砂浆等建筑材料；按照国家和省有关规定可以现场搅拌的，采取密闭搅拌方式，禁止现场露天搅拌；
（八）建筑土方、工程渣土、建筑垃圾及时清运；在场地内堆存的，采用密闭式防尘网遮盖；
（九）按照国家和省有关规定需要安装在线监测和视频监控设备的，应当安装并与有关部门联网；
（十）法律、法规规定的其他措施。
市、县级人民政府和乡（镇）人民政府、街道办事处应当参照前款规定，推动农村自建房等建设活动扬尘污染防治。
市、县级人民政府应当推动建造方式创新，推广装配式建筑和绿色建材，加强建设工程扬尘污染源头治理。
-/

/- 重点区域施工信息公示。重点保护区域建设工程的施工单位须公示防治措施、负责人、主管部门及举报电话。 -/
def art10Rule (coveredSite measuresPosted contactPosted authorityPosted hotlinePosted : Bool) : Bool :=
  coveredSite && !(measuresPosted && contactPosted && authorityPosted && hotlinePosted)

theorem requiredConstructionDisclosureMissing (coveredSite measuresPosted contactPosted authorityPosted hotlinePosted : Bool)
    (h : (coveredSite && !(measuresPosted && contactPosted && authorityPosted && hotlinePosted)) = true) : art10Rule coveredSite measuresPosted contactPosted authorityPosted hotlinePosted = true := by
  exact h

example : art10Rule true true true true false = true := by decide
example : art10Rule true true true true true = false := by decide

/- 原文
第十二条　在城镇建成区和其他人口集中地区进行房屋或者其他建（构）筑物拆除工程施工，除执行本条例第十条第二项、第四项、第五项、第六项、第八项规定外，还应当采取下列措施防治扬尘污染：
（一）对拟拆除物体先喷淋、后拆除，拆除过程中持续加压洒水或者喷淋，整理破碎构建和收储废料作业采取有效防尘措施；
（二）城市主要干道、景观地区、繁华区域的拆除工程，设置防护排架并外挂密目防尘网；
（三）未完全拆除或者需要停止拆除施工超过一个月的，使用防尘网围挡建（构）筑物；
（四）拆除工程已完工的，及时移交拆除工程委托人接管场地；不能及时移交的，拆除单位应当对裸露地面采取覆盖等防尘措施；
（五）法律、法规规定的其他措施。
-/

/- 适用区域拆除施工的场地移交。已完工拆除工程须及时移交；不能及时移交时拆除单位须采取裸地防尘措施。 -/
def art12Rule (coveredArea finished timelyHandoverPossible : Bool) : Bool :=
  coveredArea && finished && !timelyHandoverPossible

theorem completedDemolitionGroundProtectionRequired (coveredArea finished timelyHandoverPossible : Bool)
    (h : (coveredArea && finished && !timelyHandoverPossible) = true) : art12Rule coveredArea finished timelyHandoverPossible = true := by
  exact h

example : art12Rule true true false = true := by decide
example : art12Rule true true true = false := by decide

/- 原文
第十三条　在城镇建成区和其他人口集中地区进行建（构）筑物外部装饰装修工程施工，除执行本条例第十条第二项、第四项、第五项、第六项、第八项规定外，还应当设置立体防尘网（布）或者采取其他有效措施防治扬尘污染。
-/

/- 适用区域建构筑物外部装修附加防尘。城镇建成区及其他人口集中地区的外部装饰装修须设置立体防尘网或采取其他有效措施。 -/
def art13Rule (coveredExteriorWork netInstalled otherEffectiveMeasure : Bool) : Bool :=
  coveredExteriorWork && (netInstalled || otherEffectiveMeasure)

theorem exteriorDecorationSupplementaryProtectionMet (coveredExteriorWork netInstalled otherEffectiveMeasure : Bool)
    (h : (coveredExteriorWork && (netInstalled || otherEffectiveMeasure)) = true) : art13Rule coveredExteriorWork netInstalled otherEffectiveMeasure = true := by
  exact h

example : art13Rule true false true = true := by decide
example : art13Rule true false false = false := by decide

/- 原文
第十五条　城镇园林绿化施工和养护作业应当采取下列措施防治扬尘污染：
（一）种植土、弃土、余土以及其他作业物料及时清运；不能及时清运的，采取覆盖、洒水等防尘措施；
（二）栽植行道树时，所挖洞穴不能及时栽植的，对种植土和所挖树穴采取覆盖、洒水等防尘措施；
（三）道路两旁、中心隔离带、分车带进行绿化时，回填土边缘应当低于路沿石；
（四）法律、法规规定的其他措施。
-/

/- 城镇园林绿化作业物料管理。作业物料应及时清运；不能及时清运时应采取覆盖、洒水等防尘措施。 -/
def art15Rule (urbanLandscaping workMaterial promptRemovalPossible : Bool) : Bool :=
  urbanLandscaping && workMaterial && !promptRemovalPossible

theorem landscapingMaterialProtectionRequired (urbanLandscaping workMaterial promptRemovalPossible : Bool)
    (h : (urbanLandscaping && workMaterial && !promptRemovalPossible) = true) : art15Rule urbanLandscaping workMaterial promptRemovalPossible = true := by
  exact h

example : art15Rule true true false = true := by decide
example : art15Rule true true true = false := by decide

/- 原文
第十八条　贮存矿石、矿渣、砂石、水泥、煤炭、建筑垃圾、石灰等易产生扬尘的物料堆放场所应当采取下列措施防治扬尘污染：
（一）采用密闭方式贮存；不能密闭的，设置不低于堆放物高度的严密围挡，或者采取其他有效覆盖措施；
（二）装卸物料采取密闭或者喷淋等防尘措施；
（三）法律、法规规定的其他措施。
-/

/- 易产生扬尘物料堆场贮存。应密闭贮存；无法密闭时须设置高度达标的严密围挡或采取其他有效覆盖。 -/
def art18Rule (enclosurePossible enclosed tightBarrier heightSufficient otherEffectiveCover : Bool) : Bool :=
  enclosed || (!enclosurePossible && ((tightBarrier && heightSufficient) || otherEffectiveCover))

theorem dustyStorageProtectionMet (enclosurePossible enclosed tightBarrier heightSufficient otherEffectiveCover : Bool)
    (h : (enclosed || (!enclosurePossible && ((tightBarrier && heightSufficient) || otherEffectiveCover))) = true) : art18Rule enclosurePossible enclosed tightBarrier heightSufficient otherEffectiveCover = true := by
  exact h

example : art18Rule false false true true false = true := by decide
example : art18Rule false false true false false = false := by decide

/- 原文
第十九条　运输矿石、矿渣、煤炭、垃圾、渣土、砂石、土方、灰浆、水泥等散装、流体物料的车辆，应当采取下列措施防治扬尘污染：
（一）出场前对车身及车轮进行清理，车辆经除泥、冲洗干净后方可上路行驶，并保持车容整洁；
（二）上路行驶应当采取密闭、覆盖等措施，不得泄漏遗撒和违规倾倒；
（三）须经公安机关核定运输时间、运输路线的，按照核定的时间和路线行驶；
（四）法律、法规规定的其他措施。
市、县级人民政府应当建立建筑垃圾分类处理制度，加强建筑垃圾填埋消纳设施建设，保障处置安全，推进综合利用，防止污染环境。
市、县级人民政府应当推行建筑垃圾、工程渣土专业化运输，划定实行建筑垃圾、工程渣土专业化运输的区域。
-/

/- 散装及流体物料车辆核定要求。需要公安机关核定运输时间、路线的车辆，须同时按核定时段与路线行驶。 -/
def art19Rule (approvalRequired timeCompliant routeCompliant : Bool) : Bool :=
  approvalRequired && !(timeCompliant && routeCompliant)

theorem approvedTransportConditionsBreached (approvalRequired timeCompliant routeCompliant : Bool)
    (h : (approvalRequired && !(timeCompliant && routeCompliant)) = true) : art19Rule approvalRequired timeCompliant routeCompliant = true := by
  exact h

example : art19Rule true true false = true := by decide
example : art19Rule false true false = false := by decide

/- 原文
第三十四条　企业事业单位和其他生产经营者违反本条例规定，受到罚款处罚，被责令改正的，依法作出处罚决定的行政机关应当组织复查，发现其继续实施该违法行为的，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
-/

/- 原处罚机关按日连续处罚权限。受罚款罚且责令改正的生产经营主体，经原处罚机关复查发现继续实施违法的，可自改正命令次日起按原数额按日处罚。 -/
def art34Rule (coveredOperator fined correctionOrdered originalAuthority recheckContinued afterOrderDay : Bool) : Bool :=
  coveredOperator && fined && correctionOrdered && originalAuthority && recheckContinued && afterOrderDay

theorem dailyPenaltyAuthorized (coveredOperator fined correctionOrdered originalAuthority recheckContinued afterOrderDay : Bool)
    (h : (coveredOperator && fined && correctionOrdered && originalAuthority && recheckContinued && afterOrderDay) = true) : art34Rule coveredOperator fined correctionOrdered originalAuthority recheckContinued afterOrderDay = true := by
  exact h

example : art34Rule true true true true true true = true := by decide
example : art34Rule true true true true false true = false := by decide

/- 原文
第三十七条　本条例自2021年1月1日起施行。
-/

/- 施行日期。以公历年月日的顺序编码比较本条例施行日。 -/
def art37Rule (date : Nat) : Bool :=
  decide (20210101 ≤ date)

theorem ordinanceInForceFromEffectiveDate (date : Nat)
    (h : 20210101 ≤ date) : art37Rule date = true := by
  simp [art37Rule, h]

example : art37Rule 20210101 = true := by decide
example : art37Rule 20201231 = false := by decide

end LocalLaw.«四川省».«乐山市».«乐山市扬尘污染防治条例»
