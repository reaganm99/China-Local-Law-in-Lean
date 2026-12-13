import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第三十六条（节选）　科学技术人员在承担探索性强、风险度高的产业科创活动中依法履职、勤勉尽责但由于客观原因未取得预期目标的，经立项部门组织认定，按照国家和省市有关规定，不作负面评价，依法免除相关责任，不影响其今后仍可享受相关科技政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a3dfeb309317_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "科学技术人员在承担探索性强、风险度高的产业科创活动中依法履职、勤勉尽责但由于客观原因未取得预期目标的" && !excepted && true then some "经立项部门组织认定，按照国家和省市有关规定，不作负面评价，依法免除相关责任，不影响其今后仍可享受相关科技政策" else none
theorem rule_a3dfeb309317_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a3dfeb309317_36 s c e stage).isSome = true ↔
    s = true ∧ c "科学技术人员在承担探索性强、风险度高的产业科创活动中依法履职、勤勉尽责但由于客观原因未取得预期目标的" = true ∧ e = false := by
  simp [check_a3dfeb309317_36, and_assoc, apply_ite Option.isSome]
example : check_a3dfeb309317_36 true (fun _ => true) false 0 = some "经立项部门组织认定，按照国家和省市有关规定，不作负面评价，依法免除相关责任，不影响其今后仍可享受相关科技政策" := rfl
example : check_a3dfeb309317_36 true (fun _ => false) false 0 = none := rfl
example : check_a3dfeb309317_36 true (fun _ => true) true 0 = none := rfl
example : check_a3dfeb309317_36 false (fun _ => true) false 1 = none := rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第二十八条（节选）　建设单位依法与物业服务企业订立的前期物业服务合同约定的服务期限届满前，业主共同决定选聘新物业服务企业且订立的物业服务合同生效的，前期物业服务合同终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e2d6534afc19_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建设单位依法与物业服务企业订立的前期物业服务合同约定的服务期限届满前，业主共同决定选聘新物业服务企业且订立的物业服务合同生效的" && !excepted && true then some "前期物业服务合同终止" else none
theorem rule_e2d6534afc19_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e2d6534afc19_28 s c e stage).isSome = true ↔
    s = true ∧ c "建设单位依法与物业服务企业订立的前期物业服务合同约定的服务期限届满前，业主共同决定选聘新物业服务企业且订立的物业服务合同生效的" = true ∧ e = false := by
  simp [check_e2d6534afc19_28, and_assoc, apply_ite Option.isSome]
example : check_e2d6534afc19_28 true (fun _ => true) false 0 = some "前期物业服务合同终止" := rfl
example : check_e2d6534afc19_28 true (fun _ => false) false 0 = none := rfl
example : check_e2d6534afc19_28 true (fun _ => true) true 0 = none := rfl
example : check_e2d6534afc19_28 false (fun _ => true) false 1 = none := rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第四十九条（节选）　依照国务院相对集中行政处罚权的规定，公园行政主管部门的行政处罚权确定由其他行政机关集中行使的，相关公园违法行为由其他行政机关负责查处。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8f2a63b7cb35_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "依照国务院相对集中行政处罚权的规定，公园行政主管部门的行政处罚权确定由其他行政机关集中行使的" && !excepted && true then some "相关公园违法行为由其他行政机关负责查处" else none
theorem rule_8f2a63b7cb35_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8f2a63b7cb35_49 s c e stage).isSome = true ↔
    s = true ∧ c "依照国务院相对集中行政处罚权的规定，公园行政主管部门的行政处罚权确定由其他行政机关集中行使的" = true ∧ e = false := by
  simp [check_8f2a63b7cb35_49, and_assoc, apply_ite Option.isSome]
example : check_8f2a63b7cb35_49 true (fun _ => true) false 0 = some "相关公园违法行为由其他行政机关负责查处" := rfl
example : check_8f2a63b7cb35_49 true (fun _ => false) false 0 = none := rfl
example : check_8f2a63b7cb35_49 true (fun _ => true) true 0 = none := rfl
example : check_8f2a63b7cb35_49 false (fun _ => true) false 1 = none := rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第三十三条（节选）　老年人因赡养费、扶养费、抚恤金、养老金、最低生活保障金、医疗费或者其他合法权益受到侵害提起诉讼，交纳诉讼费用确有困难的，人民法院按照规定免收、减收或者缓收诉讼费用。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cf29c02bb1a5_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "老年人因赡养费、扶养费、抚恤金、养老金、最低生活保障金、医疗费或者其他合法权益受到侵害提起诉讼，交纳诉讼费用确有困难的" && !excepted && true then some "人民法院按照规定免收、减收或者缓收诉讼费用" else none
theorem rule_cf29c02bb1a5_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cf29c02bb1a5_33 s c e stage).isSome = true ↔
    s = true ∧ c "老年人因赡养费、扶养费、抚恤金、养老金、最低生活保障金、医疗费或者其他合法权益受到侵害提起诉讼，交纳诉讼费用确有困难的" = true ∧ e = false := by
  simp [check_cf29c02bb1a5_33, and_assoc, apply_ite Option.isSome]
example : check_cf29c02bb1a5_33 true (fun _ => true) false 0 = some "人民法院按照规定免收、减收或者缓收诉讼费用" := rfl
example : check_cf29c02bb1a5_33 true (fun _ => false) false 0 = none := rfl
example : check_cf29c02bb1a5_33 true (fun _ => true) true 0 = none := rfl
example : check_cf29c02bb1a5_33 false (fun _ => true) false 1 = none := rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第十五条（节选）　进行禁止范围以外的建设活动，应当经风景名胜区管委会审核后，依照有关法律、法规的规定办理审批手续。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d20a6d265fb1_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "进行禁止范围以外的建设活动，应当经风景名胜区管委会审核后" && !excepted && (stage == 3) then some "依照有关法律、法规的规定办理审批手续" else none
theorem rule_d20a6d265fb1_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d20a6d265fb1_15 s c e stage).isSome = true ↔
    s = true ∧ c "进行禁止范围以外的建设活动，应当经风景名胜区管委会审核后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_d20a6d265fb1_15, and_assoc, apply_ite Option.isSome]
example : check_d20a6d265fb1_15 true (fun _ => true) false 3 = some "依照有关法律、法规的规定办理审批手续" := rfl
example : check_d20a6d265fb1_15 true (fun _ => false) false 3 = none := rfl
example : check_d20a6d265fb1_15 true (fun _ => true) true 3 = none := rfl
example : check_d20a6d265fb1_15 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
