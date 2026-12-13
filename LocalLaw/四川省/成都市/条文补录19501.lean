import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第九条（节选）　在市人民代表大会闭会期间，市人大常委会主任因为健康情况不能工作或者缺位时，市人大常委会根据主任会议提名，在副主任中推选一人代理主任的职务，直到主任恢复健康或者市人民代表大会选出新的主任为止。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fd803b1c39d5_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在市人民代表大会闭会期间，市人大常委会主任因为健康情况不能工作或者缺位时" && !excepted && (stage == 2) then some "市人大常委会根据主任会议提名，在副主任中推选一人代理主任的职务，直到主任恢复健康或者市人民代表大会选出新的主任为止" else none
theorem rule_fd803b1c39d5_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fd803b1c39d5_9 s c e stage).isSome = true ↔
    s = true ∧ c "在市人民代表大会闭会期间，市人大常委会主任因为健康情况不能工作或者缺位时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_fd803b1c39d5_9, and_assoc, apply_ite Option.isSome]
example : check_fd803b1c39d5_9 true (fun _ => true) false 2 = some "市人大常委会根据主任会议提名，在副主任中推选一人代理主任的职务，直到主任恢复健康或者市人民代表大会选出新的主任为止" := rfl
example : check_fd803b1c39d5_9 true (fun _ => false) false 2 = none := rfl
example : check_fd803b1c39d5_9 true (fun _ => true) true 2 = none := rfl
example : check_fd803b1c39d5_9 true (fun _ => true) false 0 = none := rfl

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第十条（节选）　在市人民代表大会闭会期间，市人民政府市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长因故不能担任职务时，市人大常委会根据主任会议提名分别从市人民政府、市监察委员会、市中级人民法院、市人民检察院副职领导人中决定代理市长、代理主任、代理院长、代理检察长。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fd803b1c39d5_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在市人民代表大会闭会期间，市人民政府市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长因故不能担任职务时" && !excepted && (stage == 2) then some "市人大常委会根据主任会议提名分别从市人民政府、市监察委员会、市中级人民法院、市人民检察院副职领导人中决定代理市长、代理主任、代理院长、代理检察长" else none
theorem rule_fd803b1c39d5_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fd803b1c39d5_10 s c e stage).isSome = true ↔
    s = true ∧ c "在市人民代表大会闭会期间，市人民政府市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长因故不能担任职务时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_fd803b1c39d5_10, and_assoc, apply_ite Option.isSome]
example : check_fd803b1c39d5_10 true (fun _ => true) false 2 = some "市人大常委会根据主任会议提名分别从市人民政府、市监察委员会、市中级人民法院、市人民检察院副职领导人中决定代理市长、代理主任、代理院长、代理检察长" := rfl
example : check_fd803b1c39d5_10 true (fun _ => false) false 2 = none := rfl
example : check_fd803b1c39d5_10 true (fun _ => true) true 2 = none := rfl
example : check_fd803b1c39d5_10 true (fun _ => true) false 0 = none := rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第十二条（节选）　已建成的公园绿化用地比例未达到国家规定标准的，应逐步调整，达到国家规定标准。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_150ddaea0c1c_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "已建成的公园绿化用地比例未达到国家规定标准的" && !excepted && true then some "应逐步调整，达到国家规定标准" else none
theorem rule_150ddaea0c1c_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_150ddaea0c1c_12 s c e stage).isSome = true ↔
    s = true ∧ c "已建成的公园绿化用地比例未达到国家规定标准的" = true ∧ e = false := by
  simp [check_150ddaea0c1c_12, and_assoc, apply_ite Option.isSome]
example : check_150ddaea0c1c_12 true (fun _ => true) false 0 = some "应逐步调整，达到国家规定标准" := rfl
example : check_150ddaea0c1c_12 true (fun _ => false) false 0 = none := rfl
example : check_150ddaea0c1c_12 true (fun _ => true) true 0 = none := rfl
example : check_150ddaea0c1c_12 false (fun _ => true) false 1 = none := rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第四十五条（节选）　有关行政管理部门在实施行政处罚时，应告知园林行政管理部门。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_150ddaea0c1c_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "有关行政管理部门在实施行政处罚时" && !excepted && (stage == 2) then some "应告知园林行政管理部门" else none
theorem rule_150ddaea0c1c_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_150ddaea0c1c_45 s c e stage).isSome = true ↔
    s = true ∧ c "有关行政管理部门在实施行政处罚时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_150ddaea0c1c_45, and_assoc, apply_ite Option.isSome]
example : check_150ddaea0c1c_45 true (fun _ => true) false 2 = some "应告知园林行政管理部门" := rfl
example : check_150ddaea0c1c_45 true (fun _ => false) false 2 = none := rfl
example : check_150ddaea0c1c_45 true (fun _ => true) true 2 = none := rfl
example : check_150ddaea0c1c_45 true (fun _ => true) false 0 = none := rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第六十条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院或者区（市）县人民代表大会常务委员会认为规章同法律、行政法规、本省法规以及省人民政府规章、本市法规的规定相抵触，或者存在其他合法性问题的，可以向常务委员会书面提出进行审查的要求，由常务委员会办公厅接收登记，交有关专门委员会和常务委员会工作机构进行审查、提出意见。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_13842227fe27_60 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市人民政府、市监察委员会、市中级人民法院、市人民检察院或者区（市）县人民代表大会常务委员会认为规章同法律、行政法规、本省法规以及省人民政府规章、本市法规的规定相抵触，或者存在其他合法性问题的" && !excepted && true then some "可以向常务委员会书面提出进行审查的要求，由常务委员会办公厅接收登记，交有关专门委员会和常务委员会工作机构进行审查、提出意见" else none
theorem rule_13842227fe27_60 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_13842227fe27_60 s c e stage).isSome = true ↔
    s = true ∧ c "市人民政府、市监察委员会、市中级人民法院、市人民检察院或者区（市）县人民代表大会常务委员会认为规章同法律、行政法规、本省法规以及省人民政府规章、本市法规的规定相抵触，或者存在其他合法性问题的" = true ∧ e = false := by
  simp [check_13842227fe27_60, and_assoc, apply_ite Option.isSome]
example : check_13842227fe27_60 true (fun _ => true) false 0 = some "可以向常务委员会书面提出进行审查的要求，由常务委员会办公厅接收登记，交有关专门委员会和常务委员会工作机构进行审查、提出意见" := rfl
example : check_13842227fe27_60 true (fun _ => false) false 0 = none := rfl
example : check_13842227fe27_60 true (fun _ => true) true 0 = none := rfl
example : check_13842227fe27_60 false (fun _ => true) false 1 = none := rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第二十一条（节选）　机动车应当按照规定要求进行排放检验，排放检验不合格的，公安机关交通管理部门不予办理注册登记。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e5d34c41c2db_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "机动车应当按照规定要求进行排放检验，排放检验不合格的" && !excepted && true then some "公安机关交通管理部门不予办理注册登记" else none
theorem rule_e5d34c41c2db_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e5d34c41c2db_21 s c e stage).isSome = true ↔
    s = true ∧ c "机动车应当按照规定要求进行排放检验，排放检验不合格的" = true ∧ e = false := by
  simp [check_e5d34c41c2db_21, and_assoc, apply_ite Option.isSome]
example : check_e5d34c41c2db_21 true (fun _ => true) false 0 = some "公安机关交通管理部门不予办理注册登记" := rfl
example : check_e5d34c41c2db_21 true (fun _ => false) false 0 = none := rfl
example : check_e5d34c41c2db_21 true (fun _ => true) true 0 = none := rfl
example : check_e5d34c41c2db_21 false (fun _ => true) false 1 = none := rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第十条（节选）　交通运输主管部门受理申请后，对符合条件的作出准予许可的决定，核发巡游车经营许可证，明确经营范围、经营期限；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_113683b3c590_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "交通运输主管部门受理申请后" && !excepted && (stage == 3) then some "对符合条件的作出准予许可的决定，核发巡游车经营许可证，明确经营范围、经营期限" else none
theorem rule_113683b3c590_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_113683b3c590_10 s c e stage).isSome = true ↔
    s = true ∧ c "交通运输主管部门受理申请后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_113683b3c590_10, and_assoc, apply_ite Option.isSome]
example : check_113683b3c590_10 true (fun _ => true) false 3 = some "对符合条件的作出准予许可的决定，核发巡游车经营许可证，明确经营范围、经营期限" := rfl
example : check_113683b3c590_10 true (fun _ => false) false 3 = none := rfl
example : check_113683b3c590_10 true (fun _ => true) true 3 = none := rfl
example : check_113683b3c590_10 true (fun _ => true) false 0 = none := rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第二十一条（节选）　区（市）县交通运输主管部门受理申请后，对符合条件的作出准予许可的决定，核发网约车经营许可证，明确其经营范围，经营期限为五年；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_113683b3c590_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "区（市）县交通运输主管部门受理申请后" && !excepted && (stage == 3) then some "对符合条件的作出准予许可的决定，核发网约车经营许可证，明确其经营范围，经营期限为五年" else none
theorem rule_113683b3c590_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_113683b3c590_21 s c e stage).isSome = true ↔
    s = true ∧ c "区（市）县交通运输主管部门受理申请后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_113683b3c590_21, and_assoc, apply_ite Option.isSome]
example : check_113683b3c590_21 true (fun _ => true) false 3 = some "对符合条件的作出准予许可的决定，核发网约车经营许可证，明确其经营范围，经营期限为五年" := rfl
example : check_113683b3c590_21 true (fun _ => false) false 3 = none := rfl
example : check_113683b3c590_21 true (fun _ => true) true 3 = none := rfl
example : check_113683b3c590_21 true (fun _ => true) false 0 = none := rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第四十九条（节选）　违反本条例第三十四条规定之一的，由教育或者人社行政主管部门责令改正;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_76cf1a8fa0d1_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例第三十四条规定之一的" && !excepted && true then some "由教育或者人社行政主管部门责令改正" else none
theorem rule_76cf1a8fa0d1_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_76cf1a8fa0d1_49 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例第三十四条规定之一的" = true ∧ e = false := by
  simp [check_76cf1a8fa0d1_49, and_assoc, apply_ite Option.isSome]
example : check_76cf1a8fa0d1_49 true (fun _ => true) false 0 = some "由教育或者人社行政主管部门责令改正" := rfl
example : check_76cf1a8fa0d1_49 true (fun _ => false) false 0 = none := rfl
example : check_76cf1a8fa0d1_49 true (fun _ => true) true 0 = none := rfl
example : check_76cf1a8fa0d1_49 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
