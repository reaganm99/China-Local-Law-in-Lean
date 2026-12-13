import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第四十五条（节选）　任何单位和个人有本条例规定的违法行为并受到处罚的，相关信息纳入公共信用信息系统，按照规定实施联合惩戒。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f0485f73fb01_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "任何单位和个人有本条例规定的违法行为并受到处罚的" && !excepted && true then some "相关信息纳入公共信用信息系统，按照规定实施联合惩戒" else none
theorem rule_f0485f73fb01_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f0485f73fb01_45 s c e stage).isSome = true ↔
    s = true ∧ c "任何单位和个人有本条例规定的违法行为并受到处罚的" = true ∧ e = false := by
  simp [check_f0485f73fb01_45, and_assoc, apply_ite Option.isSome]
example : check_f0485f73fb01_45 true (fun _ => true) false 0 = some "相关信息纳入公共信用信息系统，按照规定实施联合惩戒" := rfl
example : check_f0485f73fb01_45 true (fun _ => false) false 0 = none := rfl
example : check_f0485f73fb01_45 true (fun _ => true) true 0 = none := rfl
example : check_f0485f73fb01_45 false (fun _ => true) false 1 = none := rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第七条（节选）　有关单位和个人在营商环境改革创新、先行先试工作中出现失误或者偏差，对符合规定条件且勤勉尽责、未牟取私利，未造成重大损失或者社会负面影响的，依法予以免责或者减轻责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2395f509a9ed_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "有关单位和个人在营商环境改革创新、先行先试工作中出现失误或者偏差，对符合规定条件且勤勉尽责、未牟取私利，未造成重大损失或者社会负面影响的" && !excepted && true then some "依法予以免责或者减轻责任" else none
theorem rule_2395f509a9ed_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2395f509a9ed_7 s c e stage).isSome = true ↔
    s = true ∧ c "有关单位和个人在营商环境改革创新、先行先试工作中出现失误或者偏差，对符合规定条件且勤勉尽责、未牟取私利，未造成重大损失或者社会负面影响的" = true ∧ e = false := by
  simp [check_2395f509a9ed_7, and_assoc, apply_ite Option.isSome]
example : check_2395f509a9ed_7 true (fun _ => true) false 0 = some "依法予以免责或者减轻责任" := rfl
example : check_2395f509a9ed_7 true (fun _ => false) false 0 = none := rfl
example : check_2395f509a9ed_7 true (fun _ => true) true 0 = none := rfl
example : check_2395f509a9ed_7 false (fun _ => true) false 1 = none := rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第四十五条（节选）　房屋使用安全责任人、房屋使用人以及设计、建设、施工等单位和个人有本条例规定的违法行为并受到处罚的，相关信息纳入公共信用信息系统，按照规定实施联合惩戒。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5d58f81c4c83_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "房屋使用安全责任人、房屋使用人以及设计、建设、施工等单位和个人有本条例规定的违法行为并受到处罚的" && !excepted && true then some "相关信息纳入公共信用信息系统，按照规定实施联合惩戒" else none
theorem rule_5d58f81c4c83_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5d58f81c4c83_45 s c e stage).isSome = true ↔
    s = true ∧ c "房屋使用安全责任人、房屋使用人以及设计、建设、施工等单位和个人有本条例规定的违法行为并受到处罚的" = true ∧ e = false := by
  simp [check_5d58f81c4c83_45, and_assoc, apply_ite Option.isSome]
example : check_5d58f81c4c83_45 true (fun _ => true) false 0 = some "相关信息纳入公共信用信息系统，按照规定实施联合惩戒" := rfl
example : check_5d58f81c4c83_45 true (fun _ => false) false 0 = none := rfl
example : check_5d58f81c4c83_45 true (fun _ => true) true 0 = none := rfl
example : check_5d58f81c4c83_45 false (fun _ => true) false 1 = none := rfl

/- 《苏州市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
原文节选
第二十条（节选）　任何单位和个人有本条例规定的违法行为并受到处罚的，相关信息纳入公共信用信息系统，按照规定实施联合惩戒。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0e1e336e9ed1_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "任何单位和个人有本条例规定的违法行为并受到处罚的" && !excepted && true then some "相关信息纳入公共信用信息系统，按照规定实施联合惩戒" else none
theorem rule_0e1e336e9ed1_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0e1e336e9ed1_20 s c e stage).isSome = true ↔
    s = true ∧ c "任何单位和个人有本条例规定的违法行为并受到处罚的" = true ∧ e = false := by
  simp [check_0e1e336e9ed1_20, and_assoc, apply_ite Option.isSome]
example : check_0e1e336e9ed1_20 true (fun _ => true) false 0 = some "相关信息纳入公共信用信息系统，按照规定实施联合惩戒" := rfl
example : check_0e1e336e9ed1_20 true (fun _ => false) false 0 = none := rfl
example : check_0e1e336e9ed1_20 true (fun _ => true) true 0 = none := rfl
example : check_0e1e336e9ed1_20 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
