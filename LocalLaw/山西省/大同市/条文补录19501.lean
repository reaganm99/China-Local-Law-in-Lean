import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第十八条（节选）　选举乡长、副乡长，镇长、副镇长，组成本届乡、镇人民政府，任期与本级人民代表大会每届任期相同，在任期内一般不应变动，个别确需变动的，由本人向本级人民代表大会书面提出辞职，在人民代表大会决定接受辞职前，不得离职。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5b8472ceeae1_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "选举乡长、副乡长，镇长、副镇长，组成本届乡、镇人民政府，任期与本级人民代表大会每届任期相同，在任期内一般不应变动，个别确需变动的，由本人向本级人民代表大会书面提出辞职，在人民代表大会决定接受辞职前" && !excepted && (stage == 1) then some "不得离职" else none
theorem rule_5b8472ceeae1_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5b8472ceeae1_18 s c e stage).isSome = true ↔
    s = true ∧ c "选举乡长、副乡长，镇长、副镇长，组成本届乡、镇人民政府，任期与本级人民代表大会每届任期相同，在任期内一般不应变动，个别确需变动的，由本人向本级人民代表大会书面提出辞职，在人民代表大会决定接受辞职前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_5b8472ceeae1_18, and_assoc, apply_ite Option.isSome]
example : check_5b8472ceeae1_18 true (fun _ => true) false 1 = some "不得离职" := rfl
example : check_5b8472ceeae1_18 true (fun _ => false) false 1 = none := rfl
example : check_5b8472ceeae1_18 true (fun _ => true) true 1 = none := rfl
example : check_5b8472ceeae1_18 true (fun _ => true) false 0 = none := rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第十七条（节选）　提请机关提请的人事任免案，在交付表决前要求撤回的，市人大常委会对该任免案的审议即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9fe493ce44e8_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "提请机关提请的人事任免案，在交付表决前要求撤回的" && !excepted && true then some "市人大常委会对该任免案的审议即行终止" else none
theorem rule_9fe493ce44e8_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9fe493ce44e8_17 s c e stage).isSome = true ↔
    s = true ∧ c "提请机关提请的人事任免案，在交付表决前要求撤回的" = true ∧ e = false := by
  simp [check_9fe493ce44e8_17, and_assoc, apply_ite Option.isSome]
example : check_9fe493ce44e8_17 true (fun _ => true) false 0 = some "市人大常委会对该任免案的审议即行终止" := rfl
example : check_9fe493ce44e8_17 true (fun _ => false) false 0 = none := rfl
example : check_9fe493ce44e8_17 true (fun _ => true) true 0 = none := rfl
example : check_9fe493ce44e8_17 false (fun _ => true) false 1 = none := rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第二十八条（节选）　常务委员会在本级人民代表大会闭会期间，听取和审议市人民政府、市监察委员会、市中级人民法院、市人民检察院的专项工作报告；
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_37b178b023ed_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会在本级人民代表大会闭会期间" && !excepted && (stage == 2) then some "听取和审议市人民政府、市监察委员会、市中级人民法院、市人民检察院的专项工作报告" else none
theorem rule_37b178b023ed_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_37b178b023ed_28 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会在本级人民代表大会闭会期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_37b178b023ed_28, and_assoc, apply_ite Option.isSome]
example : check_37b178b023ed_28 true (fun _ => true) false 2 = some "听取和审议市人民政府、市监察委员会、市中级人民法院、市人民检察院的专项工作报告" := rfl
example : check_37b178b023ed_28 true (fun _ => false) false 2 = none := rfl
example : check_37b178b023ed_28 true (fun _ => true) true 2 = none := rfl
example : check_37b178b023ed_28 true (fun _ => true) false 0 = none := rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第三十三条（节选）　常务委员会组成人员对审议的工作报告批评意见较多时，由主任会议提出在本次或者以后的常务委员会会议上补充报告或者重新报告的意见，由常务委员会会议决定。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_37b178b023ed_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会组成人员对审议的工作报告批评意见较多时" && !excepted && (stage == 2) then some "由主任会议提出在本次或者以后的常务委员会会议上补充报告或者重新报告的意见，由常务委员会会议决定" else none
theorem rule_37b178b023ed_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_37b178b023ed_33 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会组成人员对审议的工作报告批评意见较多时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_37b178b023ed_33, and_assoc, apply_ite Option.isSome]
example : check_37b178b023ed_33 true (fun _ => true) false 2 = some "由主任会议提出在本次或者以后的常务委员会会议上补充报告或者重新报告的意见，由常务委员会会议决定" := rfl
example : check_37b178b023ed_33 true (fun _ => false) false 2 = none := rfl
example : check_37b178b023ed_33 true (fun _ => true) true 2 = none := rfl
example : check_37b178b023ed_33 true (fun _ => true) false 0 = none := rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第五十八条（节选）　在受质询机关答复前，提案人要求撤回质询案的，质询即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c1021ec9d121_58 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在受质询机关答复前，提案人要求撤回质询案的" && !excepted && true then some "质询即行终止" else none
theorem rule_c1021ec9d121_58 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c1021ec9d121_58 s c e stage).isSome = true ↔
    s = true ∧ c "在受质询机关答复前，提案人要求撤回质询案的" = true ∧ e = false := by
  simp [check_c1021ec9d121_58, and_assoc, apply_ite Option.isSome]
example : check_c1021ec9d121_58 true (fun _ => true) false 0 = some "质询即行终止" := rfl
example : check_c1021ec9d121_58 true (fun _ => false) false 0 = none := rfl
example : check_c1021ec9d121_58 true (fun _ => true) true 0 = none := rfl
example : check_c1021ec9d121_58 false (fun _ => true) false 1 = none := rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第六十六条（节选）　全体会议进行表决和选举时，代表不进行大会发言。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c1021ec9d121_66 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "全体会议进行表决和选举时" && !excepted && (stage == 2) then some "代表不进行大会发言" else none
theorem rule_c1021ec9d121_66 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c1021ec9d121_66 s c e stage).isSome = true ↔
    s = true ∧ c "全体会议进行表决和选举时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_c1021ec9d121_66, and_assoc, apply_ite Option.isSome]
example : check_c1021ec9d121_66 true (fun _ => true) false 2 = some "代表不进行大会发言" := rfl
example : check_c1021ec9d121_66 true (fun _ => false) false 2 = none := rfl
example : check_c1021ec9d121_66 true (fun _ => true) true 2 = none := rfl
example : check_c1021ec9d121_66 true (fun _ => true) false 0 = none := rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第三十条（节选）　质询案在受质询机关答复前，质询案提出人要求撤回的，该质询案即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d7a4c312e6e7_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "质询案在受质询机关答复前，质询案提出人要求撤回的" && !excepted && true then some "该质询案即行终止" else none
theorem rule_d7a4c312e6e7_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d7a4c312e6e7_30 s c e stage).isSome = true ↔
    s = true ∧ c "质询案在受质询机关答复前，质询案提出人要求撤回的" = true ∧ e = false := by
  simp [check_d7a4c312e6e7_30, and_assoc, apply_ite Option.isSome]
example : check_d7a4c312e6e7_30 true (fun _ => true) false 0 = some "该质询案即行终止" := rfl
example : check_d7a4c312e6e7_30 true (fun _ => false) false 0 = none := rfl
example : check_d7a4c312e6e7_30 true (fun _ => true) true 0 = none := rfl
example : check_d7a4c312e6e7_30 false (fun _ => true) false 1 = none := rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第三十一条（节选）　单位和个人有清除冰雪的责任和义务，降雪后，按照划分的卫生责任区段，在雪停后二十四小时内清除路面冰雪。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c4f271ab3711_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "单位和个人有清除冰雪的责任和义务，降雪后" && !excepted && (stage == 3) then some "按照划分的卫生责任区段，在雪停后二十四小时内清除路面冰雪" else none
theorem rule_c4f271ab3711_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c4f271ab3711_31 s c e stage).isSome = true ↔
    s = true ∧ c "单位和个人有清除冰雪的责任和义务，降雪后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_c4f271ab3711_31, and_assoc, apply_ite Option.isSome]
example : check_c4f271ab3711_31 true (fun _ => true) false 3 = some "按照划分的卫生责任区段，在雪停后二十四小时内清除路面冰雪" := rfl
example : check_c4f271ab3711_31 true (fun _ => false) false 3 = none := rfl
example : check_c4f271ab3711_31 true (fun _ => true) true 3 = none := rfl
example : check_c4f271ab3711_31 true (fun _ => true) false 0 = none := rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第二十八条（节选）　因水表发生故障或其他原因无法抄表计量的，市城市节约用水管理机构应责令排除故障，当月水量按前三个月平均用水量计算；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f0669015943f_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因水表发生故障或其他原因无法抄表计量的" && !excepted && true then some "市城市节约用水管理机构应责令排除故障，当月水量按前三个月平均用水量计算" else none
theorem rule_f0669015943f_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f0669015943f_28 s c e stage).isSome = true ↔
    s = true ∧ c "因水表发生故障或其他原因无法抄表计量的" = true ∧ e = false := by
  simp [check_f0669015943f_28, and_assoc, apply_ite Option.isSome]
example : check_f0669015943f_28 true (fun _ => true) false 0 = some "市城市节约用水管理机构应责令排除故障，当月水量按前三个月平均用水量计算" := rfl
example : check_f0669015943f_28 true (fun _ => false) false 0 = none := rfl
example : check_f0669015943f_28 true (fun _ => true) true 0 = none := rfl
example : check_f0669015943f_28 false (fun _ => true) false 1 = none := rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第十六条（节选）　电梯使用登记信息发生变更后，在变更后三十日内到原登记机关办理变更手续；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_939d1fcd30ea_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "电梯使用登记信息发生变更后" && !excepted && (stage == 3) then some "在变更后三十日内到原登记机关办理变更手续" else none
theorem rule_939d1fcd30ea_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_939d1fcd30ea_16 s c e stage).isSome = true ↔
    s = true ∧ c "电梯使用登记信息发生变更后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_939d1fcd30ea_16, and_assoc, apply_ite Option.isSome]
example : check_939d1fcd30ea_16 true (fun _ => true) false 3 = some "在变更后三十日内到原登记机关办理变更手续" := rfl
example : check_939d1fcd30ea_16 true (fun _ => false) false 3 = none := rfl
example : check_939d1fcd30ea_16 true (fun _ => true) true 3 = none := rfl
example : check_939d1fcd30ea_16 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
