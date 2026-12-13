import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第十五条（节选）　国家设立的研究开发机构、高等院校、中等职业学校将其拥有的专利许可他人独占实施或者转让的，发明人、设计人在同等条件下享有优先权。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d0d27f7af7c3_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家设立的研究开发机构、高等院校、中等职业学校将其拥有的专利许可他人独占实施或者转让的" && !excepted && true then some "发明人、设计人在同等条件下享有优先权" else none
theorem rule_d0d27f7af7c3_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d0d27f7af7c3_15 s c e stage).isSome = true ↔
    s = true ∧ c "国家设立的研究开发机构、高等院校、中等职业学校将其拥有的专利许可他人独占实施或者转让的" = true ∧ e = false := by
  simp [check_d0d27f7af7c3_15, and_assoc, apply_ite Option.isSome]
example : check_d0d27f7af7c3_15 true (fun _ => true) false 0 = some "发明人、设计人在同等条件下享有优先权" := rfl
example : check_d0d27f7af7c3_15 true (fun _ => false) false 0 = none := rfl
example : check_d0d27f7af7c3_15 true (fun _ => true) true 0 = none := rfl
example : check_d0d27f7af7c3_15 false (fun _ => true) false 1 = none := rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第十二条（节选）　因集体协商达不成一致或者未能签订集体合同的，协商代表履行职责的期限为自担任协商代表之日起六个月。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2e375e61cdda_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因集体协商达不成一致或者未能签订集体合同的" && !excepted && true then some "协商代表履行职责的期限为自担任协商代表之日起六个月" else none
theorem rule_2e375e61cdda_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2e375e61cdda_12 s c e stage).isSome = true ↔
    s = true ∧ c "因集体协商达不成一致或者未能签订集体合同的" = true ∧ e = false := by
  simp [check_2e375e61cdda_12, and_assoc, apply_ite Option.isSome]
example : check_2e375e61cdda_12 true (fun _ => true) false 0 = some "协商代表履行职责的期限为自担任协商代表之日起六个月" := rfl
example : check_2e375e61cdda_12 true (fun _ => false) false 0 = none := rfl
example : check_2e375e61cdda_12 true (fun _ => true) true 0 = none := rfl
example : check_2e375e61cdda_12 false (fun _ => true) false 1 = none := rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第五十五条（节选）　负责行政审批、事中事后监督管理的工作人员索取或者收受他人财物或者谋取其他利益,构成犯罪的,依法追究刑事责任;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cf896130120c_55 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "负责行政审批、事中事后监督管理的工作人员索取或者收受他人财物或者谋取其他利益,构成犯罪的" && !excepted && true then some "依法追究刑事责任" else none
theorem rule_cf896130120c_55 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cf896130120c_55 s c e stage).isSome = true ↔
    s = true ∧ c "负责行政审批、事中事后监督管理的工作人员索取或者收受他人财物或者谋取其他利益,构成犯罪的" = true ∧ e = false := by
  simp [check_cf896130120c_55, and_assoc, apply_ite Option.isSome]
example : check_cf896130120c_55 true (fun _ => true) false 0 = some "依法追究刑事责任" := rfl
example : check_cf896130120c_55 true (fun _ => false) false 0 = none := rfl
example : check_cf896130120c_55 true (fun _ => true) true 0 = none := rfl
example : check_cf896130120c_55 false (fun _ => true) false 1 = none := rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第四十一条（节选）　科技成果转化过程中，通过技术交易市场挂牌交易、拍卖等方式确定价格的，或者通过协议定价并在本单位及技术交易市场公示拟交易价格的，单位领导在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_71bf86719977_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "科技成果转化过程中，通过技术交易市场挂牌交易、拍卖等方式确定价格的，或者通过协议定价并在本单位及技术交易市场公示拟交易价格的" && !excepted && true then some "单位领导在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任" else none
theorem rule_71bf86719977_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_71bf86719977_41 s c e stage).isSome = true ↔
    s = true ∧ c "科技成果转化过程中，通过技术交易市场挂牌交易、拍卖等方式确定价格的，或者通过协议定价并在本单位及技术交易市场公示拟交易价格的" = true ∧ e = false := by
  simp [check_71bf86719977_41, and_assoc, apply_ite Option.isSome]
example : check_71bf86719977_41 true (fun _ => true) false 0 = some "单位领导在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任" := rfl
example : check_71bf86719977_41 true (fun _ => false) false 0 = none := rfl
example : check_71bf86719977_41 true (fun _ => true) true 0 = none := rfl
example : check_71bf86719977_41 false (fun _ => true) false 1 = none := rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第三十条（节选）　约定减轻或者免除责任的，约定无效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_452f45bcf5e9_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "约定减轻或者免除责任的" && !excepted && true then some "约定无效" else none
theorem rule_452f45bcf5e9_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_452f45bcf5e9_30 s c e stage).isSome = true ↔
    s = true ∧ c "约定减轻或者免除责任的" = true ∧ e = false := by
  simp [check_452f45bcf5e9_30, and_assoc, apply_ite Option.isSome]
example : check_452f45bcf5e9_30 true (fun _ => true) false 0 = some "约定无效" := rfl
example : check_452f45bcf5e9_30 true (fun _ => false) false 0 = none := rfl
example : check_452f45bcf5e9_30 true (fun _ => true) true 0 = none := rfl
example : check_452f45bcf5e9_30 false (fun _ => true) false 1 = none := rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第五十条（节选）　代表在任期内调离或迁出本行政区域的，其代表资格自行终止，缺额由原选区补选；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8cc259167bfe_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "代表在任期内调离或迁出本行政区域的" && !excepted && true then some "其代表资格自行终止，缺额由原选区补选" else none
theorem rule_8cc259167bfe_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8cc259167bfe_50 s c e stage).isSome = true ↔
    s = true ∧ c "代表在任期内调离或迁出本行政区域的" = true ∧ e = false := by
  simp [check_8cc259167bfe_50, and_assoc, apply_ite Option.isSome]
example : check_8cc259167bfe_50 true (fun _ => true) false 0 = some "其代表资格自行终止，缺额由原选区补选" := rfl
example : check_8cc259167bfe_50 true (fun _ => false) false 0 = none := rfl
example : check_8cc259167bfe_50 true (fun _ => true) true 0 = none := rfl
example : check_8cc259167bfe_50 false (fun _ => true) false 1 = none := rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第二十六条（节选）　县级以上各级人民代表大会常务委员会发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，应当逐级上报至省人民代表大会常务委员会，由省人民代表大会常务委员会向全国人民代表大会常务委员会书面提出合宪性审查请求。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_947ea75fd192_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "县级以上各级人民代表大会常务委员会发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的" && !excepted && true then some "应当逐级上报至省人民代表大会常务委员会，由省人民代表大会常务委员会向全国人民代表大会常务委员会书面提出合宪性审查请求" else none
theorem rule_947ea75fd192_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_947ea75fd192_26 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上各级人民代表大会常务委员会发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的" = true ∧ e = false := by
  simp [check_947ea75fd192_26, and_assoc, apply_ite Option.isSome]
example : check_947ea75fd192_26 true (fun _ => true) false 0 = some "应当逐级上报至省人民代表大会常务委员会，由省人民代表大会常务委员会向全国人民代表大会常务委员会书面提出合宪性审查请求" := rfl
example : check_947ea75fd192_26 true (fun _ => false) false 0 = none := rfl
example : check_947ea75fd192_26 true (fun _ => true) true 0 = none := rfl
example : check_947ea75fd192_26 false (fun _ => true) false 1 = none := rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第三十五条（节选）　经审查，未发现规范性文件存在本条例第二十五条所列情形的，或者制定机关根据书面审查意见已经自行修改、废止相关规范性文件的，审查终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_947ea75fd192_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "经审查，未发现规范性文件存在本条例第二十五条所列情形的，或者制定机关根据书面审查意见已经自行修改、废止相关规范性文件的" && !excepted && true then some "审查终止" else none
theorem rule_947ea75fd192_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_947ea75fd192_35 s c e stage).isSome = true ↔
    s = true ∧ c "经审查，未发现规范性文件存在本条例第二十五条所列情形的，或者制定机关根据书面审查意见已经自行修改、废止相关规范性文件的" = true ∧ e = false := by
  simp [check_947ea75fd192_35, and_assoc, apply_ite Option.isSome]
example : check_947ea75fd192_35 true (fun _ => true) false 0 = some "审查终止" := rfl
example : check_947ea75fd192_35 true (fun _ => false) false 0 = none := rfl
example : check_947ea75fd192_35 true (fun _ => true) true 0 = none := rfl
example : check_947ea75fd192_35 false (fun _ => true) false 1 = none := rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第十六条（节选）　省人大常委会组成人员在联系代表时，对代表反映的重要意见和建议，由本人或者代表写成书面材料，交代表工作部门转有关机关、组织办理并负责答复。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_595d2e57a812_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "省人大常委会组成人员在联系代表时" && !excepted && (stage == 2) then some "对代表反映的重要意见和建议，由本人或者代表写成书面材料，交代表工作部门转有关机关、组织办理并负责答复" else none
theorem rule_595d2e57a812_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_595d2e57a812_16 s c e stage).isSome = true ↔
    s = true ∧ c "省人大常委会组成人员在联系代表时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_595d2e57a812_16, and_assoc, apply_ite Option.isSome]
example : check_595d2e57a812_16 true (fun _ => true) false 2 = some "对代表反映的重要意见和建议，由本人或者代表写成书面材料，交代表工作部门转有关机关、组织办理并负责答复" := rfl
example : check_595d2e57a812_16 true (fun _ => false) false 2 = none := rfl
example : check_595d2e57a812_16 true (fun _ => true) true 2 = none := rfl
example : check_595d2e57a812_16 true (fun _ => true) false 0 = none := rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第六十条（节选）　依法征收农民集体土地所有权或者收回土地使用权的，设区的市、县（市）人民政府可以在征收或者收回批准文件生效后，要求不动产登记机构办理注销登记。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ee9f3207d4c1_60 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "依法征收农民集体土地所有权或者收回土地使用权的，设区的市、县（市）人民政府可以在征收或者收回批准文件生效后" && !excepted && (stage == 3) then some "要求不动产登记机构办理注销登记" else none
theorem rule_ee9f3207d4c1_60 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ee9f3207d4c1_60 s c e stage).isSome = true ↔
    s = true ∧ c "依法征收农民集体土地所有权或者收回土地使用权的，设区的市、县（市）人民政府可以在征收或者收回批准文件生效后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_ee9f3207d4c1_60, and_assoc, apply_ite Option.isSome]
example : check_ee9f3207d4c1_60 true (fun _ => true) false 3 = some "要求不动产登记机构办理注销登记" := rfl
example : check_ee9f3207d4c1_60 true (fun _ => false) false 3 = none := rfl
example : check_ee9f3207d4c1_60 true (fun _ => true) true 3 = none := rfl
example : check_ee9f3207d4c1_60 true (fun _ => true) false 0 = none := rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第六十二条（节选）　自然资源督察机构进行督察时，有权向有关单位和个人了解督察事项有关情况，有关单位和个人应当支持、配合土地督察工作，不得拒绝、阻碍自然资源督察机构依法履行职责。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ee9f3207d4c1_62 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "自然资源督察机构进行督察时" && !excepted && (stage == 2) then some "有权向有关单位和个人了解督察事项有关情况，有关单位和个人应当支持、配合土地督察工作，不得拒绝、阻碍自然资源督察机构依法履行职责" else none
theorem rule_ee9f3207d4c1_62 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ee9f3207d4c1_62 s c e stage).isSome = true ↔
    s = true ∧ c "自然资源督察机构进行督察时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_ee9f3207d4c1_62, and_assoc, apply_ite Option.isSome]
example : check_ee9f3207d4c1_62 true (fun _ => true) false 2 = some "有权向有关单位和个人了解督察事项有关情况，有关单位和个人应当支持、配合土地督察工作，不得拒绝、阻碍自然资源督察机构依法履行职责" := rfl
example : check_ee9f3207d4c1_62 true (fun _ => false) false 2 = none := rfl
example : check_ee9f3207d4c1_62 true (fun _ => true) true 2 = none := rfl
example : check_ee9f3207d4c1_62 true (fun _ => true) false 0 = none := rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第六十七条（节选）　企业事业单位和其他生产经营者违反法律、法规规定，造成或者可能造成严重土壤污染的，或者有关证据可能灭失、被隐匿的，生态环境主管部门和其他负有土壤污染防治监督管理职责的部门，可以依法查封、扣押有关场所、船舶、设施、设备、工具、物品。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_81c1a6dd6b79_67 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企业事业单位和其他生产经营者违反法律、法规规定，造成或者可能造成严重土壤污染的，或者有关证据可能灭失、被隐匿的" && !excepted && true then some "生态环境主管部门和其他负有土壤污染防治监督管理职责的部门，可以依法查封、扣押有关场所、船舶、设施、设备、工具、物品" else none
theorem rule_81c1a6dd6b79_67 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_81c1a6dd6b79_67 s c e stage).isSome = true ↔
    s = true ∧ c "企业事业单位和其他生产经营者违反法律、法规规定，造成或者可能造成严重土壤污染的，或者有关证据可能灭失、被隐匿的" = true ∧ e = false := by
  simp [check_81c1a6dd6b79_67, and_assoc, apply_ite Option.isSome]
example : check_81c1a6dd6b79_67 true (fun _ => true) false 0 = some "生态环境主管部门和其他负有土壤污染防治监督管理职责的部门，可以依法查封、扣押有关场所、船舶、设施、设备、工具、物品" := rfl
example : check_81c1a6dd6b79_67 true (fun _ => false) false 0 = none := rfl
example : check_81c1a6dd6b79_67 true (fun _ => true) true 0 = none := rfl
example : check_81c1a6dd6b79_67 false (fun _ => true) false 1 = none := rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第二十六条（节选）　从事基础性、公益性地质调查的，不缴纳探矿权使用费，不限定调查面积和最低勘查投入，不享有所发现矿种的优先探矿权和优先采矿权。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_edd9a7f1d50c_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "从事基础性、公益性地质调查的" && !excepted && true then some "不缴纳探矿权使用费，不限定调查面积和最低勘查投入，不享有所发现矿种的优先探矿权和优先采矿权" else none
theorem rule_edd9a7f1d50c_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_edd9a7f1d50c_26 s c e stage).isSome = true ↔
    s = true ∧ c "从事基础性、公益性地质调查的" = true ∧ e = false := by
  simp [check_edd9a7f1d50c_26, and_assoc, apply_ite Option.isSome]
example : check_edd9a7f1d50c_26 true (fun _ => true) false 0 = some "不缴纳探矿权使用费，不限定调查面积和最低勘查投入，不享有所发现矿种的优先探矿权和优先采矿权" := rfl
example : check_edd9a7f1d50c_26 true (fun _ => false) false 0 = none := rfl
example : check_edd9a7f1d50c_26 true (fun _ => true) true 0 = none := rfl
example : check_edd9a7f1d50c_26 false (fun _ => true) false 1 = none := rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第三十九条（节选）　探矿权转让后，勘查许可证的有效期为原勘查许可证的有效期减去已经进行勘查的年限的剩余期限。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_edd9a7f1d50c_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "探矿权转让后" && !excepted && (stage == 3) then some "勘查许可证的有效期为原勘查许可证的有效期减去已经进行勘查的年限的剩余期限" else none
theorem rule_edd9a7f1d50c_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_edd9a7f1d50c_39 s c e stage).isSome = true ↔
    s = true ∧ c "探矿权转让后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_edd9a7f1d50c_39, and_assoc, apply_ite Option.isSome]
example : check_edd9a7f1d50c_39 true (fun _ => true) false 3 = some "勘查许可证的有效期为原勘查许可证的有效期减去已经进行勘查的年限的剩余期限" := rfl
example : check_edd9a7f1d50c_39 true (fun _ => false) false 3 = none := rfl
example : check_edd9a7f1d50c_39 true (fun _ => true) true 3 = none := rfl
example : check_edd9a7f1d50c_39 true (fun _ => true) false 0 = none := rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第四十九条（节选）　行政复议机关违反本条例规定，无正当理由不予受理依法提出的行政复议申请或者不按照规定转送行政复议申请的，或者在法定期限内不作出行政复议决定的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_edd9a7f1d50c_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "行政复议机关违反本条例规定，无正当理由不予受理依法提出的行政复议申请或者不按照规定转送行政复议申请的，或者在法定期限内不作出行政复议决定的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员依法给予行政处分" else none
theorem rule_edd9a7f1d50c_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_edd9a7f1d50c_49 s c e stage).isSome = true ↔
    s = true ∧ c "行政复议机关违反本条例规定，无正当理由不予受理依法提出的行政复议申请或者不按照规定转送行政复议申请的，或者在法定期限内不作出行政复议决定的" = true ∧ e = false := by
  simp [check_edd9a7f1d50c_49, and_assoc, apply_ite Option.isSome]
example : check_edd9a7f1d50c_49 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员依法给予行政处分" := rfl
example : check_edd9a7f1d50c_49 true (fun _ => false) false 0 = none := rfl
example : check_edd9a7f1d50c_49 true (fun _ => true) true 0 = none := rfl
example : check_edd9a7f1d50c_49 false (fun _ => true) false 1 = none := rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第十九条（节选）　县级以上人民政府表彰或者认定的英雄、模范、先进个人，符合条件的，享受同级劳动模范或者先进工作者相应待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_98777e5c8912_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民政府表彰或者认定的英雄、模范、先进个人，符合条件的" && !excepted && true then some "享受同级劳动模范或者先进工作者相应待遇" else none
theorem rule_98777e5c8912_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_98777e5c8912_19 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民政府表彰或者认定的英雄、模范、先进个人，符合条件的" = true ∧ e = false := by
  simp [check_98777e5c8912_19, and_assoc, apply_ite Option.isSome]
example : check_98777e5c8912_19 true (fun _ => true) false 0 = some "享受同级劳动模范或者先进工作者相应待遇" := rfl
example : check_98777e5c8912_19 true (fun _ => false) false 0 = none := rfl
example : check_98777e5c8912_19 true (fun _ => true) true 0 = none := rfl
example : check_98777e5c8912_19 false (fun _ => true) false 1 = none := rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第三十五条（节选）　实施见义勇为行为造成他人财产损失，依法应当承担赔偿责任的，由见义勇为专项资金给予适当补助。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_98777e5c8912_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "实施见义勇为行为造成他人财产损失，依法应当承担赔偿责任的" && !excepted && true then some "由见义勇为专项资金给予适当补助" else none
theorem rule_98777e5c8912_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_98777e5c8912_35 s c e stage).isSome = true ↔
    s = true ∧ c "实施见义勇为行为造成他人财产损失，依法应当承担赔偿责任的" = true ∧ e = false := by
  simp [check_98777e5c8912_35, and_assoc, apply_ite Option.isSome]
example : check_98777e5c8912_35 true (fun _ => true) false 0 = some "由见义勇为专项资金给予适当补助" := rfl
example : check_98777e5c8912_35 true (fun _ => false) false 0 = none := rfl
example : check_98777e5c8912_35 true (fun _ => true) true 0 = none := rfl
example : check_98777e5c8912_35 false (fun _ => true) false 1 = none := rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第二十七条（节选）　宗教活动场所应当采取措施防范本场所内发生重大事故或者违犯宗教禁忌等伤害信教公民宗教感情、破坏民族团结、影响社会安全稳定的事件，造成后果的，依法依规处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_111af4b3a8ea_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "宗教活动场所应当采取措施防范本场所内发生重大事故或者违犯宗教禁忌等伤害信教公民宗教感情、破坏民族团结、影响社会安全稳定的事件，造成后果的" && !excepted && true then some "依法依规处理" else none
theorem rule_111af4b3a8ea_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_111af4b3a8ea_27 s c e stage).isSome = true ↔
    s = true ∧ c "宗教活动场所应当采取措施防范本场所内发生重大事故或者违犯宗教禁忌等伤害信教公民宗教感情、破坏民族团结、影响社会安全稳定的事件，造成后果的" = true ∧ e = false := by
  simp [check_111af4b3a8ea_27, and_assoc, apply_ite Option.isSome]
example : check_111af4b3a8ea_27 true (fun _ => true) false 0 = some "依法依规处理" := rfl
example : check_111af4b3a8ea_27 true (fun _ => false) false 0 = none := rfl
example : check_111af4b3a8ea_27 true (fun _ => true) true 0 = none := rfl
example : check_111af4b3a8ea_27 false (fun _ => true) false 1 = none := rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第十五条（节选）　未成年人受违法犯罪分子的引诱、胁迫实施违法犯罪行为而无法摆脱或者可能受到伤害时，任何人都有义务采取必要措施予以保护，并及时报告公安机关。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_49adac10ca29_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "未成年人受违法犯罪分子的引诱、胁迫实施违法犯罪行为而无法摆脱或者可能受到伤害时" && !excepted && (stage == 2) then some "任何人都有义务采取必要措施予以保护，并及时报告公安机关" else none
theorem rule_49adac10ca29_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_49adac10ca29_15 s c e stage).isSome = true ↔
    s = true ∧ c "未成年人受违法犯罪分子的引诱、胁迫实施违法犯罪行为而无法摆脱或者可能受到伤害时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_49adac10ca29_15, and_assoc, apply_ite Option.isSome]
example : check_49adac10ca29_15 true (fun _ => true) false 2 = some "任何人都有义务采取必要措施予以保护，并及时报告公安机关" := rfl
example : check_49adac10ca29_15 true (fun _ => false) false 2 = none := rfl
example : check_49adac10ca29_15 true (fun _ => true) true 2 = none := rfl
example : check_49adac10ca29_15 true (fun _ => true) false 0 = none := rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第四十条（节选）　国家机关、社会团体、企业事业单位等招聘、录用工作人员时，在同等条件下优先录用、聘用有良好记录的注册志愿者。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7e0768fe959d_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "国家机关、社会团体、企业事业单位等招聘、录用工作人员时" && !excepted && (stage == 2) then some "在同等条件下优先录用、聘用有良好记录的注册志愿者" else none
theorem rule_7e0768fe959d_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7e0768fe959d_40 s c e stage).isSome = true ↔
    s = true ∧ c "国家机关、社会团体、企业事业单位等招聘、录用工作人员时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_7e0768fe959d_40, and_assoc, apply_ite Option.isSome]
example : check_7e0768fe959d_40 true (fun _ => true) false 2 = some "在同等条件下优先录用、聘用有良好记录的注册志愿者" := rfl
example : check_7e0768fe959d_40 true (fun _ => false) false 2 = none := rfl
example : check_7e0768fe959d_40 true (fun _ => true) true 2 = none := rfl
example : check_7e0768fe959d_40 true (fun _ => true) false 0 = none := rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第四十七条（节选）　对物业服务区域内违反消防法律、法规的行为，物业服务人员应当及时采取合理措施予以劝阻和制止，劝阻和制止无效的，向相关部门报告并协助处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7f6d626aee9b_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对物业服务区域内违反消防法律、法规的行为，物业服务人员应当及时采取合理措施予以劝阻和制止，劝阻和制止无效的" && !excepted && true then some "向相关部门报告并协助处理" else none
theorem rule_7f6d626aee9b_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7f6d626aee9b_47 s c e stage).isSome = true ↔
    s = true ∧ c "对物业服务区域内违反消防法律、法规的行为，物业服务人员应当及时采取合理措施予以劝阻和制止，劝阻和制止无效的" = true ∧ e = false := by
  simp [check_7f6d626aee9b_47, and_assoc, apply_ite Option.isSome]
example : check_7f6d626aee9b_47 true (fun _ => true) false 0 = some "向相关部门报告并协助处理" := rfl
example : check_7f6d626aee9b_47 true (fun _ => false) false 0 = none := rfl
example : check_7f6d626aee9b_47 true (fun _ => true) true 0 = none := rfl
example : check_7f6d626aee9b_47 false (fun _ => true) false 1 = none := rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第二十二条（节选）　对冒充公安人员查禁赌博的，依法惩处。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_993d59fb52a0_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对冒充公安人员查禁赌博的" && !excepted && true then some "依法惩处" else none
theorem rule_993d59fb52a0_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_993d59fb52a0_22 s c e stage).isSome = true ↔
    s = true ∧ c "对冒充公安人员查禁赌博的" = true ∧ e = false := by
  simp [check_993d59fb52a0_22, and_assoc, apply_ite Option.isSome]
example : check_993d59fb52a0_22 true (fun _ => true) false 0 = some "依法惩处" := rfl
example : check_993d59fb52a0_22 true (fun _ => false) false 0 = none := rfl
example : check_993d59fb52a0_22 true (fun _ => true) true 0 = none := rfl
example : check_993d59fb52a0_22 false (fun _ => true) false 1 = none := rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第四十三条（节选）　强制隔离戒毒人员依法所外就医的，强制隔离戒毒场所应当将所外就医情况告知戒毒人员户籍地或者现居住地的公安机关。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4797477adf6c_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "强制隔离戒毒人员依法所外就医的" && !excepted && true then some "强制隔离戒毒场所应当将所外就医情况告知戒毒人员户籍地或者现居住地的公安机关" else none
theorem rule_4797477adf6c_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4797477adf6c_43 s c e stage).isSome = true ↔
    s = true ∧ c "强制隔离戒毒人员依法所外就医的" = true ∧ e = false := by
  simp [check_4797477adf6c_43, and_assoc, apply_ite Option.isSome]
example : check_4797477adf6c_43 true (fun _ => true) false 0 = some "强制隔离戒毒场所应当将所外就医情况告知戒毒人员户籍地或者现居住地的公安机关" := rfl
example : check_4797477adf6c_43 true (fun _ => false) false 0 = none := rfl
example : check_4797477adf6c_43 true (fun _ => true) true 0 = none := rfl
example : check_4797477adf6c_43 false (fun _ => true) false 1 = none := rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第四十七条（节选）　科技成果转化过程中，通过技术交易市场挂牌交易、拍卖等公开竞价方式确定价格的，或者通过协议定价并在本单位及技术交易市场公示拟交易价格的，科技成果转化单位相关负责人在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cbd3cffa2f55_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "科技成果转化过程中，通过技术交易市场挂牌交易、拍卖等公开竞价方式确定价格的，或者通过协议定价并在本单位及技术交易市场公示拟交易价格的" && !excepted && true then some "科技成果转化单位相关负责人在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任" else none
theorem rule_cbd3cffa2f55_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cbd3cffa2f55_47 s c e stage).isSome = true ↔
    s = true ∧ c "科技成果转化过程中，通过技术交易市场挂牌交易、拍卖等公开竞价方式确定价格的，或者通过协议定价并在本单位及技术交易市场公示拟交易价格的" = true ∧ e = false := by
  simp [check_cbd3cffa2f55_47, and_assoc, apply_ite Option.isSome]
example : check_cbd3cffa2f55_47 true (fun _ => true) false 0 = some "科技成果转化单位相关负责人在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任" := rfl
example : check_cbd3cffa2f55_47 true (fun _ => false) false 0 = none := rfl
example : check_cbd3cffa2f55_47 true (fun _ => true) true 0 = none := rfl
example : check_cbd3cffa2f55_47 false (fun _ => true) false 1 = none := rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第十六条（节选）　错案和执法过错情节轻微，危害不大的，可酌情给予责任人批评教育、责令检查、通报批评等处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cf68aa3299a4_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "错案和执法过错情节轻微，危害不大的" && !excepted && true then some "可酌情给予责任人批评教育、责令检查、通报批评等处理" else none
theorem rule_cf68aa3299a4_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cf68aa3299a4_16 s c e stage).isSome = true ↔
    s = true ∧ c "错案和执法过错情节轻微，危害不大的" = true ∧ e = false := by
  simp [check_cf68aa3299a4_16, and_assoc, apply_ite Option.isSome]
example : check_cf68aa3299a4_16 true (fun _ => true) false 0 = some "可酌情给予责任人批评教育、责令检查、通报批评等处理" := rfl
example : check_cf68aa3299a4_16 true (fun _ => false) false 0 = none := rfl
example : check_cf68aa3299a4_16 true (fun _ => true) true 0 = none := rfl
example : check_cf68aa3299a4_16 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
