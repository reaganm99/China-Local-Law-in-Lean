import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第二十六条（节选）　撤销和批准罢免上述职务的，其人事任免案由提请人或者提请机关报省人大常委会，由主任会议决定提请省人大常委会会议审议。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9dd387639822_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "撤销和批准罢免上述职务的" && !excepted && true then some "其人事任免案由提请人或者提请机关报省人大常委会，由主任会议决定提请省人大常委会会议审议" else none
theorem rule_9dd387639822_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9dd387639822_26 s c e stage).isSome = true ↔
    s = true ∧ c "撤销和批准罢免上述职务的" = true ∧ e = false := by
  simp [check_9dd387639822_26, and_assoc, apply_ite Option.isSome]
example : check_9dd387639822_26 true (fun _ => true) false 0 = some "其人事任免案由提请人或者提请机关报省人大常委会，由主任会议决定提请省人大常委会会议审议" := rfl
example : check_9dd387639822_26 true (fun _ => false) false 0 = none := rfl
example : check_9dd387639822_26 true (fun _ => true) true 0 = none := rfl
example : check_9dd387639822_26 false (fun _ => true) false 1 = none := rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第三十六条（节选）　省人大常委会任命的国家机关工作人员，因工作机构名称改变而工作性质和范围没有变动的，不再重新办理任命手续，由提请机关报省人大常委会备案。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9dd387639822_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "省人大常委会任命的国家机关工作人员，因工作机构名称改变而工作性质和范围没有变动的" && !excepted && true then some "不再重新办理任命手续，由提请机关报省人大常委会备案" else none
theorem rule_9dd387639822_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9dd387639822_36 s c e stage).isSome = true ↔
    s = true ∧ c "省人大常委会任命的国家机关工作人员，因工作机构名称改变而工作性质和范围没有变动的" = true ∧ e = false := by
  simp [check_9dd387639822_36, and_assoc, apply_ite Option.isSome]
example : check_9dd387639822_36 true (fun _ => true) false 0 = some "不再重新办理任命手续，由提请机关报省人大常委会备案" := rfl
example : check_9dd387639822_36 true (fun _ => false) false 0 = none := rfl
example : check_9dd387639822_36 true (fun _ => true) true 0 = none := rfl
example : check_9dd387639822_36 false (fun _ => true) false 1 = none := rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第三十七条（节选）　省人大常委会任命的国家机关工作人员，因工作机构撤销或者合并不再担任原职务，或者在职期间去世的，不办理免职手续，由提请机关报省人大常委会备案。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9dd387639822_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "省人大常委会任命的国家机关工作人员，因工作机构撤销或者合并不再担任原职务，或者在职期间去世的" && !excepted && true then some "不办理免职手续，由提请机关报省人大常委会备案" else none
theorem rule_9dd387639822_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9dd387639822_37 s c e stage).isSome = true ↔
    s = true ∧ c "省人大常委会任命的国家机关工作人员，因工作机构撤销或者合并不再担任原职务，或者在职期间去世的" = true ∧ e = false := by
  simp [check_9dd387639822_37, and_assoc, apply_ite Option.isSome]
example : check_9dd387639822_37 true (fun _ => true) false 0 = some "不办理免职手续，由提请机关报省人大常委会备案" := rfl
example : check_9dd387639822_37 true (fun _ => false) false 0 = none := rfl
example : check_9dd387639822_37 true (fun _ => true) true 0 = none := rfl
example : check_9dd387639822_37 false (fun _ => true) false 1 = none := rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第七十条（节选）　前款规定的人员在省人民代表大会会议期间辞职或者被罢免的，以省人民代表大会公告予以公布。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d63fdf5fb53d_70 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "前款规定的人员在省人民代表大会会议期间辞职或者被罢免的" && !excepted && true then some "以省人民代表大会公告予以公布" else none
theorem rule_d63fdf5fb53d_70 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d63fdf5fb53d_70 s c e stage).isSome = true ↔
    s = true ∧ c "前款规定的人员在省人民代表大会会议期间辞职或者被罢免的" = true ∧ e = false := by
  simp [check_d63fdf5fb53d_70, and_assoc, apply_ite Option.isSome]
example : check_d63fdf5fb53d_70 true (fun _ => true) false 0 = some "以省人民代表大会公告予以公布" := rfl
example : check_d63fdf5fb53d_70 true (fun _ => false) false 0 = none := rfl
example : check_d63fdf5fb53d_70 true (fun _ => true) true 0 = none := rfl
example : check_d63fdf5fb53d_70 false (fun _ => true) false 1 = none := rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第三十六条（节选）　工资集体合同的解除、终止条件出现时，工资集体合同解除、终止。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_044effc70ce4_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "工资集体合同的解除、终止条件出现时" && !excepted && (stage == 2) then some "工资集体合同解除、终止" else none
theorem rule_044effc70ce4_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_044effc70ce4_36 s c e stage).isSome = true ↔
    s = true ∧ c "工资集体合同的解除、终止条件出现时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_044effc70ce4_36, and_assoc, apply_ite Option.isSome]
example : check_044effc70ce4_36 true (fun _ => true) false 2 = some "工资集体合同解除、终止" := rfl
example : check_044effc70ce4_36 true (fun _ => false) false 2 = none := rfl
example : check_044effc70ce4_36 true (fun _ => true) true 2 = none := rfl
example : check_044effc70ce4_36 true (fun _ => true) false 0 = none := rfl

/- 《吉林省公民旁听省人大常委会会议办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabc4f6f6163
原文节选
第三条（节选）　省人大常委会办公厅在会议召开十日前，应当通过本省新闻媒体和吉林人大网站，向社会公布会议举行的时间、地点、旁听的议题、旁听名额和旁听申请方式等事项（临时召集的会议不适用此规定）。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e500dd9fbc16_3 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "省人大常委会办公厅在会议召开十日前" && !excepted && (stage == 1) then some "应当通过本省新闻媒体和吉林人大网站，向社会公布会议举行的时间、地点、旁听的议题、旁听名额和旁听申请方式等事项（临时召集的会议不适用此规定）" else none
theorem rule_e500dd9fbc16_3 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e500dd9fbc16_3 s c e stage).isSome = true ↔
    s = true ∧ c "省人大常委会办公厅在会议召开十日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_e500dd9fbc16_3, and_assoc, apply_ite Option.isSome]
example : check_e500dd9fbc16_3 true (fun _ => true) false 1 = some "应当通过本省新闻媒体和吉林人大网站，向社会公布会议举行的时间、地点、旁听的议题、旁听名额和旁听申请方式等事项（临时召集的会议不适用此规定）" := rfl
example : check_e500dd9fbc16_3 true (fun _ => false) false 1 = none := rfl
example : check_e500dd9fbc16_3 true (fun _ => true) true 1 = none := rfl
example : check_e500dd9fbc16_3 true (fun _ => true) false 0 = none := rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第五十二条（节选）　负有监督管理职责的部门在监督检查中发现的质量和安全生产问题，应当由其他有关部门处理的，应当及时移送，接受移送的部门应当及时处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_67bb7440d11e_52 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "负有监督管理职责的部门在监督检查中发现的质量和安全生产问题，应当由其他有关部门处理的" && !excepted && true then some "应当及时移送，接受移送的部门应当及时处理" else none
theorem rule_67bb7440d11e_52 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_67bb7440d11e_52 s c e stage).isSome = true ↔
    s = true ∧ c "负有监督管理职责的部门在监督检查中发现的质量和安全生产问题，应当由其他有关部门处理的" = true ∧ e = false := by
  simp [check_67bb7440d11e_52, and_assoc, apply_ite Option.isSome]
example : check_67bb7440d11e_52 true (fun _ => true) false 0 = some "应当及时移送，接受移送的部门应当及时处理" := rfl
example : check_67bb7440d11e_52 true (fun _ => false) false 0 = none := rfl
example : check_67bb7440d11e_52 true (fun _ => true) true 0 = none := rfl
example : check_67bb7440d11e_52 false (fun _ => true) false 1 = none := rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第二十九条（节选）　对依法应当给予处理、处罚的，在法定职权范围内作出处理决定或者向有关部门提出处理、处罚的意见。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_533c0384460f_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对依法应当给予处理、处罚的" && !excepted && true then some "在法定职权范围内作出处理决定或者向有关部门提出处理、处罚的意见" else none
theorem rule_533c0384460f_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_533c0384460f_29 s c e stage).isSome = true ↔
    s = true ∧ c "对依法应当给予处理、处罚的" = true ∧ e = false := by
  simp [check_533c0384460f_29, and_assoc, apply_ite Option.isSome]
example : check_533c0384460f_29 true (fun _ => true) false 0 = some "在法定职权范围内作出处理决定或者向有关部门提出处理、处罚的意见" := rfl
example : check_533c0384460f_29 true (fun _ => false) false 0 = none := rfl
example : check_533c0384460f_29 true (fun _ => true) true 0 = none := rfl
example : check_533c0384460f_29 false (fun _ => true) false 1 = none := rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第十七条（节选）　承包合同当事人双方依法就承包合同的条款协商一致，签订书面协议，由当事人双方负责人签字并加盖发包方公章后，承包合同即告成立。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4d9ebb1a4ac5_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "承包合同当事人双方依法就承包合同的条款协商一致，签订书面协议，由当事人双方负责人签字并加盖发包方公章后" && !excepted && (stage == 3) then some "承包合同即告成立" else none
theorem rule_4d9ebb1a4ac5_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4d9ebb1a4ac5_17 s c e stage).isSome = true ↔
    s = true ∧ c "承包合同当事人双方依法就承包合同的条款协商一致，签订书面协议，由当事人双方负责人签字并加盖发包方公章后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_4d9ebb1a4ac5_17, and_assoc, apply_ite Option.isSome]
example : check_4d9ebb1a4ac5_17 true (fun _ => true) false 3 = some "承包合同即告成立" := rfl
example : check_4d9ebb1a4ac5_17 true (fun _ => false) false 3 = none := rfl
example : check_4d9ebb1a4ac5_17 true (fun _ => true) true 3 = none := rfl
example : check_4d9ebb1a4ac5_17 true (fun _ => true) false 0 = none := rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第三十五条（节选）　承包合同部分无效或者部分被撤销，不影响其余部分的效力的，其余部分仍然有效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4d9ebb1a4ac5_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "承包合同部分无效或者部分被撤销，不影响其余部分的效力的" && !excepted && true then some "其余部分仍然有效" else none
theorem rule_4d9ebb1a4ac5_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4d9ebb1a4ac5_35 s c e stage).isSome = true ↔
    s = true ∧ c "承包合同部分无效或者部分被撤销，不影响其余部分的效力的" = true ∧ e = false := by
  simp [check_4d9ebb1a4ac5_35, and_assoc, apply_ite Option.isSome]
example : check_4d9ebb1a4ac5_35 true (fun _ => true) false 0 = some "其余部分仍然有效" := rfl
example : check_4d9ebb1a4ac5_35 true (fun _ => false) false 0 = none := rfl
example : check_4d9ebb1a4ac5_35 true (fun _ => true) true 0 = none := rfl
example : check_4d9ebb1a4ac5_35 false (fun _ => true) false 1 = none := rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第八条（节选）　集体经济组织的土地、企业和其他资产实行承包经营或者租赁经营的，资产的所有权不变。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4837add5bd72_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "集体经济组织的土地、企业和其他资产实行承包经营或者租赁经营的" && !excepted && true then some "资产的所有权不变" else none
theorem rule_4837add5bd72_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4837add5bd72_8 s c e stage).isSome = true ↔
    s = true ∧ c "集体经济组织的土地、企业和其他资产实行承包经营或者租赁经营的" = true ∧ e = false := by
  simp [check_4837add5bd72_8, and_assoc, apply_ite Option.isSome]
example : check_4837add5bd72_8 true (fun _ => true) false 0 = some "资产的所有权不变" := rfl
example : check_4837add5bd72_8 true (fun _ => false) false 0 = none := rfl
example : check_4837add5bd72_8 true (fun _ => true) true 0 = none := rfl
example : check_4837add5bd72_8 false (fun _ => true) false 1 = none := rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第七条（节选）　已迁入城镇居住但仍保留土地承包经营权、林权、农村集体资产股权的居民，设立或者加入农民专业合作社的，按照农民身份对待。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9b3e29d2d188_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "已迁入城镇居住但仍保留土地承包经营权、林权、农村集体资产股权的居民，设立或者加入农民专业合作社的" && !excepted && true then some "按照农民身份对待" else none
theorem rule_9b3e29d2d188_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9b3e29d2d188_7 s c e stage).isSome = true ↔
    s = true ∧ c "已迁入城镇居住但仍保留土地承包经营权、林权、农村集体资产股权的居民，设立或者加入农民专业合作社的" = true ∧ e = false := by
  simp [check_9b3e29d2d188_7, and_assoc, apply_ite Option.isSome]
example : check_9b3e29d2d188_7 true (fun _ => true) false 0 = some "按照农民身份对待" := rfl
example : check_9b3e29d2d188_7 true (fun _ => false) false 0 = none := rfl
example : check_9b3e29d2d188_7 true (fun _ => true) true 0 = none := rfl
example : check_9b3e29d2d188_7 false (fun _ => true) false 1 = none := rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第三十二条（节选）　规范性文件不存在本条例第二十四条所列情形，或者制定机关已经自行修改、废止相关规范性文件的，审查终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cb0b626188a9_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "规范性文件不存在本条例第二十四条所列情形，或者制定机关已经自行修改、废止相关规范性文件的" && !excepted && true then some "审查终止" else none
theorem rule_cb0b626188a9_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cb0b626188a9_32 s c e stage).isSome = true ↔
    s = true ∧ c "规范性文件不存在本条例第二十四条所列情形，或者制定机关已经自行修改、废止相关规范性文件的" = true ∧ e = false := by
  simp [check_cb0b626188a9_32, and_assoc, apply_ite Option.isSome]
example : check_cb0b626188a9_32 true (fun _ => true) false 0 = some "审查终止" := rfl
example : check_cb0b626188a9_32 true (fun _ => false) false 0 = none := rfl
example : check_cb0b626188a9_32 true (fun _ => true) true 0 = none := rfl
example : check_cb0b626188a9_32 false (fun _ => true) false 1 = none := rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第五十五条（节选）　在市、镇规划区内进行临时建设的，建设单位或者个人应当向市、县人民政府城乡规划主管部门申请办理临时用地规划审批手续后，到国土资源主管部门办理批准手续，再向市、县人民政府城乡规划主管部门申请办理临时建设工程规划审批手续。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_65f2c8c814b3_55 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在市、镇规划区内进行临时建设的，建设单位或者个人应当向市、县人民政府城乡规划主管部门申请办理临时用地规划审批手续后" && !excepted && (stage == 3) then some "到国土资源主管部门办理批准手续，再向市、县人民政府城乡规划主管部门申请办理临时建设工程规划审批手续" else none
theorem rule_65f2c8c814b3_55 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_65f2c8c814b3_55 s c e stage).isSome = true ↔
    s = true ∧ c "在市、镇规划区内进行临时建设的，建设单位或者个人应当向市、县人民政府城乡规划主管部门申请办理临时用地规划审批手续后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_65f2c8c814b3_55, and_assoc, apply_ite Option.isSome]
example : check_65f2c8c814b3_55 true (fun _ => true) false 3 = some "到国土资源主管部门办理批准手续，再向市、县人民政府城乡规划主管部门申请办理临时建设工程规划审批手续" := rfl
example : check_65f2c8c814b3_55 true (fun _ => false) false 3 = none := rfl
example : check_65f2c8c814b3_55 true (fun _ => true) true 3 = none := rfl
example : check_65f2c8c814b3_55 true (fun _ => true) false 0 = none := rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第五十三条（节选）　汽车租赁经营者以提供驾驶服务等方式从事或者变相从事出租汽车运营活动的，按照未取得出租汽车运营许可，擅自从事出租汽车运营处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4f7b9d5e80c3_53 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "汽车租赁经营者以提供驾驶服务等方式从事或者变相从事出租汽车运营活动的" && !excepted && true then some "按照未取得出租汽车运营许可，擅自从事出租汽车运营处理" else none
theorem rule_4f7b9d5e80c3_53 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4f7b9d5e80c3_53 s c e stage).isSome = true ↔
    s = true ∧ c "汽车租赁经营者以提供驾驶服务等方式从事或者变相从事出租汽车运营活动的" = true ∧ e = false := by
  simp [check_4f7b9d5e80c3_53, and_assoc, apply_ite Option.isSome]
example : check_4f7b9d5e80c3_53 true (fun _ => true) false 0 = some "按照未取得出租汽车运营许可，擅自从事出租汽车运营处理" := rfl
example : check_4f7b9d5e80c3_53 true (fun _ => false) false 0 = none := rfl
example : check_4f7b9d5e80c3_53 true (fun _ => true) true 0 = none := rfl
example : check_4f7b9d5e80c3_53 false (fun _ => true) false 1 = none := rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第五十五条（节选）　被暂时停止执行代表职务的情形在代表任期内消失后，直接选举的代表由实际执行机关向代表的同级代表资格审查委员会报告，间接选举的代表由实际执行机关向代表原选举单位的人民代表大会常务委员会报告，再由原选举单位的人民代表大会常务委员会向上一级代表资格审查委员会报告，代表资格审查委员会向本级人民代表大会常务委员会报告，恢复其执行代表职务，并告知代表原选区选民或者原选举单位及代表本人。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1ff4c66268bc_55 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "被暂时停止执行代表职务的情形在代表任期内消失后" && !excepted && (stage == 3) then some "直接选举的代表由实际执行机关向代表的同级代表资格审查委员会报告，间接选举的代表由实际执行机关向代表原选举单位的人民代表大会常务委员会报告，再由原选举单位的人民代表大会常务委员会向上一级代表资格审查委员会报告，代表资格审查委员会向本级人民代表大会常务委员会报告，恢复其执行代表职务，并告知代表原选区选民或者原选举单位及代表本人" else none
theorem rule_1ff4c66268bc_55 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1ff4c66268bc_55 s c e stage).isSome = true ↔
    s = true ∧ c "被暂时停止执行代表职务的情形在代表任期内消失后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_1ff4c66268bc_55, and_assoc, apply_ite Option.isSome]
example : check_1ff4c66268bc_55 true (fun _ => true) false 3 = some "直接选举的代表由实际执行机关向代表的同级代表资格审查委员会报告，间接选举的代表由实际执行机关向代表原选举单位的人民代表大会常务委员会报告，再由原选举单位的人民代表大会常务委员会向上一级代表资格审查委员会报告，代表资格审查委员会向本级人民代表大会常务委员会报告，恢复其执行代表职务，并告知代表原选区选民或者原选举单位及代表本人" := rfl
example : check_1ff4c66268bc_55 true (fun _ => false) false 3 = none := rfl
example : check_1ff4c66268bc_55 true (fun _ => true) true 3 = none := rfl
example : check_1ff4c66268bc_55 true (fun _ => true) false 0 = none := rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第十二条（节选）　人民政府、人民法院或者人民检察院在常务委员会举行会议二十日前，将专项工作报告送交有关专门委员会或者常务委员会工作机构征求意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8c311be551e7_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "人民政府、人民法院或者人民检察院在常务委员会举行会议二十日前" && !excepted && (stage == 1) then some "将专项工作报告送交有关专门委员会或者常务委员会工作机构征求意见" else none
theorem rule_8c311be551e7_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8c311be551e7_12 s c e stage).isSome = true ↔
    s = true ∧ c "人民政府、人民法院或者人民检察院在常务委员会举行会议二十日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_8c311be551e7_12, and_assoc, apply_ite Option.isSome]
example : check_8c311be551e7_12 true (fun _ => true) false 1 = some "将专项工作报告送交有关专门委员会或者常务委员会工作机构征求意见" := rfl
example : check_8c311be551e7_12 true (fun _ => false) false 1 = none := rfl
example : check_8c311be551e7_12 true (fun _ => true) true 1 = none := rfl
example : check_8c311be551e7_12 true (fun _ => true) false 0 = none := rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第十九条（节选）　人民政府有关部门应当在本级人民代表大会常务委员会举行会议审查和批准本级决算的三十日前，将上一年度的本级决算草案送交本级人民代表大会财政经济委员会或者常务委员会财政经济工作机构进行初步审查、征求意见，由其结合审计工作报告，向常务委员会提出审查报告或者意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8c311be551e7_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "人民政府有关部门应当在本级人民代表大会常务委员会举行会议审查和批准本级决算的三十日前" && !excepted && (stage == 1) then some "将上一年度的本级决算草案送交本级人民代表大会财政经济委员会或者常务委员会财政经济工作机构进行初步审查、征求意见，由其结合审计工作报告，向常务委员会提出审查报告或者意见" else none
theorem rule_8c311be551e7_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8c311be551e7_19 s c e stage).isSome = true ↔
    s = true ∧ c "人民政府有关部门应当在本级人民代表大会常务委员会举行会议审查和批准本级决算的三十日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_8c311be551e7_19, and_assoc, apply_ite Option.isSome]
example : check_8c311be551e7_19 true (fun _ => true) false 1 = some "将上一年度的本级决算草案送交本级人民代表大会财政经济委员会或者常务委员会财政经济工作机构进行初步审查、征求意见，由其结合审计工作报告，向常务委员会提出审查报告或者意见" := rfl
example : check_8c311be551e7_19 true (fun _ => false) false 1 = none := rfl
example : check_8c311be551e7_19 true (fun _ => true) true 1 = none := rfl
example : check_8c311be551e7_19 true (fun _ => true) false 0 = none := rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第五十一条（节选）　制定机关在六十日内不按照审查意见修改或者废止该规范性文件的，由有关专门委员会或者常务委员会工作机构向主任会议提出撤销或者部分撤销该规范性文件的议案或者建议，由主任会议决定提请常务委员会会议审议决定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8c311be551e7_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "制定机关在六十日内不按照审查意见修改或者废止该规范性文件的" && !excepted && true then some "由有关专门委员会或者常务委员会工作机构向主任会议提出撤销或者部分撤销该规范性文件的议案或者建议，由主任会议决定提请常务委员会会议审议决定" else none
theorem rule_8c311be551e7_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8c311be551e7_51 s c e stage).isSome = true ↔
    s = true ∧ c "制定机关在六十日内不按照审查意见修改或者废止该规范性文件的" = true ∧ e = false := by
  simp [check_8c311be551e7_51, and_assoc, apply_ite Option.isSome]
example : check_8c311be551e7_51 true (fun _ => true) false 0 = some "由有关专门委员会或者常务委员会工作机构向主任会议提出撤销或者部分撤销该规范性文件的议案或者建议，由主任会议决定提请常务委员会会议审议决定" := rfl
example : check_8c311be551e7_51 true (fun _ => false) false 0 = none := rfl
example : check_8c311be551e7_51 true (fun _ => true) true 0 = none := rfl
example : check_8c311be551e7_51 false (fun _ => true) false 1 = none := rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第五十八条（节选）　在受质询机关答复前，提出质询案的常务委员会组成人员书面要求撤回质询案的，经主任会议同意，该质询案即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8c311be551e7_58 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在受质询机关答复前，提出质询案的常务委员会组成人员书面要求撤回质询案的" && !excepted && true then some "经主任会议同意，该质询案即行终止" else none
theorem rule_8c311be551e7_58 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8c311be551e7_58 s c e stage).isSome = true ↔
    s = true ∧ c "在受质询机关答复前，提出质询案的常务委员会组成人员书面要求撤回质询案的" = true ∧ e = false := by
  simp [check_8c311be551e7_58, and_assoc, apply_ite Option.isSome]
example : check_8c311be551e7_58 true (fun _ => true) false 0 = some "经主任会议同意，该质询案即行终止" := rfl
example : check_8c311be551e7_58 true (fun _ => false) false 0 = none := rfl
example : check_8c311be551e7_58 true (fun _ => true) true 0 = none := rfl
example : check_8c311be551e7_58 false (fun _ => true) false 1 = none := rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第二十六条（节选）　本村半数以上村民联名认为属于较大支出的，须经村民代表会议或者村民会议通过。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0b03233960e6_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本村半数以上村民联名认为属于较大支出的" && !excepted && true then some "须经村民代表会议或者村民会议通过" else none
theorem rule_0b03233960e6_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0b03233960e6_26 s c e stage).isSome = true ↔
    s = true ∧ c "本村半数以上村民联名认为属于较大支出的" = true ∧ e = false := by
  simp [check_0b03233960e6_26, and_assoc, apply_ite Option.isSome]
example : check_0b03233960e6_26 true (fun _ => true) false 0 = some "须经村民代表会议或者村民会议通过" := rfl
example : check_0b03233960e6_26 true (fun _ => false) false 0 = none := rfl
example : check_0b03233960e6_26 true (fun _ => true) true 0 = none := rfl
example : check_0b03233960e6_26 false (fun _ => true) false 1 = none := rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第七条（节选）　主管机关接到集会、游行、示威申请书后，应当在申请举行日期的二日前，将许可或者不许可的决定书面通知其负责人，不许可的，应当说明理由，逾期不通知的，视为许可。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2a25dc7ad2b1_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "主管机关接到集会、游行、示威申请书后，应当在申请举行日期的二日前，将许可或者不许可的决定书面通知其负责人，不许可的，应当说明理由，逾期不通知的" && !excepted && true then some "视为许可" else none
theorem rule_2a25dc7ad2b1_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2a25dc7ad2b1_7 s c e stage).isSome = true ↔
    s = true ∧ c "主管机关接到集会、游行、示威申请书后，应当在申请举行日期的二日前，将许可或者不许可的决定书面通知其负责人，不许可的，应当说明理由，逾期不通知的" = true ∧ e = false := by
  simp [check_2a25dc7ad2b1_7, and_assoc, apply_ite Option.isSome]
example : check_2a25dc7ad2b1_7 true (fun _ => true) false 0 = some "视为许可" := rfl
example : check_2a25dc7ad2b1_7 true (fun _ => false) false 0 = none := rfl
example : check_2a25dc7ad2b1_7 true (fun _ => true) true 0 = none := rfl
example : check_2a25dc7ad2b1_7 false (fun _ => true) false 1 = none := rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第十三条（节选）　广播电视设施管理单位在铺设、巡查、检测和维修广播电视设施等作业时，必须利用相邻园林、土地、建筑物、构筑物的，该园林、土地、建筑物、构筑物的权利人应当提供必要的便利，对权利人造成损失的，应当依法给予补偿。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_68763c07e918_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "广播电视设施管理单位在铺设、巡查、检测和维修广播电视设施等作业时，必须利用相邻园林、土地、建筑物、构筑物的，该园林、土地、建筑物、构筑物的权利人应当提供必要的便利，对权利人造成损失的" && !excepted && true then some "应当依法给予补偿" else none
theorem rule_68763c07e918_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_68763c07e918_13 s c e stage).isSome = true ↔
    s = true ∧ c "广播电视设施管理单位在铺设、巡查、检测和维修广播电视设施等作业时，必须利用相邻园林、土地、建筑物、构筑物的，该园林、土地、建筑物、构筑物的权利人应当提供必要的便利，对权利人造成损失的" = true ∧ e = false := by
  simp [check_68763c07e918_13, and_assoc, apply_ite Option.isSome]
example : check_68763c07e918_13 true (fun _ => true) false 0 = some "应当依法给予补偿" := rfl
example : check_68763c07e918_13 true (fun _ => false) false 0 = none := rfl
example : check_68763c07e918_13 true (fun _ => true) true 0 = none := rfl
example : check_68763c07e918_13 false (fun _ => true) false 1 = none := rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第五十条（节选）　施工图审查机构出具虚假审查合格书的，审查合格书无效，由县级以上人民政府住房和城乡建设主管部门处三万元罚款，省人民政府住房和城乡建设主管部门不再将其列入审查机构名录。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_35b941641280_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "施工图审查机构出具虚假审查合格书的" && !excepted && true then some "审查合格书无效，由县级以上人民政府住房和城乡建设主管部门处三万元罚款，省人民政府住房和城乡建设主管部门不再将其列入审查机构名录" else none
theorem rule_35b941641280_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_35b941641280_50 s c e stage).isSome = true ↔
    s = true ∧ c "施工图审查机构出具虚假审查合格书的" = true ∧ e = false := by
  simp [check_35b941641280_50, and_assoc, apply_ite Option.isSome]
example : check_35b941641280_50 true (fun _ => true) false 0 = some "审查合格书无效，由县级以上人民政府住房和城乡建设主管部门处三万元罚款，省人民政府住房和城乡建设主管部门不再将其列入审查机构名录" := rfl
example : check_35b941641280_50 true (fun _ => false) false 0 = none := rfl
example : check_35b941641280_50 true (fun _ => true) true 0 = none := rfl
example : check_35b941641280_50 false (fun _ => true) false 1 = none := rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第四十三条（节选）　自然人、法人和非法人组织捐赠财产用于慈善活动的，依法享受税收优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5fa4f7e55716_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "自然人、法人和非法人组织捐赠财产用于慈善活动的" && !excepted && true then some "依法享受税收优惠" else none
theorem rule_5fa4f7e55716_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5fa4f7e55716_43 s c e stage).isSome = true ↔
    s = true ∧ c "自然人、法人和非法人组织捐赠财产用于慈善活动的" = true ∧ e = false := by
  simp [check_5fa4f7e55716_43, and_assoc, apply_ite Option.isSome]
example : check_5fa4f7e55716_43 true (fun _ => true) false 0 = some "依法享受税收优惠" := rfl
example : check_5fa4f7e55716_43 true (fun _ => false) false 0 = none := rfl
example : check_5fa4f7e55716_43 true (fun _ => true) true 0 = none := rfl
example : check_5fa4f7e55716_43 false (fun _ => true) false 1 = none := rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第五十三条（节选）　水行政主管部门或者其他依照本条例规定行使监督管理权的部门，不依法作出行政许可决定或者办理批准文件的，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本条例规定履行职责的行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_090c60e210c8_53 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "水行政主管部门或者其他依照本条例规定行使监督管理权的部门，不依法作出行政许可决定或者办理批准文件的，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本条例规定履行职责的行为的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员依法给予处分" else none
theorem rule_090c60e210c8_53 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_090c60e210c8_53 s c e stage).isSome = true ↔
    s = true ∧ c "水行政主管部门或者其他依照本条例规定行使监督管理权的部门，不依法作出行政许可决定或者办理批准文件的，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本条例规定履行职责的行为的" = true ∧ e = false := by
  simp [check_090c60e210c8_53, and_assoc, apply_ite Option.isSome]
example : check_090c60e210c8_53 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员依法给予处分" := rfl
example : check_090c60e210c8_53 true (fun _ => false) false 0 = none := rfl
example : check_090c60e210c8_53 true (fun _ => true) true 0 = none := rfl
example : check_090c60e210c8_53 false (fun _ => true) false 1 = none := rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第三十二条（节选）　协商不成的，报有关行政主管部门予以协调。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c24229e3dc52_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "协商不成的" && !excepted && true then some "报有关行政主管部门予以协调" else none
theorem rule_c24229e3dc52_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c24229e3dc52_32 s c e stage).isSome = true ↔
    s = true ∧ c "协商不成的" = true ∧ e = false := by
  simp [check_c24229e3dc52_32, and_assoc, apply_ite Option.isSome]
example : check_c24229e3dc52_32 true (fun _ => true) false 0 = some "报有关行政主管部门予以协调" := rfl
example : check_c24229e3dc52_32 true (fun _ => false) false 0 = none := rfl
example : check_c24229e3dc52_32 true (fun _ => true) true 0 = none := rfl
example : check_c24229e3dc52_32 false (fun _ => true) false 1 = none := rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第六十六条（节选）　公安派出所可以依法实施警告或者五百元以下罚款的处罚，对应当给予五百元以上的罚款、责令停止施工、停止使用、停产停业处罚和采取临时查封措施的，报主管公安机关实施。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_25a3e998ed82_66 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公安派出所可以依法实施警告或者五百元以下罚款的处罚，对应当给予五百元以上的罚款、责令停止施工、停止使用、停产停业处罚和采取临时查封措施的" && !excepted && true then some "报主管公安机关实施" else none
theorem rule_25a3e998ed82_66 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_25a3e998ed82_66 s c e stage).isSome = true ↔
    s = true ∧ c "公安派出所可以依法实施警告或者五百元以下罚款的处罚，对应当给予五百元以上的罚款、责令停止施工、停止使用、停产停业处罚和采取临时查封措施的" = true ∧ e = false := by
  simp [check_25a3e998ed82_66, and_assoc, apply_ite Option.isSome]
example : check_25a3e998ed82_66 true (fun _ => true) false 0 = some "报主管公安机关实施" := rfl
example : check_25a3e998ed82_66 true (fun _ => false) false 0 = none := rfl
example : check_25a3e998ed82_66 true (fun _ => true) true 0 = none := rfl
example : check_25a3e998ed82_66 false (fun _ => true) false 1 = none := rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第二十九条（节选）　需要继续采矿的，可在有效期限届满前30日内申请办理采矿许可证延续手续。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_14d6367da2ce_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "需要继续采矿的" && !excepted && true then some "可在有效期限届满前30日内申请办理采矿许可证延续手续" else none
theorem rule_14d6367da2ce_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_14d6367da2ce_29 s c e stage).isSome = true ↔
    s = true ∧ c "需要继续采矿的" = true ∧ e = false := by
  simp [check_14d6367da2ce_29, and_assoc, apply_ite Option.isSome]
example : check_14d6367da2ce_29 true (fun _ => true) false 0 = some "可在有效期限届满前30日内申请办理采矿许可证延续手续" := rfl
example : check_14d6367da2ce_29 true (fun _ => false) false 0 = none := rfl
example : check_14d6367da2ce_29 true (fun _ => true) true 0 = none := rfl
example : check_14d6367da2ce_29 false (fun _ => true) false 1 = none := rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第十七条（节选）　行政复议机关受理行政复议申请后，发现申请人已向人民法院提出行政诉讼并被人民法院受理的，行政复议机关终止行政复议。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f7e7571aa064_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "行政复议机关受理行政复议申请后，发现申请人已向人民法院提出行政诉讼并被人民法院受理的" && !excepted && true then some "行政复议机关终止行政复议" else none
theorem rule_f7e7571aa064_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f7e7571aa064_17 s c e stage).isSome = true ↔
    s = true ∧ c "行政复议机关受理行政复议申请后，发现申请人已向人民法院提出行政诉讼并被人民法院受理的" = true ∧ e = false := by
  simp [check_f7e7571aa064_17, and_assoc, apply_ite Option.isSome]
example : check_f7e7571aa064_17 true (fun _ => true) false 0 = some "行政复议机关终止行政复议" := rfl
example : check_f7e7571aa064_17 true (fun _ => false) false 0 = none := rfl
example : check_f7e7571aa064_17 true (fun _ => true) true 0 = none := rfl
example : check_f7e7571aa064_17 false (fun _ => true) false 1 = none := rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第二十九条（节选）　申请人对行政机关不作为行为申请行政复议，经审查该不作为行为是正确的，行政复议机关可以在向申请人说明被申请人不作为的法定依据后，决定对申请人的行政复议请求不予支持。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f7e7571aa064_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "申请人对行政机关不作为行为申请行政复议，经审查该不作为行为是正确的，行政复议机关可以在向申请人说明被申请人不作为的法定依据后" && !excepted && (stage == 3) then some "决定对申请人的行政复议请求不予支持" else none
theorem rule_f7e7571aa064_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f7e7571aa064_29 s c e stage).isSome = true ↔
    s = true ∧ c "申请人对行政机关不作为行为申请行政复议，经审查该不作为行为是正确的，行政复议机关可以在向申请人说明被申请人不作为的法定依据后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_f7e7571aa064_29, and_assoc, apply_ite Option.isSome]
example : check_f7e7571aa064_29 true (fun _ => true) false 3 = some "决定对申请人的行政复议请求不予支持" := rfl
example : check_f7e7571aa064_29 true (fun _ => false) false 3 = none := rfl
example : check_f7e7571aa064_29 true (fun _ => true) true 3 = none := rfl
example : check_f7e7571aa064_29 true (fun _ => true) false 0 = none := rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第十八条（节选）　见义勇为人员评残定级后，有工作单位的，其伤残待遇参照国家有关因公（工）受伤人员的规定办理；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3fee857051a3_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "见义勇为人员评残定级后，有工作单位的" && !excepted && true then some "其伤残待遇参照国家有关因公（工）受伤人员的规定办理" else none
theorem rule_3fee857051a3_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3fee857051a3_18 s c e stage).isSome = true ↔
    s = true ∧ c "见义勇为人员评残定级后，有工作单位的" = true ∧ e = false := by
  simp [check_3fee857051a3_18, and_assoc, apply_ite Option.isSome]
example : check_3fee857051a3_18 true (fun _ => true) false 0 = some "其伤残待遇参照国家有关因公（工）受伤人员的规定办理" := rfl
example : check_3fee857051a3_18 true (fun _ => false) false 0 = none := rfl
example : check_3fee857051a3_18 true (fun _ => true) true 0 = none := rfl
example : check_3fee857051a3_18 false (fun _ => true) false 1 = none := rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第十二条（节选）　经营者向消费者提供商品或者服务后，消费者对量值结果提出异议时，经营者有责任向其明示计量和计算过程。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b7724ec948d2_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "经营者向消费者提供商品或者服务后，消费者对量值结果提出异议时" && !excepted && (stage == 2) then some "经营者有责任向其明示计量和计算过程" else none
theorem rule_b7724ec948d2_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b7724ec948d2_12 s c e stage).isSome = true ↔
    s = true ∧ c "经营者向消费者提供商品或者服务后，消费者对量值结果提出异议时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_b7724ec948d2_12, and_assoc, apply_ite Option.isSome]
example : check_b7724ec948d2_12 true (fun _ => true) false 2 = some "经营者有责任向其明示计量和计算过程" := rfl
example : check_b7724ec948d2_12 true (fun _ => false) false 2 = none := rfl
example : check_b7724ec948d2_12 true (fun _ => true) true 2 = none := rfl
example : check_b7724ec948d2_12 true (fun _ => true) false 0 = none := rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第二十五条（节选）　汽车租赁经营者以提供驾驶服务等方式从事或者变相从事道路运输经营活动的，按照未取得道路运输经营许可，擅自从事道路运输经营处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_116a26f32e0c_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "汽车租赁经营者以提供驾驶服务等方式从事或者变相从事道路运输经营活动的" && !excepted && true then some "按照未取得道路运输经营许可，擅自从事道路运输经营处理" else none
theorem rule_116a26f32e0c_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_116a26f32e0c_25 s c e stage).isSome = true ↔
    s = true ∧ c "汽车租赁经营者以提供驾驶服务等方式从事或者变相从事道路运输经营活动的" = true ∧ e = false := by
  simp [check_116a26f32e0c_25, and_assoc, apply_ite Option.isSome]
example : check_116a26f32e0c_25 true (fun _ => true) false 0 = some "按照未取得道路运输经营许可，擅自从事道路运输经营处理" := rfl
example : check_116a26f32e0c_25 true (fun _ => false) false 0 = none := rfl
example : check_116a26f32e0c_25 true (fun _ => true) true 0 = none := rfl
example : check_116a26f32e0c_25 false (fun _ => true) false 1 = none := rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第四十三条（节选）　如发生特大洪涝灾害经费不足时，财政部门可给予适当补助。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b7f3355d82a7_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "如发生特大洪涝灾害经费不足时" && !excepted && (stage == 2) then some "财政部门可给予适当补助" else none
theorem rule_b7f3355d82a7_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b7f3355d82a7_43 s c e stage).isSome = true ↔
    s = true ∧ c "如发生特大洪涝灾害经费不足时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_b7f3355d82a7_43, and_assoc, apply_ite Option.isSome]
example : check_b7f3355d82a7_43 true (fun _ => true) false 2 = some "财政部门可给予适当补助" := rfl
example : check_b7f3355d82a7_43 true (fun _ => false) false 2 = none := rfl
example : check_b7f3355d82a7_43 true (fun _ => true) true 2 = none := rfl
example : check_b7f3355d82a7_43 true (fun _ => true) false 0 = none := rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第二十九条（节选）　集体所有的林地和森林、林木流转后，其收益２０％用于发展林业，其余作为公益金。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_97747815740f_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "集体所有的林地和森林、林木流转后" && !excepted && (stage == 3) then some "其收益２０％用于发展林业，其余作为公益金" else none
theorem rule_97747815740f_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_97747815740f_29 s c e stage).isSome = true ↔
    s = true ∧ c "集体所有的林地和森林、林木流转后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_97747815740f_29, and_assoc, apply_ite Option.isSome]
example : check_97747815740f_29 true (fun _ => true) false 3 = some "其收益２０％用于发展林业，其余作为公益金" := rfl
example : check_97747815740f_29 true (fun _ => false) false 3 = none := rfl
example : check_97747815740f_29 true (fun _ => true) true 3 = none := rfl
example : check_97747815740f_29 true (fun _ => true) false 0 = none := rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第三十五条（节选）　本省过去发布的有关规定与本条例有抵触的，一律按本条例执行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_97747815740f_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本省过去发布的有关规定与本条例有抵触的" && !excepted && true then some "一律按本条例执行" else none
theorem rule_97747815740f_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_97747815740f_35 s c e stage).isSome = true ↔
    s = true ∧ c "本省过去发布的有关规定与本条例有抵触的" = true ∧ e = false := by
  simp [check_97747815740f_35, and_assoc, apply_ite Option.isSome]
example : check_97747815740f_35 true (fun _ => true) false 0 = some "一律按本条例执行" := rfl
example : check_97747815740f_35 true (fun _ => false) false 0 = none := rfl
example : check_97747815740f_35 true (fun _ => true) true 0 = none := rfl
example : check_97747815740f_35 false (fun _ => true) false 1 = none := rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第十八条（节选）　符合条件的，予以认定并公布。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fbe185460fad_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "符合条件的" && !excepted && true then some "予以认定并公布" else none
theorem rule_fbe185460fad_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fbe185460fad_18 s c e stage).isSome = true ↔
    s = true ∧ c "符合条件的" = true ∧ e = false := by
  simp [check_fbe185460fad_18, and_assoc, apply_ite Option.isSome]
example : check_fbe185460fad_18 true (fun _ => true) false 0 = some "予以认定并公布" := rfl
example : check_fbe185460fad_18 true (fun _ => false) false 0 = none := rfl
example : check_fbe185460fad_18 true (fun _ => true) true 0 = none := rfl
example : check_fbe185460fad_18 false (fun _ => true) false 1 = none := rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第二十一条（节选）　每年六月至九月期间，县级以上人民政府向本级人民代表大会常务委员会、乡(镇)人民政府向乡（镇）人民代表大会报告本年上一阶段预算执行情况，并提交有关数字报表。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_18f635aab24a_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "每年六月至九月期间" && !excepted && (stage == 2) then some "县级以上人民政府向本级人民代表大会常务委员会、乡(镇)人民政府向乡（镇）人民代表大会报告本年上一阶段预算执行情况，并提交有关数字报表" else none
theorem rule_18f635aab24a_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_18f635aab24a_21 s c e stage).isSome = true ↔
    s = true ∧ c "每年六月至九月期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_18f635aab24a_21, and_assoc, apply_ite Option.isSome]
example : check_18f635aab24a_21 true (fun _ => true) false 2 = some "县级以上人民政府向本级人民代表大会常务委员会、乡(镇)人民政府向乡（镇）人民代表大会报告本年上一阶段预算执行情况，并提交有关数字报表" := rfl
example : check_18f635aab24a_21 true (fun _ => false) false 2 = none := rfl
example : check_18f635aab24a_21 true (fun _ => true) true 2 = none := rfl
example : check_18f635aab24a_21 true (fun _ => true) false 0 = none := rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第二十二条（节选）　县级以上人民政府财政部门在本级人民代表大会常务委员会听取和审议预算执行情况报告的十日前，将预算执行情况报告提交本级人民代表大会财政经济委员会、常务委员会有关工作机构征求意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_18f635aab24a_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民政府财政部门在本级人民代表大会常务委员会听取和审议预算执行情况报告的十日前" && !excepted && (stage == 1) then some "将预算执行情况报告提交本级人民代表大会财政经济委员会、常务委员会有关工作机构征求意见" else none
theorem rule_18f635aab24a_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_18f635aab24a_22 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民政府财政部门在本级人民代表大会常务委员会听取和审议预算执行情况报告的十日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_18f635aab24a_22, and_assoc, apply_ite Option.isSome]
example : check_18f635aab24a_22 true (fun _ => true) false 1 = some "将预算执行情况报告提交本级人民代表大会财政经济委员会、常务委员会有关工作机构征求意见" := rfl
example : check_18f635aab24a_22 true (fun _ => false) false 1 = none := rfl
example : check_18f635aab24a_22 true (fun _ => true) true 1 = none := rfl
example : check_18f635aab24a_22 true (fun _ => true) false 0 = none := rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第四十七条（节选）　在本级决算草案初步审查前，县级以上人民代表大会财政经济委员会、常务委员会有关工作机构对本级部分部门决算草案进行重点审查。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_18f635aab24a_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在本级决算草案初步审查前" && !excepted && (stage == 1) then some "县级以上人民代表大会财政经济委员会、常务委员会有关工作机构对本级部分部门决算草案进行重点审查" else none
theorem rule_18f635aab24a_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_18f635aab24a_47 s c e stage).isSome = true ↔
    s = true ∧ c "在本级决算草案初步审查前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_18f635aab24a_47, and_assoc, apply_ite Option.isSome]
example : check_18f635aab24a_47 true (fun _ => true) false 1 = some "县级以上人民代表大会财政经济委员会、常务委员会有关工作机构对本级部分部门决算草案进行重点审查" := rfl
example : check_18f635aab24a_47 true (fun _ => false) false 1 = none := rfl
example : check_18f635aab24a_47 true (fun _ => true) true 1 = none := rfl
example : check_18f635aab24a_47 true (fun _ => true) false 0 = none := rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第五十三条（节选）　县级以上人民代表大会财政经济委员会、常务委员会有关工作机构在本级人民代表大会常务委员会听取和审议审计工作报告、专项审计结果报告前，组织本级部分人大代表、有关专家进行调研。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_18f635aab24a_53 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民代表大会财政经济委员会、常务委员会有关工作机构在本级人民代表大会常务委员会听取和审议审计工作报告、专项审计结果报告前" && !excepted && (stage == 1) then some "组织本级部分人大代表、有关专家进行调研" else none
theorem rule_18f635aab24a_53 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_18f635aab24a_53 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民代表大会财政经济委员会、常务委员会有关工作机构在本级人民代表大会常务委员会听取和审议审计工作报告、专项审计结果报告前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_18f635aab24a_53, and_assoc, apply_ite Option.isSome]
example : check_18f635aab24a_53 true (fun _ => true) false 1 = some "组织本级部分人大代表、有关专家进行调研" := rfl
example : check_18f635aab24a_53 true (fun _ => false) false 1 = none := rfl
example : check_18f635aab24a_53 true (fun _ => true) true 1 = none := rfl
example : check_18f635aab24a_53 true (fun _ => true) false 0 = none := rfl

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第二十一条（节选）　开发区内的企业与劳动者发生劳动争议的，当事人可依法申请调解、仲裁、提起诉讼。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c55ebd8bb030_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "开发区内的企业与劳动者发生劳动争议的" && !excepted && true then some "当事人可依法申请调解、仲裁、提起诉讼" else none
theorem rule_c55ebd8bb030_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c55ebd8bb030_21 s c e stage).isSome = true ↔
    s = true ∧ c "开发区内的企业与劳动者发生劳动争议的" = true ∧ e = false := by
  simp [check_c55ebd8bb030_21, and_assoc, apply_ite Option.isSome]
example : check_c55ebd8bb030_21 true (fun _ => true) false 0 = some "当事人可依法申请调解、仲裁、提起诉讼" := rfl
example : check_c55ebd8bb030_21 true (fun _ => false) false 0 = none := rfl
example : check_c55ebd8bb030_21 true (fun _ => true) true 0 = none := rfl
example : check_c55ebd8bb030_21 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
