import Std

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
江苏省人民代表大会常务委员会 · 索引公布日 1997-07-31
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国传染病防治法》办法»

/- 原文
第三十六条　传染病管理监督员、传染病管理检查员因工作调动或者其他原因停聘、解聘，其有关证件必须交回原发证机关，有关传染病防治监督管理材料、档案全部交回所在单位或者移交接任者。
-/

/- 停聘或解聘后的证件交回和档案移交。以是否停聘、解聘为触发条件。证件须交回原发证机关，材料档案须全部交回所在单位或者移交接任者。 -/
def separationHandoverComplies (appointmentSuspended appointmentEnded
    credentialReturnedToIssuer allFilesReturnedToUnit allFilesHandedToSuccessor : Bool) : Bool :=
  !(appointmentSuspended || appointmentEnded) ||
    (credentialReturnedToIssuer && (allFilesReturnedToUnit || allFilesHandedToSuccessor))

theorem separationRequiresCredentialReturn (returnedToUnit handedToSuccessor : Bool) :
    separationHandoverComplies true false false returnedToUnit handedToSuccessor = false := by
  rfl

example : separationHandoverComplies false true true false true = true := by decide
example : separationHandoverComplies true false true false false = false := by decide

/- 原文
第四十二条　经营、销售境外旧服装的，由县级以上政府工商行政管理部门没收旧服装和违法所得，可并处旧服装等值百分之二十的罚款，责令停业整顿或者吊销营业执照。没收的旧服装应当集中销毁。
-/

/- 经营或销售境外旧服装所涉拟并处罚款金额。以旧服装总价值为计价基础，拟并处罚款时金额为该价值的百分之二十。使用非负有理数的自然数分子表示金额，分母固定为五。 -/
def matchesAdditionalFine (operates sells : Bool) (clothingValue fineFifths : Nat) : Prop :=
  (operates = true ∨ sells = true) ∧ fineFifths = clothingValue

theorem additionalFineIsOneFifthOfValue (operates sells : Bool)
    (clothingValue fineFifths : Nat)
    (eligibility : matchesAdditionalFine operates sells clothingValue fineFifths) :
    fineFifths = clothingValue :=
  eligibility.2

example : matchesAdditionalFine false true 103 103 := by
  unfold matchesAdditionalFine
  decide
example : ¬ matchesAdditionalFine true false 103 100 := by
  unfold matchesAdditionalFine
  decide

end LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国传染病防治法》办法»
