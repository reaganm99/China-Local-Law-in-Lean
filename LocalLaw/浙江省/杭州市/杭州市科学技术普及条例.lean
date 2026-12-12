import Std

/- 《杭州市科学技术普及条例》
杭州市人民代表大会常务委员会 · 索引公布日 2015-04-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市科学技术普及条例»

/- 原文
第十六条　省级以上高新技术产业开发区应当开办集中展示高新技术产品、向社会公众开放的展馆。
-/

/- 省级以上高新技术产业开发区展馆。省级以上高新技术产业开发区须开办展馆，集中展示高新技术产品并向公众开放 -/
def exhibitionDutyMet (provincialOrHigher hasHall showcases publicAccess : Bool) : Bool :=
  !provincialOrHigher || (hasHall && showcases && publicAccess)

theorem public_access_required (hasHall showcases : Bool) :
    exhibitionDutyMet true hasHall showcases false = false := by
  simp [exhibitionDutyMet]

example : exhibitionDutyMet true true true true = true := rfl
example : exhibitionDutyMet true false true true = false := rfl

/- 原文
第二十三条　高等院校、科学研究和技术开发机构、自然科学和社会科学类社会团体应当根据自身条件面向公众开展科普活动，鼓励本单位科技工作者和教师参与社会科普活动。有条件的，还应当向公众开放实验室、陈列室和其他科普场地、设施。
科技工作者和教师应当发挥自身优势和专长，参与和支持科普活动。
-/

/- 第一款的公众科普及开放义务。所列单位应依自身条件面向公众开展科普活动，鼓励科技工作者和教师参与社会科普；具备开放条件时还应开放相应科普场地设施 -/
def institutionDutiesMet (activities encourages canOpen opens : Bool) : Bool :=
  activities && encourages && (!canOpen || opens)

theorem conditional_public_opening_required (activities encourages : Bool) :
    institutionDutiesMet activities encourages true false = false := by
  simp [institutionDutiesMet]

example : institutionDutiesMet true true false false = true := rfl
example : institutionDutiesMet true true true false = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市科学技术普及条例»
