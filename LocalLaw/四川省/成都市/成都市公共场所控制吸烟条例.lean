import Std

/- 《成都市公共场所控制吸烟条例》
成都市人民代表大会常务委员会 · 索引公布日 2022-10-25，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
-/

namespace LocalLaw.«四川省».«成都市».«成都市公共场所控制吸烟条例»

/- 原文
第一条　为了减少吸烟造成的危害，维护公众健康权益，创造良好公共环境，提高城市文明水平，根据《中华人民共和国基本医疗卫生与健康促进法》等法律、法规，结合成都市实际，制定本条例。
-/

/- 立法目的。依条文列举目的 -/
/- 目的编号：0 减少吸烟危害、1 维护公众健康权益、2 创造良好公共环境、3 提高文明水平。 -/
def statutoryPurpose (objective : Nat) : Bool := objective == 0 || objective == 1 || objective == 2 || objective == 3

theorem statutoryPurposeRule : ∀ objective : Fin 4, statutoryPurpose objective.val = true := by decide

example : statutoryPurpose 0 = true := by decide
example : statutoryPurpose 4 = false := by decide

/- 原文
第五条　市和区（市）县卫生健康主管部门在本级人民政府领导下，组织协调、监督管理公共场所控制吸烟工作。
市和区（市）县教育、民政、人力资源和社会保障、住建、城市管理、交通运输、公园城市、商务、文广旅、市场监管、体育、机关事务、烟草专卖等部门在各自职责范围内做好本行业公共场所控制吸烟监督管理工作。
-/

/- 行业监管分工。列明部门在本级及其职责范围内承担本行业公共场所控烟监督管理 -/
def sectorDuty (listedDepartment withinSector : Bool) : Bool := listedDepartment && withinSector

theorem sectorDutyRule   : sectorDuty true true = true := by simp [sectorDuty, *]

example : sectorDuty true true = true := by decide
example : sectorDuty true false = false := by decide

/- 原文
第十条　国家机关、医疗卫生机构以及为未成年人提供教育、教学、活动和服务的场所内不得销售烟草制品（含电子烟等新型烟草制品，下同）。
禁止利用自动售货机或者其他自动售货形式，销售或者变相销售烟草制品。
-/

/- 烟草销售禁止。在列明场所销售烟草制品，或者以自动售货形式销售或变相销售烟草制品的，属于禁止情形 -/
def tobaccoSaleProhibited (tobacco coveredVenue automated : Bool) : Bool := tobacco && (coveredVenue || automated)

theorem tobaccoSaleProhibitedRule (automated : Bool)  : tobaccoSaleProhibited true true automated = true := by simp [tobaccoSaleProhibited, *]

example : tobaccoSaleProhibited true false true = true := by decide
example : tobaccoSaleProhibited true false false = false := by decide

/- 原文
第十七条　控制吸烟工作的监督管理按照下列规定实施：
（一）教育、人力资源和社会保障部门按照各自职责负责学校、托儿所、幼儿园和文化教育、职业技能培训机构的控制吸烟监督管理工作；
（二）民政部门负责社会福利机构、养老机构、未成年人救助保护机构及其作为主管部门的社会组织的控制吸烟监督管理工作；
（三）交通运输部门负责客运汽车、城市轨道交通等公共交通工具、车站以及相关公共场所的控制吸烟监督管理工作；
（四）公园城市部门负责公园、园林等场所的控制吸烟监督管理工作；
（五）市场监督管理部门负责餐饮服务、商品批发零售、药品批发零售等公共场所内的控制吸烟监督管理工作，并加强烟草广告监督管理；
（六）商务部门负责商业综合体、商场、超市、农贸市场、按摩保健、洗浴、足浴等场所的控制吸烟监督管理工作；
（七）文广旅部门负责文化、营业性娱乐场所、宾馆、旅店、互联网上网服务营业场所、旅游、文博单位以及其职责范围内有关场所的控制吸烟监督管理工作；
（八）体育部门负责运动、健身等公共体育场所的控制吸烟监督管理工作；
（九）住建部门负责写字楼、商住楼等物业服务区域内的控制吸烟监督管理工作；
（十）城市管理部门负责其管辖范围内公共场所的控制吸烟监督管理工作；
（十一）机关事务管理部门负责其管理范围内国家机关办公场所的控制吸烟监督管理工作；
（十二）烟草专卖部门负责烟草销售场所的控制吸烟监督管理工作；
（十三）卫生健康主管部门负责对各类医疗卫生机构，以及本款第一项至第十二项规定以外其他公共场所的控制吸烟监督管理工作。
本条例规定的行政处罚事项，纳入综合行政执法的，由综合行政执法部门负责实施。
-/

/- 控烟行政处罚实施。处罚事项纳入综合行政执法时由综合行政执法部门实施 -/
def penaltyOffice (consolidated : Bool) : Option String :=
  if consolidated then some "综合行政执法部门" else none

theorem penaltyOfficeRule : penaltyOffice true = some "综合行政执法部门" := by rfl

example : (penaltyOffice true).isSome = true := by decide
example : penaltyOffice false = none := by decide

/- 原文
第十八条　12345政务服务热线受理有关公共场所控制吸烟的投诉举报，并按照权限转交有关部门及时处理。
-/

/- 投诉举报转办。热线受理公共场所控烟投诉举报并依权限转交相应部门 -/
def forwardComplaint (publicVenue smokingControlComplaint : Bool) : Bool := publicVenue && smokingControlComplaint

theorem forwardComplaintRule   : forwardComplaint true true = true := by simp [forwardComplaint, *]

example : forwardComplaint true true = true := by decide
example : forwardComplaint true false = false := by decide

/- 原文
第二十二条　对阻碍国家机关工作人员依法执行公务的，由公安机关按照《中华人民共和国治安管理处罚法》等法律、法规予以处理。
-/

/- 妨碍依法执行公务处理。阻碍国家机关工作人员依法执行公务的由公安机关依法处理 -/
def policeDisposition (stateOfficer lawfulDuty obstruction : Bool) : Bool := stateOfficer && lawfulDuty && obstruction

theorem policeDispositionRule   : policeDisposition true true true = true := by simp [policeDisposition, *]

example : policeDisposition true true true = true := by decide
example : policeDisposition true false true = false := by decide

end LocalLaw.«四川省».«成都市».«成都市公共场所控制吸烟条例»
