import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第三十一条（节选）　常务委员会有关工作机构和办事机构将常务委员会组成人员的发言整理形成审议意见，报主任会议研究后，交市人民政府、市监察委员会、市中级人民法院、市人民检察院研究处理。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_75b84e53d7f9_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会有关工作机构和办事机构将常务委员会组成人员的发言整理形成审议意见，报主任会议研究后" && !excepted && (stage == 3) then some "交市人民政府、市监察委员会、市中级人民法院、市人民检察院研究处理" else none
theorem rule_75b84e53d7f9_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_75b84e53d7f9_31 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会有关工作机构和办事机构将常务委员会组成人员的发言整理形成审议意见，报主任会议研究后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_75b84e53d7f9_31, and_assoc, apply_ite Option.isSome]
example : check_75b84e53d7f9_31 true (fun _ => true) false 3 = some "交市人民政府、市监察委员会、市中级人民法院、市人民检察院研究处理" := rfl
example : check_75b84e53d7f9_31 true (fun _ => false) false 3 = none := rfl
example : check_75b84e53d7f9_31 true (fun _ => true) true 3 = none := rfl
example : check_75b84e53d7f9_31 true (fun _ => true) false 0 = none := rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第六十六条（节选）　质询案在主席团决定前，提案人要求撤回的，质询案即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6dfd6f3d15ff_66 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "质询案在主席团决定前，提案人要求撤回的" && !excepted && true then some "质询案即行终止" else none
theorem rule_6dfd6f3d15ff_66 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6dfd6f3d15ff_66 s c e stage).isSome = true ↔
    s = true ∧ c "质询案在主席团决定前，提案人要求撤回的" = true ∧ e = false := by
  simp [check_6dfd6f3d15ff_66, and_assoc, apply_ite Option.isSome]
example : check_6dfd6f3d15ff_66 true (fun _ => true) false 0 = some "质询案即行终止" := rfl
example : check_6dfd6f3d15ff_66 true (fun _ => false) false 0 = none := rfl
example : check_6dfd6f3d15ff_66 true (fun _ => true) true 0 = none := rfl
example : check_6dfd6f3d15ff_66 false (fun _ => true) false 1 = none := rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第七十四条（节选）　市人民代表大会全体会议进行表决和选举时，市人大代表不进行大会发言。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6dfd6f3d15ff_74 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会全体会议进行表决和选举时" && !excepted && (stage == 2) then some "市人大代表不进行大会发言" else none
theorem rule_6dfd6f3d15ff_74 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6dfd6f3d15ff_74 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会全体会议进行表决和选举时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_6dfd6f3d15ff_74, and_assoc, apply_ite Option.isSome]
example : check_6dfd6f3d15ff_74 true (fun _ => true) false 2 = some "市人大代表不进行大会发言" := rfl
example : check_6dfd6f3d15ff_74 true (fun _ => false) false 2 = none := rfl
example : check_6dfd6f3d15ff_74 true (fun _ => true) true 2 = none := rfl
example : check_6dfd6f3d15ff_74 true (fun _ => true) false 0 = none := rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第九条（节选）　已投入使用、尚未划分物业管理区域的，县（市、区）物业管理主管部门会同物业所在地的街道办事处、乡（镇）人民政府，结合物业管理实际需要，征求业主意见后确定物业管理区域并公告。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_038f39fadb8d_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "已投入使用、尚未划分物业管理区域的" && !excepted && true then some "县（市、区）物业管理主管部门会同物业所在地的街道办事处、乡（镇）人民政府，结合物业管理实际需要，征求业主意见后确定物业管理区域并公告" else none
theorem rule_038f39fadb8d_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_038f39fadb8d_9 s c e stage).isSome = true ↔
    s = true ∧ c "已投入使用、尚未划分物业管理区域的" = true ∧ e = false := by
  simp [check_038f39fadb8d_9, and_assoc, apply_ite Option.isSome]
example : check_038f39fadb8d_9 true (fun _ => true) false 0 = some "县（市、区）物业管理主管部门会同物业所在地的街道办事处、乡（镇）人民政府，结合物业管理实际需要，征求业主意见后确定物业管理区域并公告" := rfl
example : check_038f39fadb8d_9 true (fun _ => false) false 0 = none := rfl
example : check_038f39fadb8d_9 true (fun _ => true) true 0 = none := rfl
example : check_038f39fadb8d_9 false (fun _ => true) false 1 = none := rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第二十条（节选）　本条例实施前购买的电动自行车，在规定期限内登记的，免收号牌、行驶证工本费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1ccf96265737_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本条例实施前购买的电动自行车，在规定期限内登记的" && !excepted && true then some "免收号牌、行驶证工本费" else none
theorem rule_1ccf96265737_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1ccf96265737_20 s c e stage).isSome = true ↔
    s = true ∧ c "本条例实施前购买的电动自行车，在规定期限内登记的" = true ∧ e = false := by
  simp [check_1ccf96265737_20, and_assoc, apply_ite Option.isSome]
example : check_1ccf96265737_20 true (fun _ => true) false 0 = some "免收号牌、行驶证工本费" := rfl
example : check_1ccf96265737_20 true (fun _ => false) false 0 = none := rfl
example : check_1ccf96265737_20 true (fun _ => true) true 0 = none := rfl
example : check_1ccf96265737_20 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
