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


/- 《张家口市生活垃圾分类管理条例》
张家口市人民代表大会常务委员会 · 索引公布日 2024-12-05，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市生活垃圾分类管理条例».Extra27

/- 原文
第二十七条　生活垃圾处理单位应当按照国家、省和本市有关规定、标准规范和操作规程分类处理生活垃圾，并严格遵守下列规定：
（一）建立台账记录生活垃圾的运输单位、种类、时间、数量等信息，并定期向所在地的县级人民政府生活垃圾分类主管部门备案；
（二）对处理过程中产生的废水、废气、废渣、噪声、粉尘等采取污染防治措施，防止次生污染；
（三）按照国家有关规定，安装使用监测设备，与所在地生态环境主管部门的监控设备联网，实时监测污染物的排放情况，并将污染排放数据实时公开；
（四）法律、法规的其他规定。
-/

/- 行政管理、备案和信息公开。生活垃圾处理单位须分类处理、建立规定台账并定期备案，防止次生污染和实时公开排放数据。 -/
def processorCompliance27 (processor handlesSeparately recordedCarrier recordedKind recordedTime recordedQuantity periodicallyFiled pollutionControls realTimePublicData : Bool) : Bool := processor && handlesSeparately && recordedCarrier && recordedKind && recordedTime && recordedQuantity && periodicallyFiled && pollutionControls && realTimePublicData
theorem processorCompliance27Positive : processorCompliance27 true true true true true true true true true = true := rfl
example : processorCompliance27 true true true true true true true true true = true := rfl
example : processorCompliance27 true true true true true true false true true = false := rfl

/- 原文
第三十五条　危险废物、医疗废物、工业废物、建筑垃圾、绿化作业垃圾、农业生产废物的收集、运输和处置按照相关规定执行。
-/

/- 全文。列举废物的收集、运输、处置依相关规定执行。 -/
def specialWasteRules35 (hazardous medical industrial building landscaping agricultural collection transport disposal : Bool) : Bool := (hazardous || medical || industrial || building || landscaping || agricultural) && (collection || transport || disposal)
theorem specialWasteRules35Positive : specialWasteRules35 false false false true false false true false false = true := rfl
example : specialWasteRules35 false false false true false false true false false = true := rfl
example : specialWasteRules35 false false false false false false true false false = false := rfl

end LocalLaw.«河北省».«张家口市».«张家口市生活垃圾分类管理条例».Extra27
