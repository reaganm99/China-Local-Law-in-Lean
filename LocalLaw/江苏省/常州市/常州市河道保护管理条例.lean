import Std

/- 《常州市河道保护管理条例》
常州市人民代表大会常务委员会 · 索引公布日 2023-12-11，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
-/

namespace LocalLaw.«江苏省».«常州市».«常州市河道保护管理条例»

/- 原文
第三十三条　除法律、法规禁止垂钓或者限制垂钓的水域外，市、县级市（区）人民政府可以根据保障行洪安全、保护河道生态、保持河道文化景观的实际需要，经科学论证和充分听取社会公众意见，制定禁止或者限制垂钓的河道名录，并向社会公布。对限制垂钓的河道，可以对垂钓区域、时间、饵料、钓具等作出限制性规定。
禁止在前款规定的禁止垂钓的河道垂钓，禁止在前款规定的限制垂钓的河道违反限制性规定垂钓。
-/

/- 第二款名录内的垂钓禁止。在名录中禁止垂钓的河道不得垂钓，在限制垂钓的河道不得违反限制性规定垂钓。 -/
def listedFishingProhibited
    (fishing listedBan listedRestriction violatesRestriction : Bool) : Bool :=
  fishing && (listedBan || (listedRestriction && violatesRestriction))

theorem restrictionBreachProhibitsFishing :
    listedFishingProhibited true false true true = true := rfl

example : listedFishingProhibited true true false false = true := rfl
example : listedFishingProhibited true false true false = false := rfl
example : listedFishingProhibited false true true true = false := rfl

/- 原文
第四十七条　违反本条例规定，水行政主管部门或者其他有关单位及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）将应当列入河道名录的河道故意遗漏的；
（二）违法实施行政许可的；
（三）发现违法行为不依法查处的；
（四）对河长、河长制工作机构督办事项未依法履行职责的；
（五）不依法履行监督管理职责，造成严重后果的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
-/

/- 第四十七条第五项。在第五项规定的情形下，不依法履行监督管理职责并造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分。 -/
def itemFiveDisciplineApplies
    (failedSupervisoryDuty seriousConsequences directlyResponsible : Bool) : Bool :=
  failedSupervisoryDuty && seriousConsequences && directlyResponsible

theorem seriousConsequencesRequiredForItemFive
    (failedSupervisoryDuty directlyResponsible : Bool) :
    itemFiveDisciplineApplies failedSupervisoryDuty false directlyResponsible = false := by
  cases failedSupervisoryDuty <;> rfl

example : itemFiveDisciplineApplies true true true = true := rfl
example : itemFiveDisciplineApplies true true false = false := rfl
example : itemFiveDisciplineApplies false true true = false := rfl

end LocalLaw.«江苏省».«常州市».«常州市河道保护管理条例»
