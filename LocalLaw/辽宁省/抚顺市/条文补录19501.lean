import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第三十三条（节选）　在城市道路上开设行车道口、依附道路边石搭设与路面相接的坡道以及设置公共汽车站点、交通岗亭、信号标志等，应当在征求公安交通管理部门意见后，由城市道路管理行政部门办理批准手续。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2a502540e6cd_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在城市道路上开设行车道口、依附道路边石搭设与路面相接的坡道以及设置公共汽车站点、交通岗亭、信号标志等，应当在征求公安交通管理部门意见后" && !excepted && (stage == 3) then some "由城市道路管理行政部门办理批准手续" else none
theorem rule_2a502540e6cd_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2a502540e6cd_33 s c e stage).isSome = true ↔
    s = true ∧ c "在城市道路上开设行车道口、依附道路边石搭设与路面相接的坡道以及设置公共汽车站点、交通岗亭、信号标志等，应当在征求公安交通管理部门意见后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_2a502540e6cd_33, and_assoc, apply_ite Option.isSome]
example : check_2a502540e6cd_33 true (fun _ => true) false 3 = some "由城市道路管理行政部门办理批准手续" := rfl
example : check_2a502540e6cd_33 true (fun _ => false) false 3 = none := rfl
example : check_2a502540e6cd_33 true (fun _ => true) true 3 = none := rfl
example : check_2a502540e6cd_33 true (fun _ => true) false 0 = none := rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第二十六条（节选）　开发利用林地发展林下经济的，在不采伐林木、不影响树木生长、不造成污染的前提下，允许放置移动类设施、利用林间空地建设必要的生产管护设施、生产资料库房和采集产品临时储藏室，相关用地按直接为林业生产服务的设施用地管理，并办理相关手续。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6de4a3562e15_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "开发利用林地发展林下经济的" && !excepted && true then some "在不采伐林木、不影响树木生长、不造成污染的前提下，允许放置移动类设施、利用林间空地建设必要的生产管护设施、生产资料库房和采集产品临时储藏室，相关用地按直接为林业生产服务的设施用地管理，并办理相关手续" else none
theorem rule_6de4a3562e15_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6de4a3562e15_26 s c e stage).isSome = true ↔
    s = true ∧ c "开发利用林地发展林下经济的" = true ∧ e = false := by
  simp [check_6de4a3562e15_26, and_assoc, apply_ite Option.isSome]
example : check_6de4a3562e15_26 true (fun _ => true) false 0 = some "在不采伐林木、不影响树木生长、不造成污染的前提下，允许放置移动类设施、利用林间空地建设必要的生产管护设施、生产资料库房和采集产品临时储藏室，相关用地按直接为林业生产服务的设施用地管理，并办理相关手续" := rfl
example : check_6de4a3562e15_26 true (fun _ => false) false 0 = none := rfl
example : check_6de4a3562e15_26 true (fun _ => true) true 0 = none := rfl
example : check_6de4a3562e15_26 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
