import Std

/- 《镇江市档案条例》
镇江市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市档案条例»

/- 原文
第十一条　综合档案馆可以为获得功勋荣誉和国家级表彰奖励、对国家和社会做出突出贡献以及其他有重要影响的人士分类建立人物档案。
-/

/- 综合档案馆分类建立人物档案所涉及的人士。将获得功勋荣誉和国家级表彰奖励、作出突出贡献、具有其他重要影响作为三类对象。 -/
def personalArchivePermitted
    (honorsAndNationalAwards outstandingContribution otherSignificantInfluence : Bool) : Bool :=
  honorsAndNationalAwards || outstandingContribution || otherSignificantInfluence

theorem influentialPersonMayBeArchived (honors contribution : Bool) :
    personalArchivePermitted honors contribution true = true := by
  cases honors <;> cases contribution <;> rfl

example : personalArchivePermitted false true false = true := rfl
example : personalArchivePermitted false false false = false := rfl

/- 原文
第十三条　新闻出版、广播电视等相关单位应当做好图片、音像等档案资料的收集、整理、保管和利用工作，定期移交同级综合档案馆。
机关、群团组织、国有企业事业单位编著的书籍、报刊、音像制品等，应当及时向同级综合档案馆送交样本。
-/

/- 第二款规定的编著单位、制品样本及送交对象。机关、群团组织和国有企业事业单位编著书籍、报刊、音像制品等，应及时向同级综合档案馆送交样本。 -/
def sampleTransferSatisfied
    (coveredAuthor coveredPublication deliveredPromptly peerLevelGeneralArchive : Bool) : Bool :=
  !(coveredAuthor && coveredPublication) || (deliveredPromptly && peerLevelGeneralArchive)

theorem sampleTransferConditions (prompt peer : Bool) :
    sampleTransferSatisfied true true prompt peer = (prompt && peer) := rfl

example : sampleTransferSatisfied true true true true = true := rfl
example : sampleTransferSatisfied true true true false = false := rfl
example : sampleTransferSatisfied false true false false = true := rfl

end LocalLaw.«江苏省».«镇江市».«镇江市档案条例»


/- 《镇江市档案条例》
镇江市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市档案条例».Extra3

/- 原文
第三条　本条例所称档案，是指过去和现在的机关、团体、企业事业单位和其他组织以及个人从事经济、政治、文化、社会、生态文明、军事、外事、科技等活动直接形成的，对国家和社会有保存价值的各种文字、图表、声像、实物、电子数据等不同形式的历史记录。
-/

/- 档案定义中的形成方式、载体与保存价值。档案须为条例所列主体从事相关活动直接形成且对国家和社会有保存价值的历史记录；载体可为电子数据或其他形式。 -/
inductive RecordMedium where
  | writing | chart | audiovisual | object | electronicData | other

def qualifiesAsArchive (_medium : RecordMedium)
    (directlyFormedByCoveredActivity historicalRecord preservationValue : Bool) : Bool :=
  directlyFormedByCoveredActivity && historicalRecord && preservationValue

theorem indirectRecordOutsideDefinition (medium : RecordMedium)
    (historicalRecord preservationValue : Bool) :
    qualifiesAsArchive medium false historicalRecord preservationValue = false := by
  rfl

example : qualifiesAsArchive .electronicData true true true = true := by decide
example : qualifiesAsArchive .writing true true false = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市档案条例».Extra3
