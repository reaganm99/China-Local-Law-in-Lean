import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第十条（节选）　专利权转让合同、专利实施许可合同经依法认定登记后，符合条件的，享受国家规定的税收优惠政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_917fbf72c0e2_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "专利权转让合同、专利实施许可合同经依法认定登记后，符合条件的" && !excepted && true then some "享受国家规定的税收优惠政策" else none
theorem rule_917fbf72c0e2_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_917fbf72c0e2_10 s c e stage).isSome = true ↔
    s = true ∧ c "专利权转让合同、专利实施许可合同经依法认定登记后，符合条件的" = true ∧ e = false := by
  simp [check_917fbf72c0e2_10, and_assoc, apply_ite Option.isSome]
example : check_917fbf72c0e2_10 true (fun _ => true) false 0 = some "享受国家规定的税收优惠政策" := rfl
example : check_917fbf72c0e2_10 true (fun _ => false) false 0 = none := rfl
example : check_917fbf72c0e2_10 true (fun _ => true) true 0 = none := rfl
example : check_917fbf72c0e2_10 false (fun _ => true) false 1 = none := rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第十九条（节选）　在省人民代表大会闭会期间，常务委员会受理对省人民代表大会代表采取的逮捕、刑事审判以及法律规定的其他限制人身自由的报告，并决定是否许可;
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_091aa65d4696_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在省人民代表大会闭会期间" && !excepted && (stage == 2) then some "常务委员会受理对省人民代表大会代表采取的逮捕、刑事审判以及法律规定的其他限制人身自由的报告，并决定是否许可" else none
theorem rule_091aa65d4696_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_091aa65d4696_19 s c e stage).isSome = true ↔
    s = true ∧ c "在省人民代表大会闭会期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_091aa65d4696_19, and_assoc, apply_ite Option.isSome]
example : check_091aa65d4696_19 true (fun _ => true) false 2 = some "常务委员会受理对省人民代表大会代表采取的逮捕、刑事审判以及法律规定的其他限制人身自由的报告，并决定是否许可" := rfl
example : check_091aa65d4696_19 true (fun _ => false) false 2 = none := rfl
example : check_091aa65d4696_19 true (fun _ => true) true 2 = none := rfl
example : check_091aa65d4696_19 true (fun _ => true) false 0 = none := rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第二十一条（节选）　常务委员会举行会议，应当在会议召开7日前，将开会日期和会议建议议程通知常务委员会组成人员。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_091aa65d4696_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会举行会议，应当在会议召开7日前" && !excepted && (stage == 1) then some "将开会日期和会议建议议程通知常务委员会组成人员" else none
theorem rule_091aa65d4696_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_091aa65d4696_21 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会举行会议，应当在会议召开7日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_091aa65d4696_21, and_assoc, apply_ite Option.isSome]
example : check_091aa65d4696_21 true (fun _ => true) false 1 = some "将开会日期和会议建议议程通知常务委员会组成人员" := rfl
example : check_091aa65d4696_21 true (fun _ => false) false 1 = none := rfl
example : check_091aa65d4696_21 true (fun _ => true) true 1 = none := rfl
example : check_091aa65d4696_21 true (fun _ => true) false 0 = none := rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第四十条（节选）　常务委员会闭会期间，主任会议受理对省人民代表大会代表中现行犯的拘留的报告，并向常务委员会报告。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_091aa65d4696_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会闭会期间" && !excepted && (stage == 2) then some "主任会议受理对省人民代表大会代表中现行犯的拘留的报告，并向常务委员会报告" else none
theorem rule_091aa65d4696_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_091aa65d4696_40 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会闭会期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_091aa65d4696_40, and_assoc, apply_ite Option.isSome]
example : check_091aa65d4696_40 true (fun _ => true) false 2 = some "主任会议受理对省人民代表大会代表中现行犯的拘留的报告，并向常务委员会报告" := rfl
example : check_091aa65d4696_40 true (fun _ => false) false 2 = none := rfl
example : check_091aa65d4696_40 true (fun _ => true) true 2 = none := rfl
example : check_091aa65d4696_40 true (fun _ => true) false 0 = none := rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第四十六条（节选）　质询案在受质询机关答复前，提案人要求撤回的，经主任会议同意，可以撤回。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b7c33371cae0_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "质询案在受质询机关答复前，提案人要求撤回的" && !excepted && true then some "经主任会议同意，可以撤回" else none
theorem rule_b7c33371cae0_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b7c33371cae0_46 s c e stage).isSome = true ↔
    s = true ∧ c "质询案在受质询机关答复前，提案人要求撤回的" = true ∧ e = false := by
  simp [check_b7c33371cae0_46, and_assoc, apply_ite Option.isSome]
example : check_b7c33371cae0_46 true (fun _ => true) false 0 = some "经主任会议同意，可以撤回" := rfl
example : check_b7c33371cae0_46 true (fun _ => false) false 0 = none := rfl
example : check_b7c33371cae0_46 true (fun _ => true) true 0 = none := rfl
example : check_b7c33371cae0_46 false (fun _ => true) false 1 = none := rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第五十一条（节选）　交付常务委员会会议表决的议案，有修正案的，先表决修正案。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b7c33371cae0_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "交付常务委员会会议表决的议案，有修正案的" && !excepted && true then some "先表决修正案" else none
theorem rule_b7c33371cae0_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b7c33371cae0_51 s c e stage).isSome = true ↔
    s = true ∧ c "交付常务委员会会议表决的议案，有修正案的" = true ∧ e = false := by
  simp [check_b7c33371cae0_51, and_assoc, apply_ite Option.isSome]
example : check_b7c33371cae0_51 true (fun _ => true) false 0 = some "先表决修正案" := rfl
example : check_b7c33371cae0_51 true (fun _ => false) false 0 = none := rfl
example : check_b7c33371cae0_51 true (fun _ => true) true 0 = none := rfl
example : check_b7c33371cae0_51 false (fun _ => true) false 1 = none := rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第五十八条（节选）　在受质询机关答复前，提案人要求撤回质询案的，质询即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0e2a86c0d302_58 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在受质询机关答复前，提案人要求撤回质询案的" && !excepted && true then some "质询即行终止" else none
theorem rule_0e2a86c0d302_58 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0e2a86c0d302_58 s c e stage).isSome = true ↔
    s = true ∧ c "在受质询机关答复前，提案人要求撤回质询案的" = true ∧ e = false := by
  simp [check_0e2a86c0d302_58, and_assoc, apply_ite Option.isSome]
example : check_0e2a86c0d302_58 true (fun _ => true) false 0 = some "质询即行终止" := rfl
example : check_0e2a86c0d302_58 true (fun _ => false) false 0 = none := rfl
example : check_0e2a86c0d302_58 true (fun _ => true) true 0 = none := rfl
example : check_0e2a86c0d302_58 false (fun _ => true) false 1 = none := rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第六十二条（节选）　全体会议进行表决和选举时，代表不进行大会发言。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0e2a86c0d302_62 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "全体会议进行表决和选举时" && !excepted && (stage == 2) then some "代表不进行大会发言" else none
theorem rule_0e2a86c0d302_62 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0e2a86c0d302_62 s c e stage).isSome = true ↔
    s = true ∧ c "全体会议进行表决和选举时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_0e2a86c0d302_62, and_assoc, apply_ite Option.isSome]
example : check_0e2a86c0d302_62 true (fun _ => true) false 2 = some "代表不进行大会发言" := rfl
example : check_0e2a86c0d302_62 true (fun _ => false) false 2 = none := rfl
example : check_0e2a86c0d302_62 true (fun _ => true) true 2 = none := rfl
example : check_0e2a86c0d302_62 true (fun _ => true) false 0 = none := rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第二十二条（节选）　农民专业合作社从事种植、养殖、农产品初加工以及仓储、冷藏农畜产品的，执行农业生产用水、用电价格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ea300d78147b_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "农民专业合作社从事种植、养殖、农产品初加工以及仓储、冷藏农畜产品的" && !excepted && true then some "执行农业生产用水、用电价格" else none
theorem rule_ea300d78147b_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ea300d78147b_22 s c e stage).isSome = true ↔
    s = true ∧ c "农民专业合作社从事种植、养殖、农产品初加工以及仓储、冷藏农畜产品的" = true ∧ e = false := by
  simp [check_ea300d78147b_22, and_assoc, apply_ite Option.isSome]
example : check_ea300d78147b_22 true (fun _ => true) false 0 = some "执行农业生产用水、用电价格" := rfl
example : check_ea300d78147b_22 true (fun _ => false) false 0 = none := rfl
example : check_ea300d78147b_22 true (fun _ => true) true 0 = none := rfl
example : check_ea300d78147b_22 false (fun _ => true) false 1 = none := rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第三十八条（节选）　建筑施工企业和曾有拖欠农民工工资行为的用人单位，未在开户银行开设专用账户，按期预存工资保证金的，由县级以上人民政府劳动和社会保障部门责令限期改正;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_18d161dd8ce5_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建筑施工企业和曾有拖欠农民工工资行为的用人单位，未在开户银行开设专用账户，按期预存工资保证金的" && !excepted && true then some "由县级以上人民政府劳动和社会保障部门责令限期改正" else none
theorem rule_18d161dd8ce5_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_18d161dd8ce5_38 s c e stage).isSome = true ↔
    s = true ∧ c "建筑施工企业和曾有拖欠农民工工资行为的用人单位，未在开户银行开设专用账户，按期预存工资保证金的" = true ∧ e = false := by
  simp [check_18d161dd8ce5_38, and_assoc, apply_ite Option.isSome]
example : check_18d161dd8ce5_38 true (fun _ => true) false 0 = some "由县级以上人民政府劳动和社会保障部门责令限期改正" := rfl
example : check_18d161dd8ce5_38 true (fun _ => false) false 0 = none := rfl
example : check_18d161dd8ce5_38 true (fun _ => true) true 0 = none := rfl
example : check_18d161dd8ce5_38 false (fun _ => true) false 1 = none := rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第四十条（节选）　用人单位有下列情形之一的，由公安机关对责任人员依法给予处罚;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_18d161dd8ce5_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "用人单位有下列情形之一的" && !excepted && true then some "由公安机关对责任人员依法给予处罚" else none
theorem rule_18d161dd8ce5_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_18d161dd8ce5_40 s c e stage).isSome = true ↔
    s = true ∧ c "用人单位有下列情形之一的" = true ∧ e = false := by
  simp [check_18d161dd8ce5_40, and_assoc, apply_ite Option.isSome]
example : check_18d161dd8ce5_40 true (fun _ => true) false 0 = some "由公安机关对责任人员依法给予处罚" := rfl
example : check_18d161dd8ce5_40 true (fun _ => false) false 0 = none := rfl
example : check_18d161dd8ce5_40 true (fun _ => true) true 0 = none := rfl
example : check_18d161dd8ce5_40 false (fun _ => true) false 1 = none := rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第十一条（节选）　用人单位与劳动者在解除或者终止固定期限劳动合同之日起6个月内再次订立固定期限劳动合同的，视为连续订立两次固定期限劳动合同。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7eb5d47f2ead_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "用人单位与劳动者在解除或者终止固定期限劳动合同之日起6个月内再次订立固定期限劳动合同的" && !excepted && true then some "视为连续订立两次固定期限劳动合同" else none
theorem rule_7eb5d47f2ead_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7eb5d47f2ead_11 s c e stage).isSome = true ↔
    s = true ∧ c "用人单位与劳动者在解除或者终止固定期限劳动合同之日起6个月内再次订立固定期限劳动合同的" = true ∧ e = false := by
  simp [check_7eb5d47f2ead_11, and_assoc, apply_ite Option.isSome]
example : check_7eb5d47f2ead_11 true (fun _ => true) false 0 = some "视为连续订立两次固定期限劳动合同" := rfl
example : check_7eb5d47f2ead_11 true (fun _ => false) false 0 = none := rfl
example : check_7eb5d47f2ead_11 true (fun _ => true) true 0 = none := rfl
example : check_7eb5d47f2ead_11 false (fun _ => true) false 1 = none := rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第十九条（节选）　劳动合同履行过程中，如有服务期、竞业限制等事项需要约定的，双方依法书面约定，作为劳动合同的补充协议，与劳动合同一并履行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7eb5d47f2ead_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "劳动合同履行过程中，如有服务期、竞业限制等事项需要约定的" && !excepted && true then some "双方依法书面约定，作为劳动合同的补充协议，与劳动合同一并履行" else none
theorem rule_7eb5d47f2ead_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7eb5d47f2ead_19 s c e stage).isSome = true ↔
    s = true ∧ c "劳动合同履行过程中，如有服务期、竞业限制等事项需要约定的" = true ∧ e = false := by
  simp [check_7eb5d47f2ead_19, and_assoc, apply_ite Option.isSome]
example : check_7eb5d47f2ead_19 true (fun _ => true) false 0 = some "双方依法书面约定，作为劳动合同的补充协议，与劳动合同一并履行" := rfl
example : check_7eb5d47f2ead_19 true (fun _ => false) false 0 = none := rfl
example : check_7eb5d47f2ead_19 true (fun _ => true) true 0 = none := rfl
example : check_7eb5d47f2ead_19 false (fun _ => true) false 1 = none := rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第三十七条（节选）　非全日制用工劳动合同终止的，用人单位不支付经济补偿。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7eb5d47f2ead_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "非全日制用工劳动合同终止的" && !excepted && true then some "用人单位不支付经济补偿" else none
theorem rule_7eb5d47f2ead_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7eb5d47f2ead_37 s c e stage).isSome = true ↔
    s = true ∧ c "非全日制用工劳动合同终止的" = true ∧ e = false := by
  simp [check_7eb5d47f2ead_37, and_assoc, apply_ite Option.isSome]
example : check_7eb5d47f2ead_37 true (fun _ => true) false 0 = some "用人单位不支付经济补偿" := rfl
example : check_7eb5d47f2ead_37 true (fun _ => false) false 0 = none := rfl
example : check_7eb5d47f2ead_37 true (fun _ => true) true 0 = none := rfl
example : check_7eb5d47f2ead_37 false (fun _ => true) false 1 = none := rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第二十四条（节选）　对选民经登记后迁出原选区的，列入新迁入选区的选民名单；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4d4f4eb0ccae_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对选民经登记后迁出原选区的" && !excepted && true then some "列入新迁入选区的选民名单" else none
theorem rule_4d4f4eb0ccae_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4d4f4eb0ccae_24 s c e stage).isSome = true ↔
    s = true ∧ c "对选民经登记后迁出原选区的" = true ∧ e = false := by
  simp [check_4d4f4eb0ccae_24, and_assoc, apply_ite Option.isSome]
example : check_4d4f4eb0ccae_24 true (fun _ => true) false 0 = some "列入新迁入选区的选民名单" := rfl
example : check_4d4f4eb0ccae_24 true (fun _ => false) false 0 = none := rfl
example : check_4d4f4eb0ccae_24 true (fun _ => true) true 0 = none := rfl
example : check_4d4f4eb0ccae_24 false (fun _ => true) false 1 = none := rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第五十条（节选）　县级以上的地方各级人民代表大会在选举上一级人民代表大会代表投票结束后，由监票人、计票人，将投票人数和收回选票数加以核对，计出有效票数、无效票数，作出记录，计票结果由总监票人、总计票人签字，大会主席团根据本次会议的选举办法，确定是否有效，由大会执行主席当众宣布当选代表名单，主席团予以公告。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4d4f4eb0ccae_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上的地方各级人民代表大会在选举上一级人民代表大会代表投票结束后" && !excepted && (stage == 3) then some "由监票人、计票人，将投票人数和收回选票数加以核对，计出有效票数、无效票数，作出记录，计票结果由总监票人、总计票人签字，大会主席团根据本次会议的选举办法，确定是否有效，由大会执行主席当众宣布当选代表名单，主席团予以公告" else none
theorem rule_4d4f4eb0ccae_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4d4f4eb0ccae_50 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上的地方各级人民代表大会在选举上一级人民代表大会代表投票结束后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_4d4f4eb0ccae_50, and_assoc, apply_ite Option.isSome]
example : check_4d4f4eb0ccae_50 true (fun _ => true) false 3 = some "由监票人、计票人，将投票人数和收回选票数加以核对，计出有效票数、无效票数，作出记录，计票结果由总监票人、总计票人签字，大会主席团根据本次会议的选举办法，确定是否有效，由大会执行主席当众宣布当选代表名单，主席团予以公告" := rfl
example : check_4d4f4eb0ccae_50 true (fun _ => false) false 3 = none := rfl
example : check_4d4f4eb0ccae_50 true (fun _ => true) true 3 = none := rfl
example : check_4d4f4eb0ccae_50 true (fun _ => true) false 0 = none := rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第三十一条（节选）　被征收人在法定期限内不申请行政复议或者不提起行政诉讼，在补偿决定规定的期限内又不搬迁的，作出房屋征收决定的设区的市、县（市、区）人民政府依法向人民法院申请强制执行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_26b4a3b2de48_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "被征收人在法定期限内不申请行政复议或者不提起行政诉讼，在补偿决定规定的期限内又不搬迁的" && !excepted && true then some "作出房屋征收决定的设区的市、县（市、区）人民政府依法向人民法院申请强制执行" else none
theorem rule_26b4a3b2de48_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_26b4a3b2de48_31 s c e stage).isSome = true ↔
    s = true ∧ c "被征收人在法定期限内不申请行政复议或者不提起行政诉讼，在补偿决定规定的期限内又不搬迁的" = true ∧ e = false := by
  simp [check_26b4a3b2de48_31, and_assoc, apply_ite Option.isSome]
example : check_26b4a3b2de48_31 true (fun _ => true) false 0 = some "作出房屋征收决定的设区的市、县（市、区）人民政府依法向人民法院申请强制执行" := rfl
example : check_26b4a3b2de48_31 true (fun _ => false) false 0 = none := rfl
example : check_26b4a3b2de48_31 true (fun _ => true) true 0 = none := rfl
example : check_26b4a3b2de48_31 false (fun _ => true) false 1 = none := rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第二十二条（节选）　土地整治后形成的耕地应当用于农业生产，符合条件的，优先划入基本农田保护范围，不得随意改变用途。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_eda67111f45a_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "土地整治后形成的耕地应当用于农业生产，符合条件的" && !excepted && true then some "优先划入基本农田保护范围，不得随意改变用途" else none
theorem rule_eda67111f45a_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_eda67111f45a_22 s c e stage).isSome = true ↔
    s = true ∧ c "土地整治后形成的耕地应当用于农业生产，符合条件的" = true ∧ e = false := by
  simp [check_eda67111f45a_22, and_assoc, apply_ite Option.isSome]
example : check_eda67111f45a_22 true (fun _ => true) false 0 = some "优先划入基本农田保护范围，不得随意改变用途" := rfl
example : check_eda67111f45a_22 true (fun _ => false) false 0 = none := rfl
example : check_eda67111f45a_22 true (fun _ => true) true 0 = none := rfl
example : check_eda67111f45a_22 false (fun _ => true) false 1 = none := rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第五条（节选）　房地产转让、抵押时，房屋的所有权和该房屋占用范围内的土地使用权同时转让、抵押。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f9c337ff9d6b_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "房地产转让、抵押时" && !excepted && (stage == 2) then some "房屋的所有权和该房屋占用范围内的土地使用权同时转让、抵押" else none
theorem rule_f9c337ff9d6b_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f9c337ff9d6b_5 s c e stage).isSome = true ↔
    s = true ∧ c "房地产转让、抵押时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_f9c337ff9d6b_5, and_assoc, apply_ite Option.isSome]
example : check_f9c337ff9d6b_5 true (fun _ => true) false 2 = some "房屋的所有权和该房屋占用范围内的土地使用权同时转让、抵押" := rfl
example : check_f9c337ff9d6b_5 true (fun _ => false) false 2 = none := rfl
example : check_f9c337ff9d6b_5 true (fun _ => true) true 2 = none := rfl
example : check_f9c337ff9d6b_5 true (fun _ => true) false 0 = none := rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第三十二条（节选）　因国家建设需要拆除抵押房屋的，抵押关系终结，由抵押人向抵押权人清偿债务或者由抵押双方另行设定抵押权。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f9c337ff9d6b_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因国家建设需要拆除抵押房屋的" && !excepted && true then some "抵押关系终结，由抵押人向抵押权人清偿债务或者由抵押双方另行设定抵押权" else none
theorem rule_f9c337ff9d6b_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f9c337ff9d6b_32 s c e stage).isSome = true ↔
    s = true ∧ c "因国家建设需要拆除抵押房屋的" = true ∧ e = false := by
  simp [check_f9c337ff9d6b_32, and_assoc, apply_ite Option.isSome]
example : check_f9c337ff9d6b_32 true (fun _ => true) false 0 = some "抵押关系终结，由抵押人向抵押权人清偿债务或者由抵押双方另行设定抵押权" := rfl
example : check_f9c337ff9d6b_32 true (fun _ => false) false 0 = none := rfl
example : check_f9c337ff9d6b_32 true (fun _ => true) true 0 = none := rfl
example : check_f9c337ff9d6b_32 false (fun _ => true) false 1 = none := rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第九条（节选）　外商投资企业中以工资收入为主要生活来源的职工，承认《中国工会章程》，自愿申请加入工会的，经本企业工会批准，均可成为工会会员。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0fb94d727ff2_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "外商投资企业中以工资收入为主要生活来源的职工，承认《中国工会章程》，自愿申请加入工会的" && !excepted && true then some "经本企业工会批准，均可成为工会会员" else none
theorem rule_0fb94d727ff2_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0fb94d727ff2_9 s c e stage).isSome = true ↔
    s = true ∧ c "外商投资企业中以工资收入为主要生活来源的职工，承认《中国工会章程》，自愿申请加入工会的" = true ∧ e = false := by
  simp [check_0fb94d727ff2_9, and_assoc, apply_ite Option.isSome]
example : check_0fb94d727ff2_9 true (fun _ => true) false 0 = some "经本企业工会批准，均可成为工会会员" := rfl
example : check_0fb94d727ff2_9 true (fun _ => false) false 0 = none := rfl
example : check_0fb94d727ff2_9 true (fun _ => true) true 0 = none := rfl
example : check_0fb94d727ff2_9 false (fun _ => true) false 1 = none := rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第四十二条（节选）　常务委员会认为必要时，可以对审议意见的落实情况组织跟踪检查，也可以委托人民代表大会有关专门委员会或者常务委员会有关工作机构组织跟踪检查，跟踪检查的结果应当及时向人民政府、人民法院或者人民检察院反馈，同时印发常务委员会会议。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3b4db355cb08_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会认为必要时" && !excepted && (stage == 2) then some "可以对审议意见的落实情况组织跟踪检查，也可以委托人民代表大会有关专门委员会或者常务委员会有关工作机构组织跟踪检查，跟踪检查的结果应当及时向人民政府、人民法院或者人民检察院反馈，同时印发常务委员会会议" else none
theorem rule_3b4db355cb08_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3b4db355cb08_42 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会认为必要时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_3b4db355cb08_42, and_assoc, apply_ite Option.isSome]
example : check_3b4db355cb08_42 true (fun _ => true) false 2 = some "可以对审议意见的落实情况组织跟踪检查，也可以委托人民代表大会有关专门委员会或者常务委员会有关工作机构组织跟踪检查，跟踪检查的结果应当及时向人民政府、人民法院或者人民检察院反馈，同时印发常务委员会会议" := rfl
example : check_3b4db355cb08_42 true (fun _ => false) false 2 = none := rfl
example : check_3b4db355cb08_42 true (fun _ => true) true 2 = none := rfl
example : check_3b4db355cb08_42 true (fun _ => true) false 0 = none := rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第十条（节选）　居民委员会换届选举时，应成立选举工作领导组。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_01a905e14c02_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "居民委员会换届选举时" && !excepted && (stage == 2) then some "应成立选举工作领导组" else none
theorem rule_01a905e14c02_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_01a905e14c02_10 s c e stage).isSome = true ↔
    s = true ∧ c "居民委员会换届选举时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_01a905e14c02_10, and_assoc, apply_ite Option.isSome]
example : check_01a905e14c02_10 true (fun _ => true) false 2 = some "应成立选举工作领导组" := rfl
example : check_01a905e14c02_10 true (fun _ => false) false 2 = none := rfl
example : check_01a905e14c02_10 true (fun _ => true) true 2 = none := rfl
example : check_01a905e14c02_10 true (fun _ => true) false 0 = none := rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第五十六条（节选）　非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的，由有过错的一方承担赔偿责任;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4729a5747ba5_56 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的" && !excepted && true then some "由有过错的一方承担赔偿责任" else none
theorem rule_4729a5747ba5_56 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4729a5747ba5_56 s c e stage).isSome = true ↔
    s = true ∧ c "非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的" = true ∧ e = false := by
  simp [check_4729a5747ba5_56, and_assoc, apply_ite Option.isSome]
example : check_4729a5747ba5_56 true (fun _ => true) false 0 = some "由有过错的一方承担赔偿责任" := rfl
example : check_4729a5747ba5_56 true (fun _ => false) false 0 = none := rfl
example : check_4729a5747ba5_56 true (fun _ => true) true 0 = none := rfl
example : check_4729a5747ba5_56 false (fun _ => true) false 1 = none := rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第二十四条（节选）　举行集会、游行、示威的人员到前款所列机关或者单位表达意愿的，经人民警察现场负责人许可，可以选派一至五名代表进入，其他人员应到人民警察现场负责人指定的地点。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0e4272cdcfeb_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "举行集会、游行、示威的人员到前款所列机关或者单位表达意愿的" && !excepted && true then some "经人民警察现场负责人许可，可以选派一至五名代表进入，其他人员应到人民警察现场负责人指定的地点" else none
theorem rule_0e4272cdcfeb_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0e4272cdcfeb_24 s c e stage).isSome = true ↔
    s = true ∧ c "举行集会、游行、示威的人员到前款所列机关或者单位表达意愿的" = true ∧ e = false := by
  simp [check_0e4272cdcfeb_24, and_assoc, apply_ite Option.isSome]
example : check_0e4272cdcfeb_24 true (fun _ => true) false 0 = some "经人民警察现场负责人许可，可以选派一至五名代表进入，其他人员应到人民警察现场负责人指定的地点" := rfl
example : check_0e4272cdcfeb_24 true (fun _ => false) false 0 = none := rfl
example : check_0e4272cdcfeb_24 true (fun _ => true) true 0 = none := rfl
example : check_0e4272cdcfeb_24 false (fun _ => true) false 1 = none := rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第十六条（节选）　县级以上人民政府征兵办公室应当在体格检查前，对送检对象相关个人信息进行现场核对。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a825328a09d5_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民政府征兵办公室应当在体格检查前" && !excepted && (stage == 1) then some "对送检对象相关个人信息进行现场核对" else none
theorem rule_a825328a09d5_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a825328a09d5_16 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民政府征兵办公室应当在体格检查前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_a825328a09d5_16, and_assoc, apply_ite Option.isSome]
example : check_a825328a09d5_16 true (fun _ => true) false 1 = some "对送检对象相关个人信息进行现场核对" := rfl
example : check_a825328a09d5_16 true (fun _ => false) false 1 = none := rfl
example : check_a825328a09d5_16 true (fun _ => true) true 1 = none := rfl
example : check_a825328a09d5_16 true (fun _ => true) false 0 = none := rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第二十一条（节选）　县级以上人民政府征兵办公室组织本级公安机关在政治考核工作前，对政治考核工作人员进行政治考核业务培训。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a825328a09d5_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民政府征兵办公室组织本级公安机关在政治考核工作前" && !excepted && (stage == 1) then some "对政治考核工作人员进行政治考核业务培训" else none
theorem rule_a825328a09d5_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a825328a09d5_21 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民政府征兵办公室组织本级公安机关在政治考核工作前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_a825328a09d5_21, and_assoc, apply_ite Option.isSome]
example : check_a825328a09d5_21 true (fun _ => true) false 1 = some "对政治考核工作人员进行政治考核业务培训" := rfl
example : check_a825328a09d5_21 true (fun _ => false) false 1 = none := rfl
example : check_a825328a09d5_21 true (fun _ => true) true 1 = none := rfl
example : check_a825328a09d5_21 true (fun _ => true) false 0 = none := rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第二十八条（节选）　退回人员返回原征集地后，按照规定在退回三个月内参加基本医疗保险的，自参保缴费之日起享受医疗保障待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a825328a09d5_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "退回人员返回原征集地后，按照规定在退回三个月内参加基本医疗保险的" && !excepted && true then some "自参保缴费之日起享受医疗保障待遇" else none
theorem rule_a825328a09d5_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a825328a09d5_28 s c e stage).isSome = true ↔
    s = true ∧ c "退回人员返回原征集地后，按照规定在退回三个月内参加基本医疗保险的" = true ∧ e = false := by
  simp [check_a825328a09d5_28, and_assoc, apply_ite Option.isSome]
example : check_a825328a09d5_28 true (fun _ => true) false 0 = some "自参保缴费之日起享受医疗保障待遇" := rfl
example : check_a825328a09d5_28 true (fun _ => false) false 0 = none := rfl
example : check_a825328a09d5_28 true (fun _ => true) true 0 = none := rfl
example : check_a825328a09d5_28 false (fun _ => true) false 1 = none := rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第二十二条（节选）　辩护律师在第一审刑事案件的裁定、判决发生法律效力前，可以会见被告人，经被告人同意，可以为被告人提出上诉。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_772230c88c82_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "辩护律师在第一审刑事案件的裁定、判决发生法律效力前" && !excepted && (stage == 1) then some "可以会见被告人，经被告人同意，可以为被告人提出上诉" else none
theorem rule_772230c88c82_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_772230c88c82_22 s c e stage).isSome = true ↔
    s = true ∧ c "辩护律师在第一审刑事案件的裁定、判决发生法律效力前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_772230c88c82_22, and_assoc, apply_ite Option.isSome]
example : check_772230c88c82_22 true (fun _ => true) false 1 = some "可以会见被告人，经被告人同意，可以为被告人提出上诉" := rfl
example : check_772230c88c82_22 true (fun _ => false) false 1 = none := rfl
example : check_772230c88c82_22 true (fun _ => true) true 1 = none := rfl
example : check_772230c88c82_22 true (fun _ => true) false 0 = none := rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第三十二条（节选）　技术受让方通过购买技术取得经济效益后，可从本项目三年平均新增税后利润中一次性提取百分之十五至百分之三十的奖金或酬金，用于奖励作出直接贡献的人员。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6dd7ebcc7278_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "技术受让方通过购买技术取得经济效益后" && !excepted && (stage == 3) then some "可从本项目三年平均新增税后利润中一次性提取百分之十五至百分之三十的奖金或酬金，用于奖励作出直接贡献的人员" else none
theorem rule_6dd7ebcc7278_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6dd7ebcc7278_32 s c e stage).isSome = true ↔
    s = true ∧ c "技术受让方通过购买技术取得经济效益后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_6dd7ebcc7278_32, and_assoc, apply_ite Option.isSome]
example : check_6dd7ebcc7278_32 true (fun _ => true) false 3 = some "可从本项目三年平均新增税后利润中一次性提取百分之十五至百分之三十的奖金或酬金，用于奖励作出直接贡献的人员" := rfl
example : check_6dd7ebcc7278_32 true (fun _ => false) false 3 = none := rfl
example : check_6dd7ebcc7278_32 true (fun _ => true) true 3 = none := rfl
example : check_6dd7ebcc7278_32 true (fun _ => true) false 0 = none := rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第三十五条（节选）　技术合同登记机构违反规定进行认定登记的，由技术市场主管部门对其进行通报批评，责令改正;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6dd7ebcc7278_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "技术合同登记机构违反规定进行认定登记的" && !excepted && true then some "由技术市场主管部门对其进行通报批评，责令改正" else none
theorem rule_6dd7ebcc7278_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6dd7ebcc7278_35 s c e stage).isSome = true ↔
    s = true ∧ c "技术合同登记机构违反规定进行认定登记的" = true ∧ e = false := by
  simp [check_6dd7ebcc7278_35, and_assoc, apply_ite Option.isSome]
example : check_6dd7ebcc7278_35 true (fun _ => true) false 0 = some "由技术市场主管部门对其进行通报批评，责令改正" := rfl
example : check_6dd7ebcc7278_35 true (fun _ => false) false 0 = none := rfl
example : check_6dd7ebcc7278_35 true (fun _ => true) true 0 = none := rfl
example : check_6dd7ebcc7278_35 false (fun _ => true) false 1 = none := rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第三十七条（节选）　收回的选票等于或者少于发出的选票的，选举有效;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f0dd1ae32a6b_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "收回的选票等于或者少于发出的选票的" && !excepted && true then some "选举有效" else none
theorem rule_f0dd1ae32a6b_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f0dd1ae32a6b_37 s c e stage).isSome = true ↔
    s = true ∧ c "收回的选票等于或者少于发出的选票的" = true ∧ e = false := by
  simp [check_f0dd1ae32a6b_37, and_assoc, apply_ite Option.isSome]
example : check_f0dd1ae32a6b_37 true (fun _ => true) false 0 = some "选举有效" := rfl
example : check_f0dd1ae32a6b_37 true (fun _ => false) false 0 = none := rfl
example : check_f0dd1ae32a6b_37 true (fun _ => true) true 0 = none := rfl
example : check_f0dd1ae32a6b_37 false (fun _ => true) false 1 = none := rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第十四条（节选）　水工程管理单位在每年封冻前、解冻后、汛前汛后和遇到地震等灾害时，应对水工程进行全面检查，发现问题及时处理。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3de1d05ccfc0_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "水工程管理单位在每年封冻前、解冻后、汛前汛后和遇到地震等灾害时" && !excepted && (stage == 2) then some "应对水工程进行全面检查，发现问题及时处理" else none
theorem rule_3de1d05ccfc0_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3de1d05ccfc0_14 s c e stage).isSome = true ↔
    s = true ∧ c "水工程管理单位在每年封冻前、解冻后、汛前汛后和遇到地震等灾害时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_3de1d05ccfc0_14, and_assoc, apply_ite Option.isSome]
example : check_3de1d05ccfc0_14 true (fun _ => true) false 2 = some "应对水工程进行全面检查，发现问题及时处理" := rfl
example : check_3de1d05ccfc0_14 true (fun _ => false) false 2 = none := rfl
example : check_3de1d05ccfc0_14 true (fun _ => true) true 2 = none := rfl
example : check_3de1d05ccfc0_14 true (fun _ => true) false 0 = none := rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第二十三条（节选）　集体所有的森林、林木和林地，个人所有的林木和使用的林地，划定为永久性生态公益林的，所有权、承包权不变，林权权利人有权获得经济补偿。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_52ff6c746df4_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "集体所有的森林、林木和林地，个人所有的林木和使用的林地，划定为永久性生态公益林的" && !excepted && true then some "所有权、承包权不变，林权权利人有权获得经济补偿" else none
theorem rule_52ff6c746df4_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_52ff6c746df4_23 s c e stage).isSome = true ↔
    s = true ∧ c "集体所有的森林、林木和林地，个人所有的林木和使用的林地，划定为永久性生态公益林的" = true ∧ e = false := by
  simp [check_52ff6c746df4_23, and_assoc, apply_ite Option.isSome]
example : check_52ff6c746df4_23 true (fun _ => true) false 0 = some "所有权、承包权不变，林权权利人有权获得经济补偿" := rfl
example : check_52ff6c746df4_23 true (fun _ => false) false 0 = none := rfl
example : check_52ff6c746df4_23 true (fun _ => true) true 0 = none := rfl
example : check_52ff6c746df4_23 false (fun _ => true) false 1 = none := rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第十五条（节选）　从事区域性、公益性地质调查工作的，不享有所发现矿种的优先探矿权和优先采矿权，不缴纳探矿权使用费，不限定面积和最低勘查投入。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d758c040305c_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "从事区域性、公益性地质调查工作的" && !excepted && true then some "不享有所发现矿种的优先探矿权和优先采矿权，不缴纳探矿权使用费，不限定面积和最低勘查投入" else none
theorem rule_d758c040305c_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d758c040305c_15 s c e stage).isSome = true ↔
    s = true ∧ c "从事区域性、公益性地质调查工作的" = true ∧ e = false := by
  simp [check_d758c040305c_15, and_assoc, apply_ite Option.isSome]
example : check_d758c040305c_15 true (fun _ => true) false 0 = some "不享有所发现矿种的优先探矿权和优先采矿权，不缴纳探矿权使用费，不限定面积和最低勘查投入" := rfl
example : check_d758c040305c_15 true (fun _ => false) false 0 = none := rfl
example : check_d758c040305c_15 true (fun _ => true) true 0 = none := rfl
example : check_d758c040305c_15 false (fun _ => true) false 1 = none := rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第十一条（节选）　私营企业工会具备民法通则规定的法人条件的，依法取得社会团体法人资格，其法定代表人是工会主席。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8ebf19f43179_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "私营企业工会具备民法通则规定的法人条件的" && !excepted && true then some "依法取得社会团体法人资格，其法定代表人是工会主席" else none
theorem rule_8ebf19f43179_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8ebf19f43179_11 s c e stage).isSome = true ↔
    s = true ∧ c "私营企业工会具备民法通则规定的法人条件的" = true ∧ e = false := by
  simp [check_8ebf19f43179_11, and_assoc, apply_ite Option.isSome]
example : check_8ebf19f43179_11 true (fun _ => true) false 0 = some "依法取得社会团体法人资格，其法定代表人是工会主席" := rfl
example : check_8ebf19f43179_11 true (fun _ => false) false 0 = none := rfl
example : check_8ebf19f43179_11 true (fun _ => true) true 0 = none := rfl
example : check_8ebf19f43179_11 false (fun _ => true) false 1 = none := rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第二十四条（节选）　私营企业发生停工、怠工时，工会应当同企业方面或者有关方面协商解决职工提出的可以解决的合理要求，尽快恢复正常工作和生产秩序。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8ebf19f43179_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "私营企业发生停工、怠工时" && !excepted && (stage == 2) then some "工会应当同企业方面或者有关方面协商解决职工提出的可以解决的合理要求，尽快恢复正常工作和生产秩序" else none
theorem rule_8ebf19f43179_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8ebf19f43179_24 s c e stage).isSome = true ↔
    s = true ∧ c "私营企业发生停工、怠工时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_8ebf19f43179_24, and_assoc, apply_ite Option.isSome]
example : check_8ebf19f43179_24 true (fun _ => true) false 2 = some "工会应当同企业方面或者有关方面协商解决职工提出的可以解决的合理要求，尽快恢复正常工作和生产秩序" := rfl
example : check_8ebf19f43179_24 true (fun _ => false) false 2 = none := rfl
example : check_8ebf19f43179_24 true (fun _ => true) true 2 = none := rfl
example : check_8ebf19f43179_24 true (fun _ => true) false 0 = none := rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第十六条（节选）　无工作单位的人员因见义勇为负伤、致残、牺牲的，其医疗费从见义勇为发生地县（市、区）见义勇为专项资金中支付。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bc1593e02c5e_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "无工作单位的人员因见义勇为负伤、致残、牺牲的" && !excepted && true then some "其医疗费从见义勇为发生地县（市、区）见义勇为专项资金中支付" else none
theorem rule_bc1593e02c5e_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bc1593e02c5e_16 s c e stage).isSome = true ↔
    s = true ∧ c "无工作单位的人员因见义勇为负伤、致残、牺牲的" = true ∧ e = false := by
  simp [check_bc1593e02c5e_16, and_assoc, apply_ite Option.isSome]
example : check_bc1593e02c5e_16 true (fun _ => true) false 0 = some "其医疗费从见义勇为发生地县（市、区）见义勇为专项资金中支付" := rfl
example : check_bc1593e02c5e_16 true (fun _ => false) false 0 = none := rfl
example : check_bc1593e02c5e_16 true (fun _ => true) true 0 = none := rfl
example : check_bc1593e02c5e_16 false (fun _ => true) false 1 = none := rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第十九条（节选）　因见义勇为牺牲的，由县（市、区）、设区的市人民政府按照《革命烈士褒扬条例》的有关规定逐级审核，报省人民政府批准为烈士后，其遗属享受国家和省规定的抚恤、优待。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bc1593e02c5e_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "因见义勇为牺牲的，由县（市、区）、设区的市人民政府按照《革命烈士褒扬条例》的有关规定逐级审核，报省人民政府批准为烈士后" && !excepted && (stage == 3) then some "其遗属享受国家和省规定的抚恤、优待" else none
theorem rule_bc1593e02c5e_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bc1593e02c5e_19 s c e stage).isSome = true ↔
    s = true ∧ c "因见义勇为牺牲的，由县（市、区）、设区的市人民政府按照《革命烈士褒扬条例》的有关规定逐级审核，报省人民政府批准为烈士后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_bc1593e02c5e_19, and_assoc, apply_ite Option.isSome]
example : check_bc1593e02c5e_19 true (fun _ => true) false 3 = some "其遗属享受国家和省规定的抚恤、优待" := rfl
example : check_bc1593e02c5e_19 true (fun _ => false) false 3 = none := rfl
example : check_bc1593e02c5e_19 true (fun _ => true) true 3 = none := rfl
example : check_bc1593e02c5e_19 true (fun _ => true) false 0 = none := rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第十九条（节选）　带有邮政专用标志的车辆确需通过公安机关交通管理部门规定的禁行路段或者确需在禁止停车的地点停车的，经公安机关交通管理部门同意，在确保安全的前提下，可以通行或者临时停靠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0a109722ec7b_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "带有邮政专用标志的车辆确需通过公安机关交通管理部门规定的禁行路段或者确需在禁止停车的地点停车的" && !excepted && true then some "经公安机关交通管理部门同意，在确保安全的前提下，可以通行或者临时停靠" else none
theorem rule_0a109722ec7b_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0a109722ec7b_19 s c e stage).isSome = true ↔
    s = true ∧ c "带有邮政专用标志的车辆确需通过公安机关交通管理部门规定的禁行路段或者确需在禁止停车的地点停车的" = true ∧ e = false := by
  simp [check_0a109722ec7b_19, and_assoc, apply_ite Option.isSome]
example : check_0a109722ec7b_19 true (fun _ => true) false 0 = some "经公安机关交通管理部门同意，在确保安全的前提下，可以通行或者临时停靠" := rfl
example : check_0a109722ec7b_19 true (fun _ => false) false 0 = none := rfl
example : check_0a109722ec7b_19 true (fun _ => true) true 0 = none := rfl
example : check_0a109722ec7b_19 false (fun _ => true) false 1 = none := rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第二十六条（节选）　地震工作主管部门收集震害预测和地震应急信息时，有关单位和个人有义务提供。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b45f786b6136_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "地震工作主管部门收集震害预测和地震应急信息时" && !excepted && (stage == 2) then some "有关单位和个人有义务提供" else none
theorem rule_b45f786b6136_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b45f786b6136_26 s c e stage).isSome = true ↔
    s = true ∧ c "地震工作主管部门收集震害预测和地震应急信息时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_b45f786b6136_26, and_assoc, apply_ite Option.isSome]
example : check_b45f786b6136_26 true (fun _ => true) false 2 = some "有关单位和个人有义务提供" := rfl
example : check_b45f786b6136_26 true (fun _ => false) false 2 = none := rfl
example : check_b45f786b6136_26 true (fun _ => true) true 2 = none := rfl
example : check_b45f786b6136_26 true (fun _ => true) false 0 = none := rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第四十一条（节选）　破坏性地震发生后，省地震工作主管部门应会同有关部门组成地震灾害损失评估机构，对地震灾害损失进行评估，并将评估结果报省人民政府和国务院地震行政主管部门。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b45f786b6136_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "破坏性地震发生后" && !excepted && (stage == 3) then some "省地震工作主管部门应会同有关部门组成地震灾害损失评估机构，对地震灾害损失进行评估，并将评估结果报省人民政府和国务院地震行政主管部门" else none
theorem rule_b45f786b6136_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b45f786b6136_41 s c e stage).isSome = true ↔
    s = true ∧ c "破坏性地震发生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_b45f786b6136_41, and_assoc, apply_ite Option.isSome]
example : check_b45f786b6136_41 true (fun _ => true) false 3 = some "省地震工作主管部门应会同有关部门组成地震灾害损失评估机构，对地震灾害损失进行评估，并将评估结果报省人民政府和国务院地震行政主管部门" := rfl
example : check_b45f786b6136_41 true (fun _ => false) false 3 = none := rfl
example : check_b45f786b6136_41 true (fun _ => true) true 3 = none := rfl
example : check_b45f786b6136_41 true (fun _ => true) false 0 = none := rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第四十八条（节选）　违反本条例规定，在风景名胜区内临时使用的土地上建设永久性建筑物，或者未经风景名胜区管理机构审核并经省人民政府建设行政主管部门批准，在风景名胜区内进行临时建设的，由风景名胜区管理机构责令停止建设;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3b799e172a21_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定，在风景名胜区内临时使用的土地上建设永久性建筑物，或者未经风景名胜区管理机构审核并经省人民政府建设行政主管部门批准，在风景名胜区内进行临时建设的" && !excepted && true then some "由风景名胜区管理机构责令停止建设" else none
theorem rule_3b799e172a21_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3b799e172a21_48 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定，在风景名胜区内临时使用的土地上建设永久性建筑物，或者未经风景名胜区管理机构审核并经省人民政府建设行政主管部门批准，在风景名胜区内进行临时建设的" = true ∧ e = false := by
  simp [check_3b799e172a21_48, and_assoc, apply_ite Option.isSome]
example : check_3b799e172a21_48 true (fun _ => true) false 0 = some "由风景名胜区管理机构责令停止建设" := rfl
example : check_3b799e172a21_48 true (fun _ => false) false 0 = none := rfl
example : check_3b799e172a21_48 true (fun _ => true) true 0 = none := rfl
example : check_3b799e172a21_48 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
