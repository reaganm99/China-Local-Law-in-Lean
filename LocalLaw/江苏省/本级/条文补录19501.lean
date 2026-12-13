import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第三十四条（节选）　海关特殊监管区域的货物报关出区前，依照企业申请，实行预检验，一次集中检验，分批核销放行。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3add263d9e0c_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "海关特殊监管区域的货物报关出区前" && !excepted && (stage == 1) then some "依照企业申请，实行预检验，一次集中检验，分批核销放行" else none
theorem rule_3add263d9e0c_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3add263d9e0c_34 s c e stage).isSome = true ↔
    s = true ∧ c "海关特殊监管区域的货物报关出区前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_3add263d9e0c_34, and_assoc, apply_ite Option.isSome]
example : check_3add263d9e0c_34 true (fun _ => true) false 1 = some "依照企业申请，实行预检验，一次集中检验，分批核销放行" := rfl
example : check_3add263d9e0c_34 true (fun _ => false) false 1 = none := rfl
example : check_3add263d9e0c_34 true (fun _ => true) true 1 = none := rfl
example : check_3add263d9e0c_34 true (fun _ => true) false 0 = none := rfl

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第十七条（节选）　对已经办结的诉求事项，同一诉求人重复提出同一诉求且没有新情况、新理由的，热线工作机构依据承办单位提供的书面答复，告知诉求人该诉求事项的办理情况、相关依据，该诉求事项不重复派单。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_aa13687ab1fb_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对已经办结的诉求事项，同一诉求人重复提出同一诉求且没有新情况、新理由的" && !excepted && true then some "热线工作机构依据承办单位提供的书面答复，告知诉求人该诉求事项的办理情况、相关依据，该诉求事项不重复派单" else none
theorem rule_aa13687ab1fb_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_aa13687ab1fb_17 s c e stage).isSome = true ↔
    s = true ∧ c "对已经办结的诉求事项，同一诉求人重复提出同一诉求且没有新情况、新理由的" = true ∧ e = false := by
  simp [check_aa13687ab1fb_17, and_assoc, apply_ite Option.isSome]
example : check_aa13687ab1fb_17 true (fun _ => true) false 0 = some "热线工作机构依据承办单位提供的书面答复，告知诉求人该诉求事项的办理情况、相关依据，该诉求事项不重复派单" := rfl
example : check_aa13687ab1fb_17 true (fun _ => false) false 0 = none := rfl
example : check_aa13687ab1fb_17 true (fun _ => true) true 0 = none := rfl
example : check_aa13687ab1fb_17 false (fun _ => true) false 1 = none := rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第二十一条（节选）　因继承、受遗赠取得不动产，当事人申请登记的，应当提交死亡证明材料、遗嘱或者全部法定继承人关于不动产分配的协议以及与被继承人的亲属关系材料等，也可以提交经公证的材料或者生效的法律文书。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4b6702646b86_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因继承、受遗赠取得不动产，当事人申请登记的" && !excepted && true then some "应当提交死亡证明材料、遗嘱或者全部法定继承人关于不动产分配的协议以及与被继承人的亲属关系材料等，也可以提交经公证的材料或者生效的法律文书" else none
theorem rule_4b6702646b86_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4b6702646b86_21 s c e stage).isSome = true ↔
    s = true ∧ c "因继承、受遗赠取得不动产，当事人申请登记的" = true ∧ e = false := by
  simp [check_4b6702646b86_21, and_assoc, apply_ite Option.isSome]
example : check_4b6702646b86_21 true (fun _ => true) false 0 = some "应当提交死亡证明材料、遗嘱或者全部法定继承人关于不动产分配的协议以及与被继承人的亲属关系材料等，也可以提交经公证的材料或者生效的法律文书" := rfl
example : check_4b6702646b86_21 true (fun _ => false) false 0 = none := rfl
example : check_4b6702646b86_21 true (fun _ => true) true 0 = none := rfl
example : check_4b6702646b86_21 false (fun _ => true) false 1 = none := rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第三十六条（节选）　因土地互换、调整等原因导致集体土地所有权转移，申请集体土地所有权转移登记的，应当提交所有权转移证明材料以及本集体经济组织三分之二以上成员或者三分之二以上村民代表同意的材料等。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4b6702646b86_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因土地互换、调整等原因导致集体土地所有权转移，申请集体土地所有权转移登记的" && !excepted && true then some "应当提交所有权转移证明材料以及本集体经济组织三分之二以上成员或者三分之二以上村民代表同意的材料等" else none
theorem rule_4b6702646b86_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4b6702646b86_36 s c e stage).isSome = true ↔
    s = true ∧ c "因土地互换、调整等原因导致集体土地所有权转移，申请集体土地所有权转移登记的" = true ∧ e = false := by
  simp [check_4b6702646b86_36, and_assoc, apply_ite Option.isSome]
example : check_4b6702646b86_36 true (fun _ => true) false 0 = some "应当提交所有权转移证明材料以及本集体经济组织三分之二以上成员或者三分之二以上村民代表同意的材料等" := rfl
example : check_4b6702646b86_36 true (fun _ => false) false 0 = none := rfl
example : check_4b6702646b86_36 true (fun _ => true) true 0 = none := rfl
example : check_4b6702646b86_36 false (fun _ => true) false 1 = none := rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第四十条（节选）　办理房屋所有权首次登记时，申请人应当将建筑区划内依法属于业主共有的道路、绿地、其他公共场所、公用设施、物业管理服务用房及其占用范围内的建设用地使用权，一并申请登记为业主共有，不动产登记机构应当在不动产登记簿上予以记载。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4b6702646b86_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "办理房屋所有权首次登记时" && !excepted && (stage == 2) then some "申请人应当将建筑区划内依法属于业主共有的道路、绿地、其他公共场所、公用设施、物业管理服务用房及其占用范围内的建设用地使用权，一并申请登记为业主共有，不动产登记机构应当在不动产登记簿上予以记载" else none
theorem rule_4b6702646b86_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4b6702646b86_40 s c e stage).isSome = true ↔
    s = true ∧ c "办理房屋所有权首次登记时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_4b6702646b86_40, and_assoc, apply_ite Option.isSome]
example : check_4b6702646b86_40 true (fun _ => true) false 2 = some "申请人应当将建筑区划内依法属于业主共有的道路、绿地、其他公共场所、公用设施、物业管理服务用房及其占用范围内的建设用地使用权，一并申请登记为业主共有，不动产登记机构应当在不动产登记簿上予以记载" := rfl
example : check_4b6702646b86_40 true (fun _ => false) false 2 = none := rfl
example : check_4b6702646b86_40 true (fun _ => true) true 2 = none := rfl
example : check_4b6702646b86_40 true (fun _ => true) false 0 = none := rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第四十六条（节选）　家庭成员作为不动产共有人的，登记在不动产登记簿中。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4b6702646b86_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "家庭成员作为不动产共有人的" && !excepted && true then some "登记在不动产登记簿中" else none
theorem rule_4b6702646b86_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4b6702646b86_46 s c e stage).isSome = true ↔
    s = true ∧ c "家庭成员作为不动产共有人的" = true ∧ e = false := by
  simp [check_4b6702646b86_46, and_assoc, apply_ite Option.isSome]
example : check_4b6702646b86_46 true (fun _ => true) false 0 = some "登记在不动产登记簿中" := rfl
example : check_4b6702646b86_46 true (fun _ => false) false 0 = none := rfl
example : check_4b6702646b86_46 true (fun _ => true) true 0 = none := rfl
example : check_4b6702646b86_46 false (fun _ => true) false 1 = none := rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第七十三条（节选）　不动产买卖双方和抵押权人三方同时申请不动产转移登记和抵押权登记的，不动产登记机构在不动产转移登记审核并记载于不动产登记簿后，将不动产抵押权登记审核，记载于不动产登记簿。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4b6702646b86_73 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "不动产买卖双方和抵押权人三方同时申请不动产转移登记和抵押权登记的，不动产登记机构在不动产转移登记审核并记载于不动产登记簿后" && !excepted && (stage == 3) then some "将不动产抵押权登记审核，记载于不动产登记簿" else none
theorem rule_4b6702646b86_73 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4b6702646b86_73 s c e stage).isSome = true ↔
    s = true ∧ c "不动产买卖双方和抵押权人三方同时申请不动产转移登记和抵押权登记的，不动产登记机构在不动产转移登记审核并记载于不动产登记簿后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_4b6702646b86_73, and_assoc, apply_ite Option.isSome]
example : check_4b6702646b86_73 true (fun _ => true) false 3 = some "将不动产抵押权登记审核，记载于不动产登记簿" := rfl
example : check_4b6702646b86_73 true (fun _ => false) false 3 = none := rfl
example : check_4b6702646b86_73 true (fun _ => true) true 3 = none := rfl
example : check_4b6702646b86_73 true (fun _ => true) false 0 = none := rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第六十条（节选）　对涉嫌违法的中小企业财产确需采取查封、扣押、冻结等措施的，应当严格按照法定权限、条件、程序进行，条件允许的情况下可以为企业预留必要的流动资金和往来账户。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9d2013bf8d66_60 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对涉嫌违法的中小企业财产确需采取查封、扣押、冻结等措施的" && !excepted && true then some "应当严格按照法定权限、条件、程序进行，条件允许的情况下可以为企业预留必要的流动资金和往来账户" else none
theorem rule_9d2013bf8d66_60 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9d2013bf8d66_60 s c e stage).isSome = true ↔
    s = true ∧ c "对涉嫌违法的中小企业财产确需采取查封、扣押、冻结等措施的" = true ∧ e = false := by
  simp [check_9d2013bf8d66_60, and_assoc, apply_ite Option.isSome]
example : check_9d2013bf8d66_60 true (fun _ => true) false 0 = some "应当严格按照法定权限、条件、程序进行，条件允许的情况下可以为企业预留必要的流动资金和往来账户" := rfl
example : check_9d2013bf8d66_60 true (fun _ => false) false 0 = none := rfl
example : check_9d2013bf8d66_60 true (fun _ => true) true 0 = none := rfl
example : check_9d2013bf8d66_60 false (fun _ => true) false 1 = none := rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第二十一条（节选）　在风景区内从事本条例禁止范围以外的建设活动，应当经管理机构审核后，依照有关法律、法规的规定办理审批手续。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e5b45b057b67_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在风景区内从事本条例禁止范围以外的建设活动，应当经管理机构审核后" && !excepted && (stage == 3) then some "依照有关法律、法规的规定办理审批手续" else none
theorem rule_e5b45b057b67_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e5b45b057b67_21 s c e stage).isSome = true ↔
    s = true ∧ c "在风景区内从事本条例禁止范围以外的建设活动，应当经管理机构审核后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_e5b45b057b67_21, and_assoc, apply_ite Option.isSome]
example : check_e5b45b057b67_21 true (fun _ => true) false 3 = some "依照有关法律、法规的规定办理审批手续" := rfl
example : check_e5b45b057b67_21 true (fun _ => false) false 3 = none := rfl
example : check_e5b45b057b67_21 true (fun _ => true) true 3 = none := rfl
example : check_e5b45b057b67_21 true (fun _ => true) false 0 = none := rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第十八条（节选）　审查省人民代表大会常务委员会交付的与本委员会有关的省人民政府的决定、命令和规章，设区的市人民代表大会及其常务委员会的决议、决定，省人民政府所在地的市和经国务院批准的较大的市人民政府的规章，对认为与宪法、法律、行政法规和本省地方性法规相抵触的，向省人民代表大会常务委员会提出报告。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e2fabd448f96_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "审查省人民代表大会常务委员会交付的与本委员会有关的省人民政府的决定、命令和规章，设区的市人民代表大会及其常务委员会的决议、决定，省人民政府所在地的市和经国务院批准的较大的市人民政府的规章，对认为与宪法、法律、行政法规和本省地方性法规相抵触的" && !excepted && true then some "向省人民代表大会常务委员会提出报告" else none
theorem rule_e2fabd448f96_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e2fabd448f96_18 s c e stage).isSome = true ↔
    s = true ∧ c "审查省人民代表大会常务委员会交付的与本委员会有关的省人民政府的决定、命令和规章，设区的市人民代表大会及其常务委员会的决议、决定，省人民政府所在地的市和经国务院批准的较大的市人民政府的规章，对认为与宪法、法律、行政法规和本省地方性法规相抵触的" = true ∧ e = false := by
  simp [check_e2fabd448f96_18, and_assoc, apply_ite Option.isSome]
example : check_e2fabd448f96_18 true (fun _ => true) false 0 = some "向省人民代表大会常务委员会提出报告" := rfl
example : check_e2fabd448f96_18 true (fun _ => false) false 0 = none := rfl
example : check_e2fabd448f96_18 true (fun _ => true) true 0 = none := rfl
example : check_e2fabd448f96_18 false (fun _ => true) false 1 = none := rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第七条（节选）　常务委员会举行会议的两个月前，办公厅根据常务委员会年度工作计划和各方面建议，提出会议建议议程和会期安排，经主任会议研究后，通知常务委员会组成人员、有关机关和单位做好准备工作。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4ed353778875_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会举行会议的两个月前，办公厅根据常务委员会年度工作计划和各方面建议，提出会议建议议程和会期安排，经主任会议研究后" && !excepted && (stage == 3) then some "通知常务委员会组成人员、有关机关和单位做好准备工作" else none
theorem rule_4ed353778875_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4ed353778875_7 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会举行会议的两个月前，办公厅根据常务委员会年度工作计划和各方面建议，提出会议建议议程和会期安排，经主任会议研究后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_4ed353778875_7, and_assoc, apply_ite Option.isSome]
example : check_4ed353778875_7 true (fun _ => true) false 3 = some "通知常务委员会组成人员、有关机关和单位做好准备工作" := rfl
example : check_4ed353778875_7 true (fun _ => false) false 3 = none := rfl
example : check_4ed353778875_7 true (fun _ => true) true 3 = none := rfl
example : check_4ed353778875_7 true (fun _ => true) false 0 = none := rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第九条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行的一个月前，将开会日期和建议会议讨论的主要事项通知代表。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_294b2a91c307_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "省人民代表大会常务委员会在省人民代表大会会议举行的一个月前" && !excepted && (stage == 1) then some "将开会日期和建议会议讨论的主要事项通知代表" else none
theorem rule_294b2a91c307_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_294b2a91c307_9 s c e stage).isSome = true ↔
    s = true ∧ c "省人民代表大会常务委员会在省人民代表大会会议举行的一个月前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_294b2a91c307_9, and_assoc, apply_ite Option.isSome]
example : check_294b2a91c307_9 true (fun _ => true) false 1 = some "将开会日期和建议会议讨论的主要事项通知代表" := rfl
example : check_294b2a91c307_9 true (fun _ => false) false 1 = none := rfl
example : check_294b2a91c307_9 true (fun _ => true) true 1 = none := rfl
example : check_294b2a91c307_9 true (fun _ => true) false 0 = none := rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第三十五条（节选）　代表联名提出的议案，经主席团决定不列入本次会议议程的，交省人民代表大会常务委员会在省人民代表大会闭会后审议。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_294b2a91c307_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "代表联名提出的议案，经主席团决定不列入本次会议议程的" && !excepted && true then some "交省人民代表大会常务委员会在省人民代表大会闭会后审议" else none
theorem rule_294b2a91c307_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_294b2a91c307_35 s c e stage).isSome = true ↔
    s = true ∧ c "代表联名提出的议案，经主席团决定不列入本次会议议程的" = true ∧ e = false := by
  simp [check_294b2a91c307_35, and_assoc, apply_ite Option.isSome]
example : check_294b2a91c307_35 true (fun _ => true) false 0 = some "交省人民代表大会常务委员会在省人民代表大会闭会后审议" := rfl
example : check_294b2a91c307_35 true (fun _ => false) false 0 = none := rfl
example : check_294b2a91c307_35 true (fun _ => true) true 0 = none := rfl
example : check_294b2a91c307_35 false (fun _ => true) false 1 = none := rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第二十六条（节选）　行政许可事项依法由两个以上部门分别办理的，本级人民政府确定一个部门受理行政许可申请并转告有关部门分别提出意见后统一办理，或者组织有关部门联合办理、集中办理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7f9882335c0b_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "行政许可事项依法由两个以上部门分别办理的" && !excepted && true then some "本级人民政府确定一个部门受理行政许可申请并转告有关部门分别提出意见后统一办理，或者组织有关部门联合办理、集中办理" else none
theorem rule_7f9882335c0b_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7f9882335c0b_26 s c e stage).isSome = true ↔
    s = true ∧ c "行政许可事项依法由两个以上部门分别办理的" = true ∧ e = false := by
  simp [check_7f9882335c0b_26, and_assoc, apply_ite Option.isSome]
example : check_7f9882335c0b_26 true (fun _ => true) false 0 = some "本级人民政府确定一个部门受理行政许可申请并转告有关部门分别提出意见后统一办理，或者组织有关部门联合办理、集中办理" := rfl
example : check_7f9882335c0b_26 true (fun _ => false) false 0 = none := rfl
example : check_7f9882335c0b_26 true (fun _ => true) true 0 = none := rfl
example : check_7f9882335c0b_26 false (fun _ => true) false 1 = none := rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第二十四条（节选）　华侨投资者本人及其所聘华侨员工在居住地购置自用住房的，享受当地居民同等待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1787c6279cac_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "华侨投资者本人及其所聘华侨员工在居住地购置自用住房的" && !excepted && true then some "享受当地居民同等待遇" else none
theorem rule_1787c6279cac_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1787c6279cac_24 s c e stage).isSome = true ↔
    s = true ∧ c "华侨投资者本人及其所聘华侨员工在居住地购置自用住房的" = true ∧ e = false := by
  simp [check_1787c6279cac_24, and_assoc, apply_ite Option.isSome]
example : check_1787c6279cac_24 true (fun _ => true) false 0 = some "享受当地居民同等待遇" := rfl
example : check_1787c6279cac_24 true (fun _ => false) false 0 = none := rfl
example : check_1787c6279cac_24 true (fun _ => true) true 0 = none := rfl
example : check_1787c6279cac_24 false (fun _ => true) false 1 = none := rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第三十二条（节选）　港澳投资者符合与香港特别行政区、澳门特别行政区税收安排规定的，依法享受税收协定优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9387840c209b_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "港澳投资者符合与香港特别行政区、澳门特别行政区税收安排规定的" && !excepted && true then some "依法享受税收协定优惠" else none
theorem rule_9387840c209b_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9387840c209b_32 s c e stage).isSome = true ↔
    s = true ∧ c "港澳投资者符合与香港特别行政区、澳门特别行政区税收安排规定的" = true ∧ e = false := by
  simp [check_9387840c209b_32, and_assoc, apply_ite Option.isSome]
example : check_9387840c209b_32 true (fun _ => true) false 0 = some "依法享受税收协定优惠" := rfl
example : check_9387840c209b_32 true (fun _ => false) false 0 = none := rfl
example : check_9387840c209b_32 true (fun _ => true) true 0 = none := rfl
example : check_9387840c209b_32 false (fun _ => true) false 1 = none := rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第六十条（节选）　街道办事处、居民委员会履行农村水利相关职责的，分别适用本条例关于乡镇人民政府、村民委员会的规定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f9e081984c0b_60 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "街道办事处、居民委员会履行农村水利相关职责的" && !excepted && true then some "分别适用本条例关于乡镇人民政府、村民委员会的规定" else none
theorem rule_f9e081984c0b_60 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f9e081984c0b_60 s c e stage).isSome = true ↔
    s = true ∧ c "街道办事处、居民委员会履行农村水利相关职责的" = true ∧ e = false := by
  simp [check_f9e081984c0b_60, and_assoc, apply_ite Option.isSome]
example : check_f9e081984c0b_60 true (fun _ => true) false 0 = some "分别适用本条例关于乡镇人民政府、村民委员会的规定" := rfl
example : check_f9e081984c0b_60 true (fun _ => false) false 0 = none := rfl
example : check_f9e081984c0b_60 true (fun _ => true) true 0 = none := rfl
example : check_f9e081984c0b_60 false (fun _ => true) false 1 = none := rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第四十四条（节选）　原农村集体经济组织改为村（社区）股份经济合作社的，原农村集体经济组织成员为股份经济合作社当然的成员，自然享有各项权利，承担相应义务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_59d375b99fa9_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "原农村集体经济组织改为村（社区）股份经济合作社的" && !excepted && true then some "原农村集体经济组织成员为股份经济合作社当然的成员，自然享有各项权利，承担相应义务" else none
theorem rule_59d375b99fa9_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_59d375b99fa9_44 s c e stage).isSome = true ↔
    s = true ∧ c "原农村集体经济组织改为村（社区）股份经济合作社的" = true ∧ e = false := by
  simp [check_59d375b99fa9_44, and_assoc, apply_ite Option.isSome]
example : check_59d375b99fa9_44 true (fun _ => true) false 0 = some "原农村集体经济组织成员为股份经济合作社当然的成员，自然享有各项权利，承担相应义务" := rfl
example : check_59d375b99fa9_44 true (fun _ => false) false 0 = none := rfl
example : check_59d375b99fa9_44 true (fun _ => true) true 0 = none := rfl
example : check_59d375b99fa9_44 false (fun _ => true) false 1 = none := rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第三十三条（节选）　使用水利工程供水的，执行农业用水价格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fdf7ffda665f_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "使用水利工程供水的" && !excepted && true then some "执行农业用水价格" else none
theorem rule_fdf7ffda665f_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fdf7ffda665f_33 s c e stage).isSome = true ↔
    s = true ∧ c "使用水利工程供水的" = true ∧ e = false := by
  simp [check_fdf7ffda665f_33, and_assoc, apply_ite Option.isSome]
example : check_fdf7ffda665f_33 true (fun _ => true) false 0 = some "执行农业用水价格" := rfl
example : check_fdf7ffda665f_33 true (fun _ => false) false 0 = none := rfl
example : check_fdf7ffda665f_33 true (fun _ => true) true 0 = none := rfl
example : check_fdf7ffda665f_33 false (fun _ => true) false 1 = none := rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第十八条（节选）　在《中华人民共和国劳动合同法》实施后，用人单位与劳动者连续订立了二次固定期限劳动合同，且劳动者没有《中华人民共和国劳动合同法》第三十九条和第四十条第一项、第二项规定情形的，用人单位应当在第二次劳动合同期满三十日前，书面告知劳动者可以订立无固定期限劳动合同。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8878110c6bcf_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在《中华人民共和国劳动合同法》实施后，用人单位与劳动者连续订立了二次固定期限劳动合同，且劳动者没有《中华人民共和国劳动合同法》第三十九条和第四十条第一项、第二项规定情形的，用人单位应当在第二次劳动合同期满三十日前" && !excepted && (stage == 1) then some "书面告知劳动者可以订立无固定期限劳动合同" else none
theorem rule_8878110c6bcf_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8878110c6bcf_18 s c e stage).isSome = true ↔
    s = true ∧ c "在《中华人民共和国劳动合同法》实施后，用人单位与劳动者连续订立了二次固定期限劳动合同，且劳动者没有《中华人民共和国劳动合同法》第三十九条和第四十条第一项、第二项规定情形的，用人单位应当在第二次劳动合同期满三十日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_8878110c6bcf_18, and_assoc, apply_ite Option.isSome]
example : check_8878110c6bcf_18 true (fun _ => true) false 1 = some "书面告知劳动者可以订立无固定期限劳动合同" := rfl
example : check_8878110c6bcf_18 true (fun _ => false) false 1 = none := rfl
example : check_8878110c6bcf_18 true (fun _ => true) true 1 = none := rfl
example : check_8878110c6bcf_18 true (fun _ => true) false 0 = none := rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第十九条（节选）　劳动合同期满前，符合订立无固定期限劳动合同条件的劳动者未书面提出订立固定期限劳动合同，也未书面提出终止劳动合同，劳动合同期满后继续在用人单位工作的，视为劳动者同意与用人单位订立无固定期限劳动合同。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8878110c6bcf_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "劳动合同期满前，符合订立无固定期限劳动合同条件的劳动者未书面提出订立固定期限劳动合同，也未书面提出终止劳动合同，劳动合同期满后继续在用人单位工作的" && !excepted && true then some "视为劳动者同意与用人单位订立无固定期限劳动合同" else none
theorem rule_8878110c6bcf_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8878110c6bcf_19 s c e stage).isSome = true ↔
    s = true ∧ c "劳动合同期满前，符合订立无固定期限劳动合同条件的劳动者未书面提出订立固定期限劳动合同，也未书面提出终止劳动合同，劳动合同期满后继续在用人单位工作的" = true ∧ e = false := by
  simp [check_8878110c6bcf_19, and_assoc, apply_ite Option.isSome]
example : check_8878110c6bcf_19 true (fun _ => true) false 0 = some "视为劳动者同意与用人单位订立无固定期限劳动合同" := rfl
example : check_8878110c6bcf_19 true (fun _ => false) false 0 = none := rfl
example : check_8878110c6bcf_19 true (fun _ => true) true 0 = none := rfl
example : check_8878110c6bcf_19 false (fun _ => true) false 1 = none := rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第十一条（节选）　捐赠人将其在本省投资经营所得的合法利润用于捐赠的，经当地主管税务机关依法批准后，准予在所得税前扣除。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_920ea95cbe14_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "捐赠人将其在本省投资经营所得的合法利润用于捐赠的，经当地主管税务机关依法批准后" && !excepted && (stage == 3) then some "准予在所得税前扣除" else none
theorem rule_920ea95cbe14_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_920ea95cbe14_11 s c e stage).isSome = true ↔
    s = true ∧ c "捐赠人将其在本省投资经营所得的合法利润用于捐赠的，经当地主管税务机关依法批准后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_920ea95cbe14_11, and_assoc, apply_ite Option.isSome]
example : check_920ea95cbe14_11 true (fun _ => true) false 3 = some "准予在所得税前扣除" := rfl
example : check_920ea95cbe14_11 true (fun _ => false) false 3 = none := rfl
example : check_920ea95cbe14_11 true (fun _ => true) true 3 = none := rfl
example : check_920ea95cbe14_11 true (fun _ => true) false 0 = none := rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第二十四条（节选）　列入人大常委会会议议程的人事任免案，在交付表决前，提请机关要求撤回的，经主任会议同意，并向人大常委会会议报告，对该人事任免案的审议即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b945cfbd49e3_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "列入人大常委会会议议程的人事任免案，在交付表决前，提请机关要求撤回的" && !excepted && true then some "经主任会议同意，并向人大常委会会议报告，对该人事任免案的审议即行终止" else none
theorem rule_b945cfbd49e3_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b945cfbd49e3_24 s c e stage).isSome = true ↔
    s = true ∧ c "列入人大常委会会议议程的人事任免案，在交付表决前，提请机关要求撤回的" = true ∧ e = false := by
  simp [check_b945cfbd49e3_24, and_assoc, apply_ite Option.isSome]
example : check_b945cfbd49e3_24 true (fun _ => true) false 0 = some "经主任会议同意，并向人大常委会会议报告，对该人事任免案的审议即行终止" := rfl
example : check_b945cfbd49e3_24 true (fun _ => false) false 0 = none := rfl
example : check_b945cfbd49e3_24 true (fun _ => true) true 0 = none := rfl
example : check_b945cfbd49e3_24 false (fun _ => true) false 1 = none := rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第三十四条（节选）　在人民代表大会闭会期间，人大常委会组成人员、专门委员会组成人员的代表职务被罢免的，其人大常委会组成人员或者专门委员会组成人员的职务相应撤销。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b945cfbd49e3_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在人民代表大会闭会期间，人大常委会组成人员、专门委员会组成人员的代表职务被罢免的" && !excepted && true then some "其人大常委会组成人员或者专门委员会组成人员的职务相应撤销" else none
theorem rule_b945cfbd49e3_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b945cfbd49e3_34 s c e stage).isSome = true ↔
    s = true ∧ c "在人民代表大会闭会期间，人大常委会组成人员、专门委员会组成人员的代表职务被罢免的" = true ∧ e = false := by
  simp [check_b945cfbd49e3_34, and_assoc, apply_ite Option.isSome]
example : check_b945cfbd49e3_34 true (fun _ => true) false 0 = some "其人大常委会组成人员或者专门委员会组成人员的职务相应撤销" := rfl
example : check_b945cfbd49e3_34 true (fun _ => false) false 0 = none := rfl
example : check_b945cfbd49e3_34 true (fun _ => true) true 0 = none := rfl
example : check_b945cfbd49e3_34 false (fun _ => true) false 1 = none := rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第十三条（节选）　在县、乡两级人民代表大会换届选举时，乡级选举委员会同时负责本行政区域内的县级人民代表大会代表选举的有关工作。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_85a0262c198f_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在县、乡两级人民代表大会换届选举时" && !excepted && (stage == 2) then some "乡级选举委员会同时负责本行政区域内的县级人民代表大会代表选举的有关工作" else none
theorem rule_85a0262c198f_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_85a0262c198f_13 s c e stage).isSome = true ↔
    s = true ∧ c "在县、乡两级人民代表大会换届选举时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_85a0262c198f_13, and_assoc, apply_ite Option.isSome]
example : check_85a0262c198f_13 true (fun _ => true) false 2 = some "乡级选举委员会同时负责本行政区域内的县级人民代表大会代表选举的有关工作" := rfl
example : check_85a0262c198f_13 true (fun _ => false) false 2 = none := rfl
example : check_85a0262c198f_13 true (fun _ => true) true 2 = none := rfl
example : check_85a0262c198f_13 true (fun _ => true) false 0 = none := rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第三十六条（节选）　在选举日以前，应当依法对选民名单进行复查，对符合选民资格的，列入选民名单；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_85a0262c198f_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在选举日以前，应当依法对选民名单进行复查，对符合选民资格的" && !excepted && true then some "列入选民名单" else none
theorem rule_85a0262c198f_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_85a0262c198f_36 s c e stage).isSome = true ↔
    s = true ∧ c "在选举日以前，应当依法对选民名单进行复查，对符合选民资格的" = true ∧ e = false := by
  simp [check_85a0262c198f_36, and_assoc, apply_ite Option.isSome]
example : check_85a0262c198f_36 true (fun _ => true) false 0 = some "列入选民名单" := rfl
example : check_85a0262c198f_36 true (fun _ => false) false 0 = none := rfl
example : check_85a0262c198f_36 true (fun _ => true) true 0 = none := rfl
example : check_85a0262c198f_36 false (fun _ => true) false 1 = none := rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第二十四条（节选）　交通、水利等工程建设确需开山切坡，以及山体资源特殊保护区内的水库除险加固确需取土的，建设单位应当在工程竣工前，对被破坏的山体进行修复治理。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e47db444bd04_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "交通、水利等工程建设确需开山切坡，以及山体资源特殊保护区内的水库除险加固确需取土的，建设单位应当在工程竣工前" && !excepted && (stage == 1) then some "对被破坏的山体进行修复治理" else none
theorem rule_e47db444bd04_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e47db444bd04_24 s c e stage).isSome = true ↔
    s = true ∧ c "交通、水利等工程建设确需开山切坡，以及山体资源特殊保护区内的水库除险加固确需取土的，建设单位应当在工程竣工前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_e47db444bd04_24, and_assoc, apply_ite Option.isSome]
example : check_e47db444bd04_24 true (fun _ => true) false 1 = some "对被破坏的山体进行修复治理" := rfl
example : check_e47db444bd04_24 true (fun _ => false) false 1 = none := rfl
example : check_e47db444bd04_24 true (fun _ => true) true 1 = none := rfl
example : check_e47db444bd04_24 true (fun _ => true) false 0 = none := rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第二十九条（节选）　擅自改变用途进行建设的，城乡规划主管部门不予办理规划审批手续。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_29cc7912d1b1_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "擅自改变用途进行建设的" && !excepted && true then some "城乡规划主管部门不予办理规划审批手续" else none
theorem rule_29cc7912d1b1_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_29cc7912d1b1_29 s c e stage).isSome = true ↔
    s = true ∧ c "擅自改变用途进行建设的" = true ∧ e = false := by
  simp [check_29cc7912d1b1_29, and_assoc, apply_ite Option.isSome]
example : check_29cc7912d1b1_29 true (fun _ => true) false 0 = some "城乡规划主管部门不予办理规划审批手续" := rfl
example : check_29cc7912d1b1_29 true (fun _ => false) false 0 = none := rfl
example : check_29cc7912d1b1_29 true (fun _ => true) true 0 = none := rfl
example : check_29cc7912d1b1_29 false (fun _ => true) false 1 = none := rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第二十八条（节选）　无权批准征用、使用土地的单位或者个人非法批准占用基本农田的，超越批准权限非法批准占用基本农田的，批准文件无效，限期拆除在非法批准占用的基本农田上新建的建筑物及其他设施，恢复耕种条件。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_34af40edb745_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "无权批准征用、使用土地的单位或者个人非法批准占用基本农田的，超越批准权限非法批准占用基本农田的" && !excepted && true then some "批准文件无效，限期拆除在非法批准占用的基本农田上新建的建筑物及其他设施，恢复耕种条件" else none
theorem rule_34af40edb745_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_34af40edb745_28 s c e stage).isSome = true ↔
    s = true ∧ c "无权批准征用、使用土地的单位或者个人非法批准占用基本农田的，超越批准权限非法批准占用基本农田的" = true ∧ e = false := by
  simp [check_34af40edb745_28, and_assoc, apply_ite Option.isSome]
example : check_34af40edb745_28 true (fun _ => true) false 0 = some "批准文件无效，限期拆除在非法批准占用的基本农田上新建的建筑物及其他设施，恢复耕种条件" := rfl
example : check_34af40edb745_28 true (fun _ => false) false 0 = none := rfl
example : check_34af40edb745_28 true (fun _ => true) true 0 = none := rfl
example : check_34af40edb745_28 false (fun _ => true) false 1 = none := rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第三十一条（节选）　见义勇为人员家庭申请最低生活保障待遇时，因见义勇为获得的奖金、抚恤金、补助金、慰问金等不计入家庭收入。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2e4bcff4c1f2_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "见义勇为人员家庭申请最低生活保障待遇时" && !excepted && (stage == 2) then some "因见义勇为获得的奖金、抚恤金、补助金、慰问金等不计入家庭收入" else none
theorem rule_2e4bcff4c1f2_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2e4bcff4c1f2_31 s c e stage).isSome = true ↔
    s = true ∧ c "见义勇为人员家庭申请最低生活保障待遇时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_2e4bcff4c1f2_31, and_assoc, apply_ite Option.isSome]
example : check_2e4bcff4c1f2_31 true (fun _ => true) false 2 = some "因见义勇为获得的奖金、抚恤金、补助金、慰问金等不计入家庭收入" := rfl
example : check_2e4bcff4c1f2_31 true (fun _ => false) false 2 = none := rfl
example : check_2e4bcff4c1f2_31 true (fun _ => true) true 2 = none := rfl
example : check_2e4bcff4c1f2_31 true (fun _ => true) false 0 = none := rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第三十六条（节选）　获得见义勇为称号的非本地户籍人员申请在见义勇为发生地落户的，在落户的条件上享受优待。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2e4bcff4c1f2_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "获得见义勇为称号的非本地户籍人员申请在见义勇为发生地落户的" && !excepted && true then some "在落户的条件上享受优待" else none
theorem rule_2e4bcff4c1f2_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2e4bcff4c1f2_36 s c e stage).isSome = true ↔
    s = true ∧ c "获得见义勇为称号的非本地户籍人员申请在见义勇为发生地落户的" = true ∧ e = false := by
  simp [check_2e4bcff4c1f2_36, and_assoc, apply_ite Option.isSome]
example : check_2e4bcff4c1f2_36 true (fun _ => true) false 0 = some "在落户的条件上享受优待" := rfl
example : check_2e4bcff4c1f2_36 true (fun _ => false) false 0 = none := rfl
example : check_2e4bcff4c1f2_36 true (fun _ => true) true 0 = none := rfl
example : check_2e4bcff4c1f2_36 false (fun _ => true) false 1 = none := rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第十八条（节选）　教师经组织安排参加培训、进修的，其职务评聘、工资晋升、住房分配等与其他教师享受同等待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_59e9445b233c_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "教师经组织安排参加培训、进修的" && !excepted && true then some "其职务评聘、工资晋升、住房分配等与其他教师享受同等待遇" else none
theorem rule_59e9445b233c_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_59e9445b233c_18 s c e stage).isSome = true ↔
    s = true ∧ c "教师经组织安排参加培训、进修的" = true ∧ e = false := by
  simp [check_59e9445b233c_18, and_assoc, apply_ite Option.isSome]
example : check_59e9445b233c_18 true (fun _ => true) false 0 = some "其职务评聘、工资晋升、住房分配等与其他教师享受同等待遇" := rfl
example : check_59e9445b233c_18 true (fun _ => false) false 0 = none := rfl
example : check_59e9445b233c_18 true (fun _ => true) true 0 = none := rfl
example : check_59e9445b233c_18 false (fun _ => true) false 1 = none := rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第四十三条（节选）　公安机关、人民检察院、人民法院在办理案件过程中，发现未成年人存在严重不良行为或者实施犯罪行为的，根据情况对父母或者其他监护人予以训诫，并可以责令其接受家庭教育指导。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fe8beeab724c_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公安机关、人民检察院、人民法院在办理案件过程中，发现未成年人存在严重不良行为或者实施犯罪行为的" && !excepted && true then some "根据情况对父母或者其他监护人予以训诫，并可以责令其接受家庭教育指导" else none
theorem rule_fe8beeab724c_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fe8beeab724c_43 s c e stage).isSome = true ↔
    s = true ∧ c "公安机关、人民检察院、人民法院在办理案件过程中，发现未成年人存在严重不良行为或者实施犯罪行为的" = true ∧ e = false := by
  simp [check_fe8beeab724c_43, and_assoc, apply_ite Option.isSome]
example : check_fe8beeab724c_43 true (fun _ => true) false 0 = some "根据情况对父母或者其他监护人予以训诫，并可以责令其接受家庭教育指导" := rfl
example : check_fe8beeab724c_43 true (fun _ => false) false 0 = none := rfl
example : check_fe8beeab724c_43 true (fun _ => true) true 0 = none := rfl
example : check_fe8beeab724c_43 false (fun _ => true) false 1 = none := rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第二十五条（节选）　经人力资源社会保障行政部门批准实行不定时工作制的，不执行本条例第二十条的规定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3a48a7636af6_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "经人力资源社会保障行政部门批准实行不定时工作制的" && !excepted && true then some "不执行本条例第二十条的规定" else none
theorem rule_3a48a7636af6_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3a48a7636af6_25 s c e stage).isSome = true ↔
    s = true ∧ c "经人力资源社会保障行政部门批准实行不定时工作制的" = true ∧ e = false := by
  simp [check_3a48a7636af6_25, and_assoc, apply_ite Option.isSome]
example : check_3a48a7636af6_25 true (fun _ => true) false 0 = some "不执行本条例第二十条的规定" := rfl
example : check_3a48a7636af6_25 true (fun _ => false) false 0 = none := rfl
example : check_3a48a7636af6_25 true (fun _ => true) true 0 = none := rfl
example : check_3a48a7636af6_25 false (fun _ => true) false 1 = none := rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第三十二条（节选）　用人单位依照本条例第二十七条、第三十一条的规定，按照当地最低工资标准的百分之八十支付给劳动者病假工资、疾病救济费和生活费的，必须同时承担应当由劳动者个人缴纳的社会保险费和住房公积金。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3a48a7636af6_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "用人单位依照本条例第二十七条、第三十一条的规定，按照当地最低工资标准的百分之八十支付给劳动者病假工资、疾病救济费和生活费的" && !excepted && true then some "必须同时承担应当由劳动者个人缴纳的社会保险费和住房公积金" else none
theorem rule_3a48a7636af6_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3a48a7636af6_32 s c e stage).isSome = true ↔
    s = true ∧ c "用人单位依照本条例第二十七条、第三十一条的规定，按照当地最低工资标准的百分之八十支付给劳动者病假工资、疾病救济费和生活费的" = true ∧ e = false := by
  simp [check_3a48a7636af6_32, and_assoc, apply_ite Option.isSome]
example : check_3a48a7636af6_32 true (fun _ => true) false 0 = some "必须同时承担应当由劳动者个人缴纳的社会保险费和住房公积金" := rfl
example : check_3a48a7636af6_32 true (fun _ => false) false 0 = none := rfl
example : check_3a48a7636af6_32 true (fun _ => true) true 0 = none := rfl
example : check_3a48a7636af6_32 false (fun _ => true) false 1 = none := rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第四十二条（节选）　用人单位破产、撤销或者解散的，经依法清算后的财产应当优先安排偿还所欠的劳动者的工资、应当缴纳的社会保险费、经济补偿金。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3a48a7636af6_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "用人单位破产、撤销或者解散的" && !excepted && true then some "经依法清算后的财产应当优先安排偿还所欠的劳动者的工资、应当缴纳的社会保险费、经济补偿金" else none
theorem rule_3a48a7636af6_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3a48a7636af6_42 s c e stage).isSome = true ↔
    s = true ∧ c "用人单位破产、撤销或者解散的" = true ∧ e = false := by
  simp [check_3a48a7636af6_42, and_assoc, apply_ite Option.isSome]
example : check_3a48a7636af6_42 true (fun _ => true) false 0 = some "经依法清算后的财产应当优先安排偿还所欠的劳动者的工资、应当缴纳的社会保险费、经济补偿金" := rfl
example : check_3a48a7636af6_42 true (fun _ => false) false 0 = none := rfl
example : check_3a48a7636af6_42 true (fun _ => true) true 0 = none := rfl
example : check_3a48a7636af6_42 false (fun _ => true) false 1 = none := rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第四条（节选）　设区的市、县（市）人民政府设有建筑管理部门，并将本条例规定的有关建筑市场监督管理的部分职责确定由该部门行使的，从其确定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1c8035c2d78a_4 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "设区的市、县（市）人民政府设有建筑管理部门，并将本条例规定的有关建筑市场监督管理的部分职责确定由该部门行使的" && !excepted && true then some "从其确定" else none
theorem rule_1c8035c2d78a_4 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1c8035c2d78a_4 s c e stage).isSome = true ↔
    s = true ∧ c "设区的市、县（市）人民政府设有建筑管理部门，并将本条例规定的有关建筑市场监督管理的部分职责确定由该部门行使的" = true ∧ e = false := by
  simp [check_1c8035c2d78a_4, and_assoc, apply_ite Option.isSome]
example : check_1c8035c2d78a_4 true (fun _ => true) false 0 = some "从其确定" := rfl
example : check_1c8035c2d78a_4 true (fun _ => false) false 0 = none := rfl
example : check_1c8035c2d78a_4 true (fun _ => true) true 0 = none := rfl
example : check_1c8035c2d78a_4 false (fun _ => true) false 1 = none := rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第四十三条（节选）　志愿者家庭申请最低生活保障待遇时，因提供志愿服务受伤、致残、死亡而获得的奖金、抚恤金、补助金、慰问金等不计入家庭收入。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1baaeea07f40_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "志愿者家庭申请最低生活保障待遇时" && !excepted && (stage == 2) then some "因提供志愿服务受伤、致残、死亡而获得的奖金、抚恤金、补助金、慰问金等不计入家庭收入" else none
theorem rule_1baaeea07f40_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1baaeea07f40_43 s c e stage).isSome = true ↔
    s = true ∧ c "志愿者家庭申请最低生活保障待遇时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_1baaeea07f40_43, and_assoc, apply_ite Option.isSome]
example : check_1baaeea07f40_43 true (fun _ => true) false 2 = some "因提供志愿服务受伤、致残、死亡而获得的奖金、抚恤金、补助金、慰问金等不计入家庭收入" := rfl
example : check_1baaeea07f40_43 true (fun _ => false) false 2 = none := rfl
example : check_1baaeea07f40_43 true (fun _ => true) true 2 = none := rfl
example : check_1baaeea07f40_43 true (fun _ => true) false 0 = none := rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第四十四条（节选）　因提供志愿服务受伤、致残的志愿者或者死亡的志愿者的近亲属，提起诉讼申请司法救助的，人民法院按照规定准予其缓交、减免诉讼费用；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1baaeea07f40_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因提供志愿服务受伤、致残的志愿者或者死亡的志愿者的近亲属，提起诉讼申请司法救助的" && !excepted && true then some "人民法院按照规定准予其缓交、减免诉讼费用" else none
theorem rule_1baaeea07f40_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1baaeea07f40_44 s c e stage).isSome = true ↔
    s = true ∧ c "因提供志愿服务受伤、致残的志愿者或者死亡的志愿者的近亲属，提起诉讼申请司法救助的" = true ∧ e = false := by
  simp [check_1baaeea07f40_44, and_assoc, apply_ite Option.isSome]
example : check_1baaeea07f40_44 true (fun _ => true) false 0 = some "人民法院按照规定准予其缓交、减免诉讼费用" := rfl
example : check_1baaeea07f40_44 true (fun _ => false) false 0 = none := rfl
example : check_1baaeea07f40_44 true (fun _ => true) true 0 = none := rfl
example : check_1baaeea07f40_44 false (fun _ => true) false 1 = none := rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第九条（节选）　将本条例第六条、第七条所列假冒伪劣商品用于经营性服务或者作为经营活动的奖品、赠品的，以及持有、储存本条例第六条、第七条所列假冒伪劣商品明显超过合理自用数量范围的，视为销售假冒伪劣商品。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_afb0a8326d07_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "将本条例第六条、第七条所列假冒伪劣商品用于经营性服务或者作为经营活动的奖品、赠品的，以及持有、储存本条例第六条、第七条所列假冒伪劣商品明显超过合理自用数量范围的" && !excepted && true then some "视为销售假冒伪劣商品" else none
theorem rule_afb0a8326d07_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_afb0a8326d07_9 s c e stage).isSome = true ↔
    s = true ∧ c "将本条例第六条、第七条所列假冒伪劣商品用于经营性服务或者作为经营活动的奖品、赠品的，以及持有、储存本条例第六条、第七条所列假冒伪劣商品明显超过合理自用数量范围的" = true ∧ e = false := by
  simp [check_afb0a8326d07_9, and_assoc, apply_ite Option.isSome]
example : check_afb0a8326d07_9 true (fun _ => true) false 0 = some "视为销售假冒伪劣商品" := rfl
example : check_afb0a8326d07_9 true (fun _ => false) false 0 = none := rfl
example : check_afb0a8326d07_9 true (fun _ => true) true 0 = none := rfl
example : check_afb0a8326d07_9 false (fun _ => true) false 1 = none := rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第三十三条（节选）　没有标价的，按照同类商品的市场价格计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_afb0a8326d07_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "没有标价的" && !excepted && true then some "按照同类商品的市场价格计算" else none
theorem rule_afb0a8326d07_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_afb0a8326d07_33 s c e stage).isSome = true ↔
    s = true ∧ c "没有标价的" = true ∧ e = false := by
  simp [check_afb0a8326d07_33, and_assoc, apply_ite Option.isSome]
example : check_afb0a8326d07_33 true (fun _ => true) false 0 = some "按照同类商品的市场价格计算" := rfl
example : check_afb0a8326d07_33 true (fun _ => false) false 0 = none := rfl
example : check_afb0a8326d07_33 true (fun _ => true) true 0 = none := rfl
example : check_afb0a8326d07_33 false (fun _ => true) false 1 = none := rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第十三条（节选）　在组织招标前，按照权责匹配原则确定主要负责人和相关负责人。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1f012bf1d8d5_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在组织招标前" && !excepted && (stage == 1) then some "按照权责匹配原则确定主要负责人和相关负责人" else none
theorem rule_1f012bf1d8d5_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1f012bf1d8d5_13 s c e stage).isSome = true ↔
    s = true ∧ c "在组织招标前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_1f012bf1d8d5_13, and_assoc, apply_ite Option.isSome]
example : check_1f012bf1d8d5_13 true (fun _ => true) false 1 = some "按照权责匹配原则确定主要负责人和相关负责人" := rfl
example : check_1f012bf1d8d5_13 true (fun _ => false) false 1 = none := rfl
example : check_1f012bf1d8d5_13 true (fun _ => true) true 1 = none := rfl
example : check_1f012bf1d8d5_13 true (fun _ => true) false 0 = none := rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第三十四条（节选）　资格预审文件、招标文件的内容违反法律、行政法规的强制性规定，违反公开、公平、公正和诚实信用原则，影响资格预审结果或者潜在投标人投标的，依法必须进行招标的项目的招标人应当在修改资格预审文件或者招标文件后重新招标。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1f012bf1d8d5_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "资格预审文件、招标文件的内容违反法律、行政法规的强制性规定，违反公开、公平、公正和诚实信用原则，影响资格预审结果或者潜在投标人投标的" && !excepted && true then some "依法必须进行招标的项目的招标人应当在修改资格预审文件或者招标文件后重新招标" else none
theorem rule_1f012bf1d8d5_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1f012bf1d8d5_34 s c e stage).isSome = true ↔
    s = true ∧ c "资格预审文件、招标文件的内容违反法律、行政法规的强制性规定，违反公开、公平、公正和诚实信用原则，影响资格预审结果或者潜在投标人投标的" = true ∧ e = false := by
  simp [check_1f012bf1d8d5_34, and_assoc, apply_ite Option.isSome]
example : check_1f012bf1d8d5_34 true (fun _ => true) false 0 = some "依法必须进行招标的项目的招标人应当在修改资格预审文件或者招标文件后重新招标" := rfl
example : check_1f012bf1d8d5_34 true (fun _ => false) false 0 = none := rfl
example : check_1f012bf1d8d5_34 true (fun _ => true) true 0 = none := rfl
example : check_1f012bf1d8d5_34 false (fun _ => true) false 1 = none := rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第八十一条（节选）　本条例规定按照日、工作日计算期间的，开始的当日不计入，自下一日开始计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1f012bf1d8d5_81 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本条例规定按照日、工作日计算期间的" && !excepted && true then some "开始的当日不计入，自下一日开始计算" else none
theorem rule_1f012bf1d8d5_81 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1f012bf1d8d5_81 s c e stage).isSome = true ↔
    s = true ∧ c "本条例规定按照日、工作日计算期间的" = true ∧ e = false := by
  simp [check_1f012bf1d8d5_81, and_assoc, apply_ite Option.isSome]
example : check_1f012bf1d8d5_81 true (fun _ => true) false 0 = some "开始的当日不计入，自下一日开始计算" := rfl
example : check_1f012bf1d8d5_81 true (fun _ => false) false 0 = none := rfl
example : check_1f012bf1d8d5_81 true (fun _ => true) true 0 = none := rfl
example : check_1f012bf1d8d5_81 false (fun _ => true) false 1 = none := rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第十二条（节选）　参加基本医疗保险的长三角区域社会保障卡持卡人，按照国家有关规定办理异地就医备案手续后，可以凭社会保障卡在本省以外的定点医疗机构就医，发生的医疗费用可以直接结算。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a0f37e75dc86_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "参加基本医疗保险的长三角区域社会保障卡持卡人，按照国家有关规定办理异地就医备案手续后" && !excepted && (stage == 3) then some "可以凭社会保障卡在本省以外的定点医疗机构就医，发生的医疗费用可以直接结算" else none
theorem rule_a0f37e75dc86_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a0f37e75dc86_12 s c e stage).isSome = true ↔
    s = true ∧ c "参加基本医疗保险的长三角区域社会保障卡持卡人，按照国家有关规定办理异地就医备案手续后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_a0f37e75dc86_12, and_assoc, apply_ite Option.isSome]
example : check_a0f37e75dc86_12 true (fun _ => true) false 3 = some "可以凭社会保障卡在本省以外的定点医疗机构就医，发生的医疗费用可以直接结算" := rfl
example : check_a0f37e75dc86_12 true (fun _ => false) false 3 = none := rfl
example : check_a0f37e75dc86_12 true (fun _ => true) true 3 = none := rfl
example : check_a0f37e75dc86_12 true (fun _ => true) false 0 = none := rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第十二条（节选）　数据处理者委托他人处理数据的，受托方对委托处理的原始数据、过程数据、结果数据等，均不享有数据持有、使用、经营权益。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6b8312be9606_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "数据处理者委托他人处理数据的" && !excepted && true then some "受托方对委托处理的原始数据、过程数据、结果数据等，均不享有数据持有、使用、经营权益" else none
theorem rule_6b8312be9606_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6b8312be9606_12 s c e stage).isSome = true ↔
    s = true ∧ c "数据处理者委托他人处理数据的" = true ∧ e = false := by
  simp [check_6b8312be9606_12, and_assoc, apply_ite Option.isSome]
example : check_6b8312be9606_12 true (fun _ => true) false 0 = some "受托方对委托处理的原始数据、过程数据、结果数据等，均不享有数据持有、使用、经营权益" := rfl
example : check_6b8312be9606_12 true (fun _ => false) false 0 = none := rfl
example : check_6b8312be9606_12 true (fun _ => true) true 0 = none := rfl
example : check_6b8312be9606_12 false (fun _ => true) false 1 = none := rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第三十四条（节选）　核事故应急状态终止后，交通管制和地区封锁的解除由原决定机关宣布。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_933d4736365f_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "核事故应急状态终止后" && !excepted && (stage == 3) then some "交通管制和地区封锁的解除由原决定机关宣布" else none
theorem rule_933d4736365f_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_933d4736365f_34 s c e stage).isSome = true ↔
    s = true ∧ c "核事故应急状态终止后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_933d4736365f_34, and_assoc, apply_ite Option.isSome]
example : check_933d4736365f_34 true (fun _ => true) false 3 = some "交通管制和地区封锁的解除由原决定机关宣布" := rfl
example : check_933d4736365f_34 true (fun _ => false) false 3 = none := rfl
example : check_933d4736365f_34 true (fun _ => true) true 3 = none := rfl
example : check_933d4736365f_34 true (fun _ => true) false 0 = none := rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第二十二条（节选）　经营者以消费者购买商品或者接受服务为条件，以奖励、赠与等促销形式向消费者提供商品或者服务的，不免除经营者对该奖品、赠品或者奖励、赠与的服务所承担的退货、更换、重作、修理以及其他责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5105daa0642a_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "经营者以消费者购买商品或者接受服务为条件，以奖励、赠与等促销形式向消费者提供商品或者服务的" && !excepted && true then some "不免除经营者对该奖品、赠品或者奖励、赠与的服务所承担的退货、更换、重作、修理以及其他责任" else none
theorem rule_5105daa0642a_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5105daa0642a_22 s c e stage).isSome = true ↔
    s = true ∧ c "经营者以消费者购买商品或者接受服务为条件，以奖励、赠与等促销形式向消费者提供商品或者服务的" = true ∧ e = false := by
  simp [check_5105daa0642a_22, and_assoc, apply_ite Option.isSome]
example : check_5105daa0642a_22 true (fun _ => true) false 0 = some "不免除经营者对该奖品、赠品或者奖励、赠与的服务所承担的退货、更换、重作、修理以及其他责任" := rfl
example : check_5105daa0642a_22 true (fun _ => false) false 0 = none := rfl
example : check_5105daa0642a_22 true (fun _ => true) true 0 = none := rfl
example : check_5105daa0642a_22 false (fun _ => true) false 1 = none := rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第三十四条（节选）　建设单位组织建设工程竣工验收时，应当对建设工程是否符合消防要求进行查验，工程竣工验收报告内容应当包括消防查验情况。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_01a9c73ee46d_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "建设单位组织建设工程竣工验收时" && !excepted && (stage == 2) then some "应当对建设工程是否符合消防要求进行查验，工程竣工验收报告内容应当包括消防查验情况" else none
theorem rule_01a9c73ee46d_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_01a9c73ee46d_34 s c e stage).isSome = true ↔
    s = true ∧ c "建设单位组织建设工程竣工验收时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_01a9c73ee46d_34, and_assoc, apply_ite Option.isSome]
example : check_01a9c73ee46d_34 true (fun _ => true) false 2 = some "应当对建设工程是否符合消防要求进行查验，工程竣工验收报告内容应当包括消防查验情况" := rfl
example : check_01a9c73ee46d_34 true (fun _ => false) false 2 = none := rfl
example : check_01a9c73ee46d_34 true (fun _ => true) true 2 = none := rfl
example : check_01a9c73ee46d_34 true (fun _ => true) false 0 = none := rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第九十三条（节选）　尚未进行登记的，暂时按照测绘机构的实测面积计算；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4ba1afce5484_93 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "尚未进行登记的" && !excepted && true then some "暂时按照测绘机构的实测面积计算" else none
theorem rule_4ba1afce5484_93 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4ba1afce5484_93 s c e stage).isSome = true ↔
    s = true ∧ c "尚未进行登记的" = true ∧ e = false := by
  simp [check_4ba1afce5484_93, and_assoc, apply_ite Option.isSome]
example : check_4ba1afce5484_93 true (fun _ => true) false 0 = some "暂时按照测绘机构的实测面积计算" := rfl
example : check_4ba1afce5484_93 true (fun _ => false) false 0 = none := rfl
example : check_4ba1afce5484_93 true (fun _ => true) true 0 = none := rfl
example : check_4ba1afce5484_93 false (fun _ => true) false 1 = none := rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第三十八条（节选）　解除强制隔离戒毒的，强制隔离戒毒场所应当在解除强制隔离戒毒三日前通知强制隔离戒毒的决定机关，出具解除强制隔离戒毒证明书送达戒毒人员本人，并通知其家属、所在单位、户籍所在地或者现居住地公安派出所、社区戒毒工作机构将其领回。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e3534dd3b7ce_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "解除强制隔离戒毒的" && !excepted && true then some "强制隔离戒毒场所应当在解除强制隔离戒毒三日前通知强制隔离戒毒的决定机关，出具解除强制隔离戒毒证明书送达戒毒人员本人，并通知其家属、所在单位、户籍所在地或者现居住地公安派出所、社区戒毒工作机构将其领回" else none
theorem rule_e3534dd3b7ce_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e3534dd3b7ce_38 s c e stage).isSome = true ↔
    s = true ∧ c "解除强制隔离戒毒的" = true ∧ e = false := by
  simp [check_e3534dd3b7ce_38, and_assoc, apply_ite Option.isSome]
example : check_e3534dd3b7ce_38 true (fun _ => true) false 0 = some "强制隔离戒毒场所应当在解除强制隔离戒毒三日前通知强制隔离戒毒的决定机关，出具解除强制隔离戒毒证明书送达戒毒人员本人，并通知其家属、所在单位、户籍所在地或者现居住地公安派出所、社区戒毒工作机构将其领回" := rfl
example : check_e3534dd3b7ce_38 true (fun _ => false) false 0 = none := rfl
example : check_e3534dd3b7ce_38 true (fun _ => true) true 0 = none := rfl
example : check_e3534dd3b7ce_38 false (fun _ => true) false 1 = none := rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第五十七条（节选）　情节严重的，责令停业整顿。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e3534dd3b7ce_57 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "情节严重的" && !excepted && true then some "责令停业整顿" else none
theorem rule_e3534dd3b7ce_57 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e3534dd3b7ce_57 s c e stage).isSome = true ↔
    s = true ∧ c "情节严重的" = true ∧ e = false := by
  simp [check_e3534dd3b7ce_57, and_assoc, apply_ite Option.isSome]
example : check_e3534dd3b7ce_57 true (fun _ => true) false 0 = some "责令停业整顿" := rfl
example : check_e3534dd3b7ce_57 true (fun _ => false) false 0 = none := rfl
example : check_e3534dd3b7ce_57 true (fun _ => true) true 0 = none := rfl
example : check_e3534dd3b7ce_57 false (fun _ => true) false 1 = none := rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第二十一条（节选）　已审定品种，在本省审定或者引种备案的，只能使用原审定名称。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_29db3561825c_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "已审定品种，在本省审定或者引种备案的" && !excepted && true then some "只能使用原审定名称" else none
theorem rule_29db3561825c_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_29db3561825c_21 s c e stage).isSome = true ↔
    s = true ∧ c "已审定品种，在本省审定或者引种备案的" = true ∧ e = false := by
  simp [check_29db3561825c_21, and_assoc, apply_ite Option.isSome]
example : check_29db3561825c_21 true (fun _ => true) false 0 = some "只能使用原审定名称" := rfl
example : check_29db3561825c_21 true (fun _ => false) false 0 = none := rfl
example : check_29db3561825c_21 true (fun _ => true) true 0 = none := rfl
example : check_29db3561825c_21 false (fun _ => true) false 1 = none := rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第二十一条（节选）　民间统计调查组织者开展民间统计调查活动时，应当向调查对象表明身份，告知调查目的，不得以任何方式强迫调查对象接受调查，不得冒用政府统计调查的名义组织实施调查，不得欺骗、蒙蔽调查对象。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b2af5621c42d_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "民间统计调查组织者开展民间统计调查活动时，应当向调查对象表明身份，告知调查目的" && !excepted && true then some "不得以任何方式强迫调查对象接受调查，不得冒用政府统计调查的名义组织实施调查，不得欺骗、蒙蔽调查对象" else none
theorem rule_b2af5621c42d_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b2af5621c42d_21 s c e stage).isSome = true ↔
    s = true ∧ c "民间统计调查组织者开展民间统计调查活动时，应当向调查对象表明身份，告知调查目的" = true ∧ e = false := by
  simp [check_b2af5621c42d_21, and_assoc, apply_ite Option.isSome]
example : check_b2af5621c42d_21 true (fun _ => true) false 0 = some "不得以任何方式强迫调查对象接受调查，不得冒用政府统计调查的名义组织实施调查，不得欺骗、蒙蔽调查对象" := rfl
example : check_b2af5621c42d_21 true (fun _ => false) false 0 = none := rfl
example : check_b2af5621c42d_21 true (fun _ => true) true 0 = none := rfl
example : check_b2af5621c42d_21 false (fun _ => true) false 1 = none := rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第六十条（节选）　行政机关以口头或者其他非书面方式作出行政决定的，应当记录在案并及时通知当事人，行政决定自当事人知道或者应当知道之日起生效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9058c6e11002_60 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "行政机关以口头或者其他非书面方式作出行政决定的" && !excepted && true then some "应当记录在案并及时通知当事人，行政决定自当事人知道或者应当知道之日起生效" else none
theorem rule_9058c6e11002_60 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9058c6e11002_60 s c e stage).isSome = true ↔
    s = true ∧ c "行政机关以口头或者其他非书面方式作出行政决定的" = true ∧ e = false := by
  simp [check_9058c6e11002_60, and_assoc, apply_ite Option.isSome]
example : check_9058c6e11002_60 true (fun _ => true) false 0 = some "应当记录在案并及时通知当事人，行政决定自当事人知道或者应当知道之日起生效" := rfl
example : check_9058c6e11002_60 true (fun _ => false) false 0 = none := rfl
example : check_9058c6e11002_60 true (fun _ => true) true 0 = none := rfl
example : check_9058c6e11002_60 false (fun _ => true) false 1 = none := rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第八十七条（节选）　确需采取查封、扣押、冻结等措施的，严格按照法定程序进行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9058c6e11002_87 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "确需采取查封、扣押、冻结等措施的" && !excepted && true then some "严格按照法定程序进行" else none
theorem rule_9058c6e11002_87 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9058c6e11002_87 s c e stage).isSome = true ↔
    s = true ∧ c "确需采取查封、扣押、冻结等措施的" = true ∧ e = false := by
  simp [check_9058c6e11002_87, and_assoc, apply_ite Option.isSome]
example : check_9058c6e11002_87 true (fun _ => true) false 0 = some "严格按照法定程序进行" := rfl
example : check_9058c6e11002_87 true (fun _ => false) false 0 = none := rfl
example : check_9058c6e11002_87 true (fun _ => true) true 0 = none := rfl
example : check_9058c6e11002_87 false (fun _ => true) false 1 = none := rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第十七条（节选）　食品集中交易市场开办者应当于市场开业的五个工作日前，向所在地县（市、区）食品安全监督管理部门报告市场名称、住所、类型、法定代表人或者负责人姓名、食品安全管理制度、食品主要种类、摊位数量等信息。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_62d68ff1a1b0_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "食品集中交易市场开办者应当于市场开业的五个工作日前" && !excepted && (stage == 1) then some "向所在地县（市、区）食品安全监督管理部门报告市场名称、住所、类型、法定代表人或者负责人姓名、食品安全管理制度、食品主要种类、摊位数量等信息" else none
theorem rule_62d68ff1a1b0_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_62d68ff1a1b0_17 s c e stage).isSome = true ↔
    s = true ∧ c "食品集中交易市场开办者应当于市场开业的五个工作日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_62d68ff1a1b0_17, and_assoc, apply_ite Option.isSome]
example : check_62d68ff1a1b0_17 true (fun _ => true) false 1 = some "向所在地县（市、区）食品安全监督管理部门报告市场名称、住所、类型、法定代表人或者负责人姓名、食品安全管理制度、食品主要种类、摊位数量等信息" := rfl
example : check_62d68ff1a1b0_17 true (fun _ => false) false 1 = none := rfl
example : check_62d68ff1a1b0_17 true (fun _ => true) true 1 = none := rfl
example : check_62d68ff1a1b0_17 true (fun _ => true) false 0 = none := rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第五十条（节选）　市场监督管理部门吊销食品小作坊登记证的，应当同时对其负责人和直接责任人员作出自登记证被吊销之日起三年内不得从事食品生产经营活动的处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2a254412145f_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市场监督管理部门吊销食品小作坊登记证的" && !excepted && true then some "应当同时对其负责人和直接责任人员作出自登记证被吊销之日起三年内不得从事食品生产经营活动的处罚" else none
theorem rule_2a254412145f_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2a254412145f_50 s c e stage).isSome = true ↔
    s = true ∧ c "市场监督管理部门吊销食品小作坊登记证的" = true ∧ e = false := by
  simp [check_2a254412145f_50, and_assoc, apply_ite Option.isSome]
example : check_2a254412145f_50 true (fun _ => true) false 0 = some "应当同时对其负责人和直接责任人员作出自登记证被吊销之日起三年内不得从事食品生产经营活动的处罚" := rfl
example : check_2a254412145f_50 true (fun _ => false) false 0 = none := rfl
example : check_2a254412145f_50 true (fun _ => true) true 0 = none := rfl
example : check_2a254412145f_50 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
