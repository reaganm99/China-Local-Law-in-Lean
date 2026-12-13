import Std

/- 条文只译明示的法律条件。适用事实与专业结论由外部提供。
省略号标明未引录部分。示例只测试所述分支，不作个案认定。 -/

namespace LocalLaw.Supplement

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第三十五条（节选）　……控制用地范围是指……。……本条例所称的危及人防工程设施安全范围是指……城区……城乡结合部……
定义的地域分支
只译两个定义分别提到的城区与城乡结合部。land 指第一款的用地范围，safety 指第二款的安全范围。须按同一术语、同一地域分支核对引用，事实归类由外部给定，不计算边界。
-/
inductive Term_905357760079_35 where
  | land | safety
deriving DecidableEq

inductive Area_905357760079_35 where
  | urban | fringe
deriving DecidableEq

-- 仅在已确认属于上述两类的材料中比对概念与地域，两者均须一致。
def check_905357760079_35 (query record : Term_905357760079_35) (place cited : Area_905357760079_35) : Bool :=
  decide (query = record ∧ place = cited)

theorem rule_905357760079_35 (query record : Term_905357760079_35) (place cited : Area_905357760079_35) :
    check_905357760079_35 query record place cited = true ↔ query = record ∧ place = cited := by
  simp [check_905357760079_35]
example : check_905357760079_35 .land .land .urban .urban = true := by decide
example : check_905357760079_35 .safety .safety .fringe .fringe = true := by decide
example : check_905357760079_35 .land .safety .urban .urban = false := by decide
example : check_905357760079_35 .safety .safety .urban .fringe = false := by decide

end LocalLaw.Supplement
