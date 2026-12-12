import Std

/-
《四川省人口与计划生育条例》第24条第二款（2025年11月26日第七次修正）
https://epaper.scdaily.cn/shtml/scrb/20251207/1065239.html
建模范围　符合条例规定生育的夫妻，女方生育假延长 90 日。生育第三个子女的女方经本人申请并获所在单位同意，还可以再延长 30 日。
修改决定见 https://www.scspc.gov.cn/jyjd/202512/152007.html
假定生育符合本条例。只表示本款列明的两种整段方案，排除国家规定的假期。
“可以”保留选择空间，不推定已实际休假，也不判断能否按日拆分。
-/

namespace LocalLaw.«四川省».«生育假»

/- 原文 · 第二十四条（全条）
第二十四条　依法办理结婚登记的夫妻享受婚假二十日，在结婚登记前参加婚前医学检查的，增加婚假五日。
符合本条例规定生育子女的夫妻，除国家规定外，延长女方生育假九十日；生育第三个子女的女方，经本人申请及所在单位同意，还可以再延长生育假三十日。男方享受护理假三十日。
子女三周岁以下的夫妻，按照子女满周岁计算，每年分别享受累计十个工作日的育儿假。
婚假、生育假、护理假、育儿假期间视为出勤，工资福利待遇不受影响。县级以上地方人民政府及用人单位应当保障婚假、生育假、护理假、育儿假待遇落实。
-/
def available (third applied approved : Bool) (days : Nat) : Prop :=
  days = 90 ∨ (third = true ∧ applied = true ∧ approved = true ∧ days = 90 + 30)

theorem fullExtension (third applied approved : Bool) :
    available third applied approved 120 ↔
      third = true ∧ applied = true ∧ approved = true := by
  simp [available]

example : available true true true 90 := by left; rfl
example : available true true true 120 := by simp [available]
example : ¬ available true true false 120 := by simp [available]

end LocalLaw.«四川省».«生育假»
