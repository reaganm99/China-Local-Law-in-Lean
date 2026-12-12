import Std

/- 《金华市轨道交通运营管理条例》
金华市人民代表大会常务委员会 · 索引公布日 2021-08-24，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
-/

namespace LocalLaw.«浙江省».«金华市».«金华市轨道交通运营管理条例»

/- 原文
第十三条　轨道交通运营单位应当履行下列义务，为乘客提供良好的乘车环境：
（一）建立公共卫生管理制度，落实卫生管理、疫情防控和污染防治等措施，保持车站和车厢整洁、卫生；
（二）合理设置自动售票设施和人工售票窗口，规范提供售（检）票服务；
（三）保持售票、检票、电梯、车辆、通风、照明等设施完好；
（四）保持出入口、通道畅通，无障碍设施完好；
（五）在车站配备自动体外除颤器、医疗急救箱等必要的救护设备，在列车上配备急救箱、急救包等必要的救护设备；
（六）合理配置车站卫生间和母婴设施；
（七）为老、弱、病、残、孕和携带婴幼儿的乘客提供便利服务，并在列车内设置专座；
（八）维护车站秩序，安排工作人员巡查，及时制止违法、违规行为；
（九）使用轨道交通安全监控设备时有效保护乘客隐私；
（十）法律、法规规定的其他义务。
-/

/- 第二项与第四项所列的场站服务要求。核对合理设置自动售票设施、人工售票窗口、规范提供售检票服务、出入口与通道畅通、无障碍设施完好 -/
def stationTicketingAndAccess
    (machines windows ticketService entrances passages accessibleFacilities : Bool) : Bool :=
  machines && windows && ticketService && entrances && passages && accessibleFacilities

theorem ticketingAndAccessRequireWindowAndAccessibility
    (machines windows ticketService entrances passages accessibleFacilities : Bool)
    (h : stationTicketingAndAccess machines windows ticketService entrances passages
      accessibleFacilities = true) :
    windows = true ∧ accessibleFacilities = true := by
  simp [stationTicketingAndAccess] at h
  exact ⟨h.1.1.1.1.2, h.2⟩

example : stationTicketingAndAccess true true true true true true = true := by decide
example : stationTicketingAndAccess true false true true true true = false := by decide
example : stationTicketingAndAccess true true true true false true = false := by decide

/- 原文
第十九条　在车站、列车车厢和其他轨道交通设施内，禁止下列影响或者可能影响轨道交通公共秩序、公共场所容貌和公共环境卫生的行为：
（一）擅自在车站内摆摊设点；
（二）擅自在车站或者列车内兜售或者派发物品、报纸、广告、宣传品等；
（三）在车站或者列车车厢内随地吐痰、便溺、吐口香糖，乱扔果皮（核）、纸屑、包装物等废弃物；
（四）在车站、列车或者其他轨道交通设施上任意涂写、刻画、张贴、悬挂物品等；
（五）在车站或者列车内躺卧、乞讨、卖艺等；
（六）在车站或者列车内使用滑板、溜冰鞋、平衡车等；
（七）其他影响或者可能影响轨道交通公共秩序、公共场所容貌、公共环境卫生的行为。
-/

/- 第一项与第二项。车站内擅自摆摊设点，以及车站或者列车内擅自兜售或者派发所列物品，属于所选两项禁止行为 -/
inductive FacilityLocation where
  | station | train | other
  deriving DecidableEq

def prohibitedTrading (location : FacilityLocation)
    (authorized stall saleOrDistribution : Bool) : Prop :=
  authorized = false ∧
    ((location = .station ∧ stall = true) ∨
      ((location = .station ∨ location = .train) ∧ saleOrDistribution = true))

theorem trainProhibitionRequiresUnauthorizedDistributionOrSale
    (authorized stall saleOrDistribution : Bool)
    (h : prohibitedTrading .train authorized stall saleOrDistribution) :
    authorized = false ∧ saleOrDistribution = true := by
  simpa [prohibitedTrading] using h

example : prohibitedTrading .station false true false := by unfold prohibitedTrading; decide
example : ¬ prohibitedTrading .train false true false := by unfold prohibitedTrading; decide
example : ¬ prohibitedTrading .station true false true := by unfold prohibitedTrading; decide

end LocalLaw.«浙江省».«金华市».«金华市轨道交通运营管理条例»
