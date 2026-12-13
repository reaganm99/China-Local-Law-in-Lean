import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第十六条（节选）　饲养绝育犬只的，从犬只绝育的第二年起减半收取管理费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8d9d6755b5dc_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "饲养绝育犬只的" && !excepted && true then some "从犬只绝育的第二年起减半收取管理费" else none
theorem rule_8d9d6755b5dc_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8d9d6755b5dc_16 s c e stage).isSome = true ↔
    s = true ∧ c "饲养绝育犬只的" = true ∧ e = false := by
  simp [check_8d9d6755b5dc_16, and_assoc, apply_ite Option.isSome]
example : check_8d9d6755b5dc_16 true (fun _ => true) false 0 = some "从犬只绝育的第二年起减半收取管理费" := rfl
example : check_8d9d6755b5dc_16 true (fun _ => false) false 0 = none := rfl
example : check_8d9d6755b5dc_16 true (fun _ => true) true 0 = none := rfl
example : check_8d9d6755b5dc_16 false (fun _ => true) false 1 = none := rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第四十九条（节选）　当事人拒不执行停止建设或者限期拆除决定的，规划主管部门可以强制停工或者拆除，也可以申请人民法院强制执行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_177735afc76c_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "当事人拒不执行停止建设或者限期拆除决定的" && !excepted && true then some "规划主管部门可以强制停工或者拆除，也可以申请人民法院强制执行" else none
theorem rule_177735afc76c_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_177735afc76c_49 s c e stage).isSome = true ↔
    s = true ∧ c "当事人拒不执行停止建设或者限期拆除决定的" = true ∧ e = false := by
  simp [check_177735afc76c_49, and_assoc, apply_ite Option.isSome]
example : check_177735afc76c_49 true (fun _ => true) false 0 = some "规划主管部门可以强制停工或者拆除，也可以申请人民法院强制执行" := rfl
example : check_177735afc76c_49 true (fun _ => false) false 0 = none := rfl
example : check_177735afc76c_49 true (fun _ => true) true 0 = none := rfl
example : check_177735afc76c_49 false (fun _ => true) false 1 = none := rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第二条（节选）　凡在本市行政区域内见义勇为的,或本市公民在本市行政区域外见义勇为的,均适用本条例。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_86a89776543f_2 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "凡在本市行政区域内见义勇为的,或本市公民在本市行政区域外见义勇为的" && !excepted && true then some "均适用本条例" else none
theorem rule_86a89776543f_2 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_86a89776543f_2 s c e stage).isSome = true ↔
    s = true ∧ c "凡在本市行政区域内见义勇为的,或本市公民在本市行政区域外见义勇为的" = true ∧ e = false := by
  simp [check_86a89776543f_2, and_assoc, apply_ite Option.isSome]
example : check_86a89776543f_2 true (fun _ => true) false 0 = some "均适用本条例" := rfl
example : check_86a89776543f_2 true (fun _ => false) false 0 = none := rfl
example : check_86a89776543f_2 true (fun _ => true) true 0 = none := rfl
example : check_86a89776543f_2 false (fun _ => true) false 1 = none := rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第九条（节选）　对需由县（市、区）人民政府奖励的见义勇为人员,由见义勇为行为发生地的乡（镇）人民政府、街道办事处、公安（分）局或者见义勇为人员的工作单位申报,并提供事迹材料和必要的证明,经县（市、区）社会治安综合治理办事机构审核后,提请县（市、区）人民政府批准;
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_86a89776543f_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "对需由县（市、区）人民政府奖励的见义勇为人员,由见义勇为行为发生地的乡（镇）人民政府、街道办事处、公安（分）局或者见义勇为人员的工作单位申报,并提供事迹材料和必要的证明,经县（市、区）社会治安综合治理办事机构审核后" && !excepted && (stage == 3) then some "提请县（市、区）人民政府批准" else none
theorem rule_86a89776543f_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_86a89776543f_9 s c e stage).isSome = true ↔
    s = true ∧ c "对需由县（市、区）人民政府奖励的见义勇为人员,由见义勇为行为发生地的乡（镇）人民政府、街道办事处、公安（分）局或者见义勇为人员的工作单位申报,并提供事迹材料和必要的证明,经县（市、区）社会治安综合治理办事机构审核后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_86a89776543f_9, and_assoc, apply_ite Option.isSome]
example : check_86a89776543f_9 true (fun _ => true) false 3 = some "提请县（市、区）人民政府批准" := rfl
example : check_86a89776543f_9 true (fun _ => false) false 3 = none := rfl
example : check_86a89776543f_9 true (fun _ => true) true 3 = none := rfl
example : check_86a89776543f_9 true (fun _ => true) false 0 = none := rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第十七条（节选）　见义勇为人员由于牺牲、致残而造成家庭生活水平低于当地城镇居民或农民的,由民政部门视情况给予临时或定期定量救济。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_86a89776543f_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "见义勇为人员由于牺牲、致残而造成家庭生活水平低于当地城镇居民或农民的" && !excepted && true then some "由民政部门视情况给予临时或定期定量救济" else none
theorem rule_86a89776543f_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_86a89776543f_17 s c e stage).isSome = true ↔
    s = true ∧ c "见义勇为人员由于牺牲、致残而造成家庭生活水平低于当地城镇居民或农民的" = true ∧ e = false := by
  simp [check_86a89776543f_17, and_assoc, apply_ite Option.isSome]
example : check_86a89776543f_17 true (fun _ => true) false 0 = some "由民政部门视情况给予临时或定期定量救济" := rfl
example : check_86a89776543f_17 true (fun _ => false) false 0 = none := rfl
example : check_86a89776543f_17 true (fun _ => true) true 0 = none := rfl
example : check_86a89776543f_17 false (fun _ => true) false 1 = none := rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第十八条（节选）　家居农村的职工,因见义勇为牺牲或完全丧失劳动能力的,经县（市、区）或市社会治安综合治理办事机构审核,劳动部门批准,招收其一名符合招工条件的子女为城镇合同制职工。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_86a89776543f_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "家居农村的职工,因见义勇为牺牲或完全丧失劳动能力的" && !excepted && true then some "经县（市、区）或市社会治安综合治理办事机构审核,劳动部门批准,招收其一名符合招工条件的子女为城镇合同制职工" else none
theorem rule_86a89776543f_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_86a89776543f_18 s c e stage).isSome = true ↔
    s = true ∧ c "家居农村的职工,因见义勇为牺牲或完全丧失劳动能力的" = true ∧ e = false := by
  simp [check_86a89776543f_18, and_assoc, apply_ite Option.isSome]
example : check_86a89776543f_18 true (fun _ => true) false 0 = some "经县（市、区）或市社会治安综合治理办事机构审核,劳动部门批准,招收其一名符合招工条件的子女为城镇合同制职工" := rfl
example : check_86a89776543f_18 true (fun _ => false) false 0 = none := rfl
example : check_86a89776543f_18 true (fun _ => true) true 0 = none := rfl
example : check_86a89776543f_18 false (fun _ => true) false 1 = none := rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第二十条（节选）　非本市公民在本市行政区域内见义勇为的,按本条例第九条规定程序报批,可享受本条例第七、十、十一、十二、十三条规定的待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_86a89776543f_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "非本市公民在本市行政区域内见义勇为的" && !excepted && true then some "按本条例第九条规定程序报批,可享受本条例第七、十、十一、十二、十三条规定的待遇" else none
theorem rule_86a89776543f_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_86a89776543f_20 s c e stage).isSome = true ↔
    s = true ∧ c "非本市公民在本市行政区域内见义勇为的" = true ∧ e = false := by
  simp [check_86a89776543f_20, and_assoc, apply_ite Option.isSome]
example : check_86a89776543f_20 true (fun _ => true) false 0 = some "按本条例第九条规定程序报批,可享受本条例第七、十、十一、十二、十三条规定的待遇" := rfl
example : check_86a89776543f_20 true (fun _ => false) false 0 = none := rfl
example : check_86a89776543f_20 true (fun _ => true) true 0 = none := rfl
example : check_86a89776543f_20 false (fun _ => true) false 1 = none := rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第四十二条（节选）　由于建设施工堵塞道路，造成坏境卫生专业单位停运生活垃圾、粪便的，停运期间停运区域内的垃圾、粪便由建设单位负责清运。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_978e1ca95937_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "由于建设施工堵塞道路，造成坏境卫生专业单位停运生活垃圾、粪便的" && !excepted && true then some "停运期间停运区域内的垃圾、粪便由建设单位负责清运" else none
theorem rule_978e1ca95937_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_978e1ca95937_42 s c e stage).isSome = true ↔
    s = true ∧ c "由于建设施工堵塞道路，造成坏境卫生专业单位停运生活垃圾、粪便的" = true ∧ e = false := by
  simp [check_978e1ca95937_42, and_assoc, apply_ite Option.isSome]
example : check_978e1ca95937_42 true (fun _ => true) false 0 = some "停运期间停运区域内的垃圾、粪便由建设单位负责清运" := rfl
example : check_978e1ca95937_42 true (fun _ => false) false 0 = none := rfl
example : check_978e1ca95937_42 true (fun _ => true) true 0 = none := rfl
example : check_978e1ca95937_42 false (fun _ => true) false 1 = none := rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第二十三条（节选）　公安机关人民警察依法执行职务时，有权查验居住证，流动人口不得拒绝。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_66864027d765_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "公安机关人民警察依法执行职务时" && !excepted && (stage == 2) then some "有权查验居住证，流动人口不得拒绝" else none
theorem rule_66864027d765_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_66864027d765_23 s c e stage).isSome = true ↔
    s = true ∧ c "公安机关人民警察依法执行职务时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_66864027d765_23, and_assoc, apply_ite Option.isSome]
example : check_66864027d765_23 true (fun _ => true) false 2 = some "有权查验居住证，流动人口不得拒绝" := rfl
example : check_66864027d765_23 true (fun _ => false) false 2 = none := rfl
example : check_66864027d765_23 true (fun _ => true) true 2 = none := rfl
example : check_66864027d765_23 true (fun _ => true) false 0 = none := rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第二十条（节选）　本条例实施前购买的电动自行车，在规定期限内登记的，免收号牌、行驶证工本费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_034014c7c57e_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本条例实施前购买的电动自行车，在规定期限内登记的" && !excepted && true then some "免收号牌、行驶证工本费" else none
theorem rule_034014c7c57e_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_034014c7c57e_20 s c e stage).isSome = true ↔
    s = true ∧ c "本条例实施前购买的电动自行车，在规定期限内登记的" = true ∧ e = false := by
  simp [check_034014c7c57e_20, and_assoc, apply_ite Option.isSome]
example : check_034014c7c57e_20 true (fun _ => true) false 0 = some "免收号牌、行驶证工本费" := rfl
example : check_034014c7c57e_20 true (fun _ => false) false 0 = none := rfl
example : check_034014c7c57e_20 true (fun _ => true) true 0 = none := rfl
example : check_034014c7c57e_20 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
