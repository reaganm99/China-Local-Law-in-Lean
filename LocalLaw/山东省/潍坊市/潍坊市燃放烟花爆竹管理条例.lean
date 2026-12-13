import Std

/- 《潍坊市燃放烟花爆竹管理条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2020-01-15，施行日 2020-01-15
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市燃放烟花爆竹管理条例»

/- 原文
第一条　为了加强燃放烟花爆竹管理，保障公共安全和公民人身财产安全，减少环境污染，倡导健康文明生活方式，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的的覆盖检查。评估条例第一条列举的目的时，同时核对公共及人身财产安全、减污与文明生活方式。 -/
def fireworkPurposeCheck (assessingPurposeCoverage coversListedPurposes : Bool) : Bool :=
  !assessingPurposeCoverage || coversListedPurposes

theorem fireworkPurposeRequired (done : Bool) : fireworkPurposeCheck true done = done := by
  rfl

example : fireworkPurposeCheck true true = true := by decide
example : fireworkPurposeCheck true false = false := by decide
example : fireworkPurposeCheck false false = true := by decide

/- 原文
第三条　市、县（市、区）人民政府应当根据实际情况依法合理确定禁止燃放烟花爆竹的区域，并向社会公布。
禁止燃放区域应当依法合理逐步扩大。
在禁止燃放烟花爆竹的区域内，任何单位和个人不得燃放烟花爆竹。
-/

/- 禁放区域公告。市、县级政府确定禁放区域后，应向社会公布。 -/
def zonePublicationCheck (zoneDesignated published : Bool) : Bool :=
  !zoneDesignated || published

theorem zonePublicationRequired (done : Bool) : zonePublicationCheck true done = done := by
  rfl

example : zonePublicationCheck true true = true := by decide
example : zonePublicationCheck true false = false := by decide
example : zonePublicationCheck false false = true := by decide

/- 原文
第四条　在禁止燃放烟花爆竹的区域外，下列场所禁止燃放烟花爆竹：
（一）国家机关办公区；
（二）文物保护单位；
（三）易燃易爆物品生产、储存单位；
（四）输变电、燃气、燃油等能源设施安全保护区；
（五）电台、电视台、医疗机构、学校、幼儿园、养老机构、宗教活动场所；
（六）山林、公共绿地、烈士陵园等重点防火区；
（七）商场、集贸市场、影剧院、歌舞厅、网吧等人员密集场所；
（八）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区；
（九）停车场、城市桥梁、地下空间；
（十）法律法规规定的其他场所。
其他禁止燃放烟花爆竹的场所，由市、县（市、区）人民政府根据实际情况依法合理确定。
禁止燃放烟花爆竹的场所，应当设置明显的禁放警示标识。
-/

/- 禁放场所标识。属于禁止燃放烟花爆竹的场所，应设置明显的禁放警示标识。 -/
def venueNoticeCheck (prohibitedVenue visibleNoticePosted : Bool) : Bool :=
  !prohibitedVenue || visibleNoticePosted

theorem venueNoticeRequired (done : Bool) : venueNoticeCheck true done = done := by
  rfl

example : venueNoticeCheck true true = true := by decide
example : venueNoticeCheck true false = false := by decide
example : venueNoticeCheck false false = true := by decide

/- 原文
第五条　在重污染天气预警期间，本市行政区域内全面禁止燃放烟花爆竹。
有关部门、新闻媒体在重污染天气预警期间发布空气质量、气象信息时，应当提示社会公众禁止燃放烟花爆竹。
-/

/- 预警期间信息发布提示。有关部门、新闻媒体在重污染天气预警期间发布空气质量或气象信息，应同时提示社会公众禁止燃放。 -/
def weatherNoticeCheck (publishingDuringAlert includesPublicReminder : Bool) : Bool :=
  !publishingDuringAlert || includesPublicReminder

theorem weatherNoticeRequired (done : Bool) : weatherNoticeCheck true done = done := by
  rfl

example : weatherNoticeCheck true true = true := by decide
example : weatherNoticeCheck true false = false := by decide
example : weatherNoticeCheck false false = true := by decide

/- 原文
第八条　镇人民政府、街道办事处应当做好本辖区燃放烟花爆竹的管理工作。
村（居）民委员会、业主委员会、物业服务企业、宾馆、酒店等组织和单位协助做好燃放烟花爆竹管理的有关工作。
-/

/- 属地管理职责。镇政府和街道办事处应做好本辖区相关管理工作。 -/
def localManagementCheck (responsibleTownOrSubdistrict performsLocalManagement : Bool) : Bool :=
  !responsibleTownOrSubdistrict || performsLocalManagement

theorem localManagementRequired (done : Bool) : localManagementCheck true done = done := by
  rfl

example : localManagementCheck true true = true := by decide
example : localManagementCheck true false = false := by decide
example : localManagementCheck false false = true := by decide

/- 原文
第九条　市、县（市、区）人民政府应当加强禁止燃放烟花爆竹的宣传教育工作。
广播、电视、报刊、网络等新闻媒体，应当做好禁止燃放烟花爆竹的公益宣传工作。
学校、幼儿园应当对学生、幼儿开展烟花爆竹安全知识和禁止燃放烟花爆竹教育。
-/

/- 新闻媒体公益宣传。广播、电视、报刊、网络等新闻媒体应开展禁放公益宣传。 -/
def fireworkPublicityCheck (newsMedia providesPublicity : Bool) : Bool :=
  !newsMedia || providesPublicity

theorem fireworkPublicityRequired (done : Bool) : fireworkPublicityCheck true done = done := by
  rfl

example : fireworkPublicityCheck true true = true := by decide
example : fireworkPublicityCheck true false = false := by decide
example : fireworkPublicityCheck false false = true := by decide

/- 原文
第十八条　本条例自2018年10月1日起施行。
-/

/- 施行日。用有效公历日期的年月日编码比较施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fireworkOrdinanceStarts (dateCode : Nat) : Bool :=
  decide (20181001 ≤ dateCode)

theorem fireworkOrdinanceBoundary : fireworkOrdinanceStarts 20181001 = true ∧ fireworkOrdinanceStarts 20180930 = false := by
  decide

example : fireworkOrdinanceStarts 20181001 = true := by decide
example : fireworkOrdinanceStarts 20180930 = false := by decide

end LocalLaw.«山东省».«潍坊市».«潍坊市燃放烟花爆竹管理条例»
