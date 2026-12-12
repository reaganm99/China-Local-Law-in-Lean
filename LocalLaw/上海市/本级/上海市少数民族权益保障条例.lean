import Std

/- 《上海市少数民族权益保障条例》
上海市人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2025-11-27
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
-/

namespace LocalLaw.«上海市».«上海市少数民族权益保障条例»

/- 原文
第二十一条　清真食品单位的领导成员和职工中，应当保持适当比例的有清真饮食习惯的少数民族公民。清真单位的职工应当自觉尊重少数民族的饮食习惯。
清真食品单位实行承包或者租赁时的承包人或者租赁者、个体清真食品经营者，一般应当是具有清真饮食习惯的少数民族公民。不具备上述条件的，其承包人、租赁者、经营者，必须事先接受清真食品行业培训，并取得合格证书。
-/

/- 第二款规定的人员培训要求。清真食品单位的承包人、租赁者和个体清真食品经营者不同时具备少数民族公民身份和清真饮食习惯时，必须事先接受行业培训并取得合格证书 -/
inductive HalalOperatorRole where
  | contractor
  | lessee
  | individualOperator

def halalTrainingAndCertificateRequired (_role : HalalOperatorRole)
    (isMinorityCitizen hasHalalDietaryCustom : Bool) : Bool :=
  !(isMinorityCitizen && hasHalalDietaryCustom)

theorem halalTrainingRequiredForMissingQualification (role : HalalOperatorRole)
    (isMinorityCitizen hasHalalDietaryCustom : Bool) :
    halalTrainingAndCertificateRequired role isMinorityCitizen hasHalalDietaryCustom = true ↔
      isMinorityCitizen = false ∨ hasHalalDietaryCustom = false := by
  cases role <;> cases isMinorityCitizen <;> cases hasHalalDietaryCustom <;> decide

example : halalTrainingAndCertificateRequired .contractor true false = true := by decide
example : halalTrainingAndCertificateRequired .lessee true true = false := by decide

/- 原文
第二十二条　拆迁清真食品供应点，应当坚持同等条件“拆一还一”、就近安置的原则。因市政建设需要而拆迁的，应当事先征求市或者区民族事务行政主管部门的意见，统筹安排；因非市政建设需要而拆迁的，应当征得市或者区民族事务行政主管部门的同意。在拆迁过渡期间应当设立临时清真食品供应点，并给予必要的经济补偿。
-/

/- 清真食品供应点拆迁的主管部门程序。因市政建设需要拆迁的，事先征求市或区民族事务行政主管部门的意见；因非市政建设需要拆迁的，征得市或区民族事务行政主管部门同意 -/
def halalRelocationAuthorityProcedureMet
    (municipalConstruction priorConsultation authorityConsent : Bool) : Bool :=
  if municipalConstruction then priorConsultation else authorityConsent

theorem halalRelocationProcedureByPurpose
    (municipalConstruction priorConsultation authorityConsent : Bool) :
    halalRelocationAuthorityProcedureMet municipalConstruction priorConsultation authorityConsent = true ↔
      (municipalConstruction = true ∧ priorConsultation = true) ∨
      (municipalConstruction = false ∧ authorityConsent = true) := by
  cases municipalConstruction <;> cases priorConsultation <;> cases authorityConsent <;> decide

example : halalRelocationAuthorityProcedureMet true true false = true := by decide
example : halalRelocationAuthorityProcedureMet false true false = false := by decide
example : halalRelocationAuthorityProcedureMet false false true = true := by decide

end LocalLaw.«上海市».«上海市少数民族权益保障条例»
