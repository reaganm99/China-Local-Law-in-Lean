import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第二十一条（节选）　常务委员会举行会议时，省人民政府、省监察委员会、省高级人民法院、省人民检察院的负责人，常务委员会副秘书长，省人大各专门委员会组成人员，常务委员会办公厅、工作委员会的负责人，设区的市、各自治州人大常务委员会主任或者副主任列席会议。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_07c7abefa00e_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会举行会议时" && !excepted && (stage == 2) then some "省人民政府、省监察委员会、省高级人民法院、省人民检察院的负责人，常务委员会副秘书长，省人大各专门委员会组成人员，常务委员会办公厅、工作委员会的负责人，设区的市、各自治州人大常务委员会主任或者副主任列席会议" else none
theorem rule_07c7abefa00e_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_07c7abefa00e_21 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会举行会议时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_07c7abefa00e_21, and_assoc, apply_ite Option.isSome]
example : check_07c7abefa00e_21 true (fun _ => true) false 2 = some "省人民政府、省监察委员会、省高级人民法院、省人民检察院的负责人，常务委员会副秘书长，省人大各专门委员会组成人员，常务委员会办公厅、工作委员会的负责人，设区的市、各自治州人大常务委员会主任或者副主任列席会议" := rfl
example : check_07c7abefa00e_21 true (fun _ => false) false 2 = none := rfl
example : check_07c7abefa00e_21 true (fun _ => true) true 2 = none := rfl
example : check_07c7abefa00e_21 true (fun _ => true) false 0 = none := rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第二十九条（节选）　常务委员会会议闭会期间，在紧急情况下，主任会议受理并决定是否许可司法机关对省人民代表大会代表的拘留、逮捕或者刑事审判以及法律规定的其他限制人身自由措施的报告，并向常务委员会会议报告。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_07c7abefa00e_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会会议闭会期间" && !excepted && (stage == 2) then some "在紧急情况下，主任会议受理并决定是否许可司法机关对省人民代表大会代表的拘留、逮捕或者刑事审判以及法律规定的其他限制人身自由措施的报告，并向常务委员会会议报告" else none
theorem rule_07c7abefa00e_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_07c7abefa00e_29 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会会议闭会期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_07c7abefa00e_29, and_assoc, apply_ite Option.isSome]
example : check_07c7abefa00e_29 true (fun _ => true) false 2 = some "在紧急情况下，主任会议受理并决定是否许可司法机关对省人民代表大会代表的拘留、逮捕或者刑事审判以及法律规定的其他限制人身自由措施的报告，并向常务委员会会议报告" := rfl
example : check_07c7abefa00e_29 true (fun _ => false) false 2 = none := rfl
example : check_07c7abefa00e_29 true (fun _ => true) true 2 = none := rfl
example : check_07c7abefa00e_29 true (fun _ => true) false 0 = none := rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第二十三条（节选）　列入常务委员会会议议程的议案和报告，应当在常务委员会会议举行的三十日前，由提案人及报告工作的机关送交常务委员会办公厅。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e2000a668a9f_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "列入常务委员会会议议程的议案和报告，应当在常务委员会会议举行的三十日前" && !excepted && (stage == 1) then some "由提案人及报告工作的机关送交常务委员会办公厅" else none
theorem rule_e2000a668a9f_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e2000a668a9f_23 s c e stage).isSome = true ↔
    s = true ∧ c "列入常务委员会会议议程的议案和报告，应当在常务委员会会议举行的三十日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_e2000a668a9f_23, and_assoc, apply_ite Option.isSome]
example : check_e2000a668a9f_23 true (fun _ => true) false 1 = some "由提案人及报告工作的机关送交常务委员会办公厅" := rfl
example : check_e2000a668a9f_23 true (fun _ => false) false 1 = none := rfl
example : check_e2000a668a9f_23 true (fun _ => true) true 1 = none := rfl
example : check_e2000a668a9f_23 true (fun _ => true) false 0 = none := rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第三十一条（节选）　代表联名提出的议案，经主席团决定不列入本次会议议程的，交有关的专门委员会在省人民代表大会闭会后审议。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b84ce2eb02a2_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "代表联名提出的议案，经主席团决定不列入本次会议议程的" && !excepted && true then some "交有关的专门委员会在省人民代表大会闭会后审议" else none
theorem rule_b84ce2eb02a2_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b84ce2eb02a2_31 s c e stage).isSome = true ↔
    s = true ∧ c "代表联名提出的议案，经主席团决定不列入本次会议议程的" = true ∧ e = false := by
  simp [check_b84ce2eb02a2_31, and_assoc, apply_ite Option.isSome]
example : check_b84ce2eb02a2_31 true (fun _ => true) false 0 = some "交有关的专门委员会在省人民代表大会闭会后审议" := rfl
example : check_b84ce2eb02a2_31 true (fun _ => false) false 0 = none := rfl
example : check_b84ce2eb02a2_31 true (fun _ => true) true 0 = none := rfl
example : check_b84ce2eb02a2_31 false (fun _ => true) false 1 = none := rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第五十五条（节选）　在受质询机关答复前，提案人要求撤回质询案的，经主席团决定，质询即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b84ce2eb02a2_55 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在受质询机关答复前，提案人要求撤回质询案的" && !excepted && true then some "经主席团决定，质询即行终止" else none
theorem rule_b84ce2eb02a2_55 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b84ce2eb02a2_55 s c e stage).isSome = true ↔
    s = true ∧ c "在受质询机关答复前，提案人要求撤回质询案的" = true ∧ e = false := by
  simp [check_b84ce2eb02a2_55, and_assoc, apply_ite Option.isSome]
example : check_b84ce2eb02a2_55 true (fun _ => true) false 0 = some "经主席团决定，质询即行终止" := rfl
example : check_b84ce2eb02a2_55 true (fun _ => false) false 0 = none := rfl
example : check_b84ce2eb02a2_55 true (fun _ => true) true 0 = none := rfl
example : check_b84ce2eb02a2_55 false (fun _ => true) false 1 = none := rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第十七条（节选）　职工方协商代表在协商期间劳动合同期满的，劳动合同期限自动延长至完成协商之日。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2e4dd505878b_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "职工方协商代表在协商期间劳动合同期满的" && !excepted && true then some "劳动合同期限自动延长至完成协商之日" else none
theorem rule_2e4dd505878b_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2e4dd505878b_17 s c e stage).isSome = true ↔
    s = true ∧ c "职工方协商代表在协商期间劳动合同期满的" = true ∧ e = false := by
  simp [check_2e4dd505878b_17, and_assoc, apply_ite Option.isSome]
example : check_2e4dd505878b_17 true (fun _ => true) false 0 = some "劳动合同期限自动延长至完成协商之日" := rfl
example : check_2e4dd505878b_17 true (fun _ => false) false 0 = none := rfl
example : check_2e4dd505878b_17 true (fun _ => true) true 0 = none := rfl
example : check_2e4dd505878b_17 false (fun _ => true) false 1 = none := rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第三十八条（节选）　职工董事、职工监事任职期间，尚未履行的劳动合同期限短于任期的，经征得本人同意，劳动合同期限自动延长至任期期满。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_33061315807e_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "职工董事、职工监事任职期间，尚未履行的劳动合同期限短于任期的" && !excepted && true then some "经征得本人同意，劳动合同期限自动延长至任期期满" else none
theorem rule_33061315807e_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_33061315807e_38 s c e stage).isSome = true ↔
    s = true ∧ c "职工董事、职工监事任职期间，尚未履行的劳动合同期限短于任期的" = true ∧ e = false := by
  simp [check_33061315807e_38, and_assoc, apply_ite Option.isSome]
example : check_33061315807e_38 true (fun _ => true) false 0 = some "经征得本人同意，劳动合同期限自动延长至任期期满" := rfl
example : check_33061315807e_38 true (fun _ => false) false 0 = none := rfl
example : check_33061315807e_38 true (fun _ => true) true 0 = none := rfl
example : check_33061315807e_38 false (fun _ => true) false 1 = none := rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第三十二条（节选）　政府设立的高等院校、研究开发机构、国有企业在科技成果转化中，通过技术交易市场挂牌交易、拍卖等方式确定科技成果价格的，或者通过协议定价并在本单位以及技术交易市场公示拟交易价格的，单位负责人履行勤勉尽责义务、未非法牟利的，不因科技成果转化后续价值的变化承担决策责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ea0b539ec18d_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "政府设立的高等院校、研究开发机构、国有企业在科技成果转化中，通过技术交易市场挂牌交易、拍卖等方式确定科技成果价格的，或者通过协议定价并在本单位以及技术交易市场公示拟交易价格的，单位负责人履行勤勉尽责义务、未非法牟利的" && !excepted && true then some "不因科技成果转化后续价值的变化承担决策责任" else none
theorem rule_ea0b539ec18d_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ea0b539ec18d_32 s c e stage).isSome = true ↔
    s = true ∧ c "政府设立的高等院校、研究开发机构、国有企业在科技成果转化中，通过技术交易市场挂牌交易、拍卖等方式确定科技成果价格的，或者通过协议定价并在本单位以及技术交易市场公示拟交易价格的，单位负责人履行勤勉尽责义务、未非法牟利的" = true ∧ e = false := by
  simp [check_ea0b539ec18d_32, and_assoc, apply_ite Option.isSome]
example : check_ea0b539ec18d_32 true (fun _ => true) false 0 = some "不因科技成果转化后续价值的变化承担决策责任" := rfl
example : check_ea0b539ec18d_32 true (fun _ => false) false 0 = none := rfl
example : check_ea0b539ec18d_32 true (fun _ => true) true 0 = none := rfl
example : check_ea0b539ec18d_32 false (fun _ => true) false 1 = none := rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第三十七条（节选）　政府设立的高等院校、研究开发机构转化科技成果所获得的收入全部留归本单位，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后，主要用于科学技术研究开发与成果转化、科技人才培养与引进、知识产权保护等工作。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ea0b539ec18d_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "政府设立的高等院校、研究开发机构转化科技成果所获得的收入全部留归本单位，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后" && !excepted && (stage == 3) then some "主要用于科学技术研究开发与成果转化、科技人才培养与引进、知识产权保护等工作" else none
theorem rule_ea0b539ec18d_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ea0b539ec18d_37 s c e stage).isSome = true ↔
    s = true ∧ c "政府设立的高等院校、研究开发机构转化科技成果所获得的收入全部留归本单位，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_ea0b539ec18d_37, and_assoc, apply_ite Option.isSome]
example : check_ea0b539ec18d_37 true (fun _ => true) false 3 = some "主要用于科学技术研究开发与成果转化、科技人才培养与引进、知识产权保护等工作" := rfl
example : check_ea0b539ec18d_37 true (fun _ => false) false 3 = none := rfl
example : check_ea0b539ec18d_37 true (fun _ => true) true 3 = none := rfl
example : check_ea0b539ec18d_37 true (fun _ => true) false 0 = none := rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第三十九条（节选）　政府设立的高等院校、研究开发机构以市场委托或者政府采购方式取得的技术开发以及在科技成果转化工作中开展的技术咨询、技术服务等收入，纳入单位财务管理，按照协议约定扣除经费支出后，对完成项目的科技人员给予不低于奖励总额的百分之七十的奖励。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ea0b539ec18d_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "政府设立的高等院校、研究开发机构以市场委托或者政府采购方式取得的技术开发以及在科技成果转化工作中开展的技术咨询、技术服务等收入，纳入单位财务管理，按照协议约定扣除经费支出后" && !excepted && (stage == 3) then some "对完成项目的科技人员给予不低于奖励总额的百分之七十的奖励" else none
theorem rule_ea0b539ec18d_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ea0b539ec18d_39 s c e stage).isSome = true ↔
    s = true ∧ c "政府设立的高等院校、研究开发机构以市场委托或者政府采购方式取得的技术开发以及在科技成果转化工作中开展的技术咨询、技术服务等收入，纳入单位财务管理，按照协议约定扣除经费支出后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_ea0b539ec18d_39, and_assoc, apply_ite Option.isSome]
example : check_ea0b539ec18d_39 true (fun _ => true) false 3 = some "对完成项目的科技人员给予不低于奖励总额的百分之七十的奖励" := rfl
example : check_ea0b539ec18d_39 true (fun _ => false) false 3 = none := rfl
example : check_ea0b539ec18d_39 true (fun _ => true) true 3 = none := rfl
example : check_ea0b539ec18d_39 true (fun _ => true) false 0 = none := rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第十七条（节选）　在大会期间提出的，应使用大会统一印发的建议专用纸。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_19b73bc83fbb_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在大会期间提出的" && !excepted && true then some "应使用大会统一印发的建议专用纸" else none
theorem rule_19b73bc83fbb_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_19b73bc83fbb_17 s c e stage).isSome = true ↔
    s = true ∧ c "在大会期间提出的" = true ∧ e = false := by
  simp [check_19b73bc83fbb_17, and_assoc, apply_ite Option.isSome]
example : check_19b73bc83fbb_17 true (fun _ => true) false 0 = some "应使用大会统一印发的建议专用纸" := rfl
example : check_19b73bc83fbb_17 true (fun _ => false) false 0 = none := rfl
example : check_19b73bc83fbb_17 true (fun _ => true) true 0 = none := rfl
example : check_19b73bc83fbb_17 false (fun _ => true) false 1 = none := rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第三十三条（节选）　制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的，审查中止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b29b9a103b77_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的" && !excepted && true then some "审查中止" else none
theorem rule_b29b9a103b77_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b29b9a103b77_33 s c e stage).isSome = true ↔
    s = true ∧ c "制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的" = true ∧ e = false := by
  simp [check_b29b9a103b77_33, and_assoc, apply_ite Option.isSome]
example : check_b29b9a103b77_33 true (fun _ => true) false 0 = some "审查中止" := rfl
example : check_b29b9a103b77_33 true (fun _ => false) false 0 = none := rfl
example : check_b29b9a103b77_33 true (fun _ => true) true 0 = none := rfl
example : check_b29b9a103b77_33 false (fun _ => true) false 1 = none := rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第二十七条（节选）　在国土空间规划确定的城市和村庄、集镇建设用地范围外，将永久基本农田以外的农用地转为建设用地的，由省人民政府根据国务院授权批准，占用永久基本农田的，报国务院批准。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_97e01ac587f5_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在国土空间规划确定的城市和村庄、集镇建设用地范围外，将永久基本农田以外的农用地转为建设用地的，由省人民政府根据国务院授权批准，占用永久基本农田的" && !excepted && true then some "报国务院批准" else none
theorem rule_97e01ac587f5_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_97e01ac587f5_27 s c e stage).isSome = true ↔
    s = true ∧ c "在国土空间规划确定的城市和村庄、集镇建设用地范围外，将永久基本农田以外的农用地转为建设用地的，由省人民政府根据国务院授权批准，占用永久基本农田的" = true ∧ e = false := by
  simp [check_97e01ac587f5_27, and_assoc, apply_ite Option.isSome]
example : check_97e01ac587f5_27 true (fun _ => true) false 0 = some "报国务院批准" := rfl
example : check_97e01ac587f5_27 true (fun _ => false) false 0 = none := rfl
example : check_97e01ac587f5_27 true (fun _ => true) true 0 = none := rfl
example : check_97e01ac587f5_27 false (fun _ => true) false 1 = none := rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第二十六条（节选）　以联营、代销等形式生产、销售产品的，承担与生产者、销售者同等的产品质量义务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_21f017c20b8f_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "以联营、代销等形式生产、销售产品的" && !excepted && true then some "承担与生产者、销售者同等的产品质量义务" else none
theorem rule_21f017c20b8f_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_21f017c20b8f_26 s c e stage).isSome = true ↔
    s = true ∧ c "以联营、代销等形式生产、销售产品的" = true ∧ e = false := by
  simp [check_21f017c20b8f_26, and_assoc, apply_ite Option.isSome]
example : check_21f017c20b8f_26 true (fun _ => true) false 0 = some "承担与生产者、销售者同等的产品质量义务" := rfl
example : check_21f017c20b8f_26 true (fun _ => false) false 0 = none := rfl
example : check_21f017c20b8f_26 true (fun _ => true) true 0 = none := rfl
example : check_21f017c20b8f_26 false (fun _ => true) false 1 = none := rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第十四条（节选）　人民政府、人民法院或者人民检察院应当在二个月内，由其办事机构将审议意见研究处理情况送交有关专门委员会或者常务委员会工作机构征求意见后，向常务委员会提出书面报告。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_29cdf146ee94_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "人民政府、人民法院或者人民检察院应当在二个月内，由其办事机构将审议意见研究处理情况送交有关专门委员会或者常务委员会工作机构征求意见后" && !excepted && (stage == 3) then some "向常务委员会提出书面报告" else none
theorem rule_29cdf146ee94_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_29cdf146ee94_14 s c e stage).isSome = true ↔
    s = true ∧ c "人民政府、人民法院或者人民检察院应当在二个月内，由其办事机构将审议意见研究处理情况送交有关专门委员会或者常务委员会工作机构征求意见后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_29cdf146ee94_14, and_assoc, apply_ite Option.isSome]
example : check_29cdf146ee94_14 true (fun _ => true) false 3 = some "向常务委员会提出书面报告" := rfl
example : check_29cdf146ee94_14 true (fun _ => false) false 3 = none := rfl
example : check_29cdf146ee94_14 true (fun _ => true) true 3 = none := rfl
example : check_29cdf146ee94_14 true (fun _ => true) false 0 = none := rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第三十五条（节选）　人民政府、人民法院或者人民检察院应当在二个月内，由其办事机构将审议意见研究处理情况送交有关专门委员会或者常务委员会工作机构征求意见后，向常务委员会提出书面报告。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_29cdf146ee94_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "人民政府、人民法院或者人民检察院应当在二个月内，由其办事机构将审议意见研究处理情况送交有关专门委员会或者常务委员会工作机构征求意见后" && !excepted && (stage == 3) then some "向常务委员会提出书面报告" else none
theorem rule_29cdf146ee94_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_29cdf146ee94_35 s c e stage).isSome = true ↔
    s = true ∧ c "人民政府、人民法院或者人民检察院应当在二个月内，由其办事机构将审议意见研究处理情况送交有关专门委员会或者常务委员会工作机构征求意见后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_29cdf146ee94_35, and_assoc, apply_ite Option.isSome]
example : check_29cdf146ee94_35 true (fun _ => true) false 3 = some "向常务委员会提出书面报告" := rfl
example : check_29cdf146ee94_35 true (fun _ => false) false 3 = none := rfl
example : check_29cdf146ee94_35 true (fun _ => true) true 3 = none := rfl
example : check_29cdf146ee94_35 true (fun _ => true) false 0 = none := rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第十八条（节选）　确需排放的，须经当地环境行政主管部门批准，经净化处理达标后排放。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3bce4ed058a1_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "确需排放的" && !excepted && true then some "须经当地环境行政主管部门批准，经净化处理达标后排放" else none
theorem rule_3bce4ed058a1_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3bce4ed058a1_18 s c e stage).isSome = true ↔
    s = true ∧ c "确需排放的" = true ∧ e = false := by
  simp [check_3bce4ed058a1_18, and_assoc, apply_ite Option.isSome]
example : check_3bce4ed058a1_18 true (fun _ => true) false 0 = some "须经当地环境行政主管部门批准，经净化处理达标后排放" := rfl
example : check_3bce4ed058a1_18 true (fun _ => false) false 0 = none := rfl
example : check_3bce4ed058a1_18 true (fun _ => true) true 0 = none := rfl
example : check_3bce4ed058a1_18 false (fun _ => true) false 1 = none := rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第三十条（节选）　夫妻离婚时，原住房属于男方婚前个人所有的，女方购买住房或者租房居住有困难，男方有条件的应当给予帮助。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_dfad5a081c20_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "夫妻离婚时，原住房属于男方婚前个人所有的" && !excepted && true then some "女方购买住房或者租房居住有困难，男方有条件的应当给予帮助" else none
theorem rule_dfad5a081c20_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_dfad5a081c20_30 s c e stage).isSome = true ↔
    s = true ∧ c "夫妻离婚时，原住房属于男方婚前个人所有的" = true ∧ e = false := by
  simp [check_dfad5a081c20_30, and_assoc, apply_ite Option.isSome]
example : check_dfad5a081c20_30 true (fun _ => true) false 0 = some "女方购买住房或者租房居住有困难，男方有条件的应当给予帮助" := rfl
example : check_dfad5a081c20_30 true (fun _ => false) false 0 = none := rfl
example : check_dfad5a081c20_30 true (fun _ => true) true 0 = none := rfl
example : check_dfad5a081c20_30 false (fun _ => true) false 1 = none := rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第十五条（节选）　村民代表也可以由村民小组推选产生，村民小组推选村民代表的，应当召开村民小组会议，由本村民小组有选举权的三分之二以上村民或者三分之二以上的户的代表参加，采用无记名投票或者举手表决方式，按得票数从高到低产生。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_655de84c6799_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "村民代表也可以由村民小组推选产生，村民小组推选村民代表的" && !excepted && true then some "应当召开村民小组会议，由本村民小组有选举权的三分之二以上村民或者三分之二以上的户的代表参加，采用无记名投票或者举手表决方式，按得票数从高到低产生" else none
theorem rule_655de84c6799_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_655de84c6799_15 s c e stage).isSome = true ↔
    s = true ∧ c "村民代表也可以由村民小组推选产生，村民小组推选村民代表的" = true ∧ e = false := by
  simp [check_655de84c6799_15, and_assoc, apply_ite Option.isSome]
example : check_655de84c6799_15 true (fun _ => true) false 0 = some "应当召开村民小组会议，由本村民小组有选举权的三分之二以上村民或者三分之二以上的户的代表参加，采用无记名投票或者举手表决方式，按得票数从高到低产生" := rfl
example : check_655de84c6799_15 true (fun _ => false) false 0 = none := rfl
example : check_655de84c6799_15 true (fun _ => true) true 0 = none := rfl
example : check_655de84c6799_15 false (fun _ => true) false 1 = none := rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第五条（节选）　外国的组织或者个人在本省从事测绘活动，必须经国务院测绘行政主管部门批准后，到省测绘行政主管部门办理登记手续。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_21a7bf31c675_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "外国的组织或者个人在本省从事测绘活动，必须经国务院测绘行政主管部门批准后" && !excepted && (stage == 3) then some "到省测绘行政主管部门办理登记手续" else none
theorem rule_21a7bf31c675_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_21a7bf31c675_5 s c e stage).isSome = true ↔
    s = true ∧ c "外国的组织或者个人在本省从事测绘活动，必须经国务院测绘行政主管部门批准后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_21a7bf31c675_5, and_assoc, apply_ite Option.isSome]
example : check_21a7bf31c675_5 true (fun _ => true) false 3 = some "到省测绘行政主管部门办理登记手续" := rfl
example : check_21a7bf31c675_5 true (fun _ => false) false 3 = none := rfl
example : check_21a7bf31c675_5 true (fun _ => true) true 3 = none := rfl
example : check_21a7bf31c675_5 true (fun _ => true) false 0 = none := rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第五十三条（节选）　交通事故的损失是由非机动车驾驶人、行人故意造成的，机动车一方不承担赔偿责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_066e86fbdc3a_53 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "交通事故的损失是由非机动车驾驶人、行人故意造成的" && !excepted && true then some "机动车一方不承担赔偿责任" else none
theorem rule_066e86fbdc3a_53 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_066e86fbdc3a_53 s c e stage).isSome = true ↔
    s = true ∧ c "交通事故的损失是由非机动车驾驶人、行人故意造成的" = true ∧ e = false := by
  simp [check_066e86fbdc3a_53, and_assoc, apply_ite Option.isSome]
example : check_066e86fbdc3a_53 true (fun _ => true) false 0 = some "机动车一方不承担赔偿责任" := rfl
example : check_066e86fbdc3a_53 true (fun _ => false) false 0 = none := rfl
example : check_066e86fbdc3a_53 true (fun _ => true) true 0 = none := rfl
example : check_066e86fbdc3a_53 false (fun _ => true) false 1 = none := rfl

/- 《青海省实行国家工作人员宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f3bfd587919
原文节选
第二条（节选）　本省各级人民代表大会及县级以上各级人民代表大会常务委员会选举或者任命、决定任命、批准任命的国家工作人员，在依照法定程序产生后，进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5b031be392b9_2 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "本省各级人民代表大会及县级以上各级人民代表大会常务委员会选举或者任命、决定任命、批准任命的国家工作人员，在依照法定程序产生后" && !excepted && (stage == 3) then some "进行宪法宣誓" else none
theorem rule_5b031be392b9_2 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5b031be392b9_2 s c e stage).isSome = true ↔
    s = true ∧ c "本省各级人民代表大会及县级以上各级人民代表大会常务委员会选举或者任命、决定任命、批准任命的国家工作人员，在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_5b031be392b9_2, and_assoc, apply_ite Option.isSome]
example : check_5b031be392b9_2 true (fun _ => true) false 3 = some "进行宪法宣誓" := rfl
example : check_5b031be392b9_2 true (fun _ => false) false 3 = none := rfl
example : check_5b031be392b9_2 true (fun _ => true) true 3 = none := rfl
example : check_5b031be392b9_2 true (fun _ => true) false 0 = none := rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第五十八条（节选）　临时查封的单位、场所在规定期限消除火灾隐患后，向消防救援机构书面提出解除临时查封申请，经消防救援机构检查合格后，作出解除临时查封的决定。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_355d2b53d59e_58 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "临时查封的单位、场所在规定期限消除火灾隐患后，向消防救援机构书面提出解除临时查封申请，经消防救援机构检查合格后" && !excepted && (stage == 3) then some "作出解除临时查封的决定" else none
theorem rule_355d2b53d59e_58 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_355d2b53d59e_58 s c e stage).isSome = true ↔
    s = true ∧ c "临时查封的单位、场所在规定期限消除火灾隐患后，向消防救援机构书面提出解除临时查封申请，经消防救援机构检查合格后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_355d2b53d59e_58, and_assoc, apply_ite Option.isSome]
example : check_355d2b53d59e_58 true (fun _ => true) false 3 = some "作出解除临时查封的决定" := rfl
example : check_355d2b53d59e_58 true (fun _ => false) false 3 = none := rfl
example : check_355d2b53d59e_58 true (fun _ => true) true 3 = none := rfl
example : check_355d2b53d59e_58 true (fun _ => true) false 0 = none := rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第三十一条（节选）　物业管理区域内业主人数较多的，可以幢、单元、楼层为单位，推选一名业主代表参加业主大会会议，推选及表决办法应当在业主大会议事规则中规定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e5747f0801cf_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "物业管理区域内业主人数较多的" && !excepted && true then some "可以幢、单元、楼层为单位，推选一名业主代表参加业主大会会议，推选及表决办法应当在业主大会议事规则中规定" else none
theorem rule_e5747f0801cf_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e5747f0801cf_31 s c e stage).isSome = true ↔
    s = true ∧ c "物业管理区域内业主人数较多的" = true ∧ e = false := by
  simp [check_e5747f0801cf_31, and_assoc, apply_ite Option.isSome]
example : check_e5747f0801cf_31 true (fun _ => true) false 0 = some "可以幢、单元、楼层为单位，推选一名业主代表参加业主大会会议，推选及表决办法应当在业主大会议事规则中规定" := rfl
example : check_e5747f0801cf_31 true (fun _ => false) false 0 = none := rfl
example : check_e5747f0801cf_31 true (fun _ => true) true 0 = none := rfl
example : check_e5747f0801cf_31 false (fun _ => true) false 1 = none := rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第四十四条（节选）　探矿权、采矿权转让后，勘查许可证、采矿许可证的有效期限，为原勘查许可证、采矿许可证的有效期减去已经进行勘查、采矿的年限的剩余期限。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_06a1ef19c08b_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "探矿权、采矿权转让后" && !excepted && (stage == 3) then some "勘查许可证、采矿许可证的有效期限，为原勘查许可证、采矿许可证的有效期减去已经进行勘查、采矿的年限的剩余期限" else none
theorem rule_06a1ef19c08b_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_06a1ef19c08b_44 s c e stage).isSome = true ↔
    s = true ∧ c "探矿权、采矿权转让后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_06a1ef19c08b_44, and_assoc, apply_ite Option.isSome]
example : check_06a1ef19c08b_44 true (fun _ => true) false 3 = some "勘查许可证、采矿许可证的有效期限，为原勘查许可证、采矿许可证的有效期减去已经进行勘查、采矿的年限的剩余期限" := rfl
example : check_06a1ef19c08b_44 true (fun _ => false) false 3 = none := rfl
example : check_06a1ef19c08b_44 true (fun _ => true) true 3 = none := rfl
example : check_06a1ef19c08b_44 true (fun _ => true) false 0 = none := rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第十八条（节选）　开发“四荒”地进行绿化建设的，享受国家有关优惠政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_485e4db4bdc5_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "开发“四荒”地进行绿化建设的" && !excepted && true then some "享受国家有关优惠政策" else none
theorem rule_485e4db4bdc5_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_485e4db4bdc5_18 s c e stage).isSome = true ↔
    s = true ∧ c "开发“四荒”地进行绿化建设的" = true ∧ e = false := by
  simp [check_485e4db4bdc5_18, and_assoc, apply_ite Option.isSome]
example : check_485e4db4bdc5_18 true (fun _ => true) false 0 = some "享受国家有关优惠政策" := rfl
example : check_485e4db4bdc5_18 true (fun _ => false) false 0 = none := rfl
example : check_485e4db4bdc5_18 true (fun _ => true) true 0 = none := rfl
example : check_485e4db4bdc5_18 false (fun _ => true) false 1 = none := rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第三十二条（节选）　因施工造成植被损毁的，建设单位应当在工程竣工后一年内恢复植被，或者缴纳植被恢复费，由当地人民政府委托的单位实施绿化。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_485e4db4bdc5_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因施工造成植被损毁的" && !excepted && true then some "建设单位应当在工程竣工后一年内恢复植被，或者缴纳植被恢复费，由当地人民政府委托的单位实施绿化" else none
theorem rule_485e4db4bdc5_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_485e4db4bdc5_32 s c e stage).isSome = true ↔
    s = true ∧ c "因施工造成植被损毁的" = true ∧ e = false := by
  simp [check_485e4db4bdc5_32, and_assoc, apply_ite Option.isSome]
example : check_485e4db4bdc5_32 true (fun _ => true) false 0 = some "建设单位应当在工程竣工后一年内恢复植被，或者缴纳植被恢复费，由当地人民政府委托的单位实施绿化" := rfl
example : check_485e4db4bdc5_32 true (fun _ => false) false 0 = none := rfl
example : check_485e4db4bdc5_32 true (fun _ => true) true 0 = none := rfl
example : check_485e4db4bdc5_32 false (fun _ => true) false 1 = none := rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第十四条（节选）　客运经营者申请取得道路运输经营许可证后，无正当理由超过一百八十日不投入运营或者运营后连续一百八十日以上停运的，视为自动终止经营，由原许可机关注销其经营资格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2b44766a6920_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "客运经营者申请取得道路运输经营许可证后，无正当理由超过一百八十日不投入运营或者运营后连续一百八十日以上停运的" && !excepted && true then some "视为自动终止经营，由原许可机关注销其经营资格" else none
theorem rule_2b44766a6920_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2b44766a6920_14 s c e stage).isSome = true ↔
    s = true ∧ c "客运经营者申请取得道路运输经营许可证后，无正当理由超过一百八十日不投入运营或者运营后连续一百八十日以上停运的" = true ∧ e = false := by
  simp [check_2b44766a6920_14, and_assoc, apply_ite Option.isSome]
example : check_2b44766a6920_14 true (fun _ => true) false 0 = some "视为自动终止经营，由原许可机关注销其经营资格" := rfl
example : check_2b44766a6920_14 true (fun _ => false) false 0 = none := rfl
example : check_2b44766a6920_14 true (fun _ => true) true 0 = none := rfl
example : check_2b44766a6920_14 false (fun _ => true) false 1 = none := rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第五十九条（节选）　县级以上人民代表大会常务委员会在本级人民代表大会或者常务委员会会议结束后，将与预算、预算调整方案、决算、预算执行情况、审计及整改情况报告等相关的决议、决定、审议意见、审查结果报告向社会公开。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0da8de37db15_59 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民代表大会常务委员会在本级人民代表大会或者常务委员会会议结束后" && !excepted && (stage == 3) then some "将与预算、预算调整方案、决算、预算执行情况、审计及整改情况报告等相关的决议、决定、审议意见、审查结果报告向社会公开" else none
theorem rule_0da8de37db15_59 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0da8de37db15_59 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民代表大会常务委员会在本级人民代表大会或者常务委员会会议结束后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_0da8de37db15_59, and_assoc, apply_ite Option.isSome]
example : check_0da8de37db15_59 true (fun _ => true) false 3 = some "将与预算、预算调整方案、决算、预算执行情况、审计及整改情况报告等相关的决议、决定、审议意见、审查结果报告向社会公开" := rfl
example : check_0da8de37db15_59 true (fun _ => false) false 3 = none := rfl
example : check_0da8de37db15_59 true (fun _ => true) true 3 = none := rfl
example : check_0da8de37db15_59 true (fun _ => true) false 0 = none := rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第三十九条（节选）　前款规定情形消除后，应当及时恢复并关闭中央分隔带。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_32250ed8d37c_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "前款规定情形消除后" && !excepted && (stage == 3) then some "应当及时恢复并关闭中央分隔带" else none
theorem rule_32250ed8d37c_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_32250ed8d37c_39 s c e stage).isSome = true ↔
    s = true ∧ c "前款规定情形消除后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_32250ed8d37c_39, and_assoc, apply_ite Option.isSome]
example : check_32250ed8d37c_39 true (fun _ => true) false 3 = some "应当及时恢复并关闭中央分隔带" := rfl
example : check_32250ed8d37c_39 true (fun _ => false) false 3 = none := rfl
example : check_32250ed8d37c_39 true (fun _ => true) true 3 = none := rfl
example : check_32250ed8d37c_39 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
