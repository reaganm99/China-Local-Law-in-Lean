import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第七十九条（节选）　市监察委员会、市中级人民法院、市人民检察院和县（市、区）人民代表大会常务委员会认为市人民政府规章同宪法、法律、行政法规、省市地方性法规、省人民政府规章相抵触的，可以向市人民代表大会常务委员会提出书面审查的要求，由常务委员会法制工作委员会进行研究，必要时，送有关的委员会进行审查、提出意见。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6cb0dcf265d9_79 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市监察委员会、市中级人民法院、市人民检察院和县（市、区）人民代表大会常务委员会认为市人民政府规章同宪法、法律、行政法规、省市地方性法规、省人民政府规章相抵触的，可以向市人民代表大会常务委员会提出书面审查的要求，由常务委员会法制工作委员会进行研究，必要时" && !excepted && (stage == 2) then some "送有关的委员会进行审查、提出意见" else none
theorem rule_6cb0dcf265d9_79 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6cb0dcf265d9_79 s c e stage).isSome = true ↔
    s = true ∧ c "市监察委员会、市中级人民法院、市人民检察院和县（市、区）人民代表大会常务委员会认为市人民政府规章同宪法、法律、行政法规、省市地方性法规、省人民政府规章相抵触的，可以向市人民代表大会常务委员会提出书面审查的要求，由常务委员会法制工作委员会进行研究，必要时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_6cb0dcf265d9_79, and_assoc, apply_ite Option.isSome]
example : check_6cb0dcf265d9_79 true (fun _ => true) false 2 = some "送有关的委员会进行审查、提出意见" := rfl
example : check_6cb0dcf265d9_79 true (fun _ => false) false 2 = none := rfl
example : check_6cb0dcf265d9_79 true (fun _ => true) true 2 = none := rfl
example : check_6cb0dcf265d9_79 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
