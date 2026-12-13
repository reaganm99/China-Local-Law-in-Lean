import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第十九条（节选）　对已竣工交付使用的住宅楼、商铺、办公楼等建筑物，不得在十二时至十四时，二十二时至次日六时进行室内装修活动。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c6b1965e2153_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "对已竣工交付使用的住宅楼、商铺、办公楼等建筑物，不得在十二时至十四时" && !excepted && (stage == 2) then some "二十二时至次日六时进行室内装修活动" else none
theorem rule_c6b1965e2153_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c6b1965e2153_19 s c e stage).isSome = true ↔
    s = true ∧ c "对已竣工交付使用的住宅楼、商铺、办公楼等建筑物，不得在十二时至十四时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_c6b1965e2153_19, and_assoc, apply_ite Option.isSome]
example : check_c6b1965e2153_19 true (fun _ => true) false 2 = some "二十二时至次日六时进行室内装修活动" := rfl
example : check_c6b1965e2153_19 true (fun _ => false) false 2 = none := rfl
example : check_c6b1965e2153_19 true (fun _ => true) true 2 = none := rfl
example : check_c6b1965e2153_19 true (fun _ => true) false 0 = none := rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第十条（节选）　没有明确的，消防安全责任由各方共同承担。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bb1b3e249e94_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "没有明确的" && !excepted && true then some "消防安全责任由各方共同承担" else none
theorem rule_bb1b3e249e94_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bb1b3e249e94_10 s c e stage).isSome = true ↔
    s = true ∧ c "没有明确的" = true ∧ e = false := by
  simp [check_bb1b3e249e94_10, and_assoc, apply_ite Option.isSome]
example : check_bb1b3e249e94_10 true (fun _ => true) false 0 = some "消防安全责任由各方共同承担" := rfl
example : check_bb1b3e249e94_10 true (fun _ => false) false 0 = none := rfl
example : check_bb1b3e249e94_10 true (fun _ => true) true 0 = none := rfl
example : check_bb1b3e249e94_10 false (fun _ => true) false 1 = none := rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第五十条（节选）　违反本办法第三十五条规定，驾驶超标电动自行车不服从交通信号灯和交通警察指挥的，或者违反交通标志、交通标线指示的，处200元罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c6156c519629_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本办法第三十五条规定，驾驶超标电动自行车不服从交通信号灯和交通警察指挥的，或者违反交通标志、交通标线指示的" && !excepted && true then some "处200元罚款" else none
theorem rule_c6156c519629_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c6156c519629_50 s c e stage).isSome = true ↔
    s = true ∧ c "违反本办法第三十五条规定，驾驶超标电动自行车不服从交通信号灯和交通警察指挥的，或者违反交通标志、交通标线指示的" = true ∧ e = false := by
  simp [check_c6156c519629_50, and_assoc, apply_ite Option.isSome]
example : check_c6156c519629_50 true (fun _ => true) false 0 = some "处200元罚款" := rfl
example : check_c6156c519629_50 true (fun _ => false) false 0 = none := rfl
example : check_c6156c519629_50 true (fun _ => true) true 0 = none := rfl
example : check_c6156c519629_50 false (fun _ => true) false 1 = none := rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第四十三条（节选）　任何单位或者个人发现违反本条例行为的，均可向市或者区科学技术行政主管部门举报或者投诉，市或者区科学技术主管部门应当及时予以处理，或者依法移送相关部门处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_beea3571e9a6_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "任何单位或者个人发现违反本条例行为的" && !excepted && true then some "均可向市或者区科学技术行政主管部门举报或者投诉，市或者区科学技术主管部门应当及时予以处理，或者依法移送相关部门处理" else none
theorem rule_beea3571e9a6_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_beea3571e9a6_43 s c e stage).isSome = true ↔
    s = true ∧ c "任何单位或者个人发现违反本条例行为的" = true ∧ e = false := by
  simp [check_beea3571e9a6_43, and_assoc, apply_ite Option.isSome]
example : check_beea3571e9a6_43 true (fun _ => true) false 0 = some "均可向市或者区科学技术行政主管部门举报或者投诉，市或者区科学技术主管部门应当及时予以处理，或者依法移送相关部门处理" := rfl
example : check_beea3571e9a6_43 true (fun _ => false) false 0 = none := rfl
example : check_beea3571e9a6_43 true (fun _ => true) true 0 = none := rfl
example : check_beea3571e9a6_43 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
