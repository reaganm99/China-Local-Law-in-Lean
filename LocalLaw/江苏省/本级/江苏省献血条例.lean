import Std

/- 《江苏省献血条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-05-27
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
-/

namespace LocalLaw.«江苏省».«本级».«江苏省献血条例»

/- 原文
第三十一条　县级以上地方人民政府设立献血奖。符合下列情形之一的，由县级以上地方人民政府和红十字会给予表彰和奖励：
（一）无偿献血量累计一千毫升以上的个人；
（二）超额完成年度献血计划的单位；
（三）在献血宣传、教育、组织动员以及采供血、医疗临床用血工作中成绩显著的单位和个人；
（四）在医疗临床用血新技术的研究和推广中成绩显著的单位和个人；
（五）对献血事业捐赠或者作出特殊贡献的单位和个人。
-/

/- 第五项。个人或者单位为献血事业作出捐赠或者特殊贡献的，属于表彰和奖励对象。 -/
def contributionRecognition (isIndividual isUnit donated specialContribution : Bool) : Prop :=
  (isIndividual = true ∨ isUnit = true) ∧ (donated = true ∨ specialContribution = true)

theorem recognition_for_contribution_iff (donated specialContribution : Bool) :
    contributionRecognition true false donated specialContribution ↔
      donated = true ∨ specialContribution = true := by
  simp [contributionRecognition]

example : contributionRecognition false true true false := by unfold contributionRecognition; decide
example : ¬ contributionRecognition true false false false := by unfold contributionRecognition; decide

/- 原文
第三十二条　在本省获得国家无偿献血奉献奖、无偿捐献造血干细胞奖和无偿献血志愿服务终身荣誉奖的个人，可以凭相关证件免费游览政府投资主办的公园、旅游风景区等场所，到政府举办的医疗机构就诊免交普通门诊诊察费，免费乘坐城市公共交通工具。
前款规定的国家奖项评出前，在本省无偿献血、无偿捐献造血干细胞、无偿献血志愿服务达到相关奖项标准的，享受前款规定的免费待遇。
设区的市、县（市、区)可以根据本地实际，制定本行政区域关爱献血者的具体措施。
-/

/- 前两款所列免费乘坐城市公共交通和免费游览待遇。在本省获得条文所列国家奖项的个人，凭相关证件享受两项待遇。在奖项评出前，在本省达到相关奖项标准的个人也享受两项待遇。 -/
def freePublicTravelOrAdmission
    (awardInProvince hasCredential awardPending meetsStandardInProvince : Bool) : Prop :=
  (awardInProvince = true ∧ hasCredential = true) ∨
  (awardPending = true ∧ meetsStandardInProvince = true)

theorem advance_access_iff (awardPending meetsStandardInProvince : Bool) :
    freePublicTravelOrAdmission false false awardPending meetsStandardInProvince ↔
      awardPending = true ∧ meetsStandardInProvince = true := by
  simp [freePublicTravelOrAdmission]

example : freePublicTravelOrAdmission true true false false := by unfold freePublicTravelOrAdmission; decide
example : freePublicTravelOrAdmission false false true true := by unfold freePublicTravelOrAdmission; decide
example : ¬ freePublicTravelOrAdmission false false false true := by unfold freePublicTravelOrAdmission; decide

end LocalLaw.«江苏省».«本级».«江苏省献血条例»
