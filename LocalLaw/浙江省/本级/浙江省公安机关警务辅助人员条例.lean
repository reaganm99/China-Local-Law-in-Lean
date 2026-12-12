import Std

/- 《浙江省公安机关警务辅助人员条例》
浙江省人民代表大会常务委员会 · 索引公布日 2022-09-29，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
-/

namespace LocalLaw.«浙江省».«本级».«浙江省公安机关警务辅助人员条例»

/- 原文
第十三条　下列人员应聘辅警的，其学历可以放宽至高中（中专），并可以优先录取：
（一）烈士遗属，因公牺牲的军人、人民警察、辅警的遗属，病故军人遗属；
（二）退役军人；
（三）国家综合性消防救援队伍转退的救援人员；
（四）见义勇为人员；
（五）国家和省规定的其他人员。
-/

/- 辅警招聘学历放宽及优先录取的适用类别。条文所列类别的应聘人员可以适用学历放宽至高中（中专）及优先录取。 -/
def recruitmentMeasuresAvailable (applying eligibleSurvivor veteran
    formerRescuer recognizedGoodSamaritan otherPrescribed : Bool) : Bool :=
  applying && (eligibleSurvivor || veteran || formerRescuer ||
    recognizedGoodSamaritan || otherPrescribed)

theorem veteranQualifiesForRecruitmentMeasures
    (survivor rescuer goodSamaritan other : Bool) :
    recruitmentMeasuresAvailable true survivor true rescuer goodSamaritan other = true := by
  simp [recruitmentMeasuresAvailable]

example : recruitmentMeasuresAvailable true false false true false false = true := by decide
example : recruitmentMeasuresAvailable true false false false false false = false := by decide

/- 原文
第三十九条　辅警在履行职责过程中，遇有下列情形之一的，应当主动申请回避，当事人或者其法定代理人有权提出回避申请：
（一）是案（事）件的当事人或者是当事人的近亲属的；
（二）本人或者其近亲属与案（事）件有利害关系的；
（三）与案（事）件当事人有其他关系，可能影响公正处理的。
前款规定的回避，由使用辅警的公安机关相关负责人决定。
-/

/- 辅警履职中的主动回避申请。履职中系案（事）件当事人或其近亲属，本人或近亲属有利害关系，或者与当事人有其他关系且可能影响公正处理，应主动申请回避。 -/
def recusalApplicationRequired (onDuty partyOrCloseRelative interest
    otherRelationship possibleFairnessImpact : Bool) : Bool :=
  onDuty && (partyOrCloseRelative || interest ||
    (otherRelationship && possibleFairnessImpact))

theorem otherRelationshipRequiresFairnessConcern (possibleFairnessImpact : Bool) :
    recusalApplicationRequired true false false true possibleFairnessImpact =
      possibleFairnessImpact := by
  cases possibleFairnessImpact <;> decide

example : recusalApplicationRequired true false false true true = true := by decide
example : recusalApplicationRequired true false false true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省公安机关警务辅助人员条例»
