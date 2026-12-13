import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第二十一条（节选）　围网区域的货物出区进口前，依照企业申请，实行预检验，一次集中检验，分批核销放行。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_614625c854e5_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "围网区域的货物出区进口前" && !excepted && (stage == 1) then some "依照企业申请，实行预检验，一次集中检验，分批核销放行" else none
theorem rule_614625c854e5_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_614625c854e5_21 s c e stage).isSome = true ↔
    s = true ∧ c "围网区域的货物出区进口前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_614625c854e5_21, and_assoc, apply_ite Option.isSome]
example : check_614625c854e5_21 true (fun _ => true) false 1 = some "依照企业申请，实行预检验，一次集中检验，分批核销放行" := rfl
example : check_614625c854e5_21 true (fun _ => false) false 1 = none := rfl
example : check_614625c854e5_21 true (fun _ => true) true 1 = none := rfl
example : check_614625c854e5_21 true (fun _ => true) false 0 = none := rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第二十九条（节选）　省人民政府对属于高新技术、装备制造、能源化工、中医药等重点领域、优势产业的核心技术和关键技术，有可能取得专利权的，确定省重大科学技术项目和省重点项目时，给予优先支持。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f7f5119d8a14_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "省人民政府对属于高新技术、装备制造、能源化工、中医药等重点领域、优势产业的核心技术和关键技术，有可能取得专利权的，确定省重大科学技术项目和省重点项目时" && !excepted && (stage == 2) then some "给予优先支持" else none
theorem rule_f7f5119d8a14_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f7f5119d8a14_29 s c e stage).isSome = true ↔
    s = true ∧ c "省人民政府对属于高新技术、装备制造、能源化工、中医药等重点领域、优势产业的核心技术和关键技术，有可能取得专利权的，确定省重大科学技术项目和省重点项目时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_f7f5119d8a14_29, and_assoc, apply_ite Option.isSome]
example : check_f7f5119d8a14_29 true (fun _ => true) false 2 = some "给予优先支持" := rfl
example : check_f7f5119d8a14_29 true (fun _ => false) false 2 = none := rfl
example : check_f7f5119d8a14_29 true (fun _ => true) true 2 = none := rfl
example : check_f7f5119d8a14_29 true (fun _ => true) false 0 = none := rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第十九条（节选）　列入常务委员会会议议程的任免事项，在交付表决前，提请人要求撤回的，经主任会议同意，对该任免事项的审议即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c57462ae784f_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "列入常务委员会会议议程的任免事项，在交付表决前，提请人要求撤回的" && !excepted && true then some "经主任会议同意，对该任免事项的审议即行终止" else none
theorem rule_c57462ae784f_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c57462ae784f_19 s c e stage).isSome = true ↔
    s = true ∧ c "列入常务委员会会议议程的任免事项，在交付表决前，提请人要求撤回的" = true ∧ e = false := by
  simp [check_c57462ae784f_19, and_assoc, apply_ite Option.isSome]
example : check_c57462ae784f_19 true (fun _ => true) false 0 = some "经主任会议同意，对该任免事项的审议即行终止" := rfl
example : check_c57462ae784f_19 true (fun _ => false) false 0 = none := rfl
example : check_c57462ae784f_19 true (fun _ => true) true 0 = none := rfl
example : check_c57462ae784f_19 false (fun _ => true) false 1 = none := rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第四十八条（节选）　常务委员会会议进入表决程序后，不再对拟表决事项进行审议，对法规案可以不宣读表决稿。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_52d9ef2a5f71_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会会议进入表决程序后" && !excepted && (stage == 3) then some "不再对拟表决事项进行审议，对法规案可以不宣读表决稿" else none
theorem rule_52d9ef2a5f71_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_52d9ef2a5f71_48 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会会议进入表决程序后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_52d9ef2a5f71_48, and_assoc, apply_ite Option.isSome]
example : check_52d9ef2a5f71_48 true (fun _ => true) false 3 = some "不再对拟表决事项进行审议，对法规案可以不宣读表决稿" := rfl
example : check_52d9ef2a5f71_48 true (fun _ => false) false 3 = none := rfl
example : check_52d9ef2a5f71_48 true (fun _ => true) true 3 = none := rfl
example : check_52d9ef2a5f71_48 true (fun _ => true) false 0 = none := rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第二十八条（节选）　价格主管部门接受其他部门的协助申请，对其工作中涉及的价格不明或者价格有争议的，实行市场调节价的有形产品、无形资产和各类有偿服务，免费进行价格认定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1a4f310e09fc_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "价格主管部门接受其他部门的协助申请，对其工作中涉及的价格不明或者价格有争议的" && !excepted && true then some "实行市场调节价的有形产品、无形资产和各类有偿服务，免费进行价格认定" else none
theorem rule_1a4f310e09fc_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1a4f310e09fc_28 s c e stage).isSome = true ↔
    s = true ∧ c "价格主管部门接受其他部门的协助申请，对其工作中涉及的价格不明或者价格有争议的" = true ∧ e = false := by
  simp [check_1a4f310e09fc_28, and_assoc, apply_ite Option.isSome]
example : check_1a4f310e09fc_28 true (fun _ => true) false 0 = some "实行市场调节价的有形产品、无形资产和各类有偿服务，免费进行价格认定" := rfl
example : check_1a4f310e09fc_28 true (fun _ => false) false 0 = none := rfl
example : check_1a4f310e09fc_28 true (fun _ => true) true 0 = none := rfl
example : check_1a4f310e09fc_28 false (fun _ => true) false 1 = none := rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第三十五条（节选）　发包人未按照合同规定结清工程款,致使承包人拖欠劳动者工资的,人力资源和社会保障行政部门可以责令发包人先予支付劳动者工资。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0abbfd823baa_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "发包人未按照合同规定结清工程款,致使承包人拖欠劳动者工资的" && !excepted && true then some "人力资源和社会保障行政部门可以责令发包人先予支付劳动者工资" else none
theorem rule_0abbfd823baa_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0abbfd823baa_35 s c e stage).isSome = true ↔
    s = true ∧ c "发包人未按照合同规定结清工程款,致使承包人拖欠劳动者工资的" = true ∧ e = false := by
  simp [check_0abbfd823baa_35, and_assoc, apply_ite Option.isSome]
example : check_0abbfd823baa_35 true (fun _ => true) false 0 = some "人力资源和社会保障行政部门可以责令发包人先予支付劳动者工资" := rfl
example : check_0abbfd823baa_35 true (fun _ => false) false 0 = none := rfl
example : check_0abbfd823baa_35 true (fun _ => true) true 0 = none := rfl
example : check_0abbfd823baa_35 false (fun _ => true) false 1 = none := rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第五十五条（节选）　没有标价的，按照同类产品的市场价格计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_96f5d98f296a_55 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "没有标价的" && !excepted && true then some "按照同类产品的市场价格计算" else none
theorem rule_96f5d98f296a_55 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_96f5d98f296a_55 s c e stage).isSome = true ↔
    s = true ∧ c "没有标价的" = true ∧ e = false := by
  simp [check_96f5d98f296a_55, and_assoc, apply_ite Option.isSome]
example : check_96f5d98f296a_55 true (fun _ => true) false 0 = some "按照同类产品的市场价格计算" := rfl
example : check_96f5d98f296a_55 true (fun _ => false) false 0 = none := rfl
example : check_96f5d98f296a_55 true (fun _ => true) true 0 = none := rfl
example : check_96f5d98f296a_55 false (fun _ => true) false 1 = none := rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第十四条（节选）　单位和个人在华山风景名胜区内从事本条例第十三条、第二十条禁止范围以外的建设活动，应当向华山风景名胜区管理机构提交风景名胜区建设项目选址报告、规划方案以及相关文件，经华山风景名胜区管理机构审核后，依照有关法律、法规的规定办理审批手续。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c4b4f35d218b_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "单位和个人在华山风景名胜区内从事本条例第十三条、第二十条禁止范围以外的建设活动，应当向华山风景名胜区管理机构提交风景名胜区建设项目选址报告、规划方案以及相关文件，经华山风景名胜区管理机构审核后" && !excepted && (stage == 3) then some "依照有关法律、法规的规定办理审批手续" else none
theorem rule_c4b4f35d218b_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c4b4f35d218b_14 s c e stage).isSome = true ↔
    s = true ∧ c "单位和个人在华山风景名胜区内从事本条例第十三条、第二十条禁止范围以外的建设活动，应当向华山风景名胜区管理机构提交风景名胜区建设项目选址报告、规划方案以及相关文件，经华山风景名胜区管理机构审核后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_c4b4f35d218b_14, and_assoc, apply_ite Option.isSome]
example : check_c4b4f35d218b_14 true (fun _ => true) false 3 = some "依照有关法律、法规的规定办理审批手续" := rfl
example : check_c4b4f35d218b_14 true (fun _ => false) false 3 = none := rfl
example : check_c4b4f35d218b_14 true (fun _ => true) true 3 = none := rfl
example : check_c4b4f35d218b_14 true (fun _ => true) false 0 = none := rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第三十六条（节选）　违反本办法规定，非法转让、倒卖土地使用权，非法批准占用土地或者非法低价出让国有土地使用权情节严重，构成犯罪的，依法追究刑事责任，对未构成犯罪的负有直接责任的国家工作人员，依法给予行政处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_550fe6edd2e0_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本办法规定，非法转让、倒卖土地使用权，非法批准占用土地或者非法低价出让国有土地使用权情节严重，构成犯罪的" && !excepted && true then some "依法追究刑事责任，对未构成犯罪的负有直接责任的国家工作人员，依法给予行政处分" else none
theorem rule_550fe6edd2e0_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_550fe6edd2e0_36 s c e stage).isSome = true ↔
    s = true ∧ c "违反本办法规定，非法转让、倒卖土地使用权，非法批准占用土地或者非法低价出让国有土地使用权情节严重，构成犯罪的" = true ∧ e = false := by
  simp [check_550fe6edd2e0_36, and_assoc, apply_ite Option.isSome]
example : check_550fe6edd2e0_36 true (fun _ => true) false 0 = some "依法追究刑事责任，对未构成犯罪的负有直接责任的国家工作人员，依法给予行政处分" := rfl
example : check_550fe6edd2e0_36 true (fun _ => false) false 0 = none := rfl
example : check_550fe6edd2e0_36 true (fun _ => true) true 0 = none := rfl
example : check_550fe6edd2e0_36 false (fun _ => true) false 1 = none := rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第五条（节选）　房地产转让、抵押时，房屋的所有权和该房屋占用范围内的土地使用权同时转让、抵押。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_08a127f5685d_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "房地产转让、抵押时" && !excepted && (stage == 2) then some "房屋的所有权和该房屋占用范围内的土地使用权同时转让、抵押" else none
theorem rule_08a127f5685d_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_08a127f5685d_5 s c e stage).isSome = true ↔
    s = true ∧ c "房地产转让、抵押时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_08a127f5685d_5, and_assoc, apply_ite Option.isSome]
example : check_08a127f5685d_5 true (fun _ => true) false 2 = some "房屋的所有权和该房屋占用范围内的土地使用权同时转让、抵押" := rfl
example : check_08a127f5685d_5 true (fun _ => false) false 2 = none := rfl
example : check_08a127f5685d_5 true (fun _ => true) true 2 = none := rfl
example : check_08a127f5685d_5 true (fun _ => true) false 0 = none := rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第二十八条（节选）　房地产抵押期间，因国家建设需要拆除、占用抵押的房地产的，应先由抵押人提供相应的担保或者清偿债务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_08a127f5685d_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "房地产抵押期间，因国家建设需要拆除、占用抵押的房地产的" && !excepted && true then some "应先由抵押人提供相应的担保或者清偿债务" else none
theorem rule_08a127f5685d_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_08a127f5685d_28 s c e stage).isSome = true ↔
    s = true ∧ c "房地产抵押期间，因国家建设需要拆除、占用抵押的房地产的" = true ∧ e = false := by
  simp [check_08a127f5685d_28, and_assoc, apply_ite Option.isSome]
example : check_08a127f5685d_28 true (fun _ => true) false 0 = some "应先由抵押人提供相应的担保或者清偿债务" := rfl
example : check_08a127f5685d_28 true (fun _ => false) false 0 = none := rfl
example : check_08a127f5685d_28 true (fun _ => true) true 0 = none := rfl
example : check_08a127f5685d_28 false (fun _ => true) false 1 = none := rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第十三条（节选）　实行个人缴纳基本养老保险费制度前，职工参加工作的年限，经县级以上劳动行政部门审核确认后，视为缴纳基本养老保险费的年限。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2445d4f8a228_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "实行个人缴纳基本养老保险费制度前，职工参加工作的年限，经县级以上劳动行政部门审核确认后" && !excepted && (stage == 3) then some "视为缴纳基本养老保险费的年限" else none
theorem rule_2445d4f8a228_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2445d4f8a228_13 s c e stage).isSome = true ↔
    s = true ∧ c "实行个人缴纳基本养老保险费制度前，职工参加工作的年限，经县级以上劳动行政部门审核确认后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_2445d4f8a228_13, and_assoc, apply_ite Option.isSome]
example : check_2445d4f8a228_13 true (fun _ => true) false 3 = some "视为缴纳基本养老保险费的年限" := rfl
example : check_2445d4f8a228_13 true (fun _ => false) false 3 = none := rfl
example : check_2445d4f8a228_13 true (fun _ => true) true 3 = none := rfl
example : check_2445d4f8a228_13 true (fun _ => true) false 0 = none := rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第二十九条（节选）　一九九六年一月一日以后参加工作的职工，缴纳基本养老保险费不满十五年的，到达法定退休年龄后，不享受基础养老金，其个人账户储存额一次性支付给本人，同时终止养老保险关系。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2445d4f8a228_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "一九九六年一月一日以后参加工作的职工，缴纳基本养老保险费不满十五年的，到达法定退休年龄后" && !excepted && (stage == 3) then some "不享受基础养老金，其个人账户储存额一次性支付给本人，同时终止养老保险关系" else none
theorem rule_2445d4f8a228_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2445d4f8a228_29 s c e stage).isSome = true ↔
    s = true ∧ c "一九九六年一月一日以后参加工作的职工，缴纳基本养老保险费不满十五年的，到达法定退休年龄后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_2445d4f8a228_29, and_assoc, apply_ite Option.isSome]
example : check_2445d4f8a228_29 true (fun _ => true) false 3 = some "不享受基础养老金，其个人账户储存额一次性支付给本人，同时终止养老保险关系" := rfl
example : check_2445d4f8a228_29 true (fun _ => false) false 3 = none := rfl
example : check_2445d4f8a228_29 true (fun _ => true) true 3 = none := rfl
example : check_2445d4f8a228_29 true (fun _ => true) false 0 = none := rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第四十七条（节选）　对单位罚款二万元以上、对个人罚款二千元以上的，当事人有要求举行听证的权利。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2445d4f8a228_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对单位罚款二万元以上、对个人罚款二千元以上的" && !excepted && true then some "当事人有要求举行听证的权利" else none
theorem rule_2445d4f8a228_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2445d4f8a228_47 s c e stage).isSome = true ↔
    s = true ∧ c "对单位罚款二万元以上、对个人罚款二千元以上的" = true ∧ e = false := by
  simp [check_2445d4f8a228_47, and_assoc, apply_ite Option.isSome]
example : check_2445d4f8a228_47 true (fun _ => true) false 0 = some "当事人有要求举行听证的权利" := rfl
example : check_2445d4f8a228_47 true (fun _ => false) false 0 = none := rfl
example : check_2445d4f8a228_47 true (fun _ => true) true 0 = none := rfl
example : check_2445d4f8a228_47 false (fun _ => true) false 1 = none := rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第十七条（节选）　因见义勇为负伤人员医疗期间，有用人单位的，享受在职职工的工资、奖金和福利待遇；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4ca281ff9f8d_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因见义勇为负伤人员医疗期间，有用人单位的" && !excepted && true then some "享受在职职工的工资、奖金和福利待遇" else none
theorem rule_4ca281ff9f8d_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4ca281ff9f8d_17 s c e stage).isSome = true ↔
    s = true ∧ c "因见义勇为负伤人员医疗期间，有用人单位的" = true ∧ e = false := by
  simp [check_4ca281ff9f8d_17, and_assoc, apply_ite Option.isSome]
example : check_4ca281ff9f8d_17 true (fun _ => true) false 0 = some "享受在职职工的工资、奖金和福利待遇" := rfl
example : check_4ca281ff9f8d_17 true (fun _ => false) false 0 = none := rfl
example : check_4ca281ff9f8d_17 true (fun _ => true) true 0 = none := rfl
example : check_4ca281ff9f8d_17 false (fun _ => true) false 1 = none := rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第二十五条（节选）　因实施见义勇为行为造成受助人损害的，见义勇为人员不承担民事责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4ca281ff9f8d_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因实施见义勇为行为造成受助人损害的" && !excepted && true then some "见义勇为人员不承担民事责任" else none
theorem rule_4ca281ff9f8d_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4ca281ff9f8d_25 s c e stage).isSome = true ↔
    s = true ∧ c "因实施见义勇为行为造成受助人损害的" = true ∧ e = false := by
  simp [check_4ca281ff9f8d_25, and_assoc, apply_ite Option.isSome]
example : check_4ca281ff9f8d_25 true (fun _ => true) false 0 = some "见义勇为人员不承担民事责任" := rfl
example : check_4ca281ff9f8d_25 true (fun _ => false) false 0 = none := rfl
example : check_4ca281ff9f8d_25 true (fun _ => true) true 0 = none := rfl
example : check_4ca281ff9f8d_25 false (fun _ => true) false 1 = none := rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第十九条（节选）　非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动合同期限短于任期的，劳动合同期限自动延长至任期期满。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1e5dcf0eaa52_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动合同期限短于任期的" && !excepted && true then some "劳动合同期限自动延长至任期期满" else none
theorem rule_1e5dcf0eaa52_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1e5dcf0eaa52_19 s c e stage).isSome = true ↔
    s = true ∧ c "非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动合同期限短于任期的" = true ∧ e = false := by
  simp [check_1e5dcf0eaa52_19, and_assoc, apply_ite Option.isSome]
example : check_1e5dcf0eaa52_19 true (fun _ => true) false 0 = some "劳动合同期限自动延长至任期期满" := rfl
example : check_1e5dcf0eaa52_19 true (fun _ => false) false 0 = none := rfl
example : check_1e5dcf0eaa52_19 true (fun _ => true) true 0 = none := rfl
example : check_1e5dcf0eaa52_19 false (fun _ => true) false 1 = none := rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第十七条（节选）　依法招标的科研项目允许个人参加投标的，投标的个人视为投标人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cea0dbc5abea_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "依法招标的科研项目允许个人参加投标的" && !excepted && true then some "投标的个人视为投标人" else none
theorem rule_cea0dbc5abea_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cea0dbc5abea_17 s c e stage).isSome = true ↔
    s = true ∧ c "依法招标的科研项目允许个人参加投标的" = true ∧ e = false := by
  simp [check_cea0dbc5abea_17, and_assoc, apply_ite Option.isSome]
example : check_cea0dbc5abea_17 true (fun _ => true) false 0 = some "投标的个人视为投标人" := rfl
example : check_cea0dbc5abea_17 true (fun _ => false) false 0 = none := rfl
example : check_cea0dbc5abea_17 true (fun _ => true) true 0 = none := rfl
example : check_cea0dbc5abea_17 false (fun _ => true) false 1 = none := rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第五十五条（节选）　招标人全部或者部分使用非中标单位投标文件中的技术成果或者技术方案时，需征得其书面同意，并支付相应的费用。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cea0dbc5abea_55 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "招标人全部或者部分使用非中标单位投标文件中的技术成果或者技术方案时" && !excepted && (stage == 2) then some "需征得其书面同意，并支付相应的费用" else none
theorem rule_cea0dbc5abea_55 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cea0dbc5abea_55 s c e stage).isSome = true ↔
    s = true ∧ c "招标人全部或者部分使用非中标单位投标文件中的技术成果或者技术方案时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_cea0dbc5abea_55, and_assoc, apply_ite Option.isSome]
example : check_cea0dbc5abea_55 true (fun _ => true) false 2 = some "需征得其书面同意，并支付相应的费用" := rfl
example : check_cea0dbc5abea_55 true (fun _ => false) false 2 = none := rfl
example : check_cea0dbc5abea_55 true (fun _ => true) true 2 = none := rfl
example : check_cea0dbc5abea_55 true (fun _ => true) false 0 = none := rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第二十六条（节选）　中等专业学校和高等学校的毕业生到农村乡镇中小学任教的，在试用期间发给定级工资。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e0bc554e1d1d_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "中等专业学校和高等学校的毕业生到农村乡镇中小学任教的" && !excepted && true then some "在试用期间发给定级工资" else none
theorem rule_e0bc554e1d1d_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e0bc554e1d1d_26 s c e stage).isSome = true ↔
    s = true ∧ c "中等专业学校和高等学校的毕业生到农村乡镇中小学任教的" = true ∧ e = false := by
  simp [check_e0bc554e1d1d_26, and_assoc, apply_ite Option.isSome]
example : check_e0bc554e1d1d_26 true (fun _ => true) false 0 = some "在试用期间发给定级工资" := rfl
example : check_e0bc554e1d1d_26 true (fun _ => false) false 0 = none := rfl
example : check_e0bc554e1d1d_26 true (fun _ => true) true 0 = none := rfl
example : check_e0bc554e1d1d_26 false (fun _ => true) false 1 = none := rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第二十三条（节选）　特殊教育教师和手语翻译享受特殊教育津贴，从事残疾人特殊教育和手语翻译满二十年工龄退休的，其特殊教育津贴计入退休工资基数。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bed25dc007e5_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "特殊教育教师和手语翻译享受特殊教育津贴，从事残疾人特殊教育和手语翻译满二十年工龄退休的" && !excepted && true then some "其特殊教育津贴计入退休工资基数" else none
theorem rule_bed25dc007e5_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bed25dc007e5_23 s c e stage).isSome = true ↔
    s = true ∧ c "特殊教育教师和手语翻译享受特殊教育津贴，从事残疾人特殊教育和手语翻译满二十年工龄退休的" = true ∧ e = false := by
  simp [check_bed25dc007e5_23, and_assoc, apply_ite Option.isSome]
example : check_bed25dc007e5_23 true (fun _ => true) false 0 = some "其特殊教育津贴计入退休工资基数" := rfl
example : check_bed25dc007e5_23 true (fun _ => false) false 0 = none := rfl
example : check_bed25dc007e5_23 true (fun _ => true) true 0 = none := rfl
example : check_bed25dc007e5_23 false (fun _ => true) false 1 = none := rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第十三条（节选）　领取养殖证的单位和个人，无正当理由未从事养殖生产，或者放养量低于当地同类养殖水域平均放养量百分之六十的，视为荒芜。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_94e5dbdee1f6_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "领取养殖证的单位和个人，无正当理由未从事养殖生产，或者放养量低于当地同类养殖水域平均放养量百分之六十的" && !excepted && true then some "视为荒芜" else none
theorem rule_94e5dbdee1f6_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_94e5dbdee1f6_13 s c e stage).isSome = true ↔
    s = true ∧ c "领取养殖证的单位和个人，无正当理由未从事养殖生产，或者放养量低于当地同类养殖水域平均放养量百分之六十的" = true ∧ e = false := by
  simp [check_94e5dbdee1f6_13, and_assoc, apply_ite Option.isSome]
example : check_94e5dbdee1f6_13 true (fun _ => true) false 0 = some "视为荒芜" := rfl
example : check_94e5dbdee1f6_13 true (fun _ => false) false 0 = none := rfl
example : check_94e5dbdee1f6_13 true (fun _ => true) true 0 = none := rfl
example : check_94e5dbdee1f6_13 false (fun _ => true) false 1 = none := rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第三十九条（节选）　在道路两侧、隔离带或者立交桥、过街天桥悬挂、张贴广告和其他标语、图案的，不得遮挡交通信号,不得妨碍安全通行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d4eb0b0ee6bd_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在道路两侧、隔离带或者立交桥、过街天桥悬挂、张贴广告和其他标语、图案的" && !excepted && true then some "不得遮挡交通信号,不得妨碍安全通行" else none
theorem rule_d4eb0b0ee6bd_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d4eb0b0ee6bd_39 s c e stage).isSome = true ↔
    s = true ∧ c "在道路两侧、隔离带或者立交桥、过街天桥悬挂、张贴广告和其他标语、图案的" = true ∧ e = false := by
  simp [check_d4eb0b0ee6bd_39, and_assoc, apply_ite Option.isSome]
example : check_d4eb0b0ee6bd_39 true (fun _ => true) false 0 = some "不得遮挡交通信号,不得妨碍安全通行" := rfl
example : check_d4eb0b0ee6bd_39 true (fun _ => false) false 0 = none := rfl
example : check_d4eb0b0ee6bd_39 true (fun _ => true) true 0 = none := rfl
example : check_d4eb0b0ee6bd_39 false (fun _ => true) false 1 = none := rfl

/- 《陕西省实行宪法宣誓制度组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f5990c7d3c1a
原文节选
第三条（节选）　省、设区的市、县（市、区）人民代表大会选举或者决定任命的常务委员会主任、副主任、秘书长、委员，省长、副省长，市长、副市长，县长、副县长，区长、副区长，监察委员会主任，人民法院院长，以及人民代表大会专门委员会主任委员、副主任委员、委员等，在依照法定程序产生后，进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_53526cf54b87_3 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "省、设区的市、县（市、区）人民代表大会选举或者决定任命的常务委员会主任、副主任、秘书长、委员，省长、副省长，市长、副市长，县长、副县长，区长、副区长，监察委员会主任，人民法院院长，以及人民代表大会专门委员会主任委员、副主任委员、委员等，在依照法定程序产生后" && !excepted && (stage == 3) then some "进行宪法宣誓" else none
theorem rule_53526cf54b87_3 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_53526cf54b87_3 s c e stage).isSome = true ↔
    s = true ∧ c "省、设区的市、县（市、区）人民代表大会选举或者决定任命的常务委员会主任、副主任、秘书长、委员，省长、副省长，市长、副市长，县长、副县长，区长、副区长，监察委员会主任，人民法院院长，以及人民代表大会专门委员会主任委员、副主任委员、委员等，在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_53526cf54b87_3, and_assoc, apply_ite Option.isSome]
example : check_53526cf54b87_3 true (fun _ => true) false 3 = some "进行宪法宣誓" := rfl
example : check_53526cf54b87_3 true (fun _ => false) false 3 = none := rfl
example : check_53526cf54b87_3 true (fun _ => true) true 3 = none := rfl
example : check_53526cf54b87_3 true (fun _ => true) false 0 = none := rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第二十九条（节选）　总承包单位将专业工程分包给其他单位的，分包单位按照合同约定对其分包工程的质量和安全生产向总承包单位负责。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_942a65b11222_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "总承包单位将专业工程分包给其他单位的" && !excepted && true then some "分包单位按照合同约定对其分包工程的质量和安全生产向总承包单位负责" else none
theorem rule_942a65b11222_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_942a65b11222_29 s c e stage).isSome = true ↔
    s = true ∧ c "总承包单位将专业工程分包给其他单位的" = true ∧ e = false := by
  simp [check_942a65b11222_29, and_assoc, apply_ite Option.isSome]
example : check_942a65b11222_29 true (fun _ => true) false 0 = some "分包单位按照合同约定对其分包工程的质量和安全生产向总承包单位负责" := rfl
example : check_942a65b11222_29 true (fun _ => false) false 0 = none := rfl
example : check_942a65b11222_29 true (fun _ => true) true 0 = none := rfl
example : check_942a65b11222_29 false (fun _ => true) false 1 = none := rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第十四条（节选）　〔不列入选民名单人员〕患有精神病的村民，不能行使选举权的，经村民选举委员会确认，不列入选民名单。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9aa1d2537adf_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "〔不列入选民名单人员〕患有精神病的村民，不能行使选举权的" && !excepted && true then some "经村民选举委员会确认，不列入选民名单" else none
theorem rule_9aa1d2537adf_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9aa1d2537adf_14 s c e stage).isSome = true ↔
    s = true ∧ c "〔不列入选民名单人员〕患有精神病的村民，不能行使选举权的" = true ∧ e = false := by
  simp [check_9aa1d2537adf_14, and_assoc, apply_ite Option.isSome]
example : check_9aa1d2537adf_14 true (fun _ => true) false 0 = some "经村民选举委员会确认，不列入选民名单" := rfl
example : check_9aa1d2537adf_14 true (fun _ => false) false 0 = none := rfl
example : check_9aa1d2537adf_14 true (fun _ => true) true 0 = none := rfl
example : check_9aa1d2537adf_14 false (fun _ => true) false 1 = none := rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第四十八条（节选）　水行政主管部门或者其他依照本条例规定行使监督管理权的部门，不依法作出行政许可决定或者办理批准文件及其不履行监督管理职责，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本条例规定履行职责行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_882d21ad74e2_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "水行政主管部门或者其他依照本条例规定行使监督管理权的部门，不依法作出行政许可决定或者办理批准文件及其不履行监督管理职责，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本条例规定履行职责行为的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员依法给予处分" else none
theorem rule_882d21ad74e2_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_882d21ad74e2_48 s c e stage).isSome = true ↔
    s = true ∧ c "水行政主管部门或者其他依照本条例规定行使监督管理权的部门，不依法作出行政许可决定或者办理批准文件及其不履行监督管理职责，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本条例规定履行职责行为的" = true ∧ e = false := by
  simp [check_882d21ad74e2_48, and_assoc, apply_ite Option.isSome]
example : check_882d21ad74e2_48 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员依法给予处分" := rfl
example : check_882d21ad74e2_48 true (fun _ => false) false 0 = none := rfl
example : check_882d21ad74e2_48 true (fun _ => true) true 0 = none := rfl
example : check_882d21ad74e2_48 false (fun _ => true) false 1 = none := rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第二十五条（节选）　建设单位依法与物业服务人订立的前期物业服务合同约定的服务期限届满前，业主委员会或者物业管理委员会与新物业服务人签订的物业服务合同生效的，前期物业服务合同终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8fbd45f5ed53_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建设单位依法与物业服务人订立的前期物业服务合同约定的服务期限届满前，业主委员会或者物业管理委员会与新物业服务人签订的物业服务合同生效的" && !excepted && true then some "前期物业服务合同终止" else none
theorem rule_8fbd45f5ed53_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8fbd45f5ed53_25 s c e stage).isSome = true ↔
    s = true ∧ c "建设单位依法与物业服务人订立的前期物业服务合同约定的服务期限届满前，业主委员会或者物业管理委员会与新物业服务人签订的物业服务合同生效的" = true ∧ e = false := by
  simp [check_8fbd45f5ed53_25, and_assoc, apply_ite Option.isSome]
example : check_8fbd45f5ed53_25 true (fun _ => true) false 0 = some "前期物业服务合同终止" := rfl
example : check_8fbd45f5ed53_25 true (fun _ => false) false 0 = none := rfl
example : check_8fbd45f5ed53_25 true (fun _ => true) true 0 = none := rfl
example : check_8fbd45f5ed53_25 false (fun _ => true) false 1 = none := rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第五十三条（节选）　业主委员会讨论、决定物业服务管理公共事项，应当于会议召开三日前，以书面形式向社区居民委员会或者村民委员会通报会议议程，听取其意见和建议；
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8fbd45f5ed53_53 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "业主委员会讨论、决定物业服务管理公共事项，应当于会议召开三日前" && !excepted && (stage == 1) then some "以书面形式向社区居民委员会或者村民委员会通报会议议程，听取其意见和建议" else none
theorem rule_8fbd45f5ed53_53 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8fbd45f5ed53_53 s c e stage).isSome = true ↔
    s = true ∧ c "业主委员会讨论、决定物业服务管理公共事项，应当于会议召开三日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_8fbd45f5ed53_53, and_assoc, apply_ite Option.isSome]
example : check_8fbd45f5ed53_53 true (fun _ => true) false 1 = some "以书面形式向社区居民委员会或者村民委员会通报会议议程，听取其意见和建议" := rfl
example : check_8fbd45f5ed53_53 true (fun _ => false) false 1 = none := rfl
example : check_8fbd45f5ed53_53 true (fun _ => true) true 1 = none := rfl
example : check_8fbd45f5ed53_53 true (fun _ => true) false 0 = none := rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第二十六条（节选）　窃电后转售的，转售电价高于销售目录电价的，按照转售的价格计算；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4fd6db380f87_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "窃电后转售的，转售电价高于销售目录电价的" && !excepted && true then some "按照转售的价格计算" else none
theorem rule_4fd6db380f87_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4fd6db380f87_26 s c e stage).isSome = true ↔
    s = true ∧ c "窃电后转售的，转售电价高于销售目录电价的" = true ∧ e = false := by
  simp [check_4fd6db380f87_26, and_assoc, apply_ite Option.isSome]
example : check_4fd6db380f87_26 true (fun _ => true) false 0 = some "按照转售的价格计算" := rfl
example : check_4fd6db380f87_26 true (fun _ => false) false 0 = none := rfl
example : check_4fd6db380f87_26 true (fun _ => true) true 0 = none := rfl
example : check_4fd6db380f87_26 false (fun _ => true) false 1 = none := rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第六十一条（节选）　造成严重后果的，对负有责任的主管人员和其他直接责任人员依法给予行政处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cd25b39cb4e5_61 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "造成严重后果的" && !excepted && true then some "对负有责任的主管人员和其他直接责任人员依法给予行政处分" else none
theorem rule_cd25b39cb4e5_61 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cd25b39cb4e5_61 s c e stage).isSome = true ↔
    s = true ∧ c "造成严重后果的" = true ∧ e = false := by
  simp [check_cd25b39cb4e5_61, and_assoc, apply_ite Option.isSome]
example : check_cd25b39cb4e5_61 true (fun _ => true) false 0 = some "对负有责任的主管人员和其他直接责任人员依法给予行政处分" := rfl
example : check_cd25b39cb4e5_61 true (fun _ => false) false 0 = none := rfl
example : check_cd25b39cb4e5_61 true (fun _ => true) true 0 = none := rfl
example : check_cd25b39cb4e5_61 false (fun _ => true) false 1 = none := rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第三十一条（节选）　质量检验机构接受委托对送检样品进行质量检验时，其数据和结果只对送检样品负责，样品的代表性由委托方负责。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_de5a51cdc7f9_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "质量检验机构接受委托对送检样品进行质量检验时" && !excepted && (stage == 2) then some "其数据和结果只对送检样品负责，样品的代表性由委托方负责" else none
theorem rule_de5a51cdc7f9_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_de5a51cdc7f9_31 s c e stage).isSome = true ↔
    s = true ∧ c "质量检验机构接受委托对送检样品进行质量检验时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_de5a51cdc7f9_31, and_assoc, apply_ite Option.isSome]
example : check_de5a51cdc7f9_31 true (fun _ => true) false 2 = some "其数据和结果只对送检样品负责，样品的代表性由委托方负责" := rfl
example : check_de5a51cdc7f9_31 true (fun _ => false) false 2 = none := rfl
example : check_de5a51cdc7f9_31 true (fun _ => true) true 2 = none := rfl
example : check_de5a51cdc7f9_31 true (fun _ => true) false 0 = none := rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第三十九条（节选）　收件人或者其委托的代收人验视确认快件包装完好、重量相符的，予以签收。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1dd78c77459d_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "收件人或者其委托的代收人验视确认快件包装完好、重量相符的" && !excepted && true then some "予以签收" else none
theorem rule_1dd78c77459d_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1dd78c77459d_39 s c e stage).isSome = true ↔
    s = true ∧ c "收件人或者其委托的代收人验视确认快件包装完好、重量相符的" = true ∧ e = false := by
  simp [check_1dd78c77459d_39, and_assoc, apply_ite Option.isSome]
example : check_1dd78c77459d_39 true (fun _ => true) false 0 = some "予以签收" := rfl
example : check_1dd78c77459d_39 true (fun _ => false) false 0 = none := rfl
example : check_1dd78c77459d_39 true (fun _ => true) true 0 = none := rfl
example : check_1dd78c77459d_39 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
