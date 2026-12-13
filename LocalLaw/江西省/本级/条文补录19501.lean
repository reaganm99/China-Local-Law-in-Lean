import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第三十四条（节选）　按本条例第三十三条规定进行罚款时，违法所得难以确认的，以该批违法产品的销售价格计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4fa737f7272e_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "按本条例第三十三条规定进行罚款时，违法所得难以确认的" && !excepted && true then some "以该批违法产品的销售价格计算" else none
theorem rule_4fa737f7272e_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4fa737f7272e_34 s c e stage).isSome = true ↔
    s = true ∧ c "按本条例第三十三条规定进行罚款时，违法所得难以确认的" = true ∧ e = false := by
  simp [check_4fa737f7272e_34, and_assoc, apply_ite Option.isSome]
example : check_4fa737f7272e_34 true (fun _ => true) false 0 = some "以该批违法产品的销售价格计算" := rfl
example : check_4fa737f7272e_34 true (fun _ => false) false 0 = none := rfl
example : check_4fa737f7272e_34 true (fun _ => true) true 0 = none := rfl
example : check_4fa737f7272e_34 false (fun _ => true) false 1 = none := rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第五条（节选）　省人民政府的秘书长、厅长、局长、主任属政府组成人员的，经省长提请省人民代表大会常务委员会决定任免，并由省人民政府报国务院备案。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ee171fc82013_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "省人民政府的秘书长、厅长、局长、主任属政府组成人员的" && !excepted && true then some "经省长提请省人民代表大会常务委员会决定任免，并由省人民政府报国务院备案" else none
theorem rule_ee171fc82013_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ee171fc82013_5 s c e stage).isSome = true ↔
    s = true ∧ c "省人民政府的秘书长、厅长、局长、主任属政府组成人员的" = true ∧ e = false := by
  simp [check_ee171fc82013_5, and_assoc, apply_ite Option.isSome]
example : check_ee171fc82013_5 true (fun _ => true) false 0 = some "经省长提请省人民代表大会常务委员会决定任免，并由省人民政府报国务院备案" := rfl
example : check_ee171fc82013_5 true (fun _ => false) false 0 = none := rfl
example : check_ee171fc82013_5 true (fun _ => true) true 0 = none := rfl
example : check_ee171fc82013_5 false (fun _ => true) false 1 = none := rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第五条（节选）　常务委员会举行会议，一般应当在会议举行日的十日前，将会议日期、建议会议审议的议题，通知常务委员会组成人员和会议列席人员。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5b9d75f7c1e4_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会举行会议，一般应当在会议举行日的十日前" && !excepted && (stage == 1) then some "将会议日期、建议会议审议的议题，通知常务委员会组成人员和会议列席人员" else none
theorem rule_5b9d75f7c1e4_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5b9d75f7c1e4_5 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会举行会议，一般应当在会议举行日的十日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_5b9d75f7c1e4_5, and_assoc, apply_ite Option.isSome]
example : check_5b9d75f7c1e4_5 true (fun _ => true) false 1 = some "将会议日期、建议会议审议的议题，通知常务委员会组成人员和会议列席人员" := rfl
example : check_5b9d75f7c1e4_5 true (fun _ => false) false 1 = none := rfl
example : check_5b9d75f7c1e4_5 true (fun _ => true) true 1 = none := rfl
example : check_5b9d75f7c1e4_5 true (fun _ => true) false 0 = none := rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第二十九条（节选）　提质询案人对受质询机关的答复不满意的，按本规则第二十七条、第二十八条的规定，由受质询机关再作答复。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5b9d75f7c1e4_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "提质询案人对受质询机关的答复不满意的" && !excepted && true then some "按本规则第二十七条、第二十八条的规定，由受质询机关再作答复" else none
theorem rule_5b9d75f7c1e4_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5b9d75f7c1e4_29 s c e stage).isSome = true ↔
    s = true ∧ c "提质询案人对受质询机关的答复不满意的" = true ∧ e = false := by
  simp [check_5b9d75f7c1e4_29, and_assoc, apply_ite Option.isSome]
example : check_5b9d75f7c1e4_29 true (fun _ => true) false 0 = some "按本规则第二十七条、第二十八条的规定，由受质询机关再作答复" := rfl
example : check_5b9d75f7c1e4_29 true (fun _ => false) false 0 = none := rfl
example : check_5b9d75f7c1e4_29 true (fun _ => true) true 0 = none := rfl
example : check_5b9d75f7c1e4_29 false (fun _ => true) false 1 = none := rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第二十七条（节选）　工资集体合同期满或者工资集体协商双方约定的终止条件出现时,工资集体合同即行终止。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_835ef11d152a_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "工资集体合同期满或者工资集体协商双方约定的终止条件出现时" && !excepted && (stage == 2) then some "工资集体合同即行终止" else none
theorem rule_835ef11d152a_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_835ef11d152a_27 s c e stage).isSome = true ↔
    s = true ∧ c "工资集体合同期满或者工资集体协商双方约定的终止条件出现时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_835ef11d152a_27, and_assoc, apply_ite Option.isSome]
example : check_835ef11d152a_27 true (fun _ => true) false 2 = some "工资集体合同即行终止" := rfl
example : check_835ef11d152a_27 true (fun _ => false) false 2 = none := rfl
example : check_835ef11d152a_27 true (fun _ => true) true 2 = none := rfl
example : check_835ef11d152a_27 true (fun _ => true) false 0 = none := rfl

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第九条（节选）　经新型墙体材料主管部门认定，新型墙体材料产品符合国家或者本省公布的新型墙体材料目录及生产规模的，生产企业依法享受相应的税收优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5d2f0703a737_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "经新型墙体材料主管部门认定，新型墙体材料产品符合国家或者本省公布的新型墙体材料目录及生产规模的" && !excepted && true then some "生产企业依法享受相应的税收优惠" else none
theorem rule_5d2f0703a737_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5d2f0703a737_9 s c e stage).isSome = true ↔
    s = true ∧ c "经新型墙体材料主管部门认定，新型墙体材料产品符合国家或者本省公布的新型墙体材料目录及生产规模的" = true ∧ e = false := by
  simp [check_5d2f0703a737_9, and_assoc, apply_ite Option.isSome]
example : check_5d2f0703a737_9 true (fun _ => true) false 0 = some "生产企业依法享受相应的税收优惠" := rfl
example : check_5d2f0703a737_9 true (fun _ => false) false 0 = none := rfl
example : check_5d2f0703a737_9 true (fun _ => true) true 0 = none := rfl
example : check_5d2f0703a737_9 false (fun _ => true) false 1 = none := rfl

/- 《江西省保护人民代表大会代表人身自由的规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920a9d7e8d243d
原文节选
第八条（节选）　对同时担任两级以上的县级以上人民代表大会代表实施本规定第三条第一款规定的刑事审判以及强制措施或者处罚时，决定或者批准机关应当分别报代表所属的各级人民代表大会主席团或者常务委员会许可，由代表所属的上级人民代表大会主席团或者常务委员会征求代表所属的下级人民代表大会主席团或者常务委员会的意见后，作出是否许可的答复，然后将答复情况告知代表所属的下级人民代表大会主席团或者常务委员会。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_884a6399b243_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "对同时担任两级以上的县级以上人民代表大会代表实施本规定第三条第一款规定的刑事审判以及强制措施或者处罚时，决定或者批准机关应当分别报代表所属的各级人民代表大会主席团或者常务委员会许可，由代表所属的上级人民代表大会主席团或者常务委员会征求代表所属的下级人民代表大会主席团或者常务委员会的意见后" && !excepted && (stage == 3) then some "作出是否许可的答复，然后将答复情况告知代表所属的下级人民代表大会主席团或者常务委员会" else none
theorem rule_884a6399b243_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_884a6399b243_8 s c e stage).isSome = true ↔
    s = true ∧ c "对同时担任两级以上的县级以上人民代表大会代表实施本规定第三条第一款规定的刑事审判以及强制措施或者处罚时，决定或者批准机关应当分别报代表所属的各级人民代表大会主席团或者常务委员会许可，由代表所属的上级人民代表大会主席团或者常务委员会征求代表所属的下级人民代表大会主席团或者常务委员会的意见后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_884a6399b243_8, and_assoc, apply_ite Option.isSome]
example : check_884a6399b243_8 true (fun _ => true) false 3 = some "作出是否许可的答复，然后将答复情况告知代表所属的下级人民代表大会主席团或者常务委员会" := rfl
example : check_884a6399b243_8 true (fun _ => false) false 3 = none := rfl
example : check_884a6399b243_8 true (fun _ => true) true 3 = none := rfl
example : check_884a6399b243_8 true (fun _ => true) false 0 = none := rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第二十九条（节选）　任何单位和个人不得擅自移动、损坏鄱阳湖国家级自然保护区核心区的最低水位线标志桩，当湖水低于最低水位线时，未经鄱阳湖国家级自然保护区管理机构同意，不得引水出湖。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8654a3aeaf9c_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "任何单位和个人不得擅自移动、损坏鄱阳湖国家级自然保护区核心区的最低水位线标志桩，当湖水低于最低水位线时" && !excepted && (stage == 2) then some "未经鄱阳湖国家级自然保护区管理机构同意，不得引水出湖" else none
theorem rule_8654a3aeaf9c_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8654a3aeaf9c_29 s c e stage).isSome = true ↔
    s = true ∧ c "任何单位和个人不得擅自移动、损坏鄱阳湖国家级自然保护区核心区的最低水位线标志桩，当湖水低于最低水位线时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_8654a3aeaf9c_29, and_assoc, apply_ite Option.isSome]
example : check_8654a3aeaf9c_29 true (fun _ => true) false 2 = some "未经鄱阳湖国家级自然保护区管理机构同意，不得引水出湖" := rfl
example : check_8654a3aeaf9c_29 true (fun _ => false) false 2 = none := rfl
example : check_8654a3aeaf9c_29 true (fun _ => true) true 2 = none := rfl
example : check_8654a3aeaf9c_29 true (fun _ => true) false 0 = none := rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第四十四条（节选）　对于破坏候鸟资源的行为，法律规定的机关和有关组织向人民法院提起公益诉讼的，检察机关和县级以上人民政府林业主管部门及有关部门依法给予支持。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8654a3aeaf9c_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对于破坏候鸟资源的行为，法律规定的机关和有关组织向人民法院提起公益诉讼的" && !excepted && true then some "检察机关和县级以上人民政府林业主管部门及有关部门依法给予支持" else none
theorem rule_8654a3aeaf9c_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8654a3aeaf9c_44 s c e stage).isSome = true ↔
    s = true ∧ c "对于破坏候鸟资源的行为，法律规定的机关和有关组织向人民法院提起公益诉讼的" = true ∧ e = false := by
  simp [check_8654a3aeaf9c_44, and_assoc, apply_ite Option.isSome]
example : check_8654a3aeaf9c_44 true (fun _ => true) false 0 = some "检察机关和县级以上人民政府林业主管部门及有关部门依法给予支持" := rfl
example : check_8654a3aeaf9c_44 true (fun _ => false) false 0 = none := rfl
example : check_8654a3aeaf9c_44 true (fun _ => true) true 0 = none := rfl
example : check_8654a3aeaf9c_44 false (fun _ => true) false 1 = none := rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第三十八条（节选）　抚恤优待对象具有双重或者多重抚恤优待身份的，其抚恤金或者定期定量补助、生活补助按照标准最高的一种发给。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4fc0fa2ae057_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "抚恤优待对象具有双重或者多重抚恤优待身份的" && !excepted && true then some "其抚恤金或者定期定量补助、生活补助按照标准最高的一种发给" else none
theorem rule_4fc0fa2ae057_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4fc0fa2ae057_38 s c e stage).isSome = true ↔
    s = true ∧ c "抚恤优待对象具有双重或者多重抚恤优待身份的" = true ∧ e = false := by
  simp [check_4fc0fa2ae057_38, and_assoc, apply_ite Option.isSome]
example : check_4fc0fa2ae057_38 true (fun _ => true) false 0 = some "其抚恤金或者定期定量补助、生活补助按照标准最高的一种发给" := rfl
example : check_4fc0fa2ae057_38 true (fun _ => false) false 0 = none := rfl
example : check_4fc0fa2ae057_38 true (fun _ => true) true 0 = none := rfl
example : check_4fc0fa2ae057_38 false (fun _ => true) false 1 = none := rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第十四条（节选）　对管辖有争议的，报请争议双方共同的上一级人力资源和社会保障主管部门指定管辖。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_03cd4416a7de_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对管辖有争议的" && !excepted && true then some "报请争议双方共同的上一级人力资源和社会保障主管部门指定管辖" else none
theorem rule_03cd4416a7de_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_03cd4416a7de_14 s c e stage).isSome = true ↔
    s = true ∧ c "对管辖有争议的" = true ∧ e = false := by
  simp [check_03cd4416a7de_14, and_assoc, apply_ite Option.isSome]
example : check_03cd4416a7de_14 true (fun _ => true) false 0 = some "报请争议双方共同的上一级人力资源和社会保障主管部门指定管辖" := rfl
example : check_03cd4416a7de_14 true (fun _ => false) false 0 = none := rfl
example : check_03cd4416a7de_14 true (fun _ => true) true 0 = none := rfl
example : check_03cd4416a7de_14 false (fun _ => true) false 1 = none := rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第十七条（节选）　故意向被中断供电的窃电者转供电的，供电企业可以对转供电者中断供电，转供电者应当承担擅自供出电源的违约使用电费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d0bce740ef96_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "故意向被中断供电的窃电者转供电的" && !excepted && true then some "供电企业可以对转供电者中断供电，转供电者应当承担擅自供出电源的违约使用电费" else none
theorem rule_d0bce740ef96_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d0bce740ef96_17 s c e stage).isSome = true ↔
    s = true ∧ c "故意向被中断供电的窃电者转供电的" = true ∧ e = false := by
  simp [check_d0bce740ef96_17, and_assoc, apply_ite Option.isSome]
example : check_d0bce740ef96_17 true (fun _ => true) false 0 = some "供电企业可以对转供电者中断供电，转供电者应当承担擅自供出电源的违约使用电费" := rfl
example : check_d0bce740ef96_17 true (fun _ => false) false 0 = none := rfl
example : check_d0bce740ef96_17 true (fun _ => true) true 0 = none := rfl
example : check_d0bce740ef96_17 false (fun _ => true) false 1 = none := rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第二十一条（节选）　患间歇性精神病的选民，列入选民名单，选举时发病的，不行使选举权利。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a29e12877af3_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "患间歇性精神病的选民，列入选民名单，选举时发病的" && !excepted && true then some "不行使选举权利" else none
theorem rule_a29e12877af3_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a29e12877af3_21 s c e stage).isSome = true ↔
    s = true ∧ c "患间歇性精神病的选民，列入选民名单，选举时发病的" = true ∧ e = false := by
  simp [check_a29e12877af3_21, and_assoc, apply_ite Option.isSome]
example : check_a29e12877af3_21 true (fun _ => true) false 0 = some "不行使选举权利" := rfl
example : check_a29e12877af3_21 true (fun _ => false) false 0 = none := rfl
example : check_a29e12877af3_21 true (fun _ => true) true 0 = none := rfl
example : check_a29e12877af3_21 false (fun _ => true) false 1 = none := rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第二十一条（节选）　发生前款所列事故或者事件时，宗教活动场所应当立即报告所在地的县级人民政府宗教事务部门。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6d7e5fd787dc_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "发生前款所列事故或者事件时" && !excepted && (stage == 2) then some "宗教活动场所应当立即报告所在地的县级人民政府宗教事务部门" else none
theorem rule_6d7e5fd787dc_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6d7e5fd787dc_21 s c e stage).isSome = true ↔
    s = true ∧ c "发生前款所列事故或者事件时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_6d7e5fd787dc_21, and_assoc, apply_ite Option.isSome]
example : check_6d7e5fd787dc_21 true (fun _ => true) false 2 = some "宗教活动场所应当立即报告所在地的县级人民政府宗教事务部门" := rfl
example : check_6d7e5fd787dc_21 true (fun _ => false) false 2 = none := rfl
example : check_6d7e5fd787dc_21 true (fun _ => true) true 2 = none := rfl
example : check_6d7e5fd787dc_21 true (fun _ => true) false 0 = none := rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第三十五条（节选）　任何组织和个人强迫进行土地承包经营权互换、转让或者土地经营权流转的，该互换、转让或者流转无效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e091b4510f99_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "任何组织和个人强迫进行土地承包经营权互换、转让或者土地经营权流转的" && !excepted && true then some "该互换、转让或者流转无效" else none
theorem rule_e091b4510f99_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e091b4510f99_35 s c e stage).isSome = true ↔
    s = true ∧ c "任何组织和个人强迫进行土地承包经营权互换、转让或者土地经营权流转的" = true ∧ e = false := by
  simp [check_e091b4510f99_35, and_assoc, apply_ite Option.isSome]
example : check_e091b4510f99_35 true (fun _ => true) false 0 = some "该互换、转让或者流转无效" := rfl
example : check_e091b4510f99_35 true (fun _ => false) false 0 = none := rfl
example : check_e091b4510f99_35 true (fun _ => true) true 0 = none := rfl
example : check_e091b4510f99_35 false (fun _ => true) false 1 = none := rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第九条（节选）　支持台湾同胞投资企业转型升级，开展技术改造和设备更新，符合条件的，享受本省企业同等政策待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_287fae14f6aa_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "支持台湾同胞投资企业转型升级，开展技术改造和设备更新，符合条件的" && !excepted && true then some "享受本省企业同等政策待遇" else none
theorem rule_287fae14f6aa_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_287fae14f6aa_9 s c e stage).isSome = true ↔
    s = true ∧ c "支持台湾同胞投资企业转型升级，开展技术改造和设备更新，符合条件的" = true ∧ e = false := by
  simp [check_287fae14f6aa_9, and_assoc, apply_ite Option.isSome]
example : check_287fae14f6aa_9 true (fun _ => true) false 0 = some "享受本省企业同等政策待遇" := rfl
example : check_287fae14f6aa_9 true (fun _ => false) false 0 = none := rfl
example : check_287fae14f6aa_9 true (fun _ => true) true 0 = none := rfl
example : check_287fae14f6aa_9 false (fun _ => true) false 1 = none := rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第十五条（节选）　居民委员会成员当选后，由选举领导小组当场宣布选举结果，并报当地人民政府民政主管部门和街道办事处备案，由当地人民政府民政主管部门和街道办事处颁发全省统一式样的当选证书。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cd1eb8dfc463_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "居民委员会成员当选后" && !excepted && (stage == 3) then some "由选举领导小组当场宣布选举结果，并报当地人民政府民政主管部门和街道办事处备案，由当地人民政府民政主管部门和街道办事处颁发全省统一式样的当选证书" else none
theorem rule_cd1eb8dfc463_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cd1eb8dfc463_15 s c e stage).isSome = true ↔
    s = true ∧ c "居民委员会成员当选后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_cd1eb8dfc463_15, and_assoc, apply_ite Option.isSome]
example : check_cd1eb8dfc463_15 true (fun _ => true) false 3 = some "由选举领导小组当场宣布选举结果，并报当地人民政府民政主管部门和街道办事处备案，由当地人民政府民政主管部门和街道办事处颁发全省统一式样的当选证书" := rfl
example : check_cd1eb8dfc463_15 true (fun _ => false) false 3 = none := rfl
example : check_cd1eb8dfc463_15 true (fun _ => true) true 3 = none := rfl
example : check_cd1eb8dfc463_15 true (fun _ => true) false 0 = none := rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第十八条（节选）　在少数民族聚居地、国家认定的贫困县或者省认定的贫困乡从事教育教学工作满十年，或者在其他地区从事教育教学工作满十五年的教师，其子女报考本省师范院校的，录取时，享受省教育行政部门规定的优惠条件。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_653be1cb680f_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在少数民族聚居地、国家认定的贫困县或者省认定的贫困乡从事教育教学工作满十年，或者在其他地区从事教育教学工作满十五年的教师，其子女报考本省师范院校的，录取时" && !excepted && (stage == 2) then some "享受省教育行政部门规定的优惠条件" else none
theorem rule_653be1cb680f_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_653be1cb680f_18 s c e stage).isSome = true ↔
    s = true ∧ c "在少数民族聚居地、国家认定的贫困县或者省认定的贫困乡从事教育教学工作满十年，或者在其他地区从事教育教学工作满十五年的教师，其子女报考本省师范院校的，录取时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_653be1cb680f_18, and_assoc, apply_ite Option.isSome]
example : check_653be1cb680f_18 true (fun _ => true) false 2 = some "享受省教育行政部门规定的优惠条件" := rfl
example : check_653be1cb680f_18 true (fun _ => false) false 2 = none := rfl
example : check_653be1cb680f_18 true (fun _ => true) true 2 = none := rfl
example : check_653be1cb680f_18 true (fun _ => true) false 0 = none := rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第二十一条（节选）　经营者以消费者购买商品或者接受服务为条件，以奖励、赠与、返券等促销形式向消费者提供商品或者服务的，不免除经营者对该奖品、赠品或者奖励、赠与的服务所承担的退货、更换、重作、修理以及其他责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_35382b1984c0_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "经营者以消费者购买商品或者接受服务为条件，以奖励、赠与、返券等促销形式向消费者提供商品或者服务的" && !excepted && true then some "不免除经营者对该奖品、赠品或者奖励、赠与的服务所承担的退货、更换、重作、修理以及其他责任" else none
theorem rule_35382b1984c0_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_35382b1984c0_21 s c e stage).isSome = true ↔
    s = true ∧ c "经营者以消费者购买商品或者接受服务为条件，以奖励、赠与、返券等促销形式向消费者提供商品或者服务的" = true ∧ e = false := by
  simp [check_35382b1984c0_21, and_assoc, apply_ite Option.isSome]
example : check_35382b1984c0_21 true (fun _ => true) false 0 = some "不免除经营者对该奖品、赠品或者奖励、赠与的服务所承担的退货、更换、重作、修理以及其他责任" := rfl
example : check_35382b1984c0_21 true (fun _ => false) false 0 = none := rfl
example : check_35382b1984c0_21 true (fun _ => true) true 0 = none := rfl
example : check_35382b1984c0_21 false (fun _ => true) false 1 = none := rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第十八条（节选）　政府投资和以政府投资为主的建设项目，建设单位或者代建单位可以在招标文件中载明或者与承接项目的单位在合同中约定，建设项目被纳入审计项目计划的，审计结果作为工程结算的依据。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b27ad4300a79_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "政府投资和以政府投资为主的建设项目，建设单位或者代建单位可以在招标文件中载明或者与承接项目的单位在合同中约定，建设项目被纳入审计项目计划的" && !excepted && true then some "审计结果作为工程结算的依据" else none
theorem rule_b27ad4300a79_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b27ad4300a79_18 s c e stage).isSome = true ↔
    s = true ∧ c "政府投资和以政府投资为主的建设项目，建设单位或者代建单位可以在招标文件中载明或者与承接项目的单位在合同中约定，建设项目被纳入审计项目计划的" = true ∧ e = false := by
  simp [check_b27ad4300a79_18, and_assoc, apply_ite Option.isSome]
example : check_b27ad4300a79_18 true (fun _ => true) false 0 = some "审计结果作为工程结算的依据" := rfl
example : check_b27ad4300a79_18 true (fun _ => false) false 0 = none := rfl
example : check_b27ad4300a79_18 true (fun _ => true) true 0 = none := rfl
example : check_b27ad4300a79_18 false (fun _ => true) false 1 = none := rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第十五条（节选）　山林权属争议由当事人自行协商达成协议或经调解达成协议的，均应制作协议书，明确山林的四至，并由当事人双方实地设置固定界标并附四至地形图。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a044e6e804ab_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "山林权属争议由当事人自行协商达成协议或经调解达成协议的" && !excepted && true then some "均应制作协议书，明确山林的四至，并由当事人双方实地设置固定界标并附四至地形图" else none
theorem rule_a044e6e804ab_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a044e6e804ab_15 s c e stage).isSome = true ↔
    s = true ∧ c "山林权属争议由当事人自行协商达成协议或经调解达成协议的" = true ∧ e = false := by
  simp [check_a044e6e804ab_15, and_assoc, apply_ite Option.isSome]
example : check_a044e6e804ab_15 true (fun _ => true) false 0 = some "均应制作协议书，明确山林的四至，并由当事人双方实地设置固定界标并附四至地形图" := rfl
example : check_a044e6e804ab_15 true (fun _ => false) false 0 = none := rfl
example : check_a044e6e804ab_15 true (fun _ => true) true 0 = none := rfl
example : check_a044e6e804ab_15 false (fun _ => true) false 1 = none := rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第二十一条（节选）　林业三定时期未确定权属的，参照农业合作化、四固定时期确定的权属处理；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a044e6e804ab_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "林业三定时期未确定权属的" && !excepted && true then some "参照农业合作化、四固定时期确定的权属处理" else none
theorem rule_a044e6e804ab_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a044e6e804ab_21 s c e stage).isSome = true ↔
    s = true ∧ c "林业三定时期未确定权属的" = true ∧ e = false := by
  simp [check_a044e6e804ab_21, and_assoc, apply_ite Option.isSome]
example : check_a044e6e804ab_21 true (fun _ => true) false 0 = some "参照农业合作化、四固定时期确定的权属处理" := rfl
example : check_a044e6e804ab_21 true (fun _ => false) false 0 = none := rfl
example : check_a044e6e804ab_21 true (fun _ => true) true 0 = none := rfl
example : check_a044e6e804ab_21 false (fun _ => true) false 1 = none := rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第二十三条（节选）　协商不成的，系天然林或荒山荒地的，按山权、林权各半的原则并结合自然地形处理；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a044e6e804ab_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "协商不成的，系天然林或荒山荒地的" && !excepted && true then some "按山权、林权各半的原则并结合自然地形处理" else none
theorem rule_a044e6e804ab_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a044e6e804ab_23 s c e stage).isSome = true ↔
    s = true ∧ c "协商不成的，系天然林或荒山荒地的" = true ∧ e = false := by
  simp [check_a044e6e804ab_23, and_assoc, apply_ite Option.isSome]
example : check_a044e6e804ab_23 true (fun _ => true) false 0 = some "按山权、林权各半的原则并结合自然地形处理" := rfl
example : check_a044e6e804ab_23 true (fun _ => false) false 0 = none := rfl
example : check_a044e6e804ab_23 true (fun _ => true) true 0 = none := rfl
example : check_a044e6e804ab_23 false (fun _ => true) false 1 = none := rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第二十四条（节选）　凡经人民政府划定的国有林，或当地农村集体所有制单位赠送给全民所有制单位的山林发生权属争议时，全民所有制单位能出示当时有权批准的机关的批准文件、或协议协约、或赠送书等有关证据，或提供自划定或赠送以来经营管理情况的，其山林所有权应归国家所有，全民所有制单位的经营管理权维持不变。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a044e6e804ab_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "凡经人民政府划定的国有林，或当地农村集体所有制单位赠送给全民所有制单位的山林发生权属争议时，全民所有制单位能出示当时有权批准的机关的批准文件、或协议协约、或赠送书等有关证据，或提供自划定或赠送以来经营管理情况的" && !excepted && true then some "其山林所有权应归国家所有，全民所有制单位的经营管理权维持不变" else none
theorem rule_a044e6e804ab_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a044e6e804ab_24 s c e stage).isSome = true ↔
    s = true ∧ c "凡经人民政府划定的国有林，或当地农村集体所有制单位赠送给全民所有制单位的山林发生权属争议时，全民所有制单位能出示当时有权批准的机关的批准文件、或协议协约、或赠送书等有关证据，或提供自划定或赠送以来经营管理情况的" = true ∧ e = false := by
  simp [check_a044e6e804ab_24, and_assoc, apply_ite Option.isSome]
example : check_a044e6e804ab_24 true (fun _ => true) false 0 = some "其山林所有权应归国家所有，全民所有制单位的经营管理权维持不变" := rfl
example : check_a044e6e804ab_24 true (fun _ => false) false 0 = none := rfl
example : check_a044e6e804ab_24 true (fun _ => true) true 0 = none := rfl
example : check_a044e6e804ab_24 false (fun _ => true) false 1 = none := rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第二十五条（节选）　人民政府安置移民时，在移民新居住地划定归其所有或经营管理的山林，已划定的山林所有权或经营管理权不变。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a044e6e804ab_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "人民政府安置移民时" && !excepted && (stage == 2) then some "在移民新居住地划定归其所有或经营管理的山林，已划定的山林所有权或经营管理权不变" else none
theorem rule_a044e6e804ab_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a044e6e804ab_25 s c e stage).isSome = true ↔
    s = true ∧ c "人民政府安置移民时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_a044e6e804ab_25, and_assoc, apply_ite Option.isSome]
example : check_a044e6e804ab_25 true (fun _ => true) false 2 = some "在移民新居住地划定归其所有或经营管理的山林，已划定的山林所有权或经营管理权不变" := rfl
example : check_a044e6e804ab_25 true (fun _ => false) false 2 = none := rfl
example : check_a044e6e804ab_25 true (fun _ => true) true 2 = none := rfl
example : check_a044e6e804ab_25 true (fun _ => true) false 0 = none := rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第二十七条（节选）　在土地改革后农业合作化前，因迁居、婚姻等原因随带或赠送给他人的山林，接受一方办理了山林入社手续的，属接受一方社队（乡、村）集体所有。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a044e6e804ab_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在土地改革后农业合作化前，因迁居、婚姻等原因随带或赠送给他人的山林，接受一方办理了山林入社手续的" && !excepted && true then some "属接受一方社队（乡、村）集体所有" else none
theorem rule_a044e6e804ab_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a044e6e804ab_27 s c e stage).isSome = true ↔
    s = true ∧ c "在土地改革后农业合作化前，因迁居、婚姻等原因随带或赠送给他人的山林，接受一方办理了山林入社手续的" = true ∧ e = false := by
  simp [check_a044e6e804ab_27, and_assoc, apply_ite Option.isSome]
example : check_a044e6e804ab_27 true (fun _ => true) false 0 = some "属接受一方社队（乡、村）集体所有" := rfl
example : check_a044e6e804ab_27 true (fun _ => false) false 0 = none := rfl
example : check_a044e6e804ab_27 true (fun _ => true) true 0 = none := rfl
example : check_a044e6e804ab_27 false (fun _ => true) false 1 = none := rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第二十九条（节选）　土地证、协议书、判决（裁定）书等有关证据载明的山林面积与实际不符的，以其载明的四至为准，确定权属。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a044e6e804ab_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "土地证、协议书、判决（裁定）书等有关证据载明的山林面积与实际不符的" && !excepted && true then some "以其载明的四至为准，确定权属" else none
theorem rule_a044e6e804ab_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a044e6e804ab_29 s c e stage).isSome = true ↔
    s = true ∧ c "土地证、协议书、判决（裁定）书等有关证据载明的山林面积与实际不符的" = true ∧ e = false := by
  simp [check_a044e6e804ab_29, and_assoc, apply_ite Option.isSome]
example : check_a044e6e804ab_29 true (fun _ => true) false 0 = some "以其载明的四至为准，确定权属" := rfl
example : check_a044e6e804ab_29 true (fun _ => false) false 0 = none := rfl
example : check_a044e6e804ab_29 true (fun _ => true) true 0 = none := rfl
example : check_a044e6e804ab_29 false (fun _ => true) false 1 = none := rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第三十条（节选）　对发生权属争议的山林，双方证据不足，难以认定，经多次协商又达不成协议，依照本办法规定又难以划定权属界线确定其权属的，可决定收归国有，并由省人民政府或省自然资源主管部门决定管理办法。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a044e6e804ab_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对发生权属争议的山林，双方证据不足，难以认定，经多次协商又达不成协议，依照本办法规定又难以划定权属界线确定其权属的" && !excepted && true then some "可决定收归国有，并由省人民政府或省自然资源主管部门决定管理办法" else none
theorem rule_a044e6e804ab_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a044e6e804ab_30 s c e stage).isSome = true ↔
    s = true ∧ c "对发生权属争议的山林，双方证据不足，难以认定，经多次协商又达不成协议，依照本办法规定又难以划定权属界线确定其权属的" = true ∧ e = false := by
  simp [check_a044e6e804ab_30, and_assoc, apply_ite Option.isSome]
example : check_a044e6e804ab_30 true (fun _ => true) false 0 = some "可决定收归国有，并由省人民政府或省自然资源主管部门决定管理办法" := rfl
example : check_a044e6e804ab_30 true (fun _ => false) false 0 = none := rfl
example : check_a044e6e804ab_30 true (fun _ => true) true 0 = none := rfl
example : check_a044e6e804ab_30 false (fun _ => true) false 1 = none := rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第二十条（节选）　参加体格检查和政治考核工作人员在从事体格检查和政治考核工作期间，在原单位享受的待遇不变。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b1f4b07838ae_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "参加体格检查和政治考核工作人员在从事体格检查和政治考核工作期间" && !excepted && (stage == 2) then some "在原单位享受的待遇不变" else none
theorem rule_b1f4b07838ae_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b1f4b07838ae_20 s c e stage).isSome = true ↔
    s = true ∧ c "参加体格检查和政治考核工作人员在从事体格检查和政治考核工作期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_b1f4b07838ae_20, and_assoc, apply_ite Option.isSome]
example : check_b1f4b07838ae_20 true (fun _ => true) false 2 = some "在原单位享受的待遇不变" := rfl
example : check_b1f4b07838ae_20 true (fun _ => false) false 2 = none := rfl
example : check_b1f4b07838ae_20 true (fun _ => true) true 2 = none := rfl
example : check_b1f4b07838ae_20 true (fun _ => true) false 0 = none := rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第二十三条（节选）　新购机动车达到本省执行的机动车排气污染物排放标准的，办理机动车注册登记时免予环保检验。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3ba297b75882_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "新购机动车达到本省执行的机动车排气污染物排放标准的" && !excepted && true then some "办理机动车注册登记时免予环保检验" else none
theorem rule_3ba297b75882_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3ba297b75882_23 s c e stage).isSome = true ↔
    s = true ∧ c "新购机动车达到本省执行的机动车排气污染物排放标准的" = true ∧ e = false := by
  simp [check_3ba297b75882_23, and_assoc, apply_ite Option.isSome]
example : check_3ba297b75882_23 true (fun _ => true) false 0 = some "办理机动车注册登记时免予环保检验" := rfl
example : check_3ba297b75882_23 true (fun _ => false) false 0 = none := rfl
example : check_3ba297b75882_23 true (fun _ => true) true 0 = none := rfl
example : check_3ba297b75882_23 false (fun _ => true) false 1 = none := rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第九条（节选）　森林资源转让后，依托森林、林木、林地生存的野生动物、重点保护的野生植物的保护义务和责任同时转移。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9b197cccc512_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "森林资源转让后" && !excepted && (stage == 3) then some "依托森林、林木、林地生存的野生动物、重点保护的野生植物的保护义务和责任同时转移" else none
theorem rule_9b197cccc512_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9b197cccc512_9 s c e stage).isSome = true ↔
    s = true ∧ c "森林资源转让后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_9b197cccc512_9, and_assoc, apply_ite Option.isSome]
example : check_9b197cccc512_9 true (fun _ => true) false 3 = some "依托森林、林木、林地生存的野生动物、重点保护的野生植物的保护义务和责任同时转移" := rfl
example : check_9b197cccc512_9 true (fun _ => false) false 3 = none := rfl
example : check_9b197cccc512_9 true (fun _ => true) true 3 = none := rfl
example : check_9b197cccc512_9 true (fun _ => true) false 0 = none := rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第四十二条（节选）　森林防火专用车辆执行扑救森林火灾任务时，在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制，其他车辆和行人应当让行。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_06fceebdb4c2_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "森林防火专用车辆执行扑救森林火灾任务时" && !excepted && (stage == 2) then some "在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制，其他车辆和行人应当让行" else none
theorem rule_06fceebdb4c2_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_06fceebdb4c2_42 s c e stage).isSome = true ↔
    s = true ∧ c "森林防火专用车辆执行扑救森林火灾任务时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_06fceebdb4c2_42, and_assoc, apply_ite Option.isSome]
example : check_06fceebdb4c2_42 true (fun _ => true) false 2 = some "在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制，其他车辆和行人应当让行" := rfl
example : check_06fceebdb4c2_42 true (fun _ => false) false 2 = none := rfl
example : check_06fceebdb4c2_42 true (fun _ => true) true 2 = none := rfl
example : check_06fceebdb4c2_42 true (fun _ => true) false 0 = none := rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第六十条（节选）　县（市、区）残疾人联合会按照国家规定的残疾标准和程序组织残疾评定，经评定符合残疾人标准的，报经设区的市残疾人联合会审核批准后，发放残疾人证。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2d81521eaaf1_60 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县（市、区）残疾人联合会按照国家规定的残疾标准和程序组织残疾评定，经评定符合残疾人标准的，报经设区的市残疾人联合会审核批准后" && !excepted && (stage == 3) then some "发放残疾人证" else none
theorem rule_2d81521eaaf1_60 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2d81521eaaf1_60 s c e stage).isSome = true ↔
    s = true ∧ c "县（市、区）残疾人联合会按照国家规定的残疾标准和程序组织残疾评定，经评定符合残疾人标准的，报经设区的市残疾人联合会审核批准后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_2d81521eaaf1_60, and_assoc, apply_ite Option.isSome]
example : check_2d81521eaaf1_60 true (fun _ => true) false 3 = some "发放残疾人证" := rfl
example : check_2d81521eaaf1_60 true (fun _ => false) false 3 = none := rfl
example : check_2d81521eaaf1_60 true (fun _ => true) true 3 = none := rfl
example : check_2d81521eaaf1_60 true (fun _ => true) false 0 = none := rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第三十四条（节选）　发生严重干旱、重大水污染事故、城乡饮水安全受到威胁、生态应急调水等特殊情况时，县级以上人民政府水行政主管部门应当按照应急调度预案，实行应急调度，相关流域的人民政府、有关部门以及灌溉、供水、水电等水工程的管理者、使用者、所有者必须执行。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a0bbe7789089_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "发生严重干旱、重大水污染事故、城乡饮水安全受到威胁、生态应急调水等特殊情况时" && !excepted && (stage == 2) then some "县级以上人民政府水行政主管部门应当按照应急调度预案，实行应急调度，相关流域的人民政府、有关部门以及灌溉、供水、水电等水工程的管理者、使用者、所有者必须执行" else none
theorem rule_a0bbe7789089_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a0bbe7789089_34 s c e stage).isSome = true ↔
    s = true ∧ c "发生严重干旱、重大水污染事故、城乡饮水安全受到威胁、生态应急调水等特殊情况时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_a0bbe7789089_34, and_assoc, apply_ite Option.isSome]
example : check_a0bbe7789089_34 true (fun _ => true) false 2 = some "县级以上人民政府水行政主管部门应当按照应急调度预案，实行应急调度，相关流域的人民政府、有关部门以及灌溉、供水、水电等水工程的管理者、使用者、所有者必须执行" := rfl
example : check_a0bbe7789089_34 true (fun _ => false) false 2 = none := rfl
example : check_a0bbe7789089_34 true (fun _ => true) true 2 = none := rfl
example : check_a0bbe7789089_34 true (fun _ => true) false 0 = none := rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第六条（节选）　涉案物品价格鉴证机构出具的涉案物品价格鉴证结论，经委托单位依法确认后，作为办理案件过程中认定涉案物品价格的依据。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d005060d1f86_6 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "涉案物品价格鉴证机构出具的涉案物品价格鉴证结论，经委托单位依法确认后" && !excepted && (stage == 3) then some "作为办理案件过程中认定涉案物品价格的依据" else none
theorem rule_d005060d1f86_6 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d005060d1f86_6 s c e stage).isSome = true ↔
    s = true ∧ c "涉案物品价格鉴证机构出具的涉案物品价格鉴证结论，经委托单位依法确认后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_d005060d1f86_6, and_assoc, apply_ite Option.isSome]
example : check_d005060d1f86_6 true (fun _ => true) false 3 = some "作为办理案件过程中认定涉案物品价格的依据" := rfl
example : check_d005060d1f86_6 true (fun _ => false) false 3 = none := rfl
example : check_d005060d1f86_6 true (fun _ => true) true 3 = none := rfl
example : check_d005060d1f86_6 true (fun _ => true) false 0 = none := rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第十条（节选）　托运或者自运烟草专卖品必须持有省或者国家烟草专卖主管部门签发的准运证，准运证核定的数量、品种、调入和调出单位与运达地点等内容与实际不符的，按无准运证运输处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e30e448815a4_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "托运或者自运烟草专卖品必须持有省或者国家烟草专卖主管部门签发的准运证，准运证核定的数量、品种、调入和调出单位与运达地点等内容与实际不符的" && !excepted && true then some "按无准运证运输处理" else none
theorem rule_e30e448815a4_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e30e448815a4_10 s c e stage).isSome = true ↔
    s = true ∧ c "托运或者自运烟草专卖品必须持有省或者国家烟草专卖主管部门签发的准运证，准运证核定的数量、品种、调入和调出单位与运达地点等内容与实际不符的" = true ∧ e = false := by
  simp [check_e30e448815a4_10, and_assoc, apply_ite Option.isSome]
example : check_e30e448815a4_10 true (fun _ => true) false 0 = some "按无准运证运输处理" := rfl
example : check_e30e448815a4_10 true (fun _ => false) false 0 = none := rfl
example : check_e30e448815a4_10 true (fun _ => true) true 0 = none := rfl
example : check_e30e448815a4_10 false (fun _ => true) false 1 = none := rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第五十六条（节选）　科学技术人员承担探索性强、风险高的财政性资金资助的科技研究开发项目，有证据能够证明已经履行了勤勉尽责义务仍不能完成该项目的，予以免责。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c0971a342a03_56 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "科学技术人员承担探索性强、风险高的财政性资金资助的科技研究开发项目，有证据能够证明已经履行了勤勉尽责义务仍不能完成该项目的" && !excepted && true then some "予以免责" else none
theorem rule_c0971a342a03_56 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c0971a342a03_56 s c e stage).isSome = true ↔
    s = true ∧ c "科学技术人员承担探索性强、风险高的财政性资金资助的科技研究开发项目，有证据能够证明已经履行了勤勉尽责义务仍不能完成该项目的" = true ∧ e = false := by
  simp [check_c0971a342a03_56, and_assoc, apply_ite Option.isSome]
example : check_c0971a342a03_56 true (fun _ => true) false 0 = some "予以免责" := rfl
example : check_c0971a342a03_56 true (fun _ => false) false 0 = none := rfl
example : check_c0971a342a03_56 true (fun _ => true) true 0 = none := rfl
example : check_c0971a342a03_56 false (fun _ => true) false 1 = none := rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第四十九条（节选）　各方面提出的意见以及其他有关资料，由常务委员会法制工作机构收集整理后，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_797d3d25c0f4_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "各方面提出的意见以及其他有关资料，由常务委员会法制工作机构收集整理后" && !excepted && (stage == 3) then some "分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议" else none
theorem rule_797d3d25c0f4_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_797d3d25c0f4_49 s c e stage).isSome = true ↔
    s = true ∧ c "各方面提出的意见以及其他有关资料，由常务委员会法制工作机构收集整理后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_797d3d25c0f4_49, and_assoc, apply_ite Option.isSome]
example : check_797d3d25c0f4_49 true (fun _ => true) false 3 = some "分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议" := rfl
example : check_797d3d25c0f4_49 true (fun _ => false) false 3 = none := rfl
example : check_797d3d25c0f4_49 true (fun _ => true) true 3 = none := rfl
example : check_797d3d25c0f4_49 true (fun _ => true) false 0 = none := rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第三十九条（节选）　两年内劳动者再次申请考核鉴定的，免除该合格科目的考核鉴定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1ca409835cf5_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "两年内劳动者再次申请考核鉴定的" && !excepted && true then some "免除该合格科目的考核鉴定" else none
theorem rule_1ca409835cf5_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1ca409835cf5_39 s c e stage).isSome = true ↔
    s = true ∧ c "两年内劳动者再次申请考核鉴定的" = true ∧ e = false := by
  simp [check_1ca409835cf5_39, and_assoc, apply_ite Option.isSome]
example : check_1ca409835cf5_39 true (fun _ => true) false 0 = some "免除该合格科目的考核鉴定" := rfl
example : check_1ca409835cf5_39 true (fun _ => false) false 0 = none := rfl
example : check_1ca409835cf5_39 true (fun _ => true) true 0 = none := rfl
example : check_1ca409835cf5_39 false (fun _ => true) false 1 = none := rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第三十七条（节选）　法定公积金按税后利润百分之十的比例提取，法定公积金累计额达到企业注册资本百分之五十以上的，可以不再提取。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_05dc7d1961b0_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "法定公积金按税后利润百分之十的比例提取，法定公积金累计额达到企业注册资本百分之五十以上的" && !excepted && true then some "可以不再提取" else none
theorem rule_05dc7d1961b0_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_05dc7d1961b0_37 s c e stage).isSome = true ↔
    s = true ∧ c "法定公积金按税后利润百分之十的比例提取，法定公积金累计额达到企业注册资本百分之五十以上的" = true ∧ e = false := by
  simp [check_05dc7d1961b0_37, and_assoc, apply_ite Option.isSome]
example : check_05dc7d1961b0_37 true (fun _ => true) false 0 = some "可以不再提取" := rfl
example : check_05dc7d1961b0_37 true (fun _ => false) false 0 = none := rfl
example : check_05dc7d1961b0_37 true (fun _ => true) true 0 = none := rfl
example : check_05dc7d1961b0_37 false (fun _ => true) false 1 = none := rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第二十二条（节选）　在县级以上人民代表大会会议期间，对本级人民政府提出的关于上一年度本级总预算执行情况与本年度本级总预算草案的报告、本级总预算草案，由代表团进行审查，并由人民代表大会财政经济委员会和有关专门委员会审查；
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3bed69c150c6_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在县级以上人民代表大会会议期间" && !excepted && (stage == 2) then some "对本级人民政府提出的关于上一年度本级总预算执行情况与本年度本级总预算草案的报告、本级总预算草案，由代表团进行审查，并由人民代表大会财政经济委员会和有关专门委员会审查" else none
theorem rule_3bed69c150c6_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3bed69c150c6_22 s c e stage).isSome = true ↔
    s = true ∧ c "在县级以上人民代表大会会议期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_3bed69c150c6_22, and_assoc, apply_ite Option.isSome]
example : check_3bed69c150c6_22 true (fun _ => true) false 2 = some "对本级人民政府提出的关于上一年度本级总预算执行情况与本年度本级总预算草案的报告、本级总预算草案，由代表团进行审查，并由人民代表大会财政经济委员会和有关专门委员会审查" := rfl
example : check_3bed69c150c6_22 true (fun _ => false) false 2 = none := rfl
example : check_3bed69c150c6_22 true (fun _ => true) true 2 = none := rfl
example : check_3bed69c150c6_22 true (fun _ => true) false 0 = none := rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第四十一条（节选）　县级以上人民代表大会常务委员会应当在每年十月底前，听取和审议本级人民政府关于上一年度地方政府债务管理情况的报告，并可以适时听取本级人民政府关于地方政府债务管理情况的专题报告。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3bed69c150c6_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民代表大会常务委员会应当在每年十月底前" && !excepted && (stage == 1) then some "听取和审议本级人民政府关于上一年度地方政府债务管理情况的报告，并可以适时听取本级人民政府关于地方政府债务管理情况的专题报告" else none
theorem rule_3bed69c150c6_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3bed69c150c6_41 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民代表大会常务委员会应当在每年十月底前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_3bed69c150c6_41, and_assoc, apply_ite Option.isSome]
example : check_3bed69c150c6_41 true (fun _ => true) false 1 = some "听取和审议本级人民政府关于上一年度地方政府债务管理情况的报告，并可以适时听取本级人民政府关于地方政府债务管理情况的专题报告" := rfl
example : check_3bed69c150c6_41 true (fun _ => false) false 1 = none := rfl
example : check_3bed69c150c6_41 true (fun _ => true) true 1 = none := rfl
example : check_3bed69c150c6_41 true (fun _ => true) false 0 = none := rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第十八条（节选）　在龙虎山和龟峰风景名胜区内从事本条例第十六条、第十七条规定的禁止范围以外的建设活动，应当经龙虎山管委会或者龟峰管委会审核后，依照有关法律、法规的规定办理审批手续。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f49e4e0b1b01_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在龙虎山和龟峰风景名胜区内从事本条例第十六条、第十七条规定的禁止范围以外的建设活动，应当经龙虎山管委会或者龟峰管委会审核后" && !excepted && (stage == 3) then some "依照有关法律、法规的规定办理审批手续" else none
theorem rule_f49e4e0b1b01_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f49e4e0b1b01_18 s c e stage).isSome = true ↔
    s = true ∧ c "在龙虎山和龟峰风景名胜区内从事本条例第十六条、第十七条规定的禁止范围以外的建设活动，应当经龙虎山管委会或者龟峰管委会审核后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_f49e4e0b1b01_18, and_assoc, apply_ite Option.isSome]
example : check_f49e4e0b1b01_18 true (fun _ => true) false 3 = some "依照有关法律、法规的规定办理审批手续" := rfl
example : check_f49e4e0b1b01_18 true (fun _ => false) false 3 = none := rfl
example : check_f49e4e0b1b01_18 true (fun _ => true) true 3 = none := rfl
example : check_f49e4e0b1b01_18 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
