import Std

/- 《温州市儿童友好城市建设促进条例》
温州市人民代表大会 · 索引公布日 2025-04-07，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
-/

namespace LocalLaw.«浙江省».«温州市».«温州市儿童友好城市建设促进条例»

/- 原文
第九条　市人民政府建立儿童友好城市建设指标体系，定期测算儿童友好城市发展指数，并作为儿童友好城市建设工作成效评估、政府督查等的重要依据。
测算儿童友好城市发展指数，应当注重结合儿童及其父母或者其他监护人的获得感和满意度。
-/

/- 第二款。测算发展指数时，兼顾儿童本人以及父母或其他监护人的获得感和满意度 -/
def indexPerspectives (childGain childSatisfaction parentGain parentSatisfaction
    guardianGain guardianSatisfaction : Bool) : Bool :=
  childGain && childSatisfaction &&
    ((parentGain && parentSatisfaction) || (guardianGain && guardianSatisfaction))

theorem indexNeedsAdultPerspective (childGain childSatisfaction parentGain
    parentSatisfaction guardianGain guardianSatisfaction : Bool)
    (hp : (parentGain && parentSatisfaction) = false)
    (hg : (guardianGain && guardianSatisfaction) = false) :
    indexPerspectives childGain childSatisfaction parentGain parentSatisfaction
      guardianGain guardianSatisfaction = false := by
  simp [indexPerspectives, hp, hg]

example : indexPerspectives true true false false true true = true := by decide
example : indexPerspectives true true true false false true = false := by decide

/- 原文
第十六条　市、县（市、区）卫生健康、文化广电旅游、市场监督管理等部门应当按照各自职责落实监督抽查和风险监测，依法对涉及儿童的食品、药品、玩具、用具和游戏游艺设备、游乐设施开展监督管理。
教育、卫生健康、市场监督管理等部门应当监督、指导学校、幼儿园、托育机构加强食堂运营管理规范化建设，加强食品采购、贮存、加工、供餐和餐饮具清洗消毒等各环节管理，完善家长代表参与校园食品安全监督检查、满意度测评等工作机制，开展合理膳食、反食品浪费和食品安全教育，为在校、在园、在托集中用餐儿童提供均衡营养、健康安全膳食。
-/

/- 第二款中家长代表参与机制。在食堂运营管理监督指导中，完善家长代表参与食品安全监督检查和满意度测评等机制 -/
def parentParticipationMechanisms (inspection satisfactionSurvey : Bool) : Bool :=
  inspection && satisfactionSurvey

theorem parentInspectionAloneInsufficient (inspection : Bool) :
    parentParticipationMechanisms inspection false = false := by
  simp [parentParticipationMechanisms]

example : parentParticipationMechanisms true true = true := by decide
example : parentParticipationMechanisms true false = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市儿童友好城市建设促进条例»
