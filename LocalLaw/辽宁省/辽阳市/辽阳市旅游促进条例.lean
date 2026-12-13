import Std

/- 《辽阳市旅游促进条例》
辽阳市人民代表大会常务委员会 · 索引公布日 2025-04-24，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
-/

namespace LocalLaw.«辽宁省».«辽阳市».«辽阳市旅游促进条例»

/- 原文
第十条　市、县（市、区）人民政府应当依托辽阳历史文化名城优势，发掘利用辽阳白塔、燕州城山城、东京城等历史文化遗存，推进长城国家文化公园建设；依托雷锋纪念馆、李兆麟故居、白乙化故居等本地红色资源，开发红色旅游精品项目，推动爱国主义教育和红色基因传承；依托汤河镇、前杜村、太子岛村等国家级、省级乡村旅游重点村镇，开发“乡村四时好风光”旅游线路，促进乡村旅游提质增效。
-/

/- 市、县（市、区）人民政府依托乡村旅游重点村镇开发旅游线路。市、县（市、区）人民政府应当依托国家级、省级乡村旅游重点村镇开发“乡村四时好风光”旅游线路。 -/
def ruralRouteDevelopmentDuty (coveredGovernment national provincial : Bool) : Prop :=
  coveredGovernment = true ∧ (national = true ∨ provincial = true)

theorem ruralRouteDutyAtEitherDesignationLevel
    (coveredGovernment national provincial : Bool)
    (government : coveredGovernment = true) :
    ruralRouteDevelopmentDuty coveredGovernment national provincial ↔
      (national = true ∨ provincial = true) := by
  simp [ruralRouteDevelopmentDuty, government]

example : ruralRouteDevelopmentDuty true false true := by
  unfold ruralRouteDevelopmentDuty
  decide

example : ruralRouteDevelopmentDuty true true false := by
  unfold ruralRouteDevelopmentDuty
  decide

example : ¬ ruralRouteDevelopmentDuty true false false := by
  unfold ruralRouteDevelopmentDuty
  decide

end LocalLaw.«辽宁省».«辽阳市».«辽阳市旅游促进条例»
