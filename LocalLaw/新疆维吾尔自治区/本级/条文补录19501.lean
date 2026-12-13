import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第十三条（节选）　专业技术人员在继续教育周期内参加学历教育或者攻读学位的，可视为参加继续教育。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_57e0f1838940_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "专业技术人员在继续教育周期内参加学历教育或者攻读学位的" && !excepted && true then some "可视为参加继续教育" else none
theorem rule_57e0f1838940_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_57e0f1838940_13 s c e stage).isSome = true ↔
    s = true ∧ c "专业技术人员在继续教育周期内参加学历教育或者攻读学位的" = true ∧ e = false := by
  simp [check_57e0f1838940_13, and_assoc, apply_ite Option.isSome]
example : check_57e0f1838940_13 true (fun _ => true) false 0 = some "可视为参加继续教育" := rfl
example : check_57e0f1838940_13 true (fun _ => false) false 0 = none := rfl
example : check_57e0f1838940_13 true (fun _ => true) true 0 = none := rfl
example : check_57e0f1838940_13 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第十四条（节选）　专业技术人员完成继续教育学习后，凭学时证明向其所在单位或者代理其人事档案的人才服务机构办理继续教育学时登记。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_57e0f1838940_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "专业技术人员完成继续教育学习后" && !excepted && (stage == 3) then some "凭学时证明向其所在单位或者代理其人事档案的人才服务机构办理继续教育学时登记" else none
theorem rule_57e0f1838940_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_57e0f1838940_14 s c e stage).isSome = true ↔
    s = true ∧ c "专业技术人员完成继续教育学习后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_57e0f1838940_14, and_assoc, apply_ite Option.isSome]
example : check_57e0f1838940_14 true (fun _ => true) false 3 = some "凭学时证明向其所在单位或者代理其人事档案的人才服务机构办理继续教育学时登记" := rfl
example : check_57e0f1838940_14 true (fun _ => false) false 3 = none := rfl
example : check_57e0f1838940_14 true (fun _ => true) true 3 = none := rfl
example : check_57e0f1838940_14 true (fun _ => true) false 0 = none := rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第五条（节选）　对举报属实和协助查处违反产品质量法律、法规行为有功的，给予奖励并为其保密。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8cdc854803cc_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对举报属实和协助查处违反产品质量法律、法规行为有功的" && !excepted && true then some "给予奖励并为其保密" else none
theorem rule_8cdc854803cc_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8cdc854803cc_5 s c e stage).isSome = true ↔
    s = true ∧ c "对举报属实和协助查处违反产品质量法律、法规行为有功的" = true ∧ e = false := by
  simp [check_8cdc854803cc_5, and_assoc, apply_ite Option.isSome]
example : check_8cdc854803cc_5 true (fun _ => true) false 0 = some "给予奖励并为其保密" := rfl
example : check_8cdc854803cc_5 true (fun _ => false) false 0 = none := rfl
example : check_8cdc854803cc_5 true (fun _ => true) true 0 = none := rfl
example : check_8cdc854803cc_5 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71d00c1f6265
原文节选
第六条（节选）　地区人大工作委员会举行会议时，根据会议议题和需要，地区行政公署及其有关部门、地区中级人民法院、人民检察院地区分院的负责人列席；
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_949dfec127d7_6 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "地区人大工作委员会举行会议时" && !excepted && (stage == 2) then some "根据会议议题和需要，地区行政公署及其有关部门、地区中级人民法院、人民检察院地区分院的负责人列席" else none
theorem rule_949dfec127d7_6 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_949dfec127d7_6 s c e stage).isSome = true ↔
    s = true ∧ c "地区人大工作委员会举行会议时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_949dfec127d7_6, and_assoc, apply_ite Option.isSome]
example : check_949dfec127d7_6 true (fun _ => true) false 2 = some "根据会议议题和需要，地区行政公署及其有关部门、地区中级人民法院、人民检察院地区分院的负责人列席" := rfl
example : check_949dfec127d7_6 true (fun _ => false) false 2 = none := rfl
example : check_949dfec127d7_6 true (fun _ => true) true 2 = none := rfl
example : check_949dfec127d7_6 true (fun _ => true) false 0 = none := rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第四十五条（节选）　如表决器系统在使用中发生故障，或者常务委员会组成人员通过网络视频方式出席会议的，采用举手方式或者其他方式表决。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f9fdba8a2601_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "如表决器系统在使用中发生故障，或者常务委员会组成人员通过网络视频方式出席会议的" && !excepted && true then some "采用举手方式或者其他方式表决" else none
theorem rule_f9fdba8a2601_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f9fdba8a2601_45 s c e stage).isSome = true ↔
    s = true ∧ c "如表决器系统在使用中发生故障，或者常务委员会组成人员通过网络视频方式出席会议的" = true ∧ e = false := by
  simp [check_f9fdba8a2601_45, and_assoc, apply_ite Option.isSome]
example : check_f9fdba8a2601_45 true (fun _ => true) false 0 = some "采用举手方式或者其他方式表决" := rfl
example : check_f9fdba8a2601_45 true (fun _ => false) false 0 = none := rfl
example : check_f9fdba8a2601_45 true (fun _ => true) true 0 = none := rfl
example : check_f9fdba8a2601_45 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第四十七条（节选）　自治区人民代表大会常务委员会组成人员、专门委员会组成人员，辞去自治区人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f8fbae7d799a_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "自治区人民代表大会常务委员会组成人员、专门委员会组成人员，辞去自治区人民代表大会代表职务的请求被接受的" && !excepted && true then some "其常务委员会组成人员、专门委员会组成人员的职务相应终止" else none
theorem rule_f8fbae7d799a_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f8fbae7d799a_47 s c e stage).isSome = true ↔
    s = true ∧ c "自治区人民代表大会常务委员会组成人员、专门委员会组成人员，辞去自治区人民代表大会代表职务的请求被接受的" = true ∧ e = false := by
  simp [check_f8fbae7d799a_47, and_assoc, apply_ite Option.isSome]
example : check_f8fbae7d799a_47 true (fun _ => true) false 0 = some "其常务委员会组成人员、专门委员会组成人员的职务相应终止" := rfl
example : check_f8fbae7d799a_47 true (fun _ => false) false 0 = none := rfl
example : check_f8fbae7d799a_47 true (fun _ => true) true 0 = none := rfl
example : check_f8fbae7d799a_47 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第八条（节选）　未领取正式号牌的拖拉机、联合收割机，确需行驶时，机主应向当地农业机械监督管理机构申领临时号牌，并按指定路线行驶。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b1ab13f06661_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "未领取正式号牌的拖拉机、联合收割机，确需行驶时" && !excepted && (stage == 2) then some "机主应向当地农业机械监督管理机构申领临时号牌，并按指定路线行驶" else none
theorem rule_b1ab13f06661_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b1ab13f06661_8 s c e stage).isSome = true ↔
    s = true ∧ c "未领取正式号牌的拖拉机、联合收割机，确需行驶时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_b1ab13f06661_8, and_assoc, apply_ite Option.isSome]
example : check_b1ab13f06661_8 true (fun _ => true) false 2 = some "机主应向当地农业机械监督管理机构申领临时号牌，并按指定路线行驶" := rfl
example : check_b1ab13f06661_8 true (fun _ => false) false 2 = none := rfl
example : check_b1ab13f06661_8 true (fun _ => true) true 2 = none := rfl
example : check_b1ab13f06661_8 true (fun _ => true) false 0 = none := rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第二十六条（节选）　对选民登记后迁出原选区的，列入新迁入的选区的选民名单；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2661f2031802_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对选民登记后迁出原选区的" && !excepted && true then some "列入新迁入的选区的选民名单" else none
theorem rule_2661f2031802_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2661f2031802_26 s c e stage).isSome = true ↔
    s = true ∧ c "对选民登记后迁出原选区的" = true ∧ e = false := by
  simp [check_2661f2031802_26, and_assoc, apply_ite Option.isSome]
example : check_2661f2031802_26 true (fun _ => true) false 0 = some "列入新迁入的选区的选民名单" := rfl
example : check_2661f2031802_26 true (fun _ => false) false 0 = none := rfl
example : check_2661f2031802_26 true (fun _ => true) true 0 = none := rfl
example : check_2661f2031802_26 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第三十四条（节选）　县级以上人民政府及其有关部门在制定政策、审批或者核准投资项目、开发利用资源、安排财政支出时，不得违反发展规划的限制性、禁止性规定。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5d7268523e8a_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民政府及其有关部门在制定政策、审批或者核准投资项目、开发利用资源、安排财政支出时" && !excepted && (stage == 2) then some "不得违反发展规划的限制性、禁止性规定" else none
theorem rule_5d7268523e8a_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5d7268523e8a_34 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民政府及其有关部门在制定政策、审批或者核准投资项目、开发利用资源、安排财政支出时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_5d7268523e8a_34, and_assoc, apply_ite Option.isSome]
example : check_5d7268523e8a_34 true (fun _ => true) false 2 = some "不得违反发展规划的限制性、禁止性规定" := rfl
example : check_5d7268523e8a_34 true (fun _ => false) false 2 = none := rfl
example : check_5d7268523e8a_34 true (fun _ => true) true 2 = none := rfl
example : check_5d7268523e8a_34 true (fun _ => true) false 0 = none := rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第二十七条（节选）　审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查，依照本条例有关规定启动审查程序。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b10fe4d451d5_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的" && !excepted && true then some "经备案审查工作机构研究，认为确有必要重新审查，依照本条例有关规定启动审查程序" else none
theorem rule_b10fe4d451d5_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b10fe4d451d5_27 s c e stage).isSome = true ↔
    s = true ∧ c "审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的" = true ∧ e = false := by
  simp [check_b10fe4d451d5_27, and_assoc, apply_ite Option.isSome]
example : check_b10fe4d451d5_27 true (fun _ => true) false 0 = some "经备案审查工作机构研究，认为确有必要重新审查，依照本条例有关规定启动审查程序" := rfl
example : check_b10fe4d451d5_27 true (fun _ => false) false 0 = none := rfl
example : check_b10fe4d451d5_27 true (fun _ => true) true 0 = none := rfl
example : check_b10fe4d451d5_27 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第三十一条（节选）　制定机关根据审查意见提出修改、废止规范性文件的书面处理计划或者处理意见的，审查中止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b10fe4d451d5_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "制定机关根据审查意见提出修改、废止规范性文件的书面处理计划或者处理意见的" && !excepted && true then some "审查中止" else none
theorem rule_b10fe4d451d5_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b10fe4d451d5_31 s c e stage).isSome = true ↔
    s = true ∧ c "制定机关根据审查意见提出修改、废止规范性文件的书面处理计划或者处理意见的" = true ∧ e = false := by
  simp [check_b10fe4d451d5_31, and_assoc, apply_ite Option.isSome]
example : check_b10fe4d451d5_31 true (fun _ => true) false 0 = some "审查中止" := rfl
example : check_b10fe4d451d5_31 true (fun _ => false) false 0 = none := rfl
example : check_b10fe4d451d5_31 true (fun _ => true) true 0 = none := rfl
example : check_b10fe4d451d5_31 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第十三条（节选）　同一建筑物有两个以上所有权人区分占有的，按照区分所有权人专有的房屋套内面积与区分所有权人共有的套外共用部分分摊面积之和登记房屋权属面积。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9305dbd0e8f0_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "同一建筑物有两个以上所有权人区分占有的" && !excepted && true then some "按照区分所有权人专有的房屋套内面积与区分所有权人共有的套外共用部分分摊面积之和登记房屋权属面积" else none
theorem rule_9305dbd0e8f0_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9305dbd0e8f0_13 s c e stage).isSome = true ↔
    s = true ∧ c "同一建筑物有两个以上所有权人区分占有的" = true ∧ e = false := by
  simp [check_9305dbd0e8f0_13, and_assoc, apply_ite Option.isSome]
example : check_9305dbd0e8f0_13 true (fun _ => true) false 0 = some "按照区分所有权人专有的房屋套内面积与区分所有权人共有的套外共用部分分摊面积之和登记房屋权属面积" := rfl
example : check_9305dbd0e8f0_13 true (fun _ => false) false 0 = none := rfl
example : check_9305dbd0e8f0_13 true (fun _ => true) true 0 = none := rfl
example : check_9305dbd0e8f0_13 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第三十一条（节选）　发生前款所列事故或者事件时，宗教活动场所应当立即报告所在地县级人民政府宗教事务部门和公安机关。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bffa01816302_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "发生前款所列事故或者事件时" && !excepted && (stage == 2) then some "宗教活动场所应当立即报告所在地县级人民政府宗教事务部门和公安机关" else none
theorem rule_bffa01816302_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bffa01816302_31 s c e stage).isSome = true ↔
    s = true ∧ c "发生前款所列事故或者事件时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_bffa01816302_31, and_assoc, apply_ite Option.isSome]
example : check_bffa01816302_31 true (fun _ => true) false 2 = some "宗教活动场所应当立即报告所在地县级人民政府宗教事务部门和公安机关" := rfl
example : check_bffa01816302_31 true (fun _ => false) false 2 = none := rfl
example : check_bffa01816302_31 true (fun _ => true) true 2 = none := rfl
example : check_bffa01816302_31 true (fun _ => true) false 0 = none := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第二十九条（节选）　政府设立的研究开发机构、高等院校转化科技成果所获得的收入全部留归本单位，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后，主要用于科学技术研究开发与成果转化、科技人才培养与引进、知识产权保护等工作。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_949a73e321a1_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "政府设立的研究开发机构、高等院校转化科技成果所获得的收入全部留归本单位，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后" && !excepted && (stage == 3) then some "主要用于科学技术研究开发与成果转化、科技人才培养与引进、知识产权保护等工作" else none
theorem rule_949a73e321a1_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_949a73e321a1_29 s c e stage).isSome = true ↔
    s = true ∧ c "政府设立的研究开发机构、高等院校转化科技成果所获得的收入全部留归本单位，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_949a73e321a1_29, and_assoc, apply_ite Option.isSome]
example : check_949a73e321a1_29 true (fun _ => true) false 3 = some "主要用于科学技术研究开发与成果转化、科技人才培养与引进、知识产权保护等工作" := rfl
example : check_949a73e321a1_29 true (fun _ => false) false 3 = none := rfl
example : check_949a73e321a1_29 true (fun _ => true) true 3 = none := rfl
example : check_949a73e321a1_29 true (fun _ => true) false 0 = none := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第三十条（节选）　承包期内，承包方家庭分户的，应当按照公平公正的原则，由家庭成员就土地承包经营权分割达成协议，发包方应当尊重其协议，重新与分户后的承包方分别签订承包合同，并按照国家规定办理土地承包经营权证书。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1a0bd231b1a7_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "承包期内，承包方家庭分户的" && !excepted && true then some "应当按照公平公正的原则，由家庭成员就土地承包经营权分割达成协议，发包方应当尊重其协议，重新与分户后的承包方分别签订承包合同，并按照国家规定办理土地承包经营权证书" else none
theorem rule_1a0bd231b1a7_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1a0bd231b1a7_30 s c e stage).isSome = true ↔
    s = true ∧ c "承包期内，承包方家庭分户的" = true ∧ e = false := by
  simp [check_1a0bd231b1a7_30, and_assoc, apply_ite Option.isSome]
example : check_1a0bd231b1a7_30 true (fun _ => true) false 0 = some "应当按照公平公正的原则，由家庭成员就土地承包经营权分割达成协议，发包方应当尊重其协议，重新与分户后的承包方分别签订承包合同，并按照国家规定办理土地承包经营权证书" := rfl
example : check_1a0bd231b1a7_30 true (fun _ => false) false 0 = none := rfl
example : check_1a0bd231b1a7_30 true (fun _ => true) true 0 = none := rfl
example : check_1a0bd231b1a7_30 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第五十八条（节选）　质询案未作答复前，提出质询案的常务委员会组成人员要求撤回的，经主任会议决定对该质询案的审议即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6b08f83b555a_58 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "质询案未作答复前，提出质询案的常务委员会组成人员要求撤回的" && !excepted && true then some "经主任会议决定对该质询案的审议即行终止" else none
theorem rule_6b08f83b555a_58 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6b08f83b555a_58 s c e stage).isSome = true ↔
    s = true ∧ c "质询案未作答复前，提出质询案的常务委员会组成人员要求撤回的" = true ∧ e = false := by
  simp [check_6b08f83b555a_58, and_assoc, apply_ite Option.isSome]
example : check_6b08f83b555a_58 true (fun _ => true) false 0 = some "经主任会议决定对该质询案的审议即行终止" := rfl
example : check_6b08f83b555a_58 true (fun _ => false) false 0 = none := rfl
example : check_6b08f83b555a_58 true (fun _ => true) true 0 = none := rfl
example : check_6b08f83b555a_58 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第二十九条（节选）　对外国国家、组织或者个人危害我国主权、安全、发展利益的，执行国家制定的反制措施。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3eae60db6476_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对外国国家、组织或者个人危害我国主权、安全、发展利益的" && !excepted && true then some "执行国家制定的反制措施" else none
theorem rule_3eae60db6476_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3eae60db6476_29 s c e stage).isSome = true ↔
    s = true ∧ c "对外国国家、组织或者个人危害我国主权、安全、发展利益的" = true ∧ e = false := by
  simp [check_3eae60db6476_29, and_assoc, apply_ite Option.isSome]
example : check_3eae60db6476_29 true (fun _ => true) false 0 = some "执行国家制定的反制措施" := rfl
example : check_3eae60db6476_29 true (fun _ => false) false 0 = none := rfl
example : check_3eae60db6476_29 true (fun _ => true) true 0 = none := rfl
example : check_3eae60db6476_29 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第五十二条（节选）　对未依法实施土地征收、违法用地情节严重，或者严重侵害被征地农民利益的，暂停办理该地区新增建设用地手续。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_07312b78c923_52 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对未依法实施土地征收、违法用地情节严重，或者严重侵害被征地农民利益的" && !excepted && true then some "暂停办理该地区新增建设用地手续" else none
theorem rule_07312b78c923_52 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_07312b78c923_52 s c e stage).isSome = true ↔
    s = true ∧ c "对未依法实施土地征收、违法用地情节严重，或者严重侵害被征地农民利益的" = true ∧ e = false := by
  simp [check_07312b78c923_52, and_assoc, apply_ite Option.isSome]
example : check_07312b78c923_52 true (fun _ => true) false 0 = some "暂停办理该地区新增建设用地手续" := rfl
example : check_07312b78c923_52 true (fun _ => false) false 0 = none := rfl
example : check_07312b78c923_52 true (fun _ => true) true 0 = none := rfl
example : check_07312b78c923_52 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第十一条（节选）　对归侨、侨眷投资兴办的企业和为帮助贫困归侨、侨眷脱贫兴办的企业以及归侨、侨眷依法投资开发荒山、荒地、荒滩、荒涂的，各级人民政府在法律、行政法规规定的权限范围内制定有关优惠政策予以扶持。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cd8a871ed4fa_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对归侨、侨眷投资兴办的企业和为帮助贫困归侨、侨眷脱贫兴办的企业以及归侨、侨眷依法投资开发荒山、荒地、荒滩、荒涂的" && !excepted && true then some "各级人民政府在法律、行政法规规定的权限范围内制定有关优惠政策予以扶持" else none
theorem rule_cd8a871ed4fa_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cd8a871ed4fa_11 s c e stage).isSome = true ↔
    s = true ∧ c "对归侨、侨眷投资兴办的企业和为帮助贫困归侨、侨眷脱贫兴办的企业以及归侨、侨眷依法投资开发荒山、荒地、荒滩、荒涂的" = true ∧ e = false := by
  simp [check_cd8a871ed4fa_11, and_assoc, apply_ite Option.isSome]
example : check_cd8a871ed4fa_11 true (fun _ => true) false 0 = some "各级人民政府在法律、行政法规规定的权限范围内制定有关优惠政策予以扶持" := rfl
example : check_cd8a871ed4fa_11 true (fun _ => false) false 0 = none := rfl
example : check_cd8a871ed4fa_11 true (fun _ => true) true 0 = none := rfl
example : check_cd8a871ed4fa_11 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第十五条（节选）　村民选举委员会成员被确定为村民委员会成员候选人的，其职务自行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_dbf913d3f972_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "村民选举委员会成员被确定为村民委员会成员候选人的" && !excepted && true then some "其职务自行终止" else none
theorem rule_dbf913d3f972_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_dbf913d3f972_15 s c e stage).isSome = true ↔
    s = true ∧ c "村民选举委员会成员被确定为村民委员会成员候选人的" = true ∧ e = false := by
  simp [check_dbf913d3f972_15, and_assoc, apply_ite Option.isSome]
example : check_dbf913d3f972_15 true (fun _ => true) false 0 = some "其职务自行终止" := rfl
example : check_dbf913d3f972_15 true (fun _ => false) false 0 = none := rfl
example : check_dbf913d3f972_15 true (fun _ => true) true 0 = none := rfl
example : check_dbf913d3f972_15 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第三十五条（节选）　选出的村民委员会成员之间有夫妻、父母子女、兄弟姐妹等近亲属关系的，只确定职务最高的一人的职务；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_dbf913d3f972_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "选出的村民委员会成员之间有夫妻、父母子女、兄弟姐妹等近亲属关系的" && !excepted && true then some "只确定职务最高的一人的职务" else none
theorem rule_dbf913d3f972_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_dbf913d3f972_35 s c e stage).isSome = true ↔
    s = true ∧ c "选出的村民委员会成员之间有夫妻、父母子女、兄弟姐妹等近亲属关系的" = true ∧ e = false := by
  simp [check_dbf913d3f972_35, and_assoc, apply_ite Option.isSome]
example : check_dbf913d3f972_35 true (fun _ => true) false 0 = some "只确定职务最高的一人的职务" := rfl
example : check_dbf913d3f972_35 true (fun _ => false) false 0 = none := rfl
example : check_dbf913d3f972_35 true (fun _ => true) true 0 = none := rfl
example : check_dbf913d3f972_35 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第十九条（节选）　流动人口新居住地住址和原居住地住址在同一县级行政区域的，居住时间累计计算；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d4995dd07292_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "流动人口新居住地住址和原居住地住址在同一县级行政区域的" && !excepted && true then some "居住时间累计计算" else none
theorem rule_d4995dd07292_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d4995dd07292_19 s c e stage).isSome = true ↔
    s = true ∧ c "流动人口新居住地住址和原居住地住址在同一县级行政区域的" = true ∧ e = false := by
  simp [check_d4995dd07292_19, and_assoc, apply_ite Option.isSome]
example : check_d4995dd07292_19 true (fun _ => true) false 0 = some "居住时间累计计算" := rfl
example : check_d4995dd07292_19 true (fun _ => false) false 0 = none := rfl
example : check_d4995dd07292_19 true (fun _ => true) true 0 = none := rfl
example : check_d4995dd07292_19 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第十四条（节选）　依照法律、法规及本条例规定，应当提交职工代表大会审议通过、决定的事项而未提交的，企业事业单位、社会组织就此事项作出的决定无效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f5bd4de48afe_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "依照法律、法规及本条例规定，应当提交职工代表大会审议通过、决定的事项而未提交的" && !excepted && true then some "企业事业单位、社会组织就此事项作出的决定无效" else none
theorem rule_f5bd4de48afe_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f5bd4de48afe_14 s c e stage).isSome = true ↔
    s = true ∧ c "依照法律、法规及本条例规定，应当提交职工代表大会审议通过、决定的事项而未提交的" = true ∧ e = false := by
  simp [check_f5bd4de48afe_14, and_assoc, apply_ite Option.isSome]
example : check_f5bd4de48afe_14 true (fun _ => true) false 0 = some "企业事业单位、社会组织就此事项作出的决定无效" := rfl
example : check_f5bd4de48afe_14 true (fun _ => false) false 0 = none := rfl
example : check_f5bd4de48afe_14 true (fun _ => true) true 0 = none := rfl
example : check_f5bd4de48afe_14 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第二十九条（节选）　辅警牺牲被依法评定为烈士的，其遗属依照烈士褒扬有关法律、法规享受相关抚恤待遇；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9287342dd5f6_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "辅警牺牲被依法评定为烈士的" && !excepted && true then some "其遗属依照烈士褒扬有关法律、法规享受相关抚恤待遇" else none
theorem rule_9287342dd5f6_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9287342dd5f6_29 s c e stage).isSome = true ↔
    s = true ∧ c "辅警牺牲被依法评定为烈士的" = true ∧ e = false := by
  simp [check_9287342dd5f6_29, and_assoc, apply_ite Option.isSome]
example : check_9287342dd5f6_29 true (fun _ => true) false 0 = some "其遗属依照烈士褒扬有关法律、法规享受相关抚恤待遇" := rfl
example : check_9287342dd5f6_29 true (fun _ => false) false 0 = none := rfl
example : check_9287342dd5f6_29 true (fun _ => true) true 0 = none := rfl
example : check_9287342dd5f6_29 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第三十五条（节选）　集体合同期满或者集体协商双方约定的终止条件出现时，集体合同即行终止。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_505ecf508649_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "集体合同期满或者集体协商双方约定的终止条件出现时" && !excepted && (stage == 2) then some "集体合同即行终止" else none
theorem rule_505ecf508649_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_505ecf508649_35 s c e stage).isSome = true ↔
    s = true ∧ c "集体合同期满或者集体协商双方约定的终止条件出现时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_505ecf508649_35, and_assoc, apply_ite Option.isSome]
example : check_505ecf508649_35 true (fun _ => true) false 2 = some "集体合同即行终止" := rfl
example : check_505ecf508649_35 true (fun _ => false) false 2 = none := rfl
example : check_505ecf508649_35 true (fun _ => true) true 2 = none := rfl
example : check_505ecf508649_35 true (fun _ => true) false 0 = none := rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第二十二条（节选）　开发区区域内使用国有未利用地开发建设、引进产业项目的，可享受国家和自治区的相关优惠政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8dbf4e1cf7ea_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "开发区区域内使用国有未利用地开发建设、引进产业项目的" && !excepted && true then some "可享受国家和自治区的相关优惠政策" else none
theorem rule_8dbf4e1cf7ea_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8dbf4e1cf7ea_22 s c e stage).isSome = true ↔
    s = true ∧ c "开发区区域内使用国有未利用地开发建设、引进产业项目的" = true ∧ e = false := by
  simp [check_8dbf4e1cf7ea_22, and_assoc, apply_ite Option.isSome]
example : check_8dbf4e1cf7ea_22 true (fun _ => true) false 0 = some "可享受国家和自治区的相关优惠政策" := rfl
example : check_8dbf4e1cf7ea_22 true (fun _ => false) false 0 = none := rfl
example : check_8dbf4e1cf7ea_22 true (fun _ => true) true 0 = none := rfl
example : check_8dbf4e1cf7ea_22 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
