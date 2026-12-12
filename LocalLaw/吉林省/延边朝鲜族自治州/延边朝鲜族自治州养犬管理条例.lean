import Std

/- 《延边朝鲜族自治州养犬管理条例》
延边朝鲜族自治州人民代表大会常务委员会 · 索引公布日 2020-12-18，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
-/

namespace LocalLaw.«吉林省».«延边朝鲜族自治州».«延边朝鲜族自治州养犬管理条例»

/- 原文
第八条　任何单位和个人对于违法养犬行为，有权进行投诉和举报。
城市管理行政执法部门应当向社会公布信箱、电子邮箱和电话等投诉和举报渠道。对接到的投诉和举报，及时登记，并按照职责交由相关部门或者机构处理。相关部门或者机构应当在接到投诉和举报后十个工作日内，将处理情况告知投诉人或者举报人。
-/

/- 第二款处理情况告知。有关部门或者机构收到违法养犬投诉或者举报后，应当在十个工作日内将处理情况告知投诉人或者举报人。 -/
def dogComplaintNoticeTimely (notified : Bool) (workingDays : Nat) : Bool :=
  notified && decide (workingDays ≤ 10)

theorem noticeOnTenthWorkingDay : dogComplaintNoticeTimely true 10 = true := by
  decide

example : dogComplaintNoticeTimely true 9 = true := by decide
example : dogComplaintNoticeTimely true 11 = false := by decide
example : dogComplaintNoticeTimely false 2 = false := by decide

/- 原文
第十九条　禁止携带犬只进入办公楼、学校、医院、体育场馆、博物馆、图书馆，电影院、KTV等文化娱乐场所，候车（机、船）室、餐饮场所、商场、宾馆等场所或者乘坐公共交通工具。
前款规定以外的公园、广场、公厕等其他场所的管理单位或者管理者可以决定其管理场所是否允许携带犬只进入。禁止犬只进入的，应当设置明显的禁入标识。
-/

/- 第二款禁入标识。第一款规定以外的场所，管理单位或者管理者决定禁止携犬进入的，应当设置明显禁入标识。 -/
def dogBanSignRequired (outsideFirstParagraph managerBansDogs : Bool) : Bool :=
  outsideFirstParagraph && managerBansDogs

theorem managerBanRequiresSign : dogBanSignRequired true true = true := by
  decide

example : dogBanSignRequired true true = true := by decide
example : dogBanSignRequired true false = false := by decide
example : dogBanSignRequired false true = false := by decide

end LocalLaw.«吉林省».«延边朝鲜族自治州».«延边朝鲜族自治州养犬管理条例»
