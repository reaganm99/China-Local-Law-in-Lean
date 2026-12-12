import Std

/- 《常州市轨道交通条例》
常州市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
-/

namespace LocalLaw.«江苏省».«常州市».«常州市轨道交通条例»

/- 原文
第十二条　建（构）筑物需要与轨道交通站点连通的，其所有权人应当征得轨道交通经营单位同意，依法办理相关手续，并承担相关费用。
-/

/- 与轨道交通站点连通。建（构）筑物需要连通时，所有权人须取得轨道交通经营单位同意、依法办理手续并承担费用。 -/
def art12Connection (connectionNeeded operatorConsent filedProcedures paysCosts : Bool) : Bool :=
  !connectionNeeded || (operatorConsent && filedProcedures && paysCosts)

theorem art12_connection_iff (consent procedures costs : Bool) :
    art12Connection true consent procedures costs = true ↔
      consent = true ∧ procedures = true ∧ costs = true := by
  simp [art12Connection, Bool.and_eq_true, and_assoc]

example : art12Connection true true true true = true := rfl
example : art12Connection true true true false = false := rfl

/- 原文
第三十五条　学龄前儿童以及不能辨认或者不能控制自己行为的人，应当在看护人的陪护下进站、乘车。
-/

/- 进站乘车陪护。学龄前儿童以及不能辨认或不能控制自己行为的人须由看护人陪护进站、乘车。 -/
def art35EscortCompliant (preschool canRecognize canControl escorted : Bool) : Bool :=
  escorted || (!preschool && canRecognize && canControl)

theorem art35_unaccompanied_iff (preschool recognize control : Bool) :
    art35EscortCompliant preschool recognize control false = true ↔
      preschool = false ∧ recognize = true ∧ control = true := by
  simp [art35EscortCompliant, Bool.and_eq_true, and_assoc]

example : art35EscortCompliant false true true false = true := rfl
example : art35EscortCompliant false true false false = false := rfl
example : art35EscortCompliant true true true true = true := rfl

end LocalLaw.«江苏省».«常州市».«常州市轨道交通条例»
