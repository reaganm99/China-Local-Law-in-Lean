import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第二十条（节选）　未按照规定配套建设中小学、幼儿园的，经规划核实不符合规划条件或者规划许可内容，规划行政主管部门不予发放建设工程规划核实合格书，住房和城乡建设行政主管部门不予办理竣工验收备案和房屋产权登记。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2b08650ee011_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "未按照规定配套建设中小学、幼儿园的" && !excepted && true then some "经规划核实不符合规划条件或者规划许可内容，规划行政主管部门不予发放建设工程规划核实合格书，住房和城乡建设行政主管部门不予办理竣工验收备案和房屋产权登记" else none
theorem rule_2b08650ee011_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2b08650ee011_20 s c e stage).isSome = true ↔
    s = true ∧ c "未按照规定配套建设中小学、幼儿园的" = true ∧ e = false := by
  simp [check_2b08650ee011_20, and_assoc, apply_ite Option.isSome]
example : check_2b08650ee011_20 true (fun _ => true) false 0 = some "经规划核实不符合规划条件或者规划许可内容，规划行政主管部门不予发放建设工程规划核实合格书，住房和城乡建设行政主管部门不予办理竣工验收备案和房屋产权登记" := rfl
example : check_2b08650ee011_20 true (fun _ => false) false 0 = none := rfl
example : check_2b08650ee011_20 true (fun _ => true) true 0 = none := rfl
example : check_2b08650ee011_20 false (fun _ => true) false 1 = none := rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第二十一条（节选）　常务委员会举行会议时，听取市人民政府的计划或者预算调整方案的报告，听取财经委员会的审查报告，经过审议作出决定。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_553514854e2c_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会举行会议时" && !excepted && (stage == 2) then some "听取市人民政府的计划或者预算调整方案的报告，听取财经委员会的审查报告，经过审议作出决定" else none
theorem rule_553514854e2c_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_553514854e2c_21 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会举行会议时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_553514854e2c_21, and_assoc, apply_ite Option.isSome]
example : check_553514854e2c_21 true (fun _ => true) false 2 = some "听取市人民政府的计划或者预算调整方案的报告，听取财经委员会的审查报告，经过审议作出决定" := rfl
example : check_553514854e2c_21 true (fun _ => false) false 2 = none := rfl
example : check_553514854e2c_21 true (fun _ => true) true 2 = none := rfl
example : check_553514854e2c_21 true (fun _ => true) false 0 = none := rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第九条（节选）　市人民代表大会常务委员会一般应当在市人民代表大会会议举行的一个月前，将开会日期和建议会议讨论的主要事项通知代表。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7790d977aa8b_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会常务委员会一般应当在市人民代表大会会议举行的一个月前" && !excepted && (stage == 1) then some "将开会日期和建议会议讨论的主要事项通知代表" else none
theorem rule_7790d977aa8b_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7790d977aa8b_9 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会常务委员会一般应当在市人民代表大会会议举行的一个月前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_7790d977aa8b_9, and_assoc, apply_ite Option.isSome]
example : check_7790d977aa8b_9 true (fun _ => true) false 1 = some "将开会日期和建议会议讨论的主要事项通知代表" := rfl
example : check_7790d977aa8b_9 true (fun _ => false) false 1 = none := rfl
example : check_7790d977aa8b_9 true (fun _ => true) true 1 = none := rfl
example : check_7790d977aa8b_9 true (fun _ => true) false 0 = none := rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第三十五条（节选）　代表联名提出的议案，经主席团决定不列入本次会议议程的，交市人民代表大会常务委员会在市人民代表大会闭会后审议。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7790d977aa8b_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "代表联名提出的议案，经主席团决定不列入本次会议议程的" && !excepted && true then some "交市人民代表大会常务委员会在市人民代表大会闭会后审议" else none
theorem rule_7790d977aa8b_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7790d977aa8b_35 s c e stage).isSome = true ↔
    s = true ∧ c "代表联名提出的议案，经主席团决定不列入本次会议议程的" = true ∧ e = false := by
  simp [check_7790d977aa8b_35, and_assoc, apply_ite Option.isSome]
example : check_7790d977aa8b_35 true (fun _ => true) false 0 = some "交市人民代表大会常务委员会在市人民代表大会闭会后审议" := rfl
example : check_7790d977aa8b_35 true (fun _ => false) false 0 = none := rfl
example : check_7790d977aa8b_35 true (fun _ => true) true 0 = none := rfl
example : check_7790d977aa8b_35 false (fun _ => true) false 1 = none := rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第三十九条（节选）　企业与高等院校、科研机构联合申报的科技计划项目通过评审的，同等条件下科技经费给予优先支持。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_69fd8b4c0f87_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企业与高等院校、科研机构联合申报的科技计划项目通过评审的" && !excepted && true then some "同等条件下科技经费给予优先支持" else none
theorem rule_69fd8b4c0f87_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_69fd8b4c0f87_39 s c e stage).isSome = true ↔
    s = true ∧ c "企业与高等院校、科研机构联合申报的科技计划项目通过评审的" = true ∧ e = false := by
  simp [check_69fd8b4c0f87_39, and_assoc, apply_ite Option.isSome]
example : check_69fd8b4c0f87_39 true (fun _ => true) false 0 = some "同等条件下科技经费给予优先支持" := rfl
example : check_69fd8b4c0f87_39 true (fun _ => false) false 0 = none := rfl
example : check_69fd8b4c0f87_39 true (fun _ => true) true 0 = none := rfl
example : check_69fd8b4c0f87_39 false (fun _ => true) false 1 = none := rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第十四条（节选）　对已经完成考古调查、勘探的区域，工程建设时，一般不再重复进行考古调查、勘探。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e5fb432bb24b_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "对已经完成考古调查、勘探的区域，工程建设时" && !excepted && (stage == 2) then some "一般不再重复进行考古调查、勘探" else none
theorem rule_e5fb432bb24b_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e5fb432bb24b_14 s c e stage).isSome = true ↔
    s = true ∧ c "对已经完成考古调查、勘探的区域，工程建设时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_e5fb432bb24b_14, and_assoc, apply_ite Option.isSome]
example : check_e5fb432bb24b_14 true (fun _ => true) false 2 = some "一般不再重复进行考古调查、勘探" := rfl
example : check_e5fb432bb24b_14 true (fun _ => false) false 2 = none := rfl
example : check_e5fb432bb24b_14 true (fun _ => true) true 2 = none := rfl
example : check_e5fb432bb24b_14 true (fun _ => true) false 0 = none := rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第三十五条（节选）　见义勇为人员因见义勇为使自己受到损害，加害人、责任人和保险机构均无法赔偿、赔付的，经公安机关核实，由见义勇为基金给予补助；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7f7dfbdd987e_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "见义勇为人员因见义勇为使自己受到损害，加害人、责任人和保险机构均无法赔偿、赔付的" && !excepted && true then some "经公安机关核实，由见义勇为基金给予补助" else none
theorem rule_7f7dfbdd987e_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7f7dfbdd987e_35 s c e stage).isSome = true ↔
    s = true ∧ c "见义勇为人员因见义勇为使自己受到损害，加害人、责任人和保险机构均无法赔偿、赔付的" = true ∧ e = false := by
  simp [check_7f7dfbdd987e_35, and_assoc, apply_ite Option.isSome]
example : check_7f7dfbdd987e_35 true (fun _ => true) false 0 = some "经公安机关核实，由见义勇为基金给予补助" := rfl
example : check_7f7dfbdd987e_35 true (fun _ => false) false 0 = none := rfl
example : check_7f7dfbdd987e_35 true (fun _ => true) true 0 = none := rfl
example : check_7f7dfbdd987e_35 false (fun _ => true) false 1 = none := rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第六十九条（节选）　设计、施工单位违法设计、施工被处罚的，纳入企业信用信息管理系统。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6d2f56e34b06_69 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "设计、施工单位违法设计、施工被处罚的" && !excepted && true then some "纳入企业信用信息管理系统" else none
theorem rule_6d2f56e34b06_69 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6d2f56e34b06_69 s c e stage).isSome = true ↔
    s = true ∧ c "设计、施工单位违法设计、施工被处罚的" = true ∧ e = false := by
  simp [check_6d2f56e34b06_69, and_assoc, apply_ite Option.isSome]
example : check_6d2f56e34b06_69 true (fun _ => true) false 0 = some "纳入企业信用信息管理系统" := rfl
example : check_6d2f56e34b06_69 true (fun _ => false) false 0 = none := rfl
example : check_6d2f56e34b06_69 true (fun _ => true) true 0 = none := rfl
example : check_6d2f56e34b06_69 false (fun _ => true) false 1 = none := rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第十四条（节选）　人民警察依法执行职务时，有权查验居住证，流动人口应当予以配合。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7554387f4172_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "人民警察依法执行职务时" && !excepted && (stage == 2) then some "有权查验居住证，流动人口应当予以配合" else none
theorem rule_7554387f4172_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7554387f4172_14 s c e stage).isSome = true ↔
    s = true ∧ c "人民警察依法执行职务时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_7554387f4172_14, and_assoc, apply_ite Option.isSome]
example : check_7554387f4172_14 true (fun _ => true) false 2 = some "有权查验居住证，流动人口应当予以配合" := rfl
example : check_7554387f4172_14 true (fun _ => false) false 2 = none := rfl
example : check_7554387f4172_14 true (fun _ => true) true 2 = none := rfl
example : check_7554387f4172_14 true (fun _ => true) false 0 = none := rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第三十八条（节选）　社会信用主体发生失信行为不符合豁免惩戒条件，且不属于严重失信的，认定为一般失信主体。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_515e0fb155dc_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "社会信用主体发生失信行为不符合豁免惩戒条件，且不属于严重失信的" && !excepted && true then some "认定为一般失信主体" else none
theorem rule_515e0fb155dc_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_515e0fb155dc_38 s c e stage).isSome = true ↔
    s = true ∧ c "社会信用主体发生失信行为不符合豁免惩戒条件，且不属于严重失信的" = true ∧ e = false := by
  simp [check_515e0fb155dc_38, and_assoc, apply_ite Option.isSome]
example : check_515e0fb155dc_38 true (fun _ => true) false 0 = some "认定为一般失信主体" := rfl
example : check_515e0fb155dc_38 true (fun _ => false) false 0 = none := rfl
example : check_515e0fb155dc_38 true (fun _ => true) true 0 = none := rfl
example : check_515e0fb155dc_38 false (fun _ => true) false 1 = none := rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第六十七条（节选）　信用服务机构向市公共信用信息管理机构提出其业务需要的批量查询申请的，市公共信用信息管理机构依法依约为其提供便利化服务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_515e0fb155dc_67 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "信用服务机构向市公共信用信息管理机构提出其业务需要的批量查询申请的" && !excepted && true then some "市公共信用信息管理机构依法依约为其提供便利化服务" else none
theorem rule_515e0fb155dc_67 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_515e0fb155dc_67 s c e stage).isSome = true ↔
    s = true ∧ c "信用服务机构向市公共信用信息管理机构提出其业务需要的批量查询申请的" = true ∧ e = false := by
  simp [check_515e0fb155dc_67, and_assoc, apply_ite Option.isSome]
example : check_515e0fb155dc_67 true (fun _ => true) false 0 = some "市公共信用信息管理机构依法依约为其提供便利化服务" := rfl
example : check_515e0fb155dc_67 true (fun _ => false) false 0 = none := rfl
example : check_515e0fb155dc_67 true (fun _ => true) true 0 = none := rfl
example : check_515e0fb155dc_67 false (fun _ => true) false 1 = none := rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第五十六条（节选）　违反本条例规定，被有关行政主管部门认定为不良信用行为的，纳入信用管理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6713cf1183f8_56 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定，被有关行政主管部门认定为不良信用行为的" && !excepted && true then some "纳入信用管理" else none
theorem rule_6713cf1183f8_56 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6713cf1183f8_56 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定，被有关行政主管部门认定为不良信用行为的" = true ∧ e = false := by
  simp [check_6713cf1183f8_56, and_assoc, apply_ite Option.isSome]
example : check_6713cf1183f8_56 true (fun _ => true) false 0 = some "纳入信用管理" := rfl
example : check_6713cf1183f8_56 true (fun _ => false) false 0 = none := rfl
example : check_6713cf1183f8_56 true (fun _ => true) true 0 = none := rfl
example : check_6713cf1183f8_56 false (fun _ => true) false 1 = none := rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第二十二条（节选）　机动车驾驶人在驾驶证超过有效期或者机动车驾驶证被公告停止使用后，仍继续驾驶机动车的，按照未取得机动车驾驶证驾驶机动车处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e3b6f3942ad4_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "机动车驾驶人在驾驶证超过有效期或者机动车驾驶证被公告停止使用后，仍继续驾驶机动车的" && !excepted && true then some "按照未取得机动车驾驶证驾驶机动车处理" else none
theorem rule_e3b6f3942ad4_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e3b6f3942ad4_22 s c e stage).isSome = true ↔
    s = true ∧ c "机动车驾驶人在驾驶证超过有效期或者机动车驾驶证被公告停止使用后，仍继续驾驶机动车的" = true ∧ e = false := by
  simp [check_e3b6f3942ad4_22, and_assoc, apply_ite Option.isSome]
example : check_e3b6f3942ad4_22 true (fun _ => true) false 0 = some "按照未取得机动车驾驶证驾驶机动车处理" := rfl
example : check_e3b6f3942ad4_22 true (fun _ => false) false 0 = none := rfl
example : check_e3b6f3942ad4_22 true (fun _ => true) true 0 = none := rfl
example : check_e3b6f3942ad4_22 false (fun _ => true) false 1 = none := rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第二十五条（节选）　非经营性桥梁隧道的运营管理、养护维修、监测检测、安全应急等经费经市交通运输行政主管部门会同相关部门和单位核定后，纳入财政预算予以保障。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0bd80b8b2bd0_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "非经营性桥梁隧道的运营管理、养护维修、监测检测、安全应急等经费经市交通运输行政主管部门会同相关部门和单位核定后" && !excepted && (stage == 3) then some "纳入财政预算予以保障" else none
theorem rule_0bd80b8b2bd0_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0bd80b8b2bd0_25 s c e stage).isSome = true ↔
    s = true ∧ c "非经营性桥梁隧道的运营管理、养护维修、监测检测、安全应急等经费经市交通运输行政主管部门会同相关部门和单位核定后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_0bd80b8b2bd0_25, and_assoc, apply_ite Option.isSome]
example : check_0bd80b8b2bd0_25 true (fun _ => true) false 3 = some "纳入财政预算予以保障" := rfl
example : check_0bd80b8b2bd0_25 true (fun _ => false) false 3 = none := rfl
example : check_0bd80b8b2bd0_25 true (fun _ => true) true 3 = none := rfl
example : check_0bd80b8b2bd0_25 true (fun _ => true) false 0 = none := rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第二十九条（节选）　台湾同胞投资者在本市定居后，原所投资的企业仍享受台湾同胞投资企业的优惠待遇。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d2c817345546_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "台湾同胞投资者在本市定居后" && !excepted && (stage == 3) then some "原所投资的企业仍享受台湾同胞投资企业的优惠待遇" else none
theorem rule_d2c817345546_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d2c817345546_29 s c e stage).isSome = true ↔
    s = true ∧ c "台湾同胞投资者在本市定居后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_d2c817345546_29, and_assoc, apply_ite Option.isSome]
example : check_d2c817345546_29 true (fun _ => true) false 3 = some "原所投资的企业仍享受台湾同胞投资企业的优惠待遇" := rfl
example : check_d2c817345546_29 true (fun _ => false) false 3 = none := rfl
example : check_d2c817345546_29 true (fun _ => true) true 3 = none := rfl
example : check_d2c817345546_29 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
