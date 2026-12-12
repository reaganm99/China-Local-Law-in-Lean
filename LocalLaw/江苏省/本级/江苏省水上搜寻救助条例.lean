import Std

/- 《江苏省水上搜寻救助条例》
江苏省人民代表大会常务委员会 · 索引公布日 2009-10-14，施行日 2010-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
-/

namespace LocalLaw.«江苏省».«本级».«江苏省水上搜寻救助条例»

/- 原文
第六条　县级以上地方人民政府及其水上搜救中心应当加强水上搜寻救助的宣传教育工作，增强公众的水上风险防范意识和救助意识，对在水上搜寻救助工作中做出显著贡献的单位和个人给予表彰、奖励。
-/

/- 表彰奖励。表彰奖励对象为作出显著贡献的单位或个人。 -/
def mayReceiveRescueRecognition (unit individual significant : Bool) : Bool :=
  (unit || individual) && significant

theorem recognition_requires_significant_contribution (unit individual : Bool) :
    mayReceiveRescueRecognition unit individual false = false := by
  simp [mayReceiveRescueRecognition]

example : mayReceiveRescueRecognition true false true = true := by decide
example : mayReceiveRescueRecognition false true false = false := by decide

/- 原文
第七条　县级以上地方人民政府根据需要设立水上搜救中心，负责组织、协调、指挥水上搜寻救助工作。经省水上搜救中心批准，水上搜救中心可以按照水域联合设立。水上搜救中心可以设立搜救分中心。
市、县水上搜寻救助区域由省水上搜救中心提出划定方案，经省人民政府批准后公布，并报国家海上搜救中心备案。
-/

/- 区域划定的行政程序。市、县区域划定由省水上搜救中心提出方案，省人民政府批准后公布，并向国家海上搜救中心备案。 -/
def designationComplete (proposal approval publishedAfterApproval filed : Bool) : Bool :=
  proposal && approval && publishedAfterApproval && filed

theorem completed_designation_requires_filing (proposal approval publishedAfterApproval : Bool) :
    designationComplete proposal approval publishedAfterApproval false = false := by
  simp [designationComplete]

example : designationComplete true true true true = true := by decide
example : designationComplete true false true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省水上搜寻救助条例»
