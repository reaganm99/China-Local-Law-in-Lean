import Std

/- 《湛江市城区市容和环境卫生管理条例》
湛江市人民代表大会常务委员会 · 索引公布日 2021-12-08，施行日 2021-12-08
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
-/

namespace LocalLaw.«广东省».«湛江市».«湛江市城区市容和环境卫生管理条例»

/- 原文
第三条　市容和环境卫生管理工作实行统一领导、分区负责、专业服务、公众参与、社会监督的原则。
-/

/- 管理原则。统一领导、分区负责、专业服务、公众参与和社会监督同时具备。 -/
def article3Applies (unified divided professional participation oversight : Bool) : Bool :=
  unified && divided && professional && participation && oversight

theorem a3_managementPrinciples (unified divided professional participation oversight : Bool) (h_unified : unified = true) (h_divided : divided = true) (h_professional : professional = true) (h_participation : participation = true) (h_oversight : oversight = true) :
    article3Applies unified divided professional participation oversight = true := by
  simp [article3Applies, h_unified, h_divided, h_professional, h_participation, h_oversight]

example : article3Applies true true true true true = true := by decide
example : article3Applies true true true true false = false := by decide

/- 原文
第二十四条　霓虹灯、标语、招牌、电子显示牌、灯箱、广告栏等户外广告设施，应当按照规定设置，符合城市容貌标准。
设置单位或者个人应当对户外广告设施进行日常维护保养，加强安全检查，对图案、文字、灯光显示不全或者污浊、腐蚀、陈旧、破损等影响市容市貌及存在安全隐患的，应当及时维修或者更换。
-/

/- 广告设施的维修或更换。设施缺陷影响市容或构成安全隐患时，设置者须及时维修或更换。 -/
def article24Applies (defect affectsAppearance hazard : Bool) : Bool :=
  defect && (affectsAppearance || hazard)

theorem a24_repairDuty (defect affectsAppearance hazard : Bool) (h_defect : defect = true) (h_affectsAppearance : affectsAppearance = true) :
    article24Applies defect affectsAppearance hazard = true := by
  simp [article24Applies, h_defect, h_affectsAppearance]

example : article24Applies true true false = true := by decide
example : article24Applies true false false = false := by decide

/- 原文
第三十八条　收集、运输生活垃圾的单位和个人不得混合收运已分类的生活垃圾，应当合理安排时间、地点、方式，做到日产日清，降低对道路交通和市民休息的影响，减少对环境的二次污染。
-/

/- 分类收集运输。已分类的生活垃圾不得混合收运。 -/
def article38Applies (sorted mixedTransport : Bool) : Bool :=
  sorted && mixedTransport

theorem a38_mixedTransportProhibited (sorted mixedTransport : Bool) (h_sorted : sorted = true) (h_mixedTransport : mixedTransport = true) :
    article38Applies sorted mixedTransport = true := by
  simp [article38Applies, h_sorted, h_mixedTransport]

example : article38Applies true true = true := by decide
example : article38Applies false true = false := by decide

end LocalLaw.«广东省».«湛江市».«湛江市城区市容和环境卫生管理条例»
