import Std

/- 《临汾市文明行为促进条例》
临汾市人民代表大会常务委员会 · 索引公布日 2025-12-04，施行日 2025-12-04
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市文明行为促进条例»

/- 原文
第十四条　公民应当自觉遵守下列社区文明行为规范：
（一）遵守社区管理制度，爱护社区公共空间和生活设施，不私搭乱建乱堆；不擅自改装、连接户外电线、网线、电话线或者上下水、天燃气、暖气管道等；
（二）规范存放电动自行车，不在共用楼梯间、楼道或者疏散通道、安全出口等共用区域停放电动自行车；
（三）在小区驾驶机动车辆谨慎慢行，不鸣喇叭，有序停放；
（四）不占用、堵塞、封闭消防通道，不妨碍他人通行；
（五）不在公共区域私自种植花草菜蔬；
（六）饲养动物，不得干扰他人正常生活；携犬只出户应当由成年人用束犬链（绳）牵领，避免伤害、惊扰他人；
（七）从事生产经营、进行房屋装修或者娱乐健身活动应当遵守噪声污染防治规定，不影响他人正常生活；
（八）法律、法规规定的其他社区文明行为规范。
-/

/- 第六项携犬出户。单列成年人牵领、使用束犬链绳及避免伤害惊扰的要求 -/
def dogOutingMeetsListedRules (adultHandler leashed avoidsHarm avoidsAlarm : Bool) : Prop :=
  adultHandler = true ∧ leashed = true ∧ avoidsHarm = true ∧ avoidsAlarm = true

theorem dogOutingMissingHandlingFails
    (adultHandler leashed avoidsHarm avoidsAlarm : Bool)
    (missing : adultHandler = false ∨ leashed = false) :
    ¬ dogOutingMeetsListedRules adultHandler leashed avoidsHarm avoidsAlarm := by
  intro meets
  rcases missing with noAdult | noLeash
  · have impossible := noAdult.symm.trans meets.1
    cases impossible
  · have impossible := noLeash.symm.trans meets.2.1
    cases impossible

example : dogOutingMeetsListedRules true true true true := by
  unfold dogOutingMeetsListedRules
  decide

example : ¬ dogOutingMeetsListedRules true true true false := by
  unfold dogOutingMeetsListedRules
  decide

/- 原文
第二十四条　公民应当文明观赏，在美术馆、纪念馆、博物馆、科普场馆、体育馆、剧场等场馆参加活动时应当遵守观赏礼仪，遵守拍照、录音、录像规定，服从现场管理，爱护场馆设施。
-/

/- 场馆活动中的行为要求。把观赏礼仪、拍照录音录像规定、现场管理及设施爱护作为并列条件 -/
def venueRulesMet (etiquette recordingRules onsiteManagement caresForFacilities : Prop) : Prop :=
  etiquette ∧ recordingRules ∧ onsiteManagement ∧ caresForFacilities

theorem venueRulesAfterEtiquetteAndRecording
    {etiquette recordingRules onsiteManagement caresForFacilities : Prop}
    (observesEtiquette : etiquette) (observesRecordingRules : recordingRules) :
    venueRulesMet etiquette recordingRules onsiteManagement caresForFacilities ↔
      onsiteManagement ∧ caresForFacilities := by
  constructor
  · intro meets
    exact meets.2.2
  · intro remaining
    exact ⟨observesEtiquette, observesRecordingRules, remaining⟩

example : venueRulesMet True True True True := ⟨trivial, trivial, trivial, trivial⟩

example : ¬ venueRulesMet True True False True := fun meets => meets.2.2.1

end LocalLaw.«山西省».«临汾市».«临汾市文明行为促进条例»


/- 《临汾市文明行为促进条例》
临汾市人民代表大会常务委员会 · 索引公布日 2025-12-04，施行日 2025-12-04
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市文明行为促进条例».Extra29

/- 原文
第二十九条　鼓励公民无偿献血和自愿捐献造血干细胞、遗体及器官，尊重和保护捐献人的捐献意愿、行为和人格尊严。
-/

/- 捐献鼓励与尊重保护。鼓励公民无偿献血和自愿捐献指定人体材料或遗体，并尊重和保护捐献意愿、行为和人格尊严。 -/
inductive LinfenDonation where
  | blood | hematopoieticStemCells | body | organ | other

def encouragesLinfenDonation (donation : LinfenDonation) (unpaid voluntary : Bool) : Bool :=
  match donation with
  | .blood => unpaid
  | .hematopoieticStemCells | .body | .organ => voluntary
  | .other => false

def protectsDonor (will conduct dignity : Bool) : Bool := will && conduct && dignity

theorem organDonationRequiresVoluntariness (unpaid voluntary : Bool) :
    encouragesLinfenDonation .organ unpaid voluntary = true ↔ voluntary = true := by rfl

example : encouragesLinfenDonation .blood true true = true := by decide
example : encouragesLinfenDonation .body true false = false := by decide
example : protectsDonor true true false = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市文明行为促进条例».Extra29
