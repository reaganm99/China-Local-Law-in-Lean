import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第五十条（节选）　市人民代表大会选举或者表决通过的国家机关工作人员，在依照法定程序产生后，公开进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b6a7b4277352_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会选举或者表决通过的国家机关工作人员，在依照法定程序产生后" && !excepted && (stage == 3) then some "公开进行宪法宣誓" else none
theorem rule_b6a7b4277352_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b6a7b4277352_50 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会选举或者表决通过的国家机关工作人员，在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_b6a7b4277352_50, and_assoc, apply_ite Option.isSome]
example : check_b6a7b4277352_50 true (fun _ => true) false 3 = some "公开进行宪法宣誓" := rfl
example : check_b6a7b4277352_50 true (fun _ => false) false 3 = none := rfl
example : check_b6a7b4277352_50 true (fun _ => true) true 3 = none := rfl
example : check_b6a7b4277352_50 true (fun _ => true) false 0 = none := rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第五十八条（节选）　在受质询机关答复前，提案人要求撤回质询案的，质询即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b6a7b4277352_58 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在受质询机关答复前，提案人要求撤回质询案的" && !excepted && true then some "质询即行终止" else none
theorem rule_b6a7b4277352_58 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b6a7b4277352_58 s c e stage).isSome = true ↔
    s = true ∧ c "在受质询机关答复前，提案人要求撤回质询案的" = true ∧ e = false := by
  simp [check_b6a7b4277352_58, and_assoc, apply_ite Option.isSome]
example : check_b6a7b4277352_58 true (fun _ => true) false 0 = some "质询即行终止" := rfl
example : check_b6a7b4277352_58 true (fun _ => false) false 0 = none := rfl
example : check_b6a7b4277352_58 true (fun _ => true) true 0 = none := rfl
example : check_b6a7b4277352_58 false (fun _ => true) false 1 = none := rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第四十四条（节选）　火灾发生后，消防救援机构负责组织和指挥火灾现场扑救，调查火灾原因，组织开展延伸调查。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ba257292c685_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "火灾发生后" && !excepted && (stage == 3) then some "消防救援机构负责组织和指挥火灾现场扑救，调查火灾原因，组织开展延伸调查" else none
theorem rule_ba257292c685_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ba257292c685_44 s c e stage).isSome = true ↔
    s = true ∧ c "火灾发生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_ba257292c685_44, and_assoc, apply_ite Option.isSome]
example : check_ba257292c685_44 true (fun _ => true) false 3 = some "消防救援机构负责组织和指挥火灾现场扑救，调查火灾原因，组织开展延伸调查" := rfl
example : check_ba257292c685_44 true (fun _ => false) false 3 = none := rfl
example : check_ba257292c685_44 true (fun _ => true) true 3 = none := rfl
example : check_ba257292c685_44 true (fun _ => true) false 0 = none := rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第十六条（节选）　公民、法人和其他组织合理利用非物质文化遗产代表性项目的，依法享受税收、信贷、行政事业性收费等方面的优惠待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b15b918371c3_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公民、法人和其他组织合理利用非物质文化遗产代表性项目的" && !excepted && true then some "依法享受税收、信贷、行政事业性收费等方面的优惠待遇" else none
theorem rule_b15b918371c3_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b15b918371c3_16 s c e stage).isSome = true ↔
    s = true ∧ c "公民、法人和其他组织合理利用非物质文化遗产代表性项目的" = true ∧ e = false := by
  simp [check_b15b918371c3_16, and_assoc, apply_ite Option.isSome]
example : check_b15b918371c3_16 true (fun _ => true) false 0 = some "依法享受税收、信贷、行政事业性收费等方面的优惠待遇" := rfl
example : check_b15b918371c3_16 true (fun _ => false) false 0 = none := rfl
example : check_b15b918371c3_16 true (fun _ => true) true 0 = none := rfl
example : check_b15b918371c3_16 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
