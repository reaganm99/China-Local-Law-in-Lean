import Std

/- 《揭阳市市容管理条例》
揭阳市人民代表大会常务委员会 · 索引公布日 2026-04-01，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
-/

namespace LocalLaw.«广东省».«揭阳市».«揭阳市市容管理条例»

/- 原文
第三条　本市市容管理工作，实行统一领导、分区负责、专业管理、公众参与的原则。
-/

/- 市容管理原则。四项原则均适用。 -/
def cityPrinciplesRule (unified district professional publicParticipation : Bool) : Bool :=
  unified && district && professional && publicParticipation
theorem cityPrinciples (a b c : Bool) : cityPrinciplesRule a b c false = false := by
  simp [cityPrinciplesRule]
example : cityPrinciplesRule true true true true = true := by decide
example : cityPrinciplesRule true true true false = false := by decide

/- 原文
第十条　本市市容管理实行责任区责任人制度。
市容管理责任区的责任人，按照以下规定确定：
（一）城市道路、街巷、桥梁、人行天桥、人行地下通道等城市公共区域，由所在地乡镇人民政府或者街道办事处负责，县级以上人民政府另有规定的从其规定；
（二）公路、铁路、机场、隧道、车站、码头、停车场、公交站点及其管理范围，由经营管理者负责；
（三）报刊亭、信息亭、户外广告、邮政信箱、箱式变电间、通信交接箱、检查井（箱）盖等设施和空中架设的管线，由所有权人或者经营管理者负责；
（四）文化娱乐场所、体育场馆、旅游景区、公园、绿地、广场等公共场所，由经营管理者负责；
（五）集贸市场、临街商铺、商场、宾馆、餐馆等经营场所，由所有权人或者经营管理者负责；
（六）居住区实行物业管理的，由物业服务单位负责；单位自行管理的，由自管单位负责；没有物业管理或者单位自行管理的，由村民委员会或者居民委员会负责；
（七）机关、团体、部队、企事业单位的管理区域，由本单位负责；
（八）建设工程的施工现场，由建设单位负责；待建用地由土地使用权人负责；拆迁工地由拆迁人负责；政府储备土地由自然资源主管部门负责；
（九）江、河、湖泊、内河涌等水域及岸线，由管理单位负责。
按照前款规定仍不能明确责任人的，由县级人民政府市容主管部门会同所在地乡镇人民政府或者街道办事处，根据实际情况合理确定；责任区跨县级行政区域的，由市人民政府市容主管部门确定。
-/

/- 兜底确定责任人的权限。跨县级行政区域由市级市容主管部门确定；单县兜底由县级市容主管部门会同所在地乡镇或街道确定。 -/
def fallbackAuthorityRule (crossCounty city county localJoint : Bool) : Bool :=
  if crossCounty then city else county && localJoint
theorem fallbackAuthority (city county joint : Bool) : fallbackAuthorityRule true city county joint = city := by
  simp [fallbackAuthorityRule]
example : fallbackAuthorityRule true true false false = true := by decide
example : fallbackAuthorityRule false false true false = false := by decide

/- 原文
第十六条　中心城区的城市道路两侧和重点区域建（构）筑物临街一侧需要设置隔离设施的，应当采用透景栅栏、绿篱、花坛、草坪等形式，美化市容环境。已设置不透景围墙的，应当逐步予以改造，但国家安全、军事等具有保密要求的特殊单位，或者隔离设施本身具有文物价值的除外。
建设工地应当按照规范要求设置围挡，围挡的外观应当保持整洁美观，与周围环境相协调。
-/

/- 建设工地围挡的外观。围挡须按规范设置，外观整洁美观且与环境协调。 -/
def siteEnclosureRule (standard tidy coordinated : Bool) : Bool :=
  standard && tidy && coordinated
theorem siteEnclosure (a b : Bool) : siteEnclosureRule a b false = false := by
  simp [siteEnclosureRule]
example : siteEnclosureRule true true true = true := by decide
example : siteEnclosureRule true true false = false := by decide

/- 原文
第二十六条　在城市道路范围内停放机动车、非机动车，应当按照指定泊车时间、区域和车辆类型等标示规范停放，排列整齐，不得逆向停放、骑跨停车区域或者未按照停放车辆类型区分泊位停放车辆。
-/

/- 道路停车。遵守指定时间、区域及车型标示，排列整齐，禁止逆向及跨区停车。 -/
def roadParkingRule (time area vehicle orderly reverse straddle : Bool) : Bool :=
  time && area && vehicle && orderly && !reverse && !straddle
theorem roadParking (a b c d e : Bool) : roadParkingRule a b c d true e = false := by
  simp [roadParkingRule]
example : roadParkingRule true true true true false false = true := by decide
example : roadParkingRule true true true true true false = false := by decide

/- 原文
第三十六条　违反本条例第十九条规定，按照下列规定予以处罚：
（一）违反第一款规定，擅自在城市街道和公共场所上空新建架空管线设施的，由市容主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款；
（二）违反第四款规定，未及时清除废弃杆、管、箱等设施的，由市容主管部门责令限期清除；逾期未清除的，处一千元以上五千元以下的罚款。
-/

/- 限期改正或清除的逾期罚款。两类违法均先责令限期履行，逾期未履行的罚款范围为一千至五千元。 -/
def overdueFineRule (overdue : Bool) (yuan : Nat) : Bool :=
  overdue && decide (1000 ≤ yuan ∧ yuan ≤ 5000)
theorem overdueFine (yuan : Nat) : overdueFineRule false yuan = false := by
  simp [overdueFineRule]
example : overdueFineRule true 5000 = true := by decide
example : overdueFineRule true 5001 = false := by decide

end LocalLaw.«广东省».«揭阳市».«揭阳市市容管理条例»
