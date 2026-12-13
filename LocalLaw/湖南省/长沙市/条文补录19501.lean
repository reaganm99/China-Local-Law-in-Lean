import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第二十七条（节选）　城市建设档案馆及其工作人员损毁、丢失、涂改、伪造、擅自提供城乡建设档案的,由县级以上档案行政主管部门、有关主管部门对直接负责的主管人员或者其他直接责任人员依法给予行政处分;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f9d79e449f34_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "城市建设档案馆及其工作人员损毁、丢失、涂改、伪造、擅自提供城乡建设档案的" && !excepted && true then some "由县级以上档案行政主管部门、有关主管部门对直接负责的主管人员或者其他直接责任人员依法给予行政处分" else none
theorem rule_f9d79e449f34_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f9d79e449f34_27 s c e stage).isSome = true ↔
    s = true ∧ c "城市建设档案馆及其工作人员损毁、丢失、涂改、伪造、擅自提供城乡建设档案的" = true ∧ e = false := by
  simp [check_f9d79e449f34_27, and_assoc, apply_ite Option.isSome]
example : check_f9d79e449f34_27 true (fun _ => true) false 0 = some "由县级以上档案行政主管部门、有关主管部门对直接负责的主管人员或者其他直接责任人员依法给予行政处分" := rfl
example : check_f9d79e449f34_27 true (fun _ => false) false 0 = none := rfl
example : check_f9d79e449f34_27 true (fun _ => true) true 0 = none := rfl
example : check_f9d79e449f34_27 false (fun _ => true) false 1 = none := rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第二十九条（节选）　城乡建设工程的勘测、设计、施工、监理、建设单位编制的档案不真实、不完整,且逾期未改正的,由建设行政主管部门记入建设行为不良信用记录。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f9d79e449f34_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "城乡建设工程的勘测、设计、施工、监理、建设单位编制的档案不真实、不完整,且逾期未改正的" && !excepted && true then some "由建设行政主管部门记入建设行为不良信用记录" else none
theorem rule_f9d79e449f34_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f9d79e449f34_29 s c e stage).isSome = true ↔
    s = true ∧ c "城乡建设工程的勘测、设计、施工、监理、建设单位编制的档案不真实、不完整,且逾期未改正的" = true ∧ e = false := by
  simp [check_f9d79e449f34_29, and_assoc, apply_ite Option.isSome]
example : check_f9d79e449f34_29 true (fun _ => true) false 0 = some "由建设行政主管部门记入建设行为不良信用记录" := rfl
example : check_f9d79e449f34_29 true (fun _ => false) false 0 = none := rfl
example : check_f9d79e449f34_29 true (fun _ => true) true 0 = none := rfl
example : check_f9d79e449f34_29 false (fun _ => true) false 1 = none := rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第四十条（节选）　因违反本条例规定，应当受到行政罚款处罚的，违法行为人可以向行政主管部门自愿申请参加与文明行为促进工作相关的社会服务，行政主管部门可以根据违法行为和社会服务岗位设置的实际情况，安排其参加相应的社会服务；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e183ce488332_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因违反本条例规定，应当受到行政罚款处罚的" && !excepted && true then some "违法行为人可以向行政主管部门自愿申请参加与文明行为促进工作相关的社会服务，行政主管部门可以根据违法行为和社会服务岗位设置的实际情况，安排其参加相应的社会服务" else none
theorem rule_e183ce488332_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e183ce488332_40 s c e stage).isSome = true ↔
    s = true ∧ c "因违反本条例规定，应当受到行政罚款处罚的" = true ∧ e = false := by
  simp [check_e183ce488332_40, and_assoc, apply_ite Option.isSome]
example : check_e183ce488332_40 true (fun _ => true) false 0 = some "违法行为人可以向行政主管部门自愿申请参加与文明行为促进工作相关的社会服务，行政主管部门可以根据违法行为和社会服务岗位设置的实际情况，安排其参加相应的社会服务" := rfl
example : check_e183ce488332_40 true (fun _ => false) false 0 = none := rfl
example : check_e183ce488332_40 true (fun _ => true) true 0 = none := rfl
example : check_e183ce488332_40 false (fun _ => true) false 1 = none := rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第四十条（节选）　民政以及其他负有监督管理职责的部门及其工作人员，在殡葬管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7017398b2769_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "民政以及其他负有监督管理职责的部门及其工作人员，在殡葬管理工作中滥用职权、玩忽职守、徇私舞弊的" && !excepted && true then some "依法给予处理" else none
theorem rule_7017398b2769_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7017398b2769_40 s c e stage).isSome = true ↔
    s = true ∧ c "民政以及其他负有监督管理职责的部门及其工作人员，在殡葬管理工作中滥用职权、玩忽职守、徇私舞弊的" = true ∧ e = false := by
  simp [check_7017398b2769_40, and_assoc, apply_ite Option.isSome]
example : check_7017398b2769_40 true (fun _ => true) false 0 = some "依法给予处理" := rfl
example : check_7017398b2769_40 true (fun _ => false) false 0 = none := rfl
example : check_7017398b2769_40 true (fun _ => true) true 0 = none := rfl
example : check_7017398b2769_40 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
