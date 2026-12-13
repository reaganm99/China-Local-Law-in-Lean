import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第五十条（节选）　市人民代表大会选举或者通过的国家工作人员，在依照法定程序产生后，公开进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_212099df0f53_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会选举或者通过的国家工作人员，在依照法定程序产生后" && !excepted && (stage == 3) then some "公开进行宪法宣誓" else none
theorem rule_212099df0f53_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_212099df0f53_50 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会选举或者通过的国家工作人员，在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_212099df0f53_50, and_assoc, apply_ite Option.isSome]
example : check_212099df0f53_50 true (fun _ => true) false 3 = some "公开进行宪法宣誓" := rfl
example : check_212099df0f53_50 true (fun _ => false) false 3 = none := rfl
example : check_212099df0f53_50 true (fun _ => true) true 3 = none := rfl
example : check_212099df0f53_50 true (fun _ => true) false 0 = none := rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第二十条（节选）　企事业单位引进和应用科技成果签订的技术合同经认定登记的，可一次性提取实施该项技术年纯收入的3％---5％作为酬金，奖励为实施技术作出成绩的有关人员。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_24e467591258_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企事业单位引进和应用科技成果签订的技术合同经认定登记的" && !excepted && true then some "可一次性提取实施该项技术年纯收入的3％---5％作为酬金，奖励为实施技术作出成绩的有关人员" else none
theorem rule_24e467591258_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_24e467591258_20 s c e stage).isSome = true ↔
    s = true ∧ c "企事业单位引进和应用科技成果签订的技术合同经认定登记的" = true ∧ e = false := by
  simp [check_24e467591258_20, and_assoc, apply_ite Option.isSome]
example : check_24e467591258_20 true (fun _ => true) false 0 = some "可一次性提取实施该项技术年纯收入的3％---5％作为酬金，奖励为实施技术作出成绩的有关人员" := rfl
example : check_24e467591258_20 true (fun _ => false) false 0 = none := rfl
example : check_24e467591258_20 true (fun _ => true) true 0 = none := rfl
example : check_24e467591258_20 false (fun _ => true) false 1 = none := rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第十七条（节选）　盲人开办保健按摩服务机构，其水费、煤气费、取暖费等按照居民用户价格收取，其中属于承租公有住房的，其房租按照原使用用途收取。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_074fdcd7c4ad_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "盲人开办保健按摩服务机构，其水费、煤气费、取暖费等按照居民用户价格收取，其中属于承租公有住房的" && !excepted && true then some "其房租按照原使用用途收取" else none
theorem rule_074fdcd7c4ad_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_074fdcd7c4ad_17 s c e stage).isSome = true ↔
    s = true ∧ c "盲人开办保健按摩服务机构，其水费、煤气费、取暖费等按照居民用户价格收取，其中属于承租公有住房的" = true ∧ e = false := by
  simp [check_074fdcd7c4ad_17, and_assoc, apply_ite Option.isSome]
example : check_074fdcd7c4ad_17 true (fun _ => true) false 0 = some "其房租按照原使用用途收取" := rfl
example : check_074fdcd7c4ad_17 true (fun _ => false) false 0 = none := rfl
example : check_074fdcd7c4ad_17 true (fun _ => true) true 0 = none := rfl
example : check_074fdcd7c4ad_17 false (fun _ => true) false 1 = none := rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第四十六条（节选）　拒不服从管理的，报告公安机关依法处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_146540e08c10_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "拒不服从管理的" && !excepted && true then some "报告公安机关依法处理" else none
theorem rule_146540e08c10_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_146540e08c10_46 s c e stage).isSome = true ↔
    s = true ∧ c "拒不服从管理的" = true ∧ e = false := by
  simp [check_146540e08c10_46, and_assoc, apply_ite Option.isSome]
example : check_146540e08c10_46 true (fun _ => true) false 0 = some "报告公安机关依法处理" := rfl
example : check_146540e08c10_46 true (fun _ => false) false 0 = none := rfl
example : check_146540e08c10_46 true (fun _ => true) true 0 = none := rfl
example : check_146540e08c10_46 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
