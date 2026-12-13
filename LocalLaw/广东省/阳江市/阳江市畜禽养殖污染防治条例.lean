import Std

/- 《阳江市畜禽养殖污染防治条例》
阳江市人民代表大会常务委员会 · 索引公布日 2025-10-28，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
-/

namespace LocalLaw.«广东省».«阳江市».«阳江市畜禽养殖污染防治条例»

/- 原文
第十三条　生态环境主管部门根据畜禽养殖场、养殖专业户、养殖散户污染物产生量、排放量、对环境的影响程度等因素，按照《固定污染源排污许可分类管理名录》实行排污许可重点管理和登记管理。
对设有污水排放口的畜禽养殖场实行排污许可重点管理。对无污水排放口的畜禽养殖场，设有污水排放口的养殖专业户、养殖散户，实行排污登记管理。
-/

/- 第二款所列排污管理类型。有排放口的养殖场实行重点管理，无排放口的养殖场及有排放口的专业户或散户实行登记管理。 -/
inductive PermitManagement where
  | priority
  | registration
  deriving DecidableEq

def listedManagement (farm outlet : Bool) : Option PermitManagement :=
  match farm, outlet with
  | true, true => some .priority
  | true, false | false, true => some .registration
  | false, false => none

theorem farmOutletNeedsPriority : listedManagement true true = some .priority := rfl

example : listedManagement false true = some .registration := by decide
example : listedManagement true false ≠ some .priority := by decide

/- 原文
第十六条　畜禽养殖场、养殖专业户和养殖散户应当及时对畜禽食物残渣、粪便、污水等日常废弃物进行收集、贮存、清运和无害化处理，并符合环境保护、动物防疫的相关技术要求。
-/

/- 日常废弃物管理环节。收集、贮存、清运、无害化处理均应及时完成。 -/
def timelyWasteManagement (collection storage removal treatment : Bool) : Bool :=
  collection && storage && removal && treatment

theorem timelyRemovalRequired (collection storage treatment : Bool) :
    timelyWasteManagement collection storage false treatment = false := by
  cases collection <;> cases storage <;> cases treatment <;> decide

example : timelyWasteManagement true true true true = true := by decide
example : timelyWasteManagement true false true true = false := by decide

/- 原文
第十七条　市、县（市、区）人民政府建立病死畜禽和病害畜禽产品无害化处理运行机制，加强监管，推动建设无害化处理场。农业农村主管部门负责对病死畜禽和病害畜禽产品无害化处理工作的指导和监督管理。
畜禽养殖场、养殖专业户和养殖散户应当按照国家有关规定对染疫畜禽及其排泄物、染疫畜禽产品，运载工具中的畜禽排泄物以及垫料、包装物、容器等被污染的物品进行处理，不得随意处置。
畜禽养殖场、养殖专业户和养殖散户应当按照国家有关规定做好病死畜禽、病害畜禽产品的无害化处理，或者委托畜禽和畜禽产品无害化处理场所处理，不得随意弃置病死畜禽和病害畜禽产品。
在江河、湖泊、水库等水域发现的畜禽尸体，由所在地县级人民政府组织收集、处理并溯源；在陆域公共场所发现的畜禽尸体，由所在地镇人民政府、街道办事处组织收集、处理并溯源。
-/

/- 第四款属地组织职责。水域发现归所在地县级政府组织，陆域公共场所发现归所在地镇政府或街道办组织。 -/
inductive DiscoverySite where
  | waters
  | publicLand

inductive OrganizingAuthority where
  | county
  | townOrStreet
  deriving DecidableEq

def organizingAuthority : DiscoverySite → OrganizingAuthority
  | .waters => .county
  | .publicLand => .townOrStreet

theorem waterAssignedToCounty : organizingAuthority .waters = .county := rfl

example : organizingAuthority .publicLand = .townOrStreet := by decide
example : organizingAuthority .waters ≠ .townOrStreet := by decide

/- 原文
第十八条　畜禽养殖废弃物应当经无害化处理后进行资源化利用。
畜禽养殖场、养殖专业户和养殖散户可以自行配套耕地、林地等对畜禽养殖废弃物就近就地进行消纳利用，或者通过与养殖、种植经营组织和个人签订消纳协议进行消纳利用。消纳利用畜禽养殖废弃物，不得超过农业农村主管部门会同生态环境主管部门按照当地土地消纳能力等因素确定并公布的具体消纳配置参数，应当消除可能引起环境污染或者疫病传播的有毒有害物质，并按照有关规定建设储存、输送、浇灌等配套设施设备，保证其正常运行。
鼓励和支持采取种植和养殖相结合的方式，就地就近消纳利用畜禽养殖废弃物。鼓励和支持采取粪肥还田、制取沼气、制造有机肥等方法，对畜禽养殖废弃物进行综合利用。
利用畜禽养殖粪污进行鱼塘水产养殖的，应当防止畜禽养殖粪污未经处理直接进入鱼塘，并按照鱼塘承载力确定粪污施用量，不得污染鱼塘及周边水域环境。
-/

/- 第二款公布的消纳配置参数上限。消纳利用不得超过依法确定并公布的配置参数。 -/
def withinPublishedLimit (amount limit : Nat) : Bool :=
  decide (amount ≤ limit)

theorem excessFailsPublishedLimit (amount limit : Nat) (excess : limit < amount) :
    withinPublishedLimit amount limit = false := by
  unfold withinPublishedLimit
  exact decide_eq_false (Nat.not_le_of_lt excess)

example : withinPublishedLimit 10 10 = true := by decide
example : withinPublishedLimit 11 10 = false := by decide

end LocalLaw.«广东省».«阳江市».«阳江市畜禽养殖污染防治条例»
