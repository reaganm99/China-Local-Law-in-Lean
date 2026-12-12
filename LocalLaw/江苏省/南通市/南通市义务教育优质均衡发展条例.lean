import Std

/-!
《南通市义务教育优质均衡发展条例》 · 2020年9月18日通过，2020年11月27日江苏省人大常委会批准
https://www.jsrd.gov.cn/qwfb/d_sjfg/202012/t20201209_1191565.shtml

第9条第一句（推荐指标下限）　县级教育主管部门应将本行政区域内优质普通高中招生计划数至少 70% 作为推荐指标。

总数是本行政区域内优质普通高中的招生计划数，指标数不能超过总数。
只核验推荐指标总额，不规定如何将整数名额按各初中应届毕业生总数等比例分配。
-/

namespace LocalLaw.«江苏省».«南通市».«招生计划»

/- 原文 · 第九条（全文）
第九条　县级教育主管部门应当将本行政区域内优质普通高中不低于百分之七十的招生计划数作为推荐指标，按照各初中学校应届毕业生总数进行等比例分配，逐步提高农村学校和薄弱学校学生升入优质普通高中的比例。推荐办法由县级教育主管部门制定。
-/
def satisfies (seats quota : Nat) : Prop :=
  quota ≤ seats ∧ 70 * seats ≤ 100 * quota

def minimum (seats : Nat) : Nat := (7 * seats + 9) / 10

theorem least_quota (seats : Nat) :
    satisfies seats (minimum seats) ∧
      ∀ quota, satisfies seats quota → minimum seats ≤ quota := by
  unfold minimum satisfies
  constructor
  · omega
  · intro quota h
    omega

example : minimum 100 = 70 ∧ minimum 101 = 71 := by decide
example : ¬ satisfies 101 70 := by unfold satisfies; decide

end LocalLaw.«江苏省».«南通市».«招生计划»
