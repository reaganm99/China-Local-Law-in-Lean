import Std

/- 《肇庆市农业水污染防治条例》
肇庆市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
-/

namespace LocalLaw.«广东省».«肇庆市».«肇庆市农业水污染防治条例»

/- 原文
第二条　本条例所称农业水污染，是指本市行政区域内畜禽养殖、水产养殖、农业种植、林业、农产品初加工等生产作业对水环境造成的污染。
-/

/- 农业水污染范围。本市行政区域内相关农业生产作业造成的水环境污染纳入定义。 -/
def agriculturalWaterPollution (localArea production causedWaterPollution : Bool) : Bool :=
  localArea && production && causedWaterPollution

theorem outsideCityExcluded (p w : Bool) : agriculturalWaterPollution false p w = false :=
  rfl

example : agriculturalWaterPollution true true true = true := rfl
example : agriculturalWaterPollution true true false = false := rfl

/- 原文
第九条　畜禽养殖场应当依法对畜禽养殖废弃物实施综合利用和无害化处理。
畜禽养殖户应当根据养殖规模和污染防治要求，及时对畜禽粪便、畜禽尸体、污水等进行收集、贮存、清运，防止畜禽养殖废弃物渗出、泄漏。
畜禽养殖场应当依法建立养殖档案。鼓励养殖场建立电子养殖档案，实时更新养殖信息，实现数据共享。
畜禽养殖户应当建立畜禽养殖记录。养殖记录应当记载畜禽的品种、数量、来源及投入品使用、疫病防治、病死畜禽处理等情况。
鼓励和支持在村域范围内采用人工湿地、生态沟渠、生物滤池等污水净化和生态治理措施，对粪污进行收集和处理。
-/

/- 畜禽养殖记录。养殖户记录须覆盖品种、数量、来源、投入品使用、疫病防治及病死畜禽处理。 -/
def householdRecord (breed count origin inputs disease disposal : Prop) : Prop :=
  breed ∧ count ∧ origin ∧ inputs ∧ disease ∧ disposal

theorem recordIncludesOrigin {b c o i d e : Prop} (h : householdRecord b c o i d e) : o :=
  h.2.2.1

example : householdRecord True True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩
example : ¬ householdRecord True True False True True True :=
  fun h => recordIncludesOrigin h

/- 原文
第十五条　市、县（市、区）人民政府应当制定激励措施，扶持规模化、标准化畜禽、水产养殖，支持畜禽、水产养殖者进行标准化改造和污染防治设施建设与改造，鼓励分散养殖向集约养殖方式转变。
县（市、区）人民政府应当结合区域水环境实际，推广使用生态养殖和标准化养殖技术，推行数字化改造，支持建设立体生态养殖系统，促进对粪污、尾水等废弃物综合利用。
-/

/- 养殖扶持措施。市和县级政府须制定激励措施，扶持规模化、标准化养殖并支持标准化改造和污染防治设施建设与改造。 -/
def aquacultureSupport (incentives scale standards renovation facilities transition : Prop) :
    Prop :=
  incentives ∧ scale ∧ standards ∧ renovation ∧ facilities ∧ transition

theorem supportFacilityRenovation {i s t r f c : Prop}
    (h : aquacultureSupport i s t r f c) : f :=
  h.2.2.2.2.1

example : aquacultureSupport True True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩
example : ¬ aquacultureSupport True True True True False True :=
  fun h => supportFacilityRenovation h

/- 原文
第十八条　市、县（市、区）人民政府林业主管部门应当指导西江肇庆段、北江肇庆段及其主要支流、水库集水区、饮用水水源保护区、自然保护地等生态环境敏感区域的林业生产经营活动，帮助经营者科学确定栽培的树种、密度及抚育方式，优化林分结构，种植有利于涵养水源和保持生物多样性的树木。
开展植树造林、育林、采伐林木及加工、从事林下经济等经营活动，应当按照相关环境保护要求，科学合理地使用农业投入品和回收、利用、处置相应的废弃物。
-/

/- 林业经营环保义务。林业经营须依环保要求合理使用农业投入品并妥善处理相应废弃物。 -/
def forestryCompliance (inputUse wasteManagement : Prop) : Prop :=
  inputUse ∧ wasteManagement

theorem forestryIncludesWasteManagement {i w : Prop} (h : forestryCompliance i w) : w :=
  h.2

example : forestryCompliance True True := ⟨trivial, trivial⟩
example : ¬ forestryCompliance True False := fun h => forestryIncludesWasteManagement h

end LocalLaw.«广东省».«肇庆市».«肇庆市农业水污染防治条例»
