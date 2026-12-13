import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第四十三条（节选）　被征收房屋由两个以上单位或者个人共有的，共有人共同作为被征收人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8504fb5c92d5_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "被征收房屋由两个以上单位或者个人共有的" && !excepted && true then some "共有人共同作为被征收人" else none
theorem rule_8504fb5c92d5_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8504fb5c92d5_43 s c e stage).isSome = true ↔
    s = true ∧ c "被征收房屋由两个以上单位或者个人共有的" = true ∧ e = false := by
  simp [check_8504fb5c92d5_43, and_assoc, apply_ite Option.isSome]
example : check_8504fb5c92d5_43 true (fun _ => true) false 0 = some "共有人共同作为被征收人" := rfl
example : check_8504fb5c92d5_43 true (fun _ => false) false 0 = none := rfl
example : check_8504fb5c92d5_43 true (fun _ => true) true 0 = none := rfl
example : check_8504fb5c92d5_43 false (fun _ => true) false 1 = none := rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第四十六条（节选）　法定权利人向房屋征收部门提交已发生法律效力的法律文书并经确认为新的房屋权属人的，该法定权利人为被征收人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8504fb5c92d5_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "法定权利人向房屋征收部门提交已发生法律效力的法律文书并经确认为新的房屋权属人的" && !excepted && true then some "该法定权利人为被征收人" else none
theorem rule_8504fb5c92d5_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8504fb5c92d5_46 s c e stage).isSome = true ↔
    s = true ∧ c "法定权利人向房屋征收部门提交已发生法律效力的法律文书并经确认为新的房屋权属人的" = true ∧ e = false := by
  simp [check_8504fb5c92d5_46, and_assoc, apply_ite Option.isSome]
example : check_8504fb5c92d5_46 true (fun _ => true) false 0 = some "该法定权利人为被征收人" := rfl
example : check_8504fb5c92d5_46 true (fun _ => false) false 0 = none := rfl
example : check_8504fb5c92d5_46 true (fun _ => true) true 0 = none := rfl
example : check_8504fb5c92d5_46 false (fun _ => true) false 1 = none := rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第五十三条（节选）　过渡时间出现不足整月的天数时，不足十五日的（含本数），按照半个月计算；
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8504fb5c92d5_53 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "过渡时间出现不足整月的天数时" && !excepted && (stage == 2) then some "不足十五日的（含本数），按照半个月计算" else none
theorem rule_8504fb5c92d5_53 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8504fb5c92d5_53 s c e stage).isSome = true ↔
    s = true ∧ c "过渡时间出现不足整月的天数时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_8504fb5c92d5_53, and_assoc, apply_ite Option.isSome]
example : check_8504fb5c92d5_53 true (fun _ => true) false 2 = some "不足十五日的（含本数），按照半个月计算" := rfl
example : check_8504fb5c92d5_53 true (fun _ => false) false 2 = none := rfl
example : check_8504fb5c92d5_53 true (fun _ => true) true 2 = none := rfl
example : check_8504fb5c92d5_53 true (fun _ => true) false 0 = none := rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第七十条（节选）　因房屋征收，需要收回依法取得的国有土地使用权的，被征收房屋以及其他建（构）筑物等占地，作为房屋、建（构）筑物等价值评估时应当考虑的影响价值因素，不予单独补偿。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8504fb5c92d5_70 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因房屋征收，需要收回依法取得的国有土地使用权的" && !excepted && true then some "被征收房屋以及其他建（构）筑物等占地，作为房屋、建（构）筑物等价值评估时应当考虑的影响价值因素，不予单独补偿" else none
theorem rule_8504fb5c92d5_70 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8504fb5c92d5_70 s c e stage).isSome = true ↔
    s = true ∧ c "因房屋征收，需要收回依法取得的国有土地使用权的" = true ∧ e = false := by
  simp [check_8504fb5c92d5_70, and_assoc, apply_ite Option.isSome]
example : check_8504fb5c92d5_70 true (fun _ => true) false 0 = some "被征收房屋以及其他建（构）筑物等占地，作为房屋、建（构）筑物等价值评估时应当考虑的影响价值因素，不予单独补偿" := rfl
example : check_8504fb5c92d5_70 true (fun _ => false) false 0 = none := rfl
example : check_8504fb5c92d5_70 true (fun _ => true) true 0 = none := rfl
example : check_8504fb5c92d5_70 false (fun _ => true) false 1 = none := rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第四十四条（节选）　当事人拒不履行行政处罚决定或者拒不承担依法应该由其承担的恢复原状费用及不按照本条例规定治理房屋安全隐患的，县（市）区房屋安全行政主管部门可依法申请人民法院强制执行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2b4bde82e44b_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "当事人拒不履行行政处罚决定或者拒不承担依法应该由其承担的恢复原状费用及不按照本条例规定治理房屋安全隐患的" && !excepted && true then some "县（市）区房屋安全行政主管部门可依法申请人民法院强制执行" else none
theorem rule_2b4bde82e44b_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2b4bde82e44b_44 s c e stage).isSome = true ↔
    s = true ∧ c "当事人拒不履行行政处罚决定或者拒不承担依法应该由其承担的恢复原状费用及不按照本条例规定治理房屋安全隐患的" = true ∧ e = false := by
  simp [check_2b4bde82e44b_44, and_assoc, apply_ite Option.isSome]
example : check_2b4bde82e44b_44 true (fun _ => true) false 0 = some "县（市）区房屋安全行政主管部门可依法申请人民法院强制执行" := rfl
example : check_2b4bde82e44b_44 true (fun _ => false) false 0 = none := rfl
example : check_2b4bde82e44b_44 true (fun _ => true) true 0 = none := rfl
example : check_2b4bde82e44b_44 false (fun _ => true) false 1 = none := rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第三十一条（节选）　土地使用者未按合同约定使用土地，或未经自然资源主管部门同意转让转租，或不按合同约定交纳土地租金的，自然资源主管部门可解除合同，依法收回承租土地使用权。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a7efacf4f037_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "土地使用者未按合同约定使用土地，或未经自然资源主管部门同意转让转租，或不按合同约定交纳土地租金的" && !excepted && true then some "自然资源主管部门可解除合同，依法收回承租土地使用权" else none
theorem rule_a7efacf4f037_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a7efacf4f037_31 s c e stage).isSome = true ↔
    s = true ∧ c "土地使用者未按合同约定使用土地，或未经自然资源主管部门同意转让转租，或不按合同约定交纳土地租金的" = true ∧ e = false := by
  simp [check_a7efacf4f037_31, and_assoc, apply_ite Option.isSome]
example : check_a7efacf4f037_31 true (fun _ => true) false 0 = some "自然资源主管部门可解除合同，依法收回承租土地使用权" := rfl
example : check_a7efacf4f037_31 true (fun _ => false) false 0 = none := rfl
example : check_a7efacf4f037_31 true (fun _ => true) true 0 = none := rfl
example : check_a7efacf4f037_31 false (fun _ => true) false 1 = none := rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第三十五条（节选）　土地使用权转让时，土地使用权出让合同登记文件所载明的权利、义务随之转移，地上建筑物、其它附着物所有权随之转让；
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a7efacf4f037_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "土地使用权转让时" && !excepted && (stage == 2) then some "土地使用权出让合同登记文件所载明的权利、义务随之转移，地上建筑物、其它附着物所有权随之转让" else none
theorem rule_a7efacf4f037_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a7efacf4f037_35 s c e stage).isSome = true ↔
    s = true ∧ c "土地使用权转让时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_a7efacf4f037_35, and_assoc, apply_ite Option.isSome]
example : check_a7efacf4f037_35 true (fun _ => true) false 2 = some "土地使用权出让合同登记文件所载明的权利、义务随之转移，地上建筑物、其它附着物所有权随之转让" := rfl
example : check_a7efacf4f037_35 true (fun _ => false) false 2 = none := rfl
example : check_a7efacf4f037_35 true (fun _ => true) true 2 = none := rfl
example : check_a7efacf4f037_35 true (fun _ => true) false 0 = none := rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第四十九条（节选）　房屋权属证书发生破损影响使用的，由权利人提出申请，经登记机关确认需要换发的，予以换发新的房屋权属证书。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_eb81c31c59b4_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "房屋权属证书发生破损影响使用的，由权利人提出申请，经登记机关确认需要换发的" && !excepted && true then some "予以换发新的房屋权属证书" else none
theorem rule_eb81c31c59b4_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_eb81c31c59b4_49 s c e stage).isSome = true ↔
    s = true ∧ c "房屋权属证书发生破损影响使用的，由权利人提出申请，经登记机关确认需要换发的" = true ∧ e = false := by
  simp [check_eb81c31c59b4_49, and_assoc, apply_ite Option.isSome]
example : check_eb81c31c59b4_49 true (fun _ => true) false 0 = some "予以换发新的房屋权属证书" := rfl
example : check_eb81c31c59b4_49 true (fun _ => false) false 0 = none := rfl
example : check_eb81c31c59b4_49 true (fun _ => true) true 0 = none := rfl
example : check_eb81c31c59b4_49 false (fun _ => true) false 1 = none := rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第三十二条（节选）　从事学历教育的民办学校所需土地，应当与公办学校享有同等待遇，在新建、改建教学科研用房、学生生活用房及其附属建筑设施时，享有与当地公办学校同等政策，其水、电、气等价格与当地公办学校实行同一标准。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a3f4c0a03ef0_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "从事学历教育的民办学校所需土地，应当与公办学校享有同等待遇，在新建、改建教学科研用房、学生生活用房及其附属建筑设施时" && !excepted && (stage == 2) then some "享有与当地公办学校同等政策，其水、电、气等价格与当地公办学校实行同一标准" else none
theorem rule_a3f4c0a03ef0_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a3f4c0a03ef0_32 s c e stage).isSome = true ↔
    s = true ∧ c "从事学历教育的民办学校所需土地，应当与公办学校享有同等待遇，在新建、改建教学科研用房、学生生活用房及其附属建筑设施时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_a3f4c0a03ef0_32, and_assoc, apply_ite Option.isSome]
example : check_a3f4c0a03ef0_32 true (fun _ => true) false 2 = some "享有与当地公办学校同等政策，其水、电、气等价格与当地公办学校实行同一标准" := rfl
example : check_a3f4c0a03ef0_32 true (fun _ => false) false 2 = none := rfl
example : check_a3f4c0a03ef0_32 true (fun _ => true) true 2 = none := rfl
example : check_a3f4c0a03ef0_32 true (fun _ => true) false 0 = none := rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第六十八条（节选）　物业管理区域内的生活垃圾，由物业服务企业从物业管理区域运至垃圾转运站或者环境卫生保洁单位指定的地点后，由环境卫生保洁单位运至垃圾处理厂。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_eb7a7c354e0f_68 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "物业管理区域内的生活垃圾，由物业服务企业从物业管理区域运至垃圾转运站或者环境卫生保洁单位指定的地点后" && !excepted && (stage == 3) then some "由环境卫生保洁单位运至垃圾处理厂" else none
theorem rule_eb7a7c354e0f_68 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_eb7a7c354e0f_68 s c e stage).isSome = true ↔
    s = true ∧ c "物业管理区域内的生活垃圾，由物业服务企业从物业管理区域运至垃圾转运站或者环境卫生保洁单位指定的地点后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_eb7a7c354e0f_68, and_assoc, apply_ite Option.isSome]
example : check_eb7a7c354e0f_68 true (fun _ => true) false 3 = some "由环境卫生保洁单位运至垃圾处理厂" := rfl
example : check_eb7a7c354e0f_68 true (fun _ => false) false 3 = none := rfl
example : check_eb7a7c354e0f_68 true (fun _ => true) true 3 = none := rfl
example : check_eb7a7c354e0f_68 true (fun _ => true) false 0 = none := rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第八十六条（节选）　当事人对行政处罚不服的，可依法申请行政复议或者提请行政诉讼，当事人拒不履行行政处罚决定的，物业行政主管部门可依法申请人民法院强制执行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_eb7a7c354e0f_86 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "当事人对行政处罚不服的，可依法申请行政复议或者提请行政诉讼，当事人拒不履行行政处罚决定的" && !excepted && true then some "物业行政主管部门可依法申请人民法院强制执行" else none
theorem rule_eb7a7c354e0f_86 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_eb7a7c354e0f_86 s c e stage).isSome = true ↔
    s = true ∧ c "当事人对行政处罚不服的，可依法申请行政复议或者提请行政诉讼，当事人拒不履行行政处罚决定的" = true ∧ e = false := by
  simp [check_eb7a7c354e0f_86, and_assoc, apply_ite Option.isSome]
example : check_eb7a7c354e0f_86 true (fun _ => true) false 0 = some "物业行政主管部门可依法申请人民法院强制执行" := rfl
example : check_eb7a7c354e0f_86 true (fun _ => false) false 0 = none := rfl
example : check_eb7a7c354e0f_86 true (fun _ => true) true 0 = none := rfl
example : check_eb7a7c354e0f_86 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
