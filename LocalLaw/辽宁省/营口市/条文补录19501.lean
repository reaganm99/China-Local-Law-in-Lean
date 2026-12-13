import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第四十九条（节选）　擅自在城市公共供水管道上取水，非消防需要擅自启用消火栓取水，采取改装、更换、绕过、干扰、破坏水表，拆卸水表表封、表锁、对磁卡水表非法充值等方式违法用水的，违法用水量能够查实的，按照查实的用水量计算补交水费；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_32a51c9df1f8_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "擅自在城市公共供水管道上取水，非消防需要擅自启用消火栓取水，采取改装、更换、绕过、干扰、破坏水表，拆卸水表表封、表锁、对磁卡水表非法充值等方式违法用水的，违法用水量能够查实的" && !excepted && true then some "按照查实的用水量计算补交水费" else none
theorem rule_32a51c9df1f8_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_32a51c9df1f8_49 s c e stage).isSome = true ↔
    s = true ∧ c "擅自在城市公共供水管道上取水，非消防需要擅自启用消火栓取水，采取改装、更换、绕过、干扰、破坏水表，拆卸水表表封、表锁、对磁卡水表非法充值等方式违法用水的，违法用水量能够查实的" = true ∧ e = false := by
  simp [check_32a51c9df1f8_49, and_assoc, apply_ite Option.isSome]
example : check_32a51c9df1f8_49 true (fun _ => true) false 0 = some "按照查实的用水量计算补交水费" := rfl
example : check_32a51c9df1f8_49 true (fun _ => false) false 0 = none := rfl
example : check_32a51c9df1f8_49 true (fun _ => true) true 0 = none := rfl
example : check_32a51c9df1f8_49 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
