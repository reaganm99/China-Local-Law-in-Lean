import Std

/- 《大同市文明行为条例》
大同市人民代表大会常务委员会 · 索引公布日 2020-08-03，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
-/

namespace LocalLaw.«山西省».«大同市».«大同市文明行为条例»

/- 原文
第六条　报刊、广播、电视、网络等媒体应当营造全社会促进文明行为的氛围，加强舆论引导和监督，刊播公益广告，宣传先进典型，依法曝光不文明现象。
-/

/- 媒体营造文明氛围的列举职责。媒体应加强舆论引导和监督、刊播公益广告、宣传先进典型，并依法曝光不文明现象。 -/
def listedMediaDutiesMet (guides supervises airsAds promotesModels exposesLawfully : Bool) : Bool :=
  guides && supervises && airsAds && promotesModels && exposesLawfully

theorem missingLawfulExposureFails :
    listedMediaDutiesMet true true true true false = false := by decide

example : listedMediaDutiesMet true true true true true = true := by decide
example : listedMediaDutiesMet true false true true true = false := by decide

/- 原文
第二十七条　单位和个人可以通过电话、信函、电子邮件等方式依法举报、投诉不文明行为和不履行文明行为促进工作职责的单位及其工作人员，对文明行为促进工作提出意见和建议。
-/

/- 采用条文列举渠道依法举报或投诉。电话、信函和电子邮件均为列举渠道。举报、投诉可针对不文明行为或有关单位及工作人员不履行文明行为促进工作职责。 -/
def listedCivicComplaint (phone letter email lawful uncivil dereliction : Bool) : Bool :=
  (phone || letter || email) && lawful && (uncivil || dereliction)

theorem emailComplaintForEitherGround (uncivil dereliction : Bool)
    (ground : (uncivil || dereliction) = true) :
    listedCivicComplaint false false true true uncivil dereliction = true := by
  simpa [listedCivicComplaint] using ground

example : listedCivicComplaint true false false true false true = true := by decide
example : listedCivicComplaint false true false true false false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市文明行为条例»
