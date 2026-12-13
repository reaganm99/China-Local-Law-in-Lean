import Std

/- 《张家口市生活垃圾分类管理条例》
张家口市人民代表大会常务委员会 · 索引公布日 2024-12-05，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市生活垃圾分类管理条例»

/- 原文
第十八条　本市生活垃圾分为以下四类：
（一）可回收物，是指适宜回收、可循环利用的生活废弃物；
（二）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害的生活废弃物；
（三）厨余垃圾，是指易腐的、含有机质的生活废弃物；
（四）其他垃圾，是指除可回收物、有害垃圾、厨余垃圾以外的其他生活废弃物。
市、县级人民政府应当根据经济社会发展水平和生活垃圾处理需要等，制定并公布具体分类目录和投放规范。
-/

/- 其他垃圾类别。其他垃圾属于生活废弃物，并排除可回收物、有害垃圾和厨余垃圾 -/
def isOtherWaste (household recyclable harmful kitchen : Bool) : Bool :=
  household && !(recyclable || harmful || kitchen)

theorem excludedFromOtherWaste (household recyclable harmful kitchen : Bool)
    (h : (recyclable || harmful || kitchen) = true) :
    isOtherWaste household recyclable harmful kitchen = false := by
  cases household <;> cases recyclable <;> cases harmful <;> cases kitchen <;> simp_all [isOtherWaste]

example : isOtherWaste true false false false = true := by decide
example : isOtherWaste true false true false = false := by decide

/- 原文
第三十三条　鼓励社会公众对违反本条例的行为予以投诉、举报，有关部门应当公开网络、电话、信箱等投诉举报渠道，受理投诉举报。投诉举报受理和处理情况应当反馈投诉举报人。
-/

/- 投诉举报反馈。投诉举报人应获知受理和处理情况 -/
def feedbackComplete (admissionReported handlingReported : Bool) : Bool :=
  admissionReported && handlingReported

theorem feedbackRequiresHandling (admissionReported : Bool) :
    feedbackComplete admissionReported false = false := by
  cases admissionReported <;> decide

example : feedbackComplete true true = true := by decide
example : feedbackComplete true false = false := by decide

end LocalLaw.«河北省».«张家口市».«张家口市生活垃圾分类管理条例»
