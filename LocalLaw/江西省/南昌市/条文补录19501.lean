import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第五十九条（节选）　质询案在主席团决定前，提案人要求撤回的，质询案即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_04048ecbfdd0_59 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "质询案在主席团决定前，提案人要求撤回的" && !excepted && true then some "质询案即行终止" else none
theorem rule_04048ecbfdd0_59 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_04048ecbfdd0_59 s c e stage).isSome = true ↔
    s = true ∧ c "质询案在主席团决定前，提案人要求撤回的" = true ∧ e = false := by
  simp [check_04048ecbfdd0_59, and_assoc, apply_ite Option.isSome]
example : check_04048ecbfdd0_59 true (fun _ => true) false 0 = some "质询案即行终止" := rfl
example : check_04048ecbfdd0_59 true (fun _ => false) false 0 = none := rfl
example : check_04048ecbfdd0_59 true (fun _ => true) true 0 = none := rfl
example : check_04048ecbfdd0_59 false (fun _ => true) false 1 = none := rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第五十三条（节选）　本条例施行前已依法为犬只办理养犬登记的，继续有效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9646b249413f_53 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本条例施行前已依法为犬只办理养犬登记的" && !excepted && true then some "继续有效" else none
theorem rule_9646b249413f_53 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9646b249413f_53 s c e stage).isSome = true ↔
    s = true ∧ c "本条例施行前已依法为犬只办理养犬登记的" = true ∧ e = false := by
  simp [check_9646b249413f_53, and_assoc, apply_ite Option.isSome]
example : check_9646b249413f_53 true (fun _ => true) false 0 = some "继续有效" := rfl
example : check_9646b249413f_53 true (fun _ => false) false 0 = none := rfl
example : check_9646b249413f_53 true (fun _ => true) true 0 = none := rfl
example : check_9646b249413f_53 false (fun _ => true) false 1 = none := rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第三十一条（节选）　常务委员会工作机构应当在会议举行的7日前，发给常务委员会组成人员。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3147a4f1ca12_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会工作机构应当在会议举行的7日前" && !excepted && (stage == 1) then some "发给常务委员会组成人员" else none
theorem rule_3147a4f1ca12_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3147a4f1ca12_31 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会工作机构应当在会议举行的7日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_3147a4f1ca12_31, and_assoc, apply_ite Option.isSome]
example : check_3147a4f1ca12_31 true (fun _ => true) false 1 = some "发给常务委员会组成人员" := rfl
example : check_3147a4f1ca12_31 true (fun _ => false) false 1 = none := rfl
example : check_3147a4f1ca12_31 true (fun _ => true) true 1 = none := rfl
example : check_3147a4f1ca12_31 true (fun _ => true) false 0 = none := rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第二十五条（节选）　建设单位或者个人应当在领取建设工程规划许可证前，按照依法审定的修建性详细规划、建设工程设计方案的总平面图拆除应当予以拆除的建筑物、构筑物和其他设施。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_452da1ed019b_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "建设单位或者个人应当在领取建设工程规划许可证前" && !excepted && (stage == 1) then some "按照依法审定的修建性详细规划、建设工程设计方案的总平面图拆除应当予以拆除的建筑物、构筑物和其他设施" else none
theorem rule_452da1ed019b_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_452da1ed019b_25 s c e stage).isSome = true ↔
    s = true ∧ c "建设单位或者个人应当在领取建设工程规划许可证前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_452da1ed019b_25, and_assoc, apply_ite Option.isSome]
example : check_452da1ed019b_25 true (fun _ => true) false 1 = some "按照依法审定的修建性详细规划、建设工程设计方案的总平面图拆除应当予以拆除的建筑物、构筑物和其他设施" := rfl
example : check_452da1ed019b_25 true (fun _ => false) false 1 = none := rfl
example : check_452da1ed019b_25 true (fun _ => true) true 1 = none := rfl
example : check_452da1ed019b_25 true (fun _ => true) false 0 = none := rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第三十条（节选）　保修期满后的维修、更新和改造费用应当从专项维修资金中列支，没有专项维修资金或者专项维修资金不足的，由业主按照约定承担，没有约定或者约定不明确的，按照各自专有部分建筑面积所占比例承担。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_41fd782ea5b0_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "保修期满后的维修、更新和改造费用应当从专项维修资金中列支，没有专项维修资金或者专项维修资金不足的，由业主按照约定承担，没有约定或者约定不明确的" && !excepted && true then some "按照各自专有部分建筑面积所占比例承担" else none
theorem rule_41fd782ea5b0_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_41fd782ea5b0_30 s c e stage).isSome = true ↔
    s = true ∧ c "保修期满后的维修、更新和改造费用应当从专项维修资金中列支，没有专项维修资金或者专项维修资金不足的，由业主按照约定承担，没有约定或者约定不明确的" = true ∧ e = false := by
  simp [check_41fd782ea5b0_30, and_assoc, apply_ite Option.isSome]
example : check_41fd782ea5b0_30 true (fun _ => true) false 0 = some "按照各自专有部分建筑面积所占比例承担" := rfl
example : check_41fd782ea5b0_30 true (fun _ => false) false 0 = none := rfl
example : check_41fd782ea5b0_30 true (fun _ => true) true 0 = none := rfl
example : check_41fd782ea5b0_30 false (fun _ => true) false 1 = none := rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第三十九条（节选）　对于情节轻微，未影响道路通行的，指出违法行为，给予口头警告后放行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fc47150c1b83_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对于情节轻微，未影响道路通行的" && !excepted && true then some "指出违法行为，给予口头警告后放行" else none
theorem rule_fc47150c1b83_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fc47150c1b83_39 s c e stage).isSome = true ↔
    s = true ∧ c "对于情节轻微，未影响道路通行的" = true ∧ e = false := by
  simp [check_fc47150c1b83_39, and_assoc, apply_ite Option.isSome]
example : check_fc47150c1b83_39 true (fun _ => true) false 0 = some "指出违法行为，给予口头警告后放行" := rfl
example : check_fc47150c1b83_39 true (fun _ => false) false 0 = none := rfl
example : check_fc47150c1b83_39 true (fun _ => true) true 0 = none := rfl
example : check_fc47150c1b83_39 false (fun _ => true) false 1 = none := rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第二十五条（节选）　取得职业学校学历证书的毕业生参加与所学专业相关的初级、中级职业技能鉴定时，免除理论考核，只进行操作技能考核。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d4e08f31507b_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "取得职业学校学历证书的毕业生参加与所学专业相关的初级、中级职业技能鉴定时" && !excepted && (stage == 2) then some "免除理论考核，只进行操作技能考核" else none
theorem rule_d4e08f31507b_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d4e08f31507b_25 s c e stage).isSome = true ↔
    s = true ∧ c "取得职业学校学历证书的毕业生参加与所学专业相关的初级、中级职业技能鉴定时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_d4e08f31507b_25, and_assoc, apply_ite Option.isSome]
example : check_d4e08f31507b_25 true (fun _ => true) false 2 = some "免除理论考核，只进行操作技能考核" := rfl
example : check_d4e08f31507b_25 true (fun _ => false) false 2 = none := rfl
example : check_d4e08f31507b_25 true (fun _ => true) true 2 = none := rfl
example : check_d4e08f31507b_25 true (fun _ => true) false 0 = none := rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第十八条（节选）　奖励见义勇为人员一般公开进行，受奖励人员要求保密或者有关部门认为应当保密的，也可以不公开进行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9d688e19a9fb_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "奖励见义勇为人员一般公开进行，受奖励人员要求保密或者有关部门认为应当保密的" && !excepted && true then some "也可以不公开进行" else none
theorem rule_9d688e19a9fb_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9d688e19a9fb_18 s c e stage).isSome = true ↔
    s = true ∧ c "奖励见义勇为人员一般公开进行，受奖励人员要求保密或者有关部门认为应当保密的" = true ∧ e = false := by
  simp [check_9d688e19a9fb_18, and_assoc, apply_ite Option.isSome]
example : check_9d688e19a9fb_18 true (fun _ => true) false 0 = some "也可以不公开进行" := rfl
example : check_9d688e19a9fb_18 true (fun _ => false) false 0 = none := rfl
example : check_9d688e19a9fb_18 true (fun _ => true) true 0 = none := rfl
example : check_9d688e19a9fb_18 false (fun _ => true) false 1 = none := rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第二十七条（节选）　见义勇为牺牲人员配偶、直系亲属、致残人员及其配偶、直系亲属，在本市住房租金、医疗、子女上学等方面有实际困难的，持见义勇为证书向居住所在地的社区居民委员或者村民委员会申请，经居住所在地的社区居民委员会或者村民委员会调查核实，出具证明，有关部门和单位按照政策减免费用。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9d688e19a9fb_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "见义勇为牺牲人员配偶、直系亲属、致残人员及其配偶、直系亲属，在本市住房租金、医疗、子女上学等方面有实际困难的" && !excepted && true then some "持见义勇为证书向居住所在地的社区居民委员或者村民委员会申请，经居住所在地的社区居民委员会或者村民委员会调查核实，出具证明，有关部门和单位按照政策减免费用" else none
theorem rule_9d688e19a9fb_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9d688e19a9fb_27 s c e stage).isSome = true ↔
    s = true ∧ c "见义勇为牺牲人员配偶、直系亲属、致残人员及其配偶、直系亲属，在本市住房租金、医疗、子女上学等方面有实际困难的" = true ∧ e = false := by
  simp [check_9d688e19a9fb_27, and_assoc, apply_ite Option.isSome]
example : check_9d688e19a9fb_27 true (fun _ => true) false 0 = some "持见义勇为证书向居住所在地的社区居民委员或者村民委员会申请，经居住所在地的社区居民委员会或者村民委员会调查核实，出具证明，有关部门和单位按照政策减免费用" := rfl
example : check_9d688e19a9fb_27 true (fun _ => false) false 0 = none := rfl
example : check_9d688e19a9fb_27 true (fun _ => true) true 0 = none := rfl
example : check_9d688e19a9fb_27 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
