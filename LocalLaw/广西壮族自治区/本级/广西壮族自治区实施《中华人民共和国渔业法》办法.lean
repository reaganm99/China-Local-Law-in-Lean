import Std

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-03-31，施行日 2016-03-31
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国渔业法》办法»

/- 原文
第二十四条　对符合捕捞条件的单位和个人，县级以上人民政府渔业行政主管部门应当自收到申请之日起15日内完成捕捞许可证的审核、发证工作；对不符合发证条件的，应当作出不予发证的书面决定并说明理由。
-/

/- 捕捞许可证申请处理。符合条件的申请在收到后十五日内完成审核和发证，不符合的作出书面不予核发决定并说明理由。 -/
def article24ProcessingCompliant
    (eligible reviewed issued writtenRefusal reasonsStated : Bool) (elapsedDays : Nat) : Bool :=
  if eligible then reviewed && issued && decide (elapsedDays ≤ 15)
  else writtenRefusal && reasonsStated

theorem refusalRequiresReasons (reviewed issued writtenRefusal : Bool) (elapsedDays : Nat) :
    article24ProcessingCompliant false reviewed issued writtenRefusal false elapsedDays = false := by
  simp [article24ProcessingCompliant]

example : article24ProcessingCompliant true true true false false 15 = true := by decide
example : article24ProcessingCompliant true true true false false 16 = false := by decide
example : article24ProcessingCompliant false false false true true 16 = true := by decide

/- 原文
第四十条　涂改、买卖、出租或者以其他形式转让捕捞许可证的，没收违法所得，吊销捕捞许可证，可以并处五百元以上三千元以下罚款；情节严重的，可以并处三千元以上五千元以下罚款；情节特别严重的，可以并处五千元以上一万元以下罚款。
-/

/- 捕捞许可证违法转让罚款。对涂改、买卖、出租或以其他形式转让许可证的行为，按情节区分可以并处的罚款区间。 -/
inductive Article40Severity where
  | ordinary
  | serious
  | especiallySerious

def article40OptionalFineRange : Article40Severity → Nat × Nat
  | .ordinary => (500, 3000)
  | .serious => (3000, 5000)
  | .especiallySerious => (5000, 10000)

theorem especiallySeriousFineRange :
    article40OptionalFineRange .especiallySerious = (5000, 10000) := rfl

example : article40OptionalFineRange .serious = (3000, 5000) := by decide
example : article40OptionalFineRange .ordinary ≠ (5000, 10000) := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国渔业法》办法»
