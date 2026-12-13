import Std

/- 条文只译明示的法律条件。适用事实与专业结论由外部提供。
省略号标明未引录部分。示例只测试所述分支，不作个案认定。 -/

namespace LocalLaw.Supplement

/- 《重庆市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
原文节选
第二十二条（节选）　配备有……的乡、镇、街道办事处，应当……。……配备有……的企业，应当……。
两类主体的分别适用
配备条件按原条由外部认定。分别返回乡、镇、街道办事处一支和企业一支的适用性，不能仅凭主体名称推定条件成立。
-/
def check_dd5608711513_22 (covered township town subdistrict enterprise : Bool) : Bool × Bool :=
  (covered && (township || (town || subdistrict)), covered && enterprise)

theorem rule_dd5608711513_22 (covered township town subdistrict enterprise : Bool) :
    let result := check_dd5608711513_22 covered township town subdistrict enterprise
    (result.1 = true ↔ covered = true ∧ (township = true ∨ town = true ∨ subdistrict = true)) ∧
    (result.2 = true ↔ covered = true ∧ enterprise = true) := by
  simp [check_dd5608711513_22]
example : check_dd5608711513_22 true true false false false = (true, false) := by decide
example : check_dd5608711513_22 true false true false false = (true, false) := by decide
example : check_dd5608711513_22 true false false true false = (true, false) := by decide
example : check_dd5608711513_22 true false false false true = (false, true) := by decide
example : check_dd5608711513_22 false true false false true = (false, false) := by decide
example : check_dd5608711513_22 true false false false false = (false, false) := by decide

end LocalLaw.Supplement
