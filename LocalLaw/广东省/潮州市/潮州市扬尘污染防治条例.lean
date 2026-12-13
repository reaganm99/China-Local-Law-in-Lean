import Std

/- 《潮州市扬尘污染防治条例》
潮州市人民代表大会常务委员会 · 索引公布日 2018-12-27，施行日 2019-01-15
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
-/

namespace LocalLaw.«广东省».«潮州市».«潮州市扬尘污染防治条例»

/- 原文
第三条　扬尘污染防治工作坚持政府主导、公众参与、预防为主、防治结合、综合治理的原则。
-/

/- 扬尘污染防治原则。以条文列出的五项原则作为完整性检查。 -/
def article3Check (governmentLeadership publicParticipation preventionFirst preventionWithControl integratedGovernance : Bool) : Bool :=
  governmentLeadership && publicParticipation && preventionFirst && preventionWithControl && integratedGovernance

theorem dustControlPrinciplesIncludeGovernmentLeadership publicParticipation preventionFirst preventionWithControl integratedGovernance :
    article3Check false publicParticipation preventionFirst preventionWithControl integratedGovernance = false := rfl

example : article3Check true true true true true = true := rfl
example : article3Check false true true true true = false := rfl

/- 原文
第十条　建设工程施工应当符合下列扬尘污染防治要求：
（一）将扬尘污染防治措施、负责人、扬尘监督管理主管部门、举报方式与途径等信息张贴在施工围挡外围，接受社会监督。
（二）在施工现场配备扬尘污染防治管理人员，按日做好包括覆盖面积、出入洗车次数及持续时间、洒水次数及持续时间等内容的扬尘污染防治措施实施情况记录。
（三）施工工地周围按照规范要求设置连续硬质密闭围挡或者围墙，围挡或者围墙底部应当设置不低于三十厘米的硬质防溢座。需要拆除围挡、围墙及防溢座的，应当采取洒水、喷雾等有效措施防治扬尘污染。
（四）施工工地出入口内侧应当设置车辆冲洗设施，驶离工地的机动车应当冲洗干净，保持施工工地出入口通道清洁，不得有泥浆、泥土和建筑垃圾。
（五）施工工地内作业的裸露地面应当采取洒水、喷洒抑尘剂等措施；暂时不能开工的建设用地，土地使用权人应当对裸露地面进行覆盖、铺装；超过三个月的，应当进行绿化。
（六）施工工地的出入口、材料堆放和加工区、生活区、主干道等区域应当采用混凝土硬底化、铺设礁渣、砾石或者其他功能相当的材料，并辅以洒水、喷洒抑尘剂和设置自动喷淋、喷雾系统等措施，防止扬尘。
（七）施工工地内的散装物料、建筑土方、建筑垃圾和渣土应当及时清运；需要临时存放在施工工地的，应当集中堆放在围挡内，全部覆盖防尘网（布），或者辅以定期洒水、喷洒抑尘剂等措施。
（八）土石方、地下工程、拆除、爆破等易产生扬尘的工程作业时，应当采取洒水抑尘和湿法施工等措施，防止扬尘；施工作业产生泥浆的，应当设置泥浆池、泥浆沟，确保泥浆不溢流。
（九）在施工工地使用袋装水泥或现场搅拌混凝土的，应当采取封闭、降尘等有效的扬尘污染防治措施。
（十）建筑施工脚手架外侧应当设置符合标准的密目防尘网（布）等有效扬尘污染防治设施，拆除时应当采取洒水、喷雾等防尘措施。
-/

/- 第一、二项施工信息和记录义务。施工围挡外围张贴规定信息，现场配备扬尘管理人员并逐日记录措施实施情况。 -/
def article10Check (requiredInformationPostedOutsideBarrier dustControlPersonnelAssigned dailyImplementationRecordsKept : Bool) : Bool :=
  requiredInformationPostedOutsideBarrier && dustControlPersonnelAssigned && dailyImplementationRecordsKept

theorem constructionRecordsNeedPublicPosting dustControlPersonnelAssigned dailyImplementationRecordsKept :
    article10Check false dustControlPersonnelAssigned dailyImplementationRecordsKept = false := rfl

example : article10Check true true true = true := rfl
example : article10Check false true true = false := rfl

/- 原文
第十三条　运输砂石、水泥、煤炭、渣土、泥浆、瓷泥等散装、流体物料的车辆，应当采取密闭或者其他措施防治物料遗撒造成扬尘污染，并按照公安机关交通管理部门规定的路线和通行时间行驶。
-/

/- 散装或流体物料运输。此类车辆须防止物料遗撒，并遵守规定路线及通行时间。 -/
def article13Check (spillagePrevention designatedRoute designatedTravelTime : Bool) : Bool :=
  spillagePrevention && designatedRoute && designatedTravelTime

theorem bulkTransportRequiresSpillagePrevention designatedRoute designatedTravelTime :
    article13Check false designatedRoute designatedTravelTime = false := rfl

example : article13Check true true true = true := rfl
example : article13Check false true true = false := rfl

/- 原文
第十七条　城市建成区内的裸露土地，按照下列规定确定责任人进行绿化，不具备绿化条件的，应当实施覆盖或者硬化：
（一）单位范围内的，由所在单位负责；
（二）居住区内的，由物业服务企业负责；没有物业服务企业的，由其管理单位或者所在地镇人民政府、街道办事处负责；
（三）市政道路、公共绿地、河道范围内的，由产权管理单位负责；
（四）储备土地的，由土地储备管理机构负责；
（五）空闲土地的，由土地使用权人负责；
（六）其他区域的，由所在地镇人民政府、街道办事处负责。
-/

/- 建成区裸露土地的绿化及替代措施。有绿化条件时应绿化，否则应覆盖或硬化。 -/
def article17SurfaceComplies (canGreen greened covered hardened : Bool) : Bool :=
  if canGreen then greened else covered || hardened

theorem hardeningQualifiesWhereGreeningInfeasible (greened covered : Bool) :
    article17SurfaceComplies false greened covered true = true := by
  cases covered <;> rfl

example : article17SurfaceComplies false false true false = true := rfl
example : article17SurfaceComplies true false true true = false := rfl

/- 原文
第二十六条　市、县（区）人民政府应当将扬尘污染应急措施纳入重污染天气应急预案。在空气受到严重污染，发生或可能发生危害人体健康和安全的紧急情况时，市人民政府应当向社会发布重污染天气预警信息，并依据重污染天气的预警等级启动应急预案。根据应急需要，市人民政府可以采取责令有关企业停产或者限产、限制部分机动车行驶、禁止燃放烟花爆竹、停止工地土石方作业和建（构）筑物拆除施工、停止露天烧烤、停止幼儿园和学校组织的户外活动、组织开展人工影响天气作业等应急措施。
-/

/- 市政府发布预警并启动预案的触发条件。空气严重污染且发生或可能发生危害人体健康和安全的紧急情况时，市政府发布预警并按预警等级启动预案。 -/
def article26Check (severeAirPollution healthSafetyEmergencyActualOrPossible : Bool) : Bool :=
  severeAirPollution && healthSafetyEmergencyActualOrPossible

theorem municipalWarningRequiresSeverePollution healthSafetyEmergencyActualOrPossible :
    article26Check false healthSafetyEmergencyActualOrPossible = false := rfl

example : article26Check true true = true := rfl
example : article26Check false true = false := rfl

end LocalLaw.«广东省».«潮州市».«潮州市扬尘污染防治条例»
