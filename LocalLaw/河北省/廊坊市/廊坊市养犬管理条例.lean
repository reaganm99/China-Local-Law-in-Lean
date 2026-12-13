import Std

/- 《廊坊市养犬管理条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2021-04-03，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市养犬管理条例»

/- 原文
第七条　养犬人应当依法文明养犬，不得损害社会公共利益和他人的合法权益。
任何单位和个人对于违法养犬行为，有权进行劝阻、举报和投诉。相关部门应当公布举报、投诉电话，及时登记和处理举报、投诉信息，并为举报人、投诉人保密。
-/

/- 违法养犬的举报和投诉。单位和个人均可举报、投诉违法养犬行为，相关部门对举报及投诉人均负有保密义务 -/
inductive Reporter where
  | individual | organization

inductive Submission where
  | report | complaint

def confidentialityRequired (unlawfulDogKeeping : Bool)
    (_ : Reporter) (_ : Submission) : Bool :=
  unlawfulDogKeeping

theorem reportAndComplaintProtected (reporter : Reporter) :
    confidentialityRequired true reporter .report = true ∧
    confidentialityRequired true reporter .complaint = true := by
  exact ⟨rfl, rfl⟩

example : confidentialityRequired true .organization .complaint = true := rfl
example : confidentialityRequired false .individual .report = false := rfl

/- 原文
第二十一条　下列场所，除专门为犬只提供服务的区域外，禁止携犬进入：
（一）党政机关、企事业单位等办公场所；
（二）医疗机构、教育机构及青少年儿童活动场所；
（三）博物馆、美术馆、图书馆、展览馆、影剧院、体育场馆、公园、广场等公共场所；
（四）市场、商场、超市、商业街区、餐饮、网吧等公共营业场所；
（五）公交车、客运汽车等公共交通工具和售票厅、候车室；
（六）法律、法规规定的其他区域。
前款规定以外的区域，其管理者可以决定禁止携犬进入，但应当设置明显的禁入标识。
-/

/- 列举场所的携犬进入限制。列举场所的禁入规则排除专为犬只提供服务的区域，其他区域的管理者决定禁入时负有设置明显标识的义务 -/
def listedVenueBan (listedVenue dogServiceArea : Bool) : Bool :=
  listedVenue && !dogServiceArea

def signRequired (listedVenue managerDecidesBan : Bool) : Bool :=
  !listedVenue && managerDecidesBan

theorem serviceAreaAndNotice :
    listedVenueBan true true = false ∧ signRequired false true = true := by
  exact ⟨rfl, rfl⟩

example : listedVenueBan true false = true := rfl
example : signRequired false false = false := rfl

end LocalLaw.«河北省».«廊坊市».«廊坊市养犬管理条例»
