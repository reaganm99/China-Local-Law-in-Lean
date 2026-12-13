import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第四十八条（节选）　县级以上地方人民政府教育行政部门和学校应当严格执行国家和本省制定的义务教育课程方案和课程计划,学校不得增加考试科目的课时或者减少非考试科目的课时,不得随意停课,并按照省人民政府教育行政部门关于中小学学期、寒暑假和作息时间的规定,控制学生在校学习时间。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_605d6b3b40ef_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上地方人民政府教育行政部门和学校应当严格执行国家和本省制定的义务教育课程方案和课程计划,学校不得增加考试科目的课时或者减少非考试科目的课时" && !excepted && (stage == 2) then some "不得随意停课,并按照省人民政府教育行政部门关于中小学学期、寒暑假和作息时间的规定,控制学生在校学习时间" else none
theorem rule_605d6b3b40ef_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_605d6b3b40ef_48 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上地方人民政府教育行政部门和学校应当严格执行国家和本省制定的义务教育课程方案和课程计划,学校不得增加考试科目的课时或者减少非考试科目的课时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_605d6b3b40ef_48, and_assoc, apply_ite Option.isSome]
example : check_605d6b3b40ef_48 true (fun _ => true) false 2 = some "不得随意停课,并按照省人民政府教育行政部门关于中小学学期、寒暑假和作息时间的规定,控制学生在校学习时间" := rfl
example : check_605d6b3b40ef_48 true (fun _ => false) false 2 = none := rfl
example : check_605d6b3b40ef_48 true (fun _ => true) true 2 = none := rfl
example : check_605d6b3b40ef_48 true (fun _ => true) false 0 = none := rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第六十一条（节选）　适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本实施办法规定送适龄儿童、少年入学接受义务教育的,由当地乡镇人民政府、街道办事处或者县级人民政府教育行政部门给予批评教育,责令限期改正。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_605d6b3b40ef_61 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本实施办法规定送适龄儿童、少年入学接受义务教育的" && !excepted && true then some "由当地乡镇人民政府、街道办事处或者县级人民政府教育行政部门给予批评教育,责令限期改正" else none
theorem rule_605d6b3b40ef_61 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_605d6b3b40ef_61 s c e stage).isSome = true ↔
    s = true ∧ c "适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本实施办法规定送适龄儿童、少年入学接受义务教育的" = true ∧ e = false := by
  simp [check_605d6b3b40ef_61, and_assoc, apply_ite Option.isSome]
example : check_605d6b3b40ef_61 true (fun _ => true) false 0 = some "由当地乡镇人民政府、街道办事处或者县级人民政府教育行政部门给予批评教育,责令限期改正" := rfl
example : check_605d6b3b40ef_61 true (fun _ => false) false 0 = none := rfl
example : check_605d6b3b40ef_61 true (fun _ => true) true 0 = none := rfl
example : check_605d6b3b40ef_61 false (fun _ => true) false 1 = none := rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第六十二条（节选）　侵占、破坏学校的校舍、场地和教育教学设施设备的,依法承担民事责任;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_605d6b3b40ef_62 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "侵占、破坏学校的校舍、场地和教育教学设施设备的" && !excepted && true then some "依法承担民事责任" else none
theorem rule_605d6b3b40ef_62 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_605d6b3b40ef_62 s c e stage).isSome = true ↔
    s = true ∧ c "侵占、破坏学校的校舍、场地和教育教学设施设备的" = true ∧ e = false := by
  simp [check_605d6b3b40ef_62, and_assoc, apply_ite Option.isSome]
example : check_605d6b3b40ef_62 true (fun _ => true) false 0 = some "依法承担民事责任" := rfl
example : check_605d6b3b40ef_62 true (fun _ => false) false 0 = none := rfl
example : check_605d6b3b40ef_62 true (fun _ => true) true 0 = none := rfl
example : check_605d6b3b40ef_62 false (fun _ => true) false 1 = none := rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第六十三条（节选）　社会组织或者个人依法举办的民办学校实施义务教育的,依照《中华人民共和国民办教育促进法》和有关法律、法规规定执行;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_605d6b3b40ef_63 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "社会组织或者个人依法举办的民办学校实施义务教育的" && !excepted && true then some "依照《中华人民共和国民办教育促进法》和有关法律、法规规定执行" else none
theorem rule_605d6b3b40ef_63 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_605d6b3b40ef_63 s c e stage).isSome = true ↔
    s = true ∧ c "社会组织或者个人依法举办的民办学校实施义务教育的" = true ∧ e = false := by
  simp [check_605d6b3b40ef_63, and_assoc, apply_ite Option.isSome]
example : check_605d6b3b40ef_63 true (fun _ => true) false 0 = some "依照《中华人民共和国民办教育促进法》和有关法律、法规规定执行" := rfl
example : check_605d6b3b40ef_63 true (fun _ => false) false 0 = none := rfl
example : check_605d6b3b40ef_63 true (fun _ => true) true 0 = none := rfl
example : check_605d6b3b40ef_63 false (fun _ => true) false 1 = none := rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第四十八条（节选）　在选民直接选举人民代表大会代表时，选区全体选民的过半数参加投票，选举有效。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9dd5f7b353fc_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在选民直接选举人民代表大会代表时" && !excepted && (stage == 2) then some "选区全体选民的过半数参加投票，选举有效" else none
theorem rule_9dd5f7b353fc_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9dd5f7b353fc_48 s c e stage).isSome = true ↔
    s = true ∧ c "在选民直接选举人民代表大会代表时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_9dd5f7b353fc_48, and_assoc, apply_ite Option.isSome]
example : check_9dd5f7b353fc_48 true (fun _ => true) false 2 = some "选区全体选民的过半数参加投票，选举有效" := rfl
example : check_9dd5f7b353fc_48 true (fun _ => false) false 2 = none := rfl
example : check_9dd5f7b353fc_48 true (fun _ => true) true 2 = none := rfl
example : check_9dd5f7b353fc_48 true (fun _ => true) false 0 = none := rfl

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第三十四条（节选）　涉嫌犯罪的,依法追究刑事责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_971ca9ff90e5_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "涉嫌犯罪的" && !excepted && true then some "依法追究刑事责任" else none
theorem rule_971ca9ff90e5_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_971ca9ff90e5_34 s c e stage).isSome = true ↔
    s = true ∧ c "涉嫌犯罪的" = true ∧ e = false := by
  simp [check_971ca9ff90e5_34, and_assoc, apply_ite Option.isSome]
example : check_971ca9ff90e5_34 true (fun _ => true) false 0 = some "依法追究刑事责任" := rfl
example : check_971ca9ff90e5_34 true (fun _ => false) false 0 = none := rfl
example : check_971ca9ff90e5_34 true (fun _ => true) true 0 = none := rfl
example : check_971ca9ff90e5_34 false (fun _ => true) false 1 = none := rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第五条（节选）　鼓励台湾同胞投资者用投资获得的收益进行再投资，其中以人民币进行再投资的，享受以外币投资同等待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_831bb188b522_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "鼓励台湾同胞投资者用投资获得的收益进行再投资，其中以人民币进行再投资的" && !excepted && true then some "享受以外币投资同等待遇" else none
theorem rule_831bb188b522_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_831bb188b522_5 s c e stage).isSome = true ↔
    s = true ∧ c "鼓励台湾同胞投资者用投资获得的收益进行再投资，其中以人民币进行再投资的" = true ∧ e = false := by
  simp [check_831bb188b522_5, and_assoc, apply_ite Option.isSome]
example : check_831bb188b522_5 true (fun _ => true) false 0 = some "享受以外币投资同等待遇" := rfl
example : check_831bb188b522_5 true (fun _ => false) false 0 = none := rfl
example : check_831bb188b522_5 true (fun _ => true) true 0 = none := rfl
example : check_831bb188b522_5 false (fun _ => true) false 1 = none := rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第十四条（节选）　支持注册地或者主要经营资产在本省的台湾同胞投资企业在大陆上市，享受本省各级人民政府支持企业上市的优惠政策，台湾同胞投资企业通过大陆上市募集资金在本省投资的，符合条件的优先列入省重点项目。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_831bb188b522_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "支持注册地或者主要经营资产在本省的台湾同胞投资企业在大陆上市，享受本省各级人民政府支持企业上市的优惠政策，台湾同胞投资企业通过大陆上市募集资金在本省投资的" && !excepted && true then some "符合条件的优先列入省重点项目" else none
theorem rule_831bb188b522_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_831bb188b522_14 s c e stage).isSome = true ↔
    s = true ∧ c "支持注册地或者主要经营资产在本省的台湾同胞投资企业在大陆上市，享受本省各级人民政府支持企业上市的优惠政策，台湾同胞投资企业通过大陆上市募集资金在本省投资的" = true ∧ e = false := by
  simp [check_831bb188b522_14, and_assoc, apply_ite Option.isSome]
example : check_831bb188b522_14 true (fun _ => true) false 0 = some "符合条件的优先列入省重点项目" := rfl
example : check_831bb188b522_14 true (fun _ => false) false 0 = none := rfl
example : check_831bb188b522_14 true (fun _ => true) true 0 = none := rfl
example : check_831bb188b522_14 false (fun _ => true) false 1 = none := rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第九十五条（节选）　常务委员会对应当进行监督的事项没有监督的，上一级人民代表大会常务委员会应当责成其履行监督职责，常务委员会应当将履行监督职责情况向上一级人民代表大会常务委员会报告。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c8f68368cb0a_95 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "常务委员会对应当进行监督的事项没有监督的" && !excepted && true then some "上一级人民代表大会常务委员会应当责成其履行监督职责，常务委员会应当将履行监督职责情况向上一级人民代表大会常务委员会报告" else none
theorem rule_c8f68368cb0a_95 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c8f68368cb0a_95 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会对应当进行监督的事项没有监督的" = true ∧ e = false := by
  simp [check_c8f68368cb0a_95, and_assoc, apply_ite Option.isSome]
example : check_c8f68368cb0a_95 true (fun _ => true) false 0 = some "上一级人民代表大会常务委员会应当责成其履行监督职责，常务委员会应当将履行监督职责情况向上一级人民代表大会常务委员会报告" := rfl
example : check_c8f68368cb0a_95 true (fun _ => false) false 0 = none := rfl
example : check_c8f68368cb0a_95 true (fun _ => true) true 0 = none := rfl
example : check_c8f68368cb0a_95 false (fun _ => true) false 1 = none := rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第二十九条（节选）　公民、法人或者其他组织向民办学校捐赠财产的，享受国家规定的税收优惠政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2d6dc5288e99_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公民、法人或者其他组织向民办学校捐赠财产的" && !excepted && true then some "享受国家规定的税收优惠政策" else none
theorem rule_2d6dc5288e99_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2d6dc5288e99_29 s c e stage).isSome = true ↔
    s = true ∧ c "公民、法人或者其他组织向民办学校捐赠财产的" = true ∧ e = false := by
  simp [check_2d6dc5288e99_29, and_assoc, apply_ite Option.isSome]
example : check_2d6dc5288e99_29 true (fun _ => true) false 0 = some "享受国家规定的税收优惠政策" := rfl
example : check_2d6dc5288e99_29 true (fun _ => false) false 0 = none := rfl
example : check_2d6dc5288e99_29 true (fun _ => true) true 0 = none := rfl
example : check_2d6dc5288e99_29 false (fun _ => true) false 1 = none := rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第三十五条（节选）　水行政主管部门或者其他依照本实施办法规定行使监督管理权的部门，不依法作出行政许可决定或者办理批准文件的，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本实施办法规定履行职责的行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6442fbee8fb4_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "水行政主管部门或者其他依照本实施办法规定行使监督管理权的部门，不依法作出行政许可决定或者办理批准文件的，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本实施办法规定履行职责的行为的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员依法给予处分" else none
theorem rule_6442fbee8fb4_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6442fbee8fb4_35 s c e stage).isSome = true ↔
    s = true ∧ c "水行政主管部门或者其他依照本实施办法规定行使监督管理权的部门，不依法作出行政许可决定或者办理批准文件的，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本实施办法规定履行职责的行为的" = true ∧ e = false := by
  simp [check_6442fbee8fb4_35, and_assoc, apply_ite Option.isSome]
example : check_6442fbee8fb4_35 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员依法给予处分" := rfl
example : check_6442fbee8fb4_35 true (fun _ => false) false 0 = none := rfl
example : check_6442fbee8fb4_35 true (fun _ => true) true 0 = none := rfl
example : check_6442fbee8fb4_35 false (fun _ => true) false 1 = none := rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第二十九条（节选）　在水生动物洄游通道建闸、筑坝或其他水下工程作业，对渔业资源有影响的，建设单位应建造过鱼设施、渔业资源增殖放流站或采取其他补救措施；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9fa4ccb2e777_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在水生动物洄游通道建闸、筑坝或其他水下工程作业，对渔业资源有影响的" && !excepted && true then some "建设单位应建造过鱼设施、渔业资源增殖放流站或采取其他补救措施" else none
theorem rule_9fa4ccb2e777_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9fa4ccb2e777_29 s c e stage).isSome = true ↔
    s = true ∧ c "在水生动物洄游通道建闸、筑坝或其他水下工程作业，对渔业资源有影响的" = true ∧ e = false := by
  simp [check_9fa4ccb2e777_29, and_assoc, apply_ite Option.isSome]
example : check_9fa4ccb2e777_29 true (fun _ => true) false 0 = some "建设单位应建造过鱼设施、渔业资源增殖放流站或采取其他补救措施" := rfl
example : check_9fa4ccb2e777_29 true (fun _ => false) false 0 = none := rfl
example : check_9fa4ccb2e777_29 true (fun _ => true) true 0 = none := rfl
example : check_9fa4ccb2e777_29 false (fun _ => true) false 1 = none := rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第十五条（节选）　游行在行进中遇有不可预料的情况，不能按照许可的路线行进时，人民警察现场负责人有权改变游行队伍的行进路线，游行负责人和参加游行的人员应当服从。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0e2e798f30d7_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "游行在行进中遇有不可预料的情况，不能按照许可的路线行进时" && !excepted && (stage == 2) then some "人民警察现场负责人有权改变游行队伍的行进路线，游行负责人和参加游行的人员应当服从" else none
theorem rule_0e2e798f30d7_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0e2e798f30d7_15 s c e stage).isSome = true ↔
    s = true ∧ c "游行在行进中遇有不可预料的情况，不能按照许可的路线行进时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_0e2e798f30d7_15, and_assoc, apply_ite Option.isSome]
example : check_0e2e798f30d7_15 true (fun _ => true) false 2 = some "人民警察现场负责人有权改变游行队伍的行进路线，游行负责人和参加游行的人员应当服从" := rfl
example : check_0e2e798f30d7_15 true (fun _ => false) false 2 = none := rfl
example : check_0e2e798f30d7_15 true (fun _ => true) true 2 = none := rfl
example : check_0e2e798f30d7_15 true (fun _ => true) false 0 = none := rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第七十四条（节选）　省人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构根据本条例第七十三条规定，向制定机关提出审查意见，制定机关按照所提意见对其制定的规章进行修改或者废止的，审查终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1760ab9b4aa8_74 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "省人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构根据本条例第七十三条规定，向制定机关提出审查意见，制定机关按照所提意见对其制定的规章进行修改或者废止的" && !excepted && true then some "审查终止" else none
theorem rule_1760ab9b4aa8_74 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1760ab9b4aa8_74 s c e stage).isSome = true ↔
    s = true ∧ c "省人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构根据本条例第七十三条规定，向制定机关提出审查意见，制定机关按照所提意见对其制定的规章进行修改或者废止的" = true ∧ e = false := by
  simp [check_1760ab9b4aa8_74, and_assoc, apply_ite Option.isSome]
example : check_1760ab9b4aa8_74 true (fun _ => true) false 0 = some "审查终止" := rfl
example : check_1760ab9b4aa8_74 true (fun _ => false) false 0 = none := rfl
example : check_1760ab9b4aa8_74 true (fun _ => true) true 0 = none := rfl
example : check_1760ab9b4aa8_74 false (fun _ => true) false 1 = none := rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第八条（节选）　在省人民代表大会闭会期间，省人民代表大会常务委员会主任因为健康情况不能工作或者缺位时，省人民代表大会常务委员会根据主任会议提名，在副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_18882679a19f_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在省人民代表大会闭会期间，省人民代表大会常务委员会主任因为健康情况不能工作或者缺位时" && !excepted && (stage == 2) then some "省人民代表大会常务委员会根据主任会议提名，在副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止" else none
theorem rule_18882679a19f_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_18882679a19f_8 s c e stage).isSome = true ↔
    s = true ∧ c "在省人民代表大会闭会期间，省人民代表大会常务委员会主任因为健康情况不能工作或者缺位时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_18882679a19f_8, and_assoc, apply_ite Option.isSome]
example : check_18882679a19f_8 true (fun _ => true) false 2 = some "省人民代表大会常务委员会根据主任会议提名，在副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止" := rfl
example : check_18882679a19f_8 true (fun _ => false) false 2 = none := rfl
example : check_18882679a19f_8 true (fun _ => true) true 2 = none := rfl
example : check_18882679a19f_8 true (fun _ => true) false 0 = none := rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第九条（节选）　在省人民代表大会闭会期间，省人民政府省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长因故不能担任职务时，省人民代表大会常务委员会根据主任会议提名分别从省人民政府、省监察委员会、省高级人民法院、省人民检察院副职领导人中决定代理省长、代理主任、代理院长、代理检察长。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_18882679a19f_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在省人民代表大会闭会期间，省人民政府省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长因故不能担任职务时" && !excepted && (stage == 2) then some "省人民代表大会常务委员会根据主任会议提名分别从省人民政府、省监察委员会、省高级人民法院、省人民检察院副职领导人中决定代理省长、代理主任、代理院长、代理检察长" else none
theorem rule_18882679a19f_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_18882679a19f_9 s c e stage).isSome = true ↔
    s = true ∧ c "在省人民代表大会闭会期间，省人民政府省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长因故不能担任职务时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_18882679a19f_9, and_assoc, apply_ite Option.isSome]
example : check_18882679a19f_9 true (fun _ => true) false 2 = some "省人民代表大会常务委员会根据主任会议提名分别从省人民政府、省监察委员会、省高级人民法院、省人民检察院副职领导人中决定代理省长、代理主任、代理院长、代理检察长" := rfl
example : check_18882679a19f_9 true (fun _ => false) false 2 = none := rfl
example : check_18882679a19f_9 true (fun _ => true) true 2 = none := rfl
example : check_18882679a19f_9 true (fun _ => true) false 0 = none := rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第五十九条（节选）　质询案在受质询机关负责人答复前，提案人要求撤回的，质询即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9e9f764b8b56_59 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "质询案在受质询机关负责人答复前，提案人要求撤回的" && !excepted && true then some "质询即行终止" else none
theorem rule_9e9f764b8b56_59 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9e9f764b8b56_59 s c e stage).isSome = true ↔
    s = true ∧ c "质询案在受质询机关负责人答复前，提案人要求撤回的" = true ∧ e = false := by
  simp [check_9e9f764b8b56_59, and_assoc, apply_ite Option.isSome]
example : check_9e9f764b8b56_59 true (fun _ => true) false 0 = some "质询即行终止" := rfl
example : check_9e9f764b8b56_59 true (fun _ => false) false 0 = none := rfl
example : check_9e9f764b8b56_59 true (fun _ => true) true 0 = none := rfl
example : check_9e9f764b8b56_59 false (fun _ => true) false 1 = none := rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第九条（节选）　没有合同约定的，归企业所有。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6672fb9fa0a5_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "没有合同约定的" && !excepted && true then some "归企业所有" else none
theorem rule_6672fb9fa0a5_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6672fb9fa0a5_9 s c e stage).isSome = true ↔
    s = true ∧ c "没有合同约定的" = true ∧ e = false := by
  simp [check_6672fb9fa0a5_9, and_assoc, apply_ite Option.isSome]
example : check_6672fb9fa0a5_9 true (fun _ => true) false 0 = some "归企业所有" := rfl
example : check_6672fb9fa0a5_9 true (fun _ => false) false 0 = none := rfl
example : check_6672fb9fa0a5_9 true (fun _ => true) true 0 = none := rfl
example : check_6672fb9fa0a5_9 false (fun _ => true) false 1 = none := rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第六十四条（节选）　利用本省财政资金设立的研究开发机构、高等院校转化科技成果所获得的收入全部留归本单位，在对完成、转化职务科技成果作出重要贡献的人员给予奖励和报酬后，主要用于科学技术研究开发与成果转化、其他参与科技成果转化人员的奖励、人才引进与培养和知识产权保护等相关工作。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f0cd6d75015f_64 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "利用本省财政资金设立的研究开发机构、高等院校转化科技成果所获得的收入全部留归本单位，在对完成、转化职务科技成果作出重要贡献的人员给予奖励和报酬后" && !excepted && (stage == 3) then some "主要用于科学技术研究开发与成果转化、其他参与科技成果转化人员的奖励、人才引进与培养和知识产权保护等相关工作" else none
theorem rule_f0cd6d75015f_64 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f0cd6d75015f_64 s c e stage).isSome = true ↔
    s = true ∧ c "利用本省财政资金设立的研究开发机构、高等院校转化科技成果所获得的收入全部留归本单位，在对完成、转化职务科技成果作出重要贡献的人员给予奖励和报酬后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_f0cd6d75015f_64, and_assoc, apply_ite Option.isSome]
example : check_f0cd6d75015f_64 true (fun _ => true) false 3 = some "主要用于科学技术研究开发与成果转化、其他参与科技成果转化人员的奖励、人才引进与培养和知识产权保护等相关工作" := rfl
example : check_f0cd6d75015f_64 true (fun _ => false) false 3 = none := rfl
example : check_f0cd6d75015f_64 true (fun _ => true) true 3 = none := rfl
example : check_f0cd6d75015f_64 true (fun _ => true) false 0 = none := rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第九条（节选）　见义勇为行为经负责社会治安综合治理工作的职能部门审核后，报同级人民政府确认，并向社会公布。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4596a561c399_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "见义勇为行为经负责社会治安综合治理工作的职能部门审核后" && !excepted && (stage == 3) then some "报同级人民政府确认，并向社会公布" else none
theorem rule_4596a561c399_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4596a561c399_9 s c e stage).isSome = true ↔
    s = true ∧ c "见义勇为行为经负责社会治安综合治理工作的职能部门审核后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_4596a561c399_9, and_assoc, apply_ite Option.isSome]
example : check_4596a561c399_9 true (fun _ => true) false 3 = some "报同级人民政府确认，并向社会公布" := rfl
example : check_4596a561c399_9 true (fun _ => false) false 3 = none := rfl
example : check_4596a561c399_9 true (fun _ => true) true 3 = none := rfl
example : check_4596a561c399_9 true (fun _ => true) false 0 = none := rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第二十七条（节选）　鼓励法律服务机构在对本条例第十七条第一款所列对象提供有偿法律服务时，减收或者免收法律服务费用，创新法律服务产品和服务方式。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_711c07427cd1_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "鼓励法律服务机构在对本条例第十七条第一款所列对象提供有偿法律服务时" && !excepted && (stage == 2) then some "减收或者免收法律服务费用，创新法律服务产品和服务方式" else none
theorem rule_711c07427cd1_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_711c07427cd1_27 s c e stage).isSome = true ↔
    s = true ∧ c "鼓励法律服务机构在对本条例第十七条第一款所列对象提供有偿法律服务时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_711c07427cd1_27, and_assoc, apply_ite Option.isSome]
example : check_711c07427cd1_27 true (fun _ => true) false 2 = some "减收或者免收法律服务费用，创新法律服务产品和服务方式" := rfl
example : check_711c07427cd1_27 true (fun _ => false) false 2 = none := rfl
example : check_711c07427cd1_27 true (fun _ => true) true 2 = none := rfl
example : check_711c07427cd1_27 true (fun _ => true) false 0 = none := rfl

/- 《四川省公民旁听省人民代表大会及其常务委员会会议规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0b8104325fc
原文节选
第三条（节选）　在会议举行15日前，向社会公告会议时间、地点、主要议题以及公民旁听报名程序、要求等有关事项。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b5e5433c1ca5_3 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在会议举行15日前" && !excepted && (stage == 1) then some "向社会公告会议时间、地点、主要议题以及公民旁听报名程序、要求等有关事项" else none
theorem rule_b5e5433c1ca5_3 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b5e5433c1ca5_3 s c e stage).isSome = true ↔
    s = true ∧ c "在会议举行15日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_b5e5433c1ca5_3, and_assoc, apply_ite Option.isSome]
example : check_b5e5433c1ca5_3 true (fun _ => true) false 1 = some "向社会公告会议时间、地点、主要议题以及公民旁听报名程序、要求等有关事项" := rfl
example : check_b5e5433c1ca5_3 true (fun _ => false) false 1 = none := rfl
example : check_b5e5433c1ca5_3 true (fun _ => true) true 1 = none := rfl
example : check_b5e5433c1ca5_3 true (fun _ => true) false 0 = none := rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第九条（节选）　公民一次献血400毫升的，按两次献血计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ca6aba71fa52_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公民一次献血400毫升的" && !excepted && true then some "按两次献血计算" else none
theorem rule_ca6aba71fa52_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ca6aba71fa52_9 s c e stage).isSome = true ↔
    s = true ∧ c "公民一次献血400毫升的" = true ∧ e = false := by
  simp [check_ca6aba71fa52_9, and_assoc, apply_ite Option.isSome]
example : check_ca6aba71fa52_9 true (fun _ => true) false 0 = some "按两次献血计算" := rfl
example : check_ca6aba71fa52_9 true (fun _ => false) false 0 = none := rfl
example : check_ca6aba71fa52_9 true (fun _ => true) true 0 = none := rfl
example : check_ca6aba71fa52_9 false (fun _ => true) false 1 = none := rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第四十条（节选）　使用财政专项扶贫资金的产业扶贫开发项目，可以通过协议方式，在建立扶贫对象受益保障机制后，交由农民专业合作经济组织、企业或者专业大户实施。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e3cbfb10407a_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "使用财政专项扶贫资金的产业扶贫开发项目，可以通过协议方式，在建立扶贫对象受益保障机制后" && !excepted && (stage == 3) then some "交由农民专业合作经济组织、企业或者专业大户实施" else none
theorem rule_e3cbfb10407a_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e3cbfb10407a_40 s c e stage).isSome = true ↔
    s = true ∧ c "使用财政专项扶贫资金的产业扶贫开发项目，可以通过协议方式，在建立扶贫对象受益保障机制后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_e3cbfb10407a_40, and_assoc, apply_ite Option.isSome]
example : check_e3cbfb10407a_40 true (fun _ => true) false 3 = some "交由农民专业合作经济组织、企业或者专业大户实施" := rfl
example : check_e3cbfb10407a_40 true (fun _ => false) false 3 = none := rfl
example : check_e3cbfb10407a_40 true (fun _ => true) true 3 = none := rfl
example : check_e3cbfb10407a_40 true (fun _ => true) false 0 = none := rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第十二条（节选）　华侨投资者利用专利、科研成果、专有技术等创办企业的，享受留学人员回国创业的有关政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3b792411e3e0_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "华侨投资者利用专利、科研成果、专有技术等创办企业的" && !excepted && true then some "享受留学人员回国创业的有关政策" else none
theorem rule_3b792411e3e0_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3b792411e3e0_12 s c e stage).isSome = true ↔
    s = true ∧ c "华侨投资者利用专利、科研成果、专有技术等创办企业的" = true ∧ e = false := by
  simp [check_3b792411e3e0_12, and_assoc, apply_ite Option.isSome]
example : check_3b792411e3e0_12 true (fun _ => true) false 0 = some "享受留学人员回国创业的有关政策" := rfl
example : check_3b792411e3e0_12 true (fun _ => false) false 0 = none := rfl
example : check_3b792411e3e0_12 true (fun _ => true) true 0 = none := rfl
example : check_3b792411e3e0_12 false (fun _ => true) false 1 = none := rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第十八条（节选）　经营者以外的其他自然人、法人和非法人组织实施前款所列违法行为的，视为侵犯商业秘密。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4b3d5bda42de_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "经营者以外的其他自然人、法人和非法人组织实施前款所列违法行为的" && !excepted && true then some "视为侵犯商业秘密" else none
theorem rule_4b3d5bda42de_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4b3d5bda42de_18 s c e stage).isSome = true ↔
    s = true ∧ c "经营者以外的其他自然人、法人和非法人组织实施前款所列违法行为的" = true ∧ e = false := by
  simp [check_4b3d5bda42de_18, and_assoc, apply_ite Option.isSome]
example : check_4b3d5bda42de_18 true (fun _ => true) false 0 = some "视为侵犯商业秘密" := rfl
example : check_4b3d5bda42de_18 true (fun _ => false) false 0 = none := rfl
example : check_4b3d5bda42de_18 true (fun _ => true) true 0 = none := rfl
example : check_4b3d5bda42de_18 false (fun _ => true) false 1 = none := rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第七十六条（节选）　城乡规划主管部门开展城乡规划监督检查中，发现国家机关工作人员有违反城乡规划法和本条例规定的行为，依法应当给予行政处分的，向其任免机关或者监察机关提出处分建议。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8797dac80494_76 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "城乡规划主管部门开展城乡规划监督检查中，发现国家机关工作人员有违反城乡规划法和本条例规定的行为，依法应当给予行政处分的" && !excepted && true then some "向其任免机关或者监察机关提出处分建议" else none
theorem rule_8797dac80494_76 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8797dac80494_76 s c e stage).isSome = true ↔
    s = true ∧ c "城乡规划主管部门开展城乡规划监督检查中，发现国家机关工作人员有违反城乡规划法和本条例规定的行为，依法应当给予行政处分的" = true ∧ e = false := by
  simp [check_8797dac80494_76, and_assoc, apply_ite Option.isSome]
example : check_8797dac80494_76 true (fun _ => true) false 0 = some "向其任免机关或者监察机关提出处分建议" := rfl
example : check_8797dac80494_76 true (fun _ => false) false 0 = none := rfl
example : check_8797dac80494_76 true (fun _ => true) true 0 = none := rfl
example : check_8797dac80494_76 false (fun _ => true) false 1 = none := rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第十九条（节选）　经批准的城市园林绿化规划确需变更的，报原批准机关批准。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_69c6da57150c_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "经批准的城市园林绿化规划确需变更的" && !excepted && true then some "报原批准机关批准" else none
theorem rule_69c6da57150c_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_69c6da57150c_19 s c e stage).isSome = true ↔
    s = true ∧ c "经批准的城市园林绿化规划确需变更的" = true ∧ e = false := by
  simp [check_69c6da57150c_19, and_assoc, apply_ite Option.isSome]
example : check_69c6da57150c_19 true (fun _ => true) false 0 = some "报原批准机关批准" := rfl
example : check_69c6da57150c_19 true (fun _ => false) false 0 = none := rfl
example : check_69c6da57150c_19 true (fun _ => true) true 0 = none := rfl
example : check_69c6da57150c_19 false (fun _ => true) false 1 = none := rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第二十六条（节选）　新建、改建、扩建城市的绿化用地面积确因条件限制达不到本条例第十三条规定标准的，经城市园林绿化行政主管部门审核，报城市人民政府批准，按所缺的绿化用地面积交纳绿化费，由城市园林绿化行政主管部门收取，并按规划专项用于异地绿化建设，其收取使用管理办法由省人民政府规定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_69c6da57150c_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "新建、改建、扩建城市的绿化用地面积确因条件限制达不到本条例第十三条规定标准的" && !excepted && true then some "经城市园林绿化行政主管部门审核，报城市人民政府批准，按所缺的绿化用地面积交纳绿化费，由城市园林绿化行政主管部门收取，并按规划专项用于异地绿化建设，其收取使用管理办法由省人民政府规定" else none
theorem rule_69c6da57150c_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_69c6da57150c_26 s c e stage).isSome = true ↔
    s = true ∧ c "新建、改建、扩建城市的绿化用地面积确因条件限制达不到本条例第十三条规定标准的" = true ∧ e = false := by
  simp [check_69c6da57150c_26, and_assoc, apply_ite Option.isSome]
example : check_69c6da57150c_26 true (fun _ => true) false 0 = some "经城市园林绿化行政主管部门审核，报城市人民政府批准，按所缺的绿化用地面积交纳绿化费，由城市园林绿化行政主管部门收取，并按规划专项用于异地绿化建设，其收取使用管理办法由省人民政府规定" := rfl
example : check_69c6da57150c_26 true (fun _ => false) false 0 = none := rfl
example : check_69c6da57150c_26 true (fun _ => true) true 0 = none := rfl
example : check_69c6da57150c_26 false (fun _ => true) false 1 = none := rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第十一条（节选）　居民委员会换届选举前，街道办事处应当在县级人民政府财政部门、审计部门指导下，对居民委员会主任进行离任经济责任审计，审计结果应当在推选居民选举委员会之前张榜公布。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_460ad363fe79_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "居民委员会换届选举前" && !excepted && (stage == 1) then some "街道办事处应当在县级人民政府财政部门、审计部门指导下，对居民委员会主任进行离任经济责任审计，审计结果应当在推选居民选举委员会之前张榜公布" else none
theorem rule_460ad363fe79_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_460ad363fe79_11 s c e stage).isSome = true ↔
    s = true ∧ c "居民委员会换届选举前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_460ad363fe79_11, and_assoc, apply_ite Option.isSome]
example : check_460ad363fe79_11 true (fun _ => true) false 1 = some "街道办事处应当在县级人民政府财政部门、审计部门指导下，对居民委员会主任进行离任经济责任审计，审计结果应当在推选居民选举委员会之前张榜公布" := rfl
example : check_460ad363fe79_11 true (fun _ => false) false 1 = none := rfl
example : check_460ad363fe79_11 true (fun _ => true) true 1 = none := rfl
example : check_460ad363fe79_11 true (fun _ => true) false 0 = none := rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第二十四条（节选）　居民委员会成员候选人确定后，由居民选举委员会在投票选举前，按照平等、客观、公开的原则，组织居民委员会成员候选人与居民见面，由候选人介绍履行职责的设想，回答居民提出的问题。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_460ad363fe79_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "居民委员会成员候选人确定后，由居民选举委员会在投票选举前" && !excepted && (stage == 1) then some "按照平等、客观、公开的原则，组织居民委员会成员候选人与居民见面，由候选人介绍履行职责的设想，回答居民提出的问题" else none
theorem rule_460ad363fe79_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_460ad363fe79_24 s c e stage).isSome = true ↔
    s = true ∧ c "居民委员会成员候选人确定后，由居民选举委员会在投票选举前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_460ad363fe79_24, and_assoc, apply_ite Option.isSome]
example : check_460ad363fe79_24 true (fun _ => true) false 1 = some "按照平等、客观、公开的原则，组织居民委员会成员候选人与居民见面，由候选人介绍履行职责的设想，回答居民提出的问题" := rfl
example : check_460ad363fe79_24 true (fun _ => false) false 1 = none := rfl
example : check_460ad363fe79_24 true (fun _ => true) true 1 = none := rfl
example : check_460ad363fe79_24 true (fun _ => true) false 0 = none := rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第十四条（节选）　执法部门在行使行政处罚权过程中，需原行政管理部门协助配合的，原行政管理部门有义务予以协助配合。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4e3d0b87b23a_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "执法部门在行使行政处罚权过程中，需原行政管理部门协助配合的" && !excepted && true then some "原行政管理部门有义务予以协助配合" else none
theorem rule_4e3d0b87b23a_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4e3d0b87b23a_14 s c e stage).isSome = true ↔
    s = true ∧ c "执法部门在行使行政处罚权过程中，需原行政管理部门协助配合的" = true ∧ e = false := by
  simp [check_4e3d0b87b23a_14, and_assoc, apply_ite Option.isSome]
example : check_4e3d0b87b23a_14 true (fun _ => true) false 0 = some "原行政管理部门有义务予以协助配合" := rfl
example : check_4e3d0b87b23a_14 true (fun _ => false) false 0 = none := rfl
example : check_4e3d0b87b23a_14 true (fun _ => true) true 0 = none := rfl
example : check_4e3d0b87b23a_14 false (fun _ => true) false 1 = none := rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第二十五条（节选）　基层法律服务工作者开展服务时，须持执业证和所在基层法律服务所出具的相关证明，实行亮证服务。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fa60f12b1b44_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "基层法律服务工作者开展服务时" && !excepted && (stage == 2) then some "须持执业证和所在基层法律服务所出具的相关证明，实行亮证服务" else none
theorem rule_fa60f12b1b44_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fa60f12b1b44_25 s c e stage).isSome = true ↔
    s = true ∧ c "基层法律服务工作者开展服务时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_fa60f12b1b44_25, and_assoc, apply_ite Option.isSome]
example : check_fa60f12b1b44_25 true (fun _ => true) false 2 = some "须持执业证和所在基层法律服务所出具的相关证明，实行亮证服务" := rfl
example : check_fa60f12b1b44_25 true (fun _ => false) false 2 = none := rfl
example : check_fa60f12b1b44_25 true (fun _ => true) true 2 = none := rfl
example : check_fa60f12b1b44_25 true (fun _ => true) false 0 = none := rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第三十六条（节选）　项目法人或者项目主管部门负责编制水库蓄水引起的滑坡塌岸等地质灾害影响处理方案，经县（市、区）人民政府确认后，逐级报省人民政府移民管理机构审核后实施。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_eec87d4dc73c_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "项目法人或者项目主管部门负责编制水库蓄水引起的滑坡塌岸等地质灾害影响处理方案，经县（市、区）人民政府确认后" && !excepted && (stage == 3) then some "逐级报省人民政府移民管理机构审核后实施" else none
theorem rule_eec87d4dc73c_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_eec87d4dc73c_36 s c e stage).isSome = true ↔
    s = true ∧ c "项目法人或者项目主管部门负责编制水库蓄水引起的滑坡塌岸等地质灾害影响处理方案，经县（市、区）人民政府确认后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_eec87d4dc73c_36, and_assoc, apply_ite Option.isSome]
example : check_eec87d4dc73c_36 true (fun _ => true) false 3 = some "逐级报省人民政府移民管理机构审核后实施" := rfl
example : check_eec87d4dc73c_36 true (fun _ => false) false 3 = none := rfl
example : check_eec87d4dc73c_36 true (fun _ => true) true 3 = none := rfl
example : check_eec87d4dc73c_36 true (fun _ => true) false 0 = none := rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第三条（节选）　大熊猫国家公园由国家批准设立，是以保护大熊猫野生种群及其栖息地的自然生态系统为主要目的，实现自然资源科学保护和合理利用的特定区域，具体范围按照国家批准的大熊猫国家公园总体规划确定并向社会公布。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a918762fe453_3 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "大熊猫国家公园由国家批准设立，是以保护大熊猫野生种群及其栖息地的自然生态系统为主要目的" && !excepted && true then some "实现自然资源科学保护和合理利用的特定区域，具体范围按照国家批准的大熊猫国家公园总体规划确定并向社会公布" else none
theorem rule_a918762fe453_3 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a918762fe453_3 s c e stage).isSome = true ↔
    s = true ∧ c "大熊猫国家公园由国家批准设立，是以保护大熊猫野生种群及其栖息地的自然生态系统为主要目的" = true ∧ e = false := by
  simp [check_a918762fe453_3, and_assoc, apply_ite Option.isSome]
example : check_a918762fe453_3 true (fun _ => true) false 0 = some "实现自然资源科学保护和合理利用的特定区域，具体范围按照国家批准的大熊猫国家公园总体规划确定并向社会公布" := rfl
example : check_a918762fe453_3 true (fun _ => false) false 0 = none := rfl
example : check_a918762fe453_3 true (fun _ => true) true 0 = none := rfl
example : check_a918762fe453_3 false (fun _ => true) false 1 = none := rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第二十三条（节选）　民办非企业单位及其职工、社会团体及其专职人员、国家机关中的事业编制人员以及财政补助经费的事业单位及其职工，在国务院《失业保险条例》颁布前，从1986年起计算的单位的续存时间和职工的连续工龄视为该单位、职工缴纳失业保险费时间，与国务院《失业保险条例》颁布后所在单位和职工本人按照规定缴费的实际时间合并计算。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_de1a15ab58c6_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "民办非企业单位及其职工、社会团体及其专职人员、国家机关中的事业编制人员以及财政补助经费的事业单位及其职工，在国务院《失业保险条例》颁布前" && !excepted && (stage == 1) then some "从1986年起计算的单位的续存时间和职工的连续工龄视为该单位、职工缴纳失业保险费时间，与国务院《失业保险条例》颁布后所在单位和职工本人按照规定缴费的实际时间合并计算" else none
theorem rule_de1a15ab58c6_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_de1a15ab58c6_23 s c e stage).isSome = true ↔
    s = true ∧ c "民办非企业单位及其职工、社会团体及其专职人员、国家机关中的事业编制人员以及财政补助经费的事业单位及其职工，在国务院《失业保险条例》颁布前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_de1a15ab58c6_23, and_assoc, apply_ite Option.isSome]
example : check_de1a15ab58c6_23 true (fun _ => true) false 1 = some "从1986年起计算的单位的续存时间和职工的连续工龄视为该单位、职工缴纳失业保险费时间，与国务院《失业保险条例》颁布后所在单位和职工本人按照规定缴费的实际时间合并计算" := rfl
example : check_de1a15ab58c6_23 true (fun _ => false) false 1 = none := rfl
example : check_de1a15ab58c6_23 true (fun _ => true) true 1 = none := rfl
example : check_de1a15ab58c6_23 true (fun _ => true) false 0 = none := rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第二十四条（节选）　失业人员领取失业保险金后，符合城市居民最低生活保障条件的，还可享受城市居民最低生活保障待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_de1a15ab58c6_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "失业人员领取失业保险金后，符合城市居民最低生活保障条件的" && !excepted && true then some "还可享受城市居民最低生活保障待遇" else none
theorem rule_de1a15ab58c6_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_de1a15ab58c6_24 s c e stage).isSome = true ↔
    s = true ∧ c "失业人员领取失业保险金后，符合城市居民最低生活保障条件的" = true ∧ e = false := by
  simp [check_de1a15ab58c6_24, and_assoc, apply_ite Option.isSome]
example : check_de1a15ab58c6_24 true (fun _ => true) false 0 = some "还可享受城市居民最低生活保障待遇" := rfl
example : check_de1a15ab58c6_24 true (fun _ => false) false 0 = none := rfl
example : check_de1a15ab58c6_24 true (fun _ => true) true 0 = none := rfl
example : check_de1a15ab58c6_24 false (fun _ => true) false 1 = none := rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第十二条（节选）　受到事故伤害或者患职业病的职工（以下称受伤职工）已参加工伤保险的，用人单位、受伤职工或者其近亲属、工会组织向参保地同级社会保险行政部门提出工伤认定申请。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0b3ea3538ae3_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "受到事故伤害或者患职业病的职工（以下称受伤职工）已参加工伤保险的" && !excepted && true then some "用人单位、受伤职工或者其近亲属、工会组织向参保地同级社会保险行政部门提出工伤认定申请" else none
theorem rule_0b3ea3538ae3_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0b3ea3538ae3_12 s c e stage).isSome = true ↔
    s = true ∧ c "受到事故伤害或者患职业病的职工（以下称受伤职工）已参加工伤保险的" = true ∧ e = false := by
  simp [check_0b3ea3538ae3_12, and_assoc, apply_ite Option.isSome]
example : check_0b3ea3538ae3_12 true (fun _ => true) false 0 = some "用人单位、受伤职工或者其近亲属、工会组织向参保地同级社会保险行政部门提出工伤认定申请" := rfl
example : check_0b3ea3538ae3_12 true (fun _ => false) false 0 = none := rfl
example : check_0b3ea3538ae3_12 true (fun _ => true) true 0 = none := rfl
example : check_0b3ea3538ae3_12 false (fun _ => true) false 1 = none := rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第四十四条（节选）　社会保险行政部门、经办机构和国家相关部门工作人员在工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0b3ea3538ae3_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "社会保险行政部门、经办机构和国家相关部门工作人员在工作中滥用职权、玩忽职守、徇私舞弊的" && !excepted && true then some "依法给予处理" else none
theorem rule_0b3ea3538ae3_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0b3ea3538ae3_44 s c e stage).isSome = true ↔
    s = true ∧ c "社会保险行政部门、经办机构和国家相关部门工作人员在工作中滥用职权、玩忽职守、徇私舞弊的" = true ∧ e = false := by
  simp [check_0b3ea3538ae3_44, and_assoc, apply_ite Option.isSome]
example : check_0b3ea3538ae3_44 true (fun _ => true) false 0 = some "依法给予处理" := rfl
example : check_0b3ea3538ae3_44 true (fun _ => false) false 0 = none := rfl
example : check_0b3ea3538ae3_44 true (fun _ => true) true 0 = none := rfl
example : check_0b3ea3538ae3_44 false (fun _ => true) false 1 = none := rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第七条（节选）　水泥、预拌混凝土、预拌砂浆和混凝土预制构件的生产企业符合国家有关循环经济发展、资源综合利用、节能减排等规定的，依法享受相关税收优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_94f90ffcbcdb_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "水泥、预拌混凝土、预拌砂浆和混凝土预制构件的生产企业符合国家有关循环经济发展、资源综合利用、节能减排等规定的" && !excepted && true then some "依法享受相关税收优惠" else none
theorem rule_94f90ffcbcdb_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_94f90ffcbcdb_7 s c e stage).isSome = true ↔
    s = true ∧ c "水泥、预拌混凝土、预拌砂浆和混凝土预制构件的生产企业符合国家有关循环经济发展、资源综合利用、节能减排等规定的" = true ∧ e = false := by
  simp [check_94f90ffcbcdb_7, and_assoc, apply_ite Option.isSome]
example : check_94f90ffcbcdb_7 true (fun _ => true) false 0 = some "依法享受相关税收优惠" := rfl
example : check_94f90ffcbcdb_7 true (fun _ => false) false 0 = none := rfl
example : check_94f90ffcbcdb_7 true (fun _ => true) true 0 = none := rfl
example : check_94f90ffcbcdb_7 false (fun _ => true) false 1 = none := rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第二十六条（节选）　村民委员会成员候选人确定后，由村民选举委员会在投票选举前，按照平等、客观、公开的原则，组织村民委员会成员候选人与村民见面，由候选人介绍履行职责的设想，回答村民提出的问题。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_68b2532774be_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "村民委员会成员候选人确定后，由村民选举委员会在投票选举前" && !excepted && (stage == 1) then some "按照平等、客观、公开的原则，组织村民委员会成员候选人与村民见面，由候选人介绍履行职责的设想，回答村民提出的问题" else none
theorem rule_68b2532774be_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_68b2532774be_26 s c e stage).isSome = true ↔
    s = true ∧ c "村民委员会成员候选人确定后，由村民选举委员会在投票选举前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_68b2532774be_26, and_assoc, apply_ite Option.isSome]
example : check_68b2532774be_26 true (fun _ => true) false 1 = some "按照平等、客观、公开的原则，组织村民委员会成员候选人与村民见面，由候选人介绍履行职责的设想，回答村民提出的问题" := rfl
example : check_68b2532774be_26 true (fun _ => false) false 1 = none := rfl
example : check_68b2532774be_26 true (fun _ => true) true 1 = none := rfl
example : check_68b2532774be_26 true (fun _ => true) false 0 = none := rfl

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文节选
第四条（节选）　提请本级人民代表大会审议通过的自治州、自治县的自治条例、单行条例草案，应当在本级人民代表大会会议举行的六十日前，由自治州、自治县的人民代表大会常务委员会征询省人民代表大会民族宗教委员会的意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b079fe003397_4 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "提请本级人民代表大会审议通过的自治州、自治县的自治条例、单行条例草案，应当在本级人民代表大会会议举行的六十日前" && !excepted && (stage == 1) then some "由自治州、自治县的人民代表大会常务委员会征询省人民代表大会民族宗教委员会的意见" else none
theorem rule_b079fe003397_4 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b079fe003397_4 s c e stage).isSome = true ↔
    s = true ∧ c "提请本级人民代表大会审议通过的自治州、自治县的自治条例、单行条例草案，应当在本级人民代表大会会议举行的六十日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_b079fe003397_4, and_assoc, apply_ite Option.isSome]
example : check_b079fe003397_4 true (fun _ => true) false 1 = some "由自治州、自治县的人民代表大会常务委员会征询省人民代表大会民族宗教委员会的意见" := rfl
example : check_b079fe003397_4 true (fun _ => false) false 1 = none := rfl
example : check_b079fe003397_4 true (fun _ => true) true 1 = none := rfl
example : check_b079fe003397_4 true (fun _ => true) false 0 = none := rfl

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文节选
第五条（节选）　省人民代表大会民族宗教委员会收到自治条例、单行条例草案后，根据其内容，以会议或者书面等形式，征求省人民代表大会有关专门委员会、省人民政府有关部门以及其他有关单位的意见，并将研究整理后的意见回复自治州、自治县的人民代表大会常务委员会。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b079fe003397_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "省人民代表大会民族宗教委员会收到自治条例、单行条例草案后" && !excepted && (stage == 3) then some "根据其内容，以会议或者书面等形式，征求省人民代表大会有关专门委员会、省人民政府有关部门以及其他有关单位的意见，并将研究整理后的意见回复自治州、自治县的人民代表大会常务委员会" else none
theorem rule_b079fe003397_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b079fe003397_5 s c e stage).isSome = true ↔
    s = true ∧ c "省人民代表大会民族宗教委员会收到自治条例、单行条例草案后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_b079fe003397_5, and_assoc, apply_ite Option.isSome]
example : check_b079fe003397_5 true (fun _ => true) false 3 = some "根据其内容，以会议或者书面等形式，征求省人民代表大会有关专门委员会、省人民政府有关部门以及其他有关单位的意见，并将研究整理后的意见回复自治州、自治县的人民代表大会常务委员会" := rfl
example : check_b079fe003397_5 true (fun _ => false) false 3 = none := rfl
example : check_b079fe003397_5 true (fun _ => true) true 3 = none := rfl
example : check_b079fe003397_5 true (fun _ => true) false 0 = none := rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第六十一条（节选）　地方各级人民政府负有生态环境保护监督管理职责的部门、机构，未依法履行职责的，对负有责任的领导人员和直接责任人员依法给予处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_faf4e3e98b56_61 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "地方各级人民政府负有生态环境保护监督管理职责的部门、机构，未依法履行职责的" && !excepted && true then some "对负有责任的领导人员和直接责任人员依法给予处理" else none
theorem rule_faf4e3e98b56_61 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_faf4e3e98b56_61 s c e stage).isSome = true ↔
    s = true ∧ c "地方各级人民政府负有生态环境保护监督管理职责的部门、机构，未依法履行职责的" = true ∧ e = false := by
  simp [check_faf4e3e98b56_61, and_assoc, apply_ite Option.isSome]
example : check_faf4e3e98b56_61 true (fun _ => true) false 0 = some "对负有责任的领导人员和直接责任人员依法给予处理" := rfl
example : check_faf4e3e98b56_61 true (fun _ => false) false 0 = none := rfl
example : check_faf4e3e98b56_61 true (fun _ => true) true 0 = none := rfl
example : check_faf4e3e98b56_61 false (fun _ => true) false 1 = none := rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第五十条（节选）　保护消费者权益委员会是依法成立的，对商品和服务进行社会监督的保护消费者合法权益的社会团体，并接受广大消费者的监督。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4ba3cd5029e6_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "保护消费者权益委员会是依法成立的" && !excepted && true then some "对商品和服务进行社会监督的保护消费者合法权益的社会团体，并接受广大消费者的监督" else none
theorem rule_4ba3cd5029e6_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4ba3cd5029e6_50 s c e stage).isSome = true ↔
    s = true ∧ c "保护消费者权益委员会是依法成立的" = true ∧ e = false := by
  simp [check_4ba3cd5029e6_50, and_assoc, apply_ite Option.isSome]
example : check_4ba3cd5029e6_50 true (fun _ => true) false 0 = some "对商品和服务进行社会监督的保护消费者合法权益的社会团体，并接受广大消费者的监督" := rfl
example : check_4ba3cd5029e6_50 true (fun _ => false) false 0 = none := rfl
example : check_4ba3cd5029e6_50 true (fun _ => true) true 0 = none := rfl
example : check_4ba3cd5029e6_50 false (fun _ => true) false 1 = none := rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第五十三条（节选）　国家综合性消防救援队人员和政府专职消防队员因战因公牺牲、致残或者病故的，对其家属在住房、医疗、教育、就业等方面提供照顾和帮助。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f0d06874fe7c_53 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家综合性消防救援队人员和政府专职消防队员因战因公牺牲、致残或者病故的" && !excepted && true then some "对其家属在住房、医疗、教育、就业等方面提供照顾和帮助" else none
theorem rule_f0d06874fe7c_53 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f0d06874fe7c_53 s c e stage).isSome = true ↔
    s = true ∧ c "国家综合性消防救援队人员和政府专职消防队员因战因公牺牲、致残或者病故的" = true ∧ e = false := by
  simp [check_f0d06874fe7c_53, and_assoc, apply_ite Option.isSome]
example : check_f0d06874fe7c_53 true (fun _ => true) false 0 = some "对其家属在住房、医疗、教育、就业等方面提供照顾和帮助" := rfl
example : check_f0d06874fe7c_53 true (fun _ => false) false 0 = none := rfl
example : check_f0d06874fe7c_53 true (fun _ => true) true 0 = none := rfl
example : check_f0d06874fe7c_53 false (fun _ => true) false 1 = none := rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第二十二条（节选）　价格鉴证过程中，涉及到政府定价、政府指导价的，按政府定价、政府指导价进行计算，属于市场调节价的，按照当时、当地市场的中等价格计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c5d6f5f885ee_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "价格鉴证过程中，涉及到政府定价、政府指导价的，按政府定价、政府指导价进行计算，属于市场调节价的" && !excepted && true then some "按照当时、当地市场的中等价格计算" else none
theorem rule_c5d6f5f885ee_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c5d6f5f885ee_22 s c e stage).isSome = true ↔
    s = true ∧ c "价格鉴证过程中，涉及到政府定价、政府指导价的，按政府定价、政府指导价进行计算，属于市场调节价的" = true ∧ e = false := by
  simp [check_c5d6f5f885ee_22, and_assoc, apply_ite Option.isSome]
example : check_c5d6f5f885ee_22 true (fun _ => true) false 0 = some "按照当时、当地市场的中等价格计算" := rfl
example : check_c5d6f5f885ee_22 true (fun _ => false) false 0 = none := rfl
example : check_c5d6f5f885ee_22 true (fun _ => true) true 0 = none := rfl
example : check_c5d6f5f885ee_22 false (fun _ => true) false 1 = none := rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第十三条（节选）　物业已投入使用但未划分物业服务区域的，或者已经划分物业服务区域需要调整的，经业主委员会或者人数占比百分之十以上的业主书面申请，由县（市、区）人民政府住房城乡建设主管部门征求街道办事处（乡镇人民政府）、居（村）民委员会、业主代表意见后，提出物业服务区域划分或者调整的建议方案，由业主共同决定后划定，并在相应区域内公告。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c3961b007c34_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "物业已投入使用但未划分物业服务区域的，或者已经划分物业服务区域需要调整的，经业主委员会或者人数占比百分之十以上的业主书面申请，由县（市、区）人民政府住房城乡建设主管部门征求街道办事处（乡镇人民政府）、居（村）民委员会、业主代表意见后" && !excepted && (stage == 3) then some "提出物业服务区域划分或者调整的建议方案，由业主共同决定后划定，并在相应区域内公告" else none
theorem rule_c3961b007c34_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c3961b007c34_13 s c e stage).isSome = true ↔
    s = true ∧ c "物业已投入使用但未划分物业服务区域的，或者已经划分物业服务区域需要调整的，经业主委员会或者人数占比百分之十以上的业主书面申请，由县（市、区）人民政府住房城乡建设主管部门征求街道办事处（乡镇人民政府）、居（村）民委员会、业主代表意见后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_c3961b007c34_13, and_assoc, apply_ite Option.isSome]
example : check_c3961b007c34_13 true (fun _ => true) false 3 = some "提出物业服务区域划分或者调整的建议方案，由业主共同决定后划定，并在相应区域内公告" := rfl
example : check_c3961b007c34_13 true (fun _ => false) false 3 = none := rfl
example : check_c3961b007c34_13 true (fun _ => true) true 3 = none := rfl
example : check_c3961b007c34_13 true (fun _ => true) false 0 = none := rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第五十条（节选）　发生电梯事故、存在严重事故隐患未及时消除，或者存在其他严重安全管理问题的，县级以上地方人民政府市场监管部门通过约谈、通报等方式，责令电梯生产、经营、管理、维护保养单位和检验、检测机构主要负责人落实电梯安全主体责任，采取有效措施消除事故隐患。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_435a94e3f23a_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "发生电梯事故、存在严重事故隐患未及时消除，或者存在其他严重安全管理问题的" && !excepted && true then some "县级以上地方人民政府市场监管部门通过约谈、通报等方式，责令电梯生产、经营、管理、维护保养单位和检验、检测机构主要负责人落实电梯安全主体责任，采取有效措施消除事故隐患" else none
theorem rule_435a94e3f23a_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_435a94e3f23a_50 s c e stage).isSome = true ↔
    s = true ∧ c "发生电梯事故、存在严重事故隐患未及时消除，或者存在其他严重安全管理问题的" = true ∧ e = false := by
  simp [check_435a94e3f23a_50, and_assoc, apply_ite Option.isSome]
example : check_435a94e3f23a_50 true (fun _ => true) false 0 = some "县级以上地方人民政府市场监管部门通过约谈、通报等方式，责令电梯生产、经营、管理、维护保养单位和检验、检测机构主要负责人落实电梯安全主体责任，采取有效措施消除事故隐患" := rfl
example : check_435a94e3f23a_50 true (fun _ => false) false 0 = none := rfl
example : check_435a94e3f23a_50 true (fun _ => true) true 0 = none := rfl
example : check_435a94e3f23a_50 false (fun _ => true) false 1 = none := rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第四十九条（节选）　广告经营者、发布者对涉及知识产权的广告应当依法查验有关证明文件，对无知识产权证明文件或者证明文件不全的，广告经营者不得提供设计、制作、代理服务，广告发布者不得发布广告。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_679f42f8e08b_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "广告经营者、发布者对涉及知识产权的广告应当依法查验有关证明文件，对无知识产权证明文件或者证明文件不全的" && !excepted && true then some "广告经营者不得提供设计、制作、代理服务，广告发布者不得发布广告" else none
theorem rule_679f42f8e08b_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_679f42f8e08b_49 s c e stage).isSome = true ↔
    s = true ∧ c "广告经营者、发布者对涉及知识产权的广告应当依法查验有关证明文件，对无知识产权证明文件或者证明文件不全的" = true ∧ e = false := by
  simp [check_679f42f8e08b_49, and_assoc, apply_ite Option.isSome]
example : check_679f42f8e08b_49 true (fun _ => true) false 0 = some "广告经营者不得提供设计、制作、代理服务，广告发布者不得发布广告" := rfl
example : check_679f42f8e08b_49 true (fun _ => false) false 0 = none := rfl
example : check_679f42f8e08b_49 true (fun _ => true) true 0 = none := rfl
example : check_679f42f8e08b_49 false (fun _ => true) false 1 = none := rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第四十八条（节选）　特困供养、最低生活保障、计划生育特殊家庭、重点优抚对象等城乡生活困难家庭老年人死亡的，减免基本殡葬服务费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8a406e4094cf_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "特困供养、最低生活保障、计划生育特殊家庭、重点优抚对象等城乡生活困难家庭老年人死亡的" && !excepted && true then some "减免基本殡葬服务费" else none
theorem rule_8a406e4094cf_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8a406e4094cf_48 s c e stage).isSome = true ↔
    s = true ∧ c "特困供养、最低生活保障、计划生育特殊家庭、重点优抚对象等城乡生活困难家庭老年人死亡的" = true ∧ e = false := by
  simp [check_8a406e4094cf_48, and_assoc, apply_ite Option.isSome]
example : check_8a406e4094cf_48 true (fun _ => true) false 0 = some "减免基本殡葬服务费" := rfl
example : check_8a406e4094cf_48 true (fun _ => false) false 0 = none := rfl
example : check_8a406e4094cf_48 true (fun _ => true) true 0 = none := rfl
example : check_8a406e4094cf_48 false (fun _ => true) false 1 = none := rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第十一条（节选）　省人民政府生态环境主管部门会同有关部门对老鹰水库饮用水水源保护工作不力、环境污染问题突出、群众反映强烈的，约谈水源所在地的县级以上地方人民政府及其有关部门主要负责人，要求其采取措施及时整改。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e9444439b58a_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "省人民政府生态环境主管部门会同有关部门对老鹰水库饮用水水源保护工作不力、环境污染问题突出、群众反映强烈的" && !excepted && true then some "约谈水源所在地的县级以上地方人民政府及其有关部门主要负责人，要求其采取措施及时整改" else none
theorem rule_e9444439b58a_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e9444439b58a_11 s c e stage).isSome = true ↔
    s = true ∧ c "省人民政府生态环境主管部门会同有关部门对老鹰水库饮用水水源保护工作不力、环境污染问题突出、群众反映强烈的" = true ∧ e = false := by
  simp [check_e9444439b58a_11, and_assoc, apply_ite Option.isSome]
example : check_e9444439b58a_11 true (fun _ => true) false 0 = some "约谈水源所在地的县级以上地方人民政府及其有关部门主要负责人，要求其采取措施及时整改" := rfl
example : check_e9444439b58a_11 true (fun _ => false) false 0 = none := rfl
example : check_e9444439b58a_11 true (fun _ => true) true 0 = none := rfl
example : check_e9444439b58a_11 false (fun _ => true) false 1 = none := rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第二十七条（节选）　利用水库、渠道水域等开展经营活动的，应征求有管理权限水利工程管理单位的意见，并经有管辖权的水行政主管部门审批。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5cd03b01ac95_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "利用水库、渠道水域等开展经营活动的" && !excepted && true then some "应征求有管理权限水利工程管理单位的意见，并经有管辖权的水行政主管部门审批" else none
theorem rule_5cd03b01ac95_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5cd03b01ac95_27 s c e stage).isSome = true ↔
    s = true ∧ c "利用水库、渠道水域等开展经营活动的" = true ∧ e = false := by
  simp [check_5cd03b01ac95_27, and_assoc, apply_ite Option.isSome]
example : check_5cd03b01ac95_27 true (fun _ => true) false 0 = some "应征求有管理权限水利工程管理单位的意见，并经有管辖权的水行政主管部门审批" := rfl
example : check_5cd03b01ac95_27 true (fun _ => false) false 0 = none := rfl
example : check_5cd03b01ac95_27 true (fun _ => true) true 0 = none := rfl
example : check_5cd03b01ac95_27 false (fun _ => true) false 1 = none := rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第二十九条（节选）　国有宜林荒山由全民所有制单位造林，或由国家提供资金集体所有制单位或个人承包造林的，其林木所有权归国家所有。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e5ac3e7d973e_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国有宜林荒山由全民所有制单位造林，或由国家提供资金集体所有制单位或个人承包造林的" && !excepted && true then some "其林木所有权归国家所有" else none
theorem rule_e5ac3e7d973e_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e5ac3e7d973e_29 s c e stage).isSome = true ↔
    s = true ∧ c "国有宜林荒山由全民所有制单位造林，或由国家提供资金集体所有制单位或个人承包造林的" = true ∧ e = false := by
  simp [check_e5ac3e7d973e_29, and_assoc, apply_ite Option.isSome]
example : check_e5ac3e7d973e_29 true (fun _ => true) false 0 = some "其林木所有权归国家所有" := rfl
example : check_e5ac3e7d973e_29 true (fun _ => false) false 0 = none := rfl
example : check_e5ac3e7d973e_29 true (fun _ => true) true 0 = none := rfl
example : check_e5ac3e7d973e_29 false (fun _ => true) false 1 = none := rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第三十一条（节选）　农民在自留山造林的，其林木所有权归农民所有。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e5ac3e7d973e_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "农民在自留山造林的" && !excepted && true then some "其林木所有权归农民所有" else none
theorem rule_e5ac3e7d973e_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e5ac3e7d973e_31 s c e stage).isSome = true ↔
    s = true ∧ c "农民在自留山造林的" = true ∧ e = false := by
  simp [check_e5ac3e7d973e_31, and_assoc, apply_ite Option.isSome]
example : check_e5ac3e7d973e_31 true (fun _ => true) false 0 = some "其林木所有权归农民所有" := rfl
example : check_e5ac3e7d973e_31 true (fun _ => false) false 0 = none := rfl
example : check_e5ac3e7d973e_31 true (fun _ => true) true 0 = none := rfl
example : check_e5ac3e7d973e_31 false (fun _ => true) false 1 = none := rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第四十三条（节选）　代表性项目因客观环境改变无人传承、不再呈活态文化特性而自然消亡的，经县级以上地方人民政府文化主管部门组织专家评估、调查核实后，报请本级人民政府批准退出名录，并向社会公布。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_250e377c926c_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "代表性项目因客观环境改变无人传承、不再呈活态文化特性而自然消亡的，经县级以上地方人民政府文化主管部门组织专家评估、调查核实后" && !excepted && (stage == 3) then some "报请本级人民政府批准退出名录，并向社会公布" else none
theorem rule_250e377c926c_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_250e377c926c_43 s c e stage).isSome = true ↔
    s = true ∧ c "代表性项目因客观环境改变无人传承、不再呈活态文化特性而自然消亡的，经县级以上地方人民政府文化主管部门组织专家评估、调查核实后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_250e377c926c_43, and_assoc, apply_ite Option.isSome]
example : check_250e377c926c_43 true (fun _ => true) false 3 = some "报请本级人民政府批准退出名录，并向社会公布" := rfl
example : check_250e377c926c_43 true (fun _ => false) false 3 = none := rfl
example : check_250e377c926c_43 true (fun _ => true) true 3 = none := rfl
example : check_250e377c926c_43 true (fun _ => true) false 0 = none := rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第二十一条（节选）　自有资金形成的科技资源向社会提供服务的，示范区按照有关规定给予奖励。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_98d30541d00d_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "自有资金形成的科技资源向社会提供服务的" && !excepted && true then some "示范区按照有关规定给予奖励" else none
theorem rule_98d30541d00d_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_98d30541d00d_21 s c e stage).isSome = true ↔
    s = true ∧ c "自有资金形成的科技资源向社会提供服务的" = true ∧ e = false := by
  simp [check_98d30541d00d_21, and_assoc, apply_ite Option.isSome]
example : check_98d30541d00d_21 true (fun _ => true) false 0 = some "示范区按照有关规定给予奖励" := rfl
example : check_98d30541d00d_21 true (fun _ => false) false 0 = none := rfl
example : check_98d30541d00d_21 true (fun _ => true) true 0 = none := rfl
example : check_98d30541d00d_21 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
