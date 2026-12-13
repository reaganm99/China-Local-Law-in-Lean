import Std

/- 《邓小平故里历史文化遗存保护条例》
广安市人民代表大会 · 索引公布日 2021-10-11，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
-/

namespace LocalLaw.«四川省».«广安市».«邓小平故里历史文化遗存保护条例»

/- 原文
第一条　邓小平是中华人民共和国的开国元勋，中国社会主义改革开放和现代化建设的总设计师，中国特色社会主义道路的开创者，邓小平理论的主要创立者。邓小平的贡献，不仅改变了中国人民的历史命运，而且改变了世界的历史进程。为了加强邓小平故里历史文化遗存的保护，更好发挥爱国主义教育基地作用，传承弘扬社会主义核心价值观，根据
《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等法律法规，结合广安市实际，制定本条例。
-/

/- 立法目的。以保护文化遗存、发挥爱国主义教育基地作用和传承弘扬社会主义核心价值观为目的。 -/
def art1 (protectsHeritage supportsPatrioticEducation promotesCoreValues : Bool) : Bool :=
  protectsHeritage && supportsPatrioticEducation && promotesCoreValues
theorem art1AllConditions : art1 true true true = true := by decide
example : art1 true true true = true := by decide
example : art1 false true true = false := by decide

/- 原文
第六条　邓小平故里历史文化遗存保护管理，实行责任单位制度。保护管理责任单位按下列规定分类确定：
（一）文物保护管理责任单位为文物所有人或者使用人；
（二）遗址、纪念地有隶属单位或者单独设立单位的，该单位为保护管理责任单位；
（三）遗址、纪念地跨行政区域的，由共同的上一级人民政府指定保护管理责任单位；
（四）本款第二项、第三项以外的遗址、纪念地，保护管理责任单位为所在地的乡镇人民政府或者街道办事处；
（五）其他不能确定保护管理责任单位的，由市人民政府指定责任单位。
-/

/- 跨行政区域遗址和纪念地。由共同的上一级人民政府指定责任单位。 -/
def art6 (crossBoundarySite commonHigherGovernmentDesignated : Bool) : Bool :=
  !crossBoundarySite || commonHigherGovernmentDesignated
theorem art6TriggeredDuty : art6 true false = false := by decide
example : art6 true true = true := by decide
example : art6 true false = false := by decide

/- 原文
第七条　邓小平故里历史文化遗存保护、管理和传承、利用所需经费属于地方承担的，按照事权与财权相匹配的原则，纳入市、县级预算予以保障。
-/

/- 地方承担经费。地方承担的经费按事权财权匹配纳入市县级预算。 -/
def art7 (localExpense matchedMunicipalCountyBudget : Bool) : Bool :=
  !localExpense || matchedMunicipalCountyBudget
theorem art7TriggeredDuty : art7 true false = false := by decide
example : art7 true true = true := by decide
example : art7 true false = false := by decide

/- 原文
第十四条　邓小平故里历史文化遗存实行分类分级分区保护，分别制定保护标准、建立保护制度。
-/

/- 保护制度。分类分级分区保护分别制定标准及建立制度。 -/
def art14 (classification grading zoning standards systems : Bool) : Bool :=
  classification && grading && zoning && standards && systems
theorem art14AllConditions : art14 true true true true true = true := by decide
example : art14 true true true true true = true := by decide
example : art14 false true true true true = false := by decide

/- 原文
第二十二条　邓小平故里历史文化遗存，实行分区保护制度。按照保护规划分为核心保护区、建设控制区、风貌协调区。
列入保护名录、需要分区保护的保护对象，分区范围由市人民政府结合国土空间规划确定。
-/

/- 划定范围。列入名录且需分区保护的对象由市政府结合国土空间规划确定范围。 -/
def art22 (listed requiresZoning municipalDetermination integratesSpatialPlan : Bool) : Bool :=
  listed && requiresZoning && municipalDetermination && integratesSpatialPlan
theorem art22AllConditions : art22 true true true true = true := by decide
example : art22 true true true true = true := by decide
example : art22 false true true true = false := by decide

/- 原文
第三十一条　市人民政府统筹规划邓小平故里历史文化品牌建设，发挥其铸魂育人的社会功能，发展相关文化事业、文化产业、红色旅游业，建设具有影响力的驰名品牌和旅游目的地，弘扬社会主义核心价值观。
-/

/- 品牌建设。市政府统筹品牌建设，发展文化事业、文化产业和红色旅游业。 -/
def art31 (municipalPlanning culturalServices culturalIndustry redTourism : Bool) : Bool :=
  municipalPlanning && culturalServices && culturalIndustry && redTourism
theorem art31AllConditions : art31 true true true true = true := by decide
example : art31 true true true true = true := by decide
example : art31 false true true true = false := by decide

/- 原文
第五十三条　市人民政府派出机关参照执行本条例对县级人民政府的职责规定。
-/

/- 参照执行。市人民政府派出机关参照县级人民政府职责规定执行。 -/
def art53 (municipalDispatchedAgency followsCountyDutiesByReference : Bool) : Bool :=
  !municipalDispatchedAgency || followsCountyDutiesByReference
theorem art53TriggeredDuty : art53 true false = false := by decide
example : art53 true true = true := by decide
example : art53 true false = false := by decide

end LocalLaw.«四川省».«广安市».«邓小平故里历史文化遗存保护条例»
