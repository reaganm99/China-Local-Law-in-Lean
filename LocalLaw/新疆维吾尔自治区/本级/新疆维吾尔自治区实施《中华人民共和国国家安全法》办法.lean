import Std

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-06-01，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国国家安全法》办法»

/- 原文
第六条　自治区将国家安全教育纳入国民教育体系和公务员教育培训体系，组织开展多种形式的国家安全培训。
国家机关、人民团体、企事业单位和其他社会组织应当对本单位人员进行国家安全教育，组织开展全民国家安全教育日活动，提高维护国家安全的意识和能力。
广播电视、电影、报刊、互联网等媒体应当开展国家安全宣传教育，增强全民国家安全意识。
-/

/- 第一款教育培训。自治区将有关教育纳入国民教育体系和公务员教育培训体系，并组织多种形式培训。 -/
def article6Education (nationalEducation civilServiceEducation variedTraining : Prop) : Prop :=
  nationalEducation ∧ civilServiceEducation ∧ variedTraining

theorem article6_both_education_systems
    (h : article6Education nationalEducation civilServiceEducation variedTraining) :
    nationalEducation ∧ civilServiceEducation :=
  ⟨h.1, h.2.1⟩

example : article6Education True True True := by unfold article6Education; decide
example : ¬ article6Education True False True := by unfold article6Education; decide

/- 原文
第十条　县级以上人民政府应当对在维护国家安全工作中作出突出贡献的个人和组织按照国家和自治区有关规定给予表彰和奖励。
-/

/- 突出贡献的表彰和奖励。县级以上人民政府按照国家和自治区有关规定，对作出突出贡献的个人和组织给予表彰和奖励。 -/
def article10Recognition (countyOrAbove outstanding recognized rewarded : Prop) : Prop :=
  countyOrAbove ∧ outstanding → recognized ∧ rewarded

theorem article10_award_required (hg : countyOrAbove) (hc : outstanding)
    (hn : ¬ rewarded) : ¬ article10Recognition countyOrAbove outstanding recognized rewarded :=
  fun h => hn (h ⟨hg, hc⟩).2

example : article10Recognition True True True True := by unfold article10Recognition; decide
example : ¬ article10Recognition True True True False := by unfold article10Recognition; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国国家安全法》办法»
