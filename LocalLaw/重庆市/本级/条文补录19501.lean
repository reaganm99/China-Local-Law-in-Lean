import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第十一条（节选）　乡、民族乡、镇人民代表大会会议举行的十日前，主席团将开会日期和建议议程通知代表。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2469a33f4d6e_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "乡、民族乡、镇人民代表大会会议举行的十日前" && !excepted && (stage == 1) then some "主席团将开会日期和建议议程通知代表" else none
theorem rule_2469a33f4d6e_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2469a33f4d6e_11 s c e stage).isSome = true ↔
    s = true ∧ c "乡、民族乡、镇人民代表大会会议举行的十日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_2469a33f4d6e_11, and_assoc, apply_ite Option.isSome]
example : check_2469a33f4d6e_11 true (fun _ => true) false 1 = some "主席团将开会日期和建议议程通知代表" := rfl
example : check_2469a33f4d6e_11 true (fun _ => false) false 1 = none := rfl
example : check_2469a33f4d6e_11 true (fun _ => true) true 1 = none := rfl
example : check_2469a33f4d6e_11 true (fun _ => true) false 0 = none := rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第五十二条（节选）　市人民代表大会选举或者通过的国家机构组成人员在依照法定程序产生后，公开进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d51fe30272d4_52 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会选举或者通过的国家机构组成人员在依照法定程序产生后" && !excepted && (stage == 3) then some "公开进行宪法宣誓" else none
theorem rule_d51fe30272d4_52 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d51fe30272d4_52 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会选举或者通过的国家机构组成人员在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_d51fe30272d4_52, and_assoc, apply_ite Option.isSome]
example : check_d51fe30272d4_52 true (fun _ => true) false 3 = some "公开进行宪法宣誓" := rfl
example : check_d51fe30272d4_52 true (fun _ => false) false 3 = none := rfl
example : check_d51fe30272d4_52 true (fun _ => true) true 3 = none := rfl
example : check_d51fe30272d4_52 true (fun _ => true) false 0 = none := rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第十三条（节选）　在城市规划区范围以外的，由区县（自治县）城市园林绿化主管部门会同住房城乡建设、规划自然资源等管理部门共同踏勘，由区县（自治县）规划自然资源部门核发建设工程选址意见书。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_52d3e02b61e6_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在城市规划区范围以外的" && !excepted && true then some "由区县（自治县）城市园林绿化主管部门会同住房城乡建设、规划自然资源等管理部门共同踏勘，由区县（自治县）规划自然资源部门核发建设工程选址意见书" else none
theorem rule_52d3e02b61e6_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_52d3e02b61e6_13 s c e stage).isSome = true ↔
    s = true ∧ c "在城市规划区范围以外的" = true ∧ e = false := by
  simp [check_52d3e02b61e6_13, and_assoc, apply_ite Option.isSome]
example : check_52d3e02b61e6_13 true (fun _ => true) false 0 = some "由区县（自治县）城市园林绿化主管部门会同住房城乡建设、规划自然资源等管理部门共同踏勘，由区县（自治县）规划自然资源部门核发建设工程选址意见书" := rfl
example : check_52d3e02b61e6_13 true (fun _ => false) false 0 = none := rfl
example : check_52d3e02b61e6_13 true (fun _ => true) true 0 = none := rfl
example : check_52d3e02b61e6_13 false (fun _ => true) false 1 = none := rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第十一条（节选）　经营者以外的其他自然人、法人和非法人组织实施前款所列违法行为的，视为侵犯商业秘密。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1e0c451093a7_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "经营者以外的其他自然人、法人和非法人组织实施前款所列违法行为的" && !excepted && true then some "视为侵犯商业秘密" else none
theorem rule_1e0c451093a7_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1e0c451093a7_11 s c e stage).isSome = true ↔
    s = true ∧ c "经营者以外的其他自然人、法人和非法人组织实施前款所列违法行为的" = true ∧ e = false := by
  simp [check_1e0c451093a7_11, and_assoc, apply_ite Option.isSome]
example : check_1e0c451093a7_11 true (fun _ => true) false 0 = some "视为侵犯商业秘密" := rfl
example : check_1e0c451093a7_11 true (fun _ => false) false 0 = none := rfl
example : check_1e0c451093a7_11 true (fun _ => true) true 0 = none := rfl
example : check_1e0c451093a7_11 false (fun _ => true) false 1 = none := rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第二十五条（节选）　对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，有关人大常委会及时向全国人大常委会书面提出合宪性审查请求。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_db50c4654fe3_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的" && !excepted && true then some "有关人大常委会及时向全国人大常委会书面提出合宪性审查请求" else none
theorem rule_db50c4654fe3_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_db50c4654fe3_25 s c e stage).isSome = true ↔
    s = true ∧ c "对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的" = true ∧ e = false := by
  simp [check_db50c4654fe3_25, and_assoc, apply_ite Option.isSome]
example : check_db50c4654fe3_25 true (fun _ => true) false 0 = some "有关人大常委会及时向全国人大常委会书面提出合宪性审查请求" := rfl
example : check_db50c4654fe3_25 true (fun _ => false) false 0 = none := rfl
example : check_db50c4654fe3_25 true (fun _ => true) true 0 = none := rfl
example : check_db50c4654fe3_25 false (fun _ => true) false 1 = none := rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第三十五条（节选）　规范性文件不存在本条例第二十四条所列情形，或者制定机关已经自行修改、废止相关规范性文件的，审查终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_db50c4654fe3_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "规范性文件不存在本条例第二十四条所列情形，或者制定机关已经自行修改、废止相关规范性文件的" && !excepted && true then some "审查终止" else none
theorem rule_db50c4654fe3_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_db50c4654fe3_35 s c e stage).isSome = true ↔
    s = true ∧ c "规范性文件不存在本条例第二十四条所列情形，或者制定机关已经自行修改、废止相关规范性文件的" = true ∧ e = false := by
  simp [check_db50c4654fe3_35, and_assoc, apply_ite Option.isSome]
example : check_db50c4654fe3_35 true (fun _ => true) false 0 = some "审查终止" := rfl
example : check_db50c4654fe3_35 true (fun _ => false) false 0 = none := rfl
example : check_db50c4654fe3_35 true (fun _ => true) true 0 = none := rfl
example : check_db50c4654fe3_35 false (fun _ => true) false 1 = none := rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第七十三条（节选）　土地房屋权利在预查封期间登记在被执行人名下的，预查封登记自动转为查封登记。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_093e81c0475a_73 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "土地房屋权利在预查封期间登记在被执行人名下的" && !excepted && true then some "预查封登记自动转为查封登记" else none
theorem rule_093e81c0475a_73 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_093e81c0475a_73 s c e stage).isSome = true ↔
    s = true ∧ c "土地房屋权利在预查封期间登记在被执行人名下的" = true ∧ e = false := by
  simp [check_093e81c0475a_73, and_assoc, apply_ite Option.isSome]
example : check_093e81c0475a_73 true (fun _ => true) false 0 = some "预查封登记自动转为查封登记" := rfl
example : check_093e81c0475a_73 true (fun _ => false) false 0 = none := rfl
example : check_093e81c0475a_73 true (fun _ => true) true 0 = none := rfl
example : check_093e81c0475a_73 false (fun _ => true) false 1 = none := rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第六十七条（节选）　提出的法规解释要求如不属于本条例第六十二条规定情形的，可以作为法规询问，由市人民代表大会常务委员会法制工作机构征求市人民代表大会有关专门委员会或者市人民代表大会常务委员会有关工作机构的意见，予以书面答复，并报市人民代表大会常务委员会备案。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6e1533977beb_67 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "提出的法规解释要求如不属于本条例第六十二条规定情形的" && !excepted && true then some "可以作为法规询问，由市人民代表大会常务委员会法制工作机构征求市人民代表大会有关专门委员会或者市人民代表大会常务委员会有关工作机构的意见，予以书面答复，并报市人民代表大会常务委员会备案" else none
theorem rule_6e1533977beb_67 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6e1533977beb_67 s c e stage).isSome = true ↔
    s = true ∧ c "提出的法规解释要求如不属于本条例第六十二条规定情形的" = true ∧ e = false := by
  simp [check_6e1533977beb_67, and_assoc, apply_ite Option.isSome]
example : check_6e1533977beb_67 true (fun _ => true) false 0 = some "可以作为法规询问，由市人民代表大会常务委员会法制工作机构征求市人民代表大会有关专门委员会或者市人民代表大会常务委员会有关工作机构的意见，予以书面答复，并报市人民代表大会常务委员会备案" := rfl
example : check_6e1533977beb_67 true (fun _ => false) false 0 = none := rfl
example : check_6e1533977beb_67 true (fun _ => true) true 0 = none := rfl
example : check_6e1533977beb_67 false (fun _ => true) false 1 = none := rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第二十七条（节选）　失业人员在领取失业保险金期间死亡的，一次性发给六个月失业保险金标准的丧葬补助金；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e06597f54209_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "失业人员在领取失业保险金期间死亡的" && !excepted && true then some "一次性发给六个月失业保险金标准的丧葬补助金" else none
theorem rule_e06597f54209_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e06597f54209_27 s c e stage).isSome = true ↔
    s = true ∧ c "失业人员在领取失业保险金期间死亡的" = true ∧ e = false := by
  simp [check_e06597f54209_27, and_assoc, apply_ite Option.isSome]
example : check_e06597f54209_27 true (fun _ => true) false 0 = some "一次性发给六个月失业保险金标准的丧葬补助金" := rfl
example : check_e06597f54209_27 true (fun _ => false) false 0 = none := rfl
example : check_e06597f54209_27 true (fun _ => true) true 0 = none := rfl
example : check_e06597f54209_27 false (fun _ => true) false 1 = none := rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第二十八条（节选）　单位为其足额缴纳失业保险费满一年以上的农民合同工，终止、解除劳动关系时，持单位出具的终止或解除劳动关系证明，到单位投保地失业保险经办机构申领生活补助金。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e06597f54209_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "单位为其足额缴纳失业保险费满一年以上的农民合同工，终止、解除劳动关系时" && !excepted && (stage == 2) then some "持单位出具的终止或解除劳动关系证明，到单位投保地失业保险经办机构申领生活补助金" else none
theorem rule_e06597f54209_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e06597f54209_28 s c e stage).isSome = true ↔
    s = true ∧ c "单位为其足额缴纳失业保险费满一年以上的农民合同工，终止、解除劳动关系时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_e06597f54209_28, and_assoc, apply_ite Option.isSome]
example : check_e06597f54209_28 true (fun _ => true) false 2 = some "持单位出具的终止或解除劳动关系证明，到单位投保地失业保险经办机构申领生活补助金" := rfl
example : check_e06597f54209_28 true (fun _ => false) false 2 = none := rfl
example : check_e06597f54209_28 true (fun _ => true) true 2 = none := rfl
example : check_e06597f54209_28 true (fun _ => true) false 0 = none := rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第四十条（节选）　当事人逾期不履行处罚决定的，作出处罚决定的机关可申请人民法院强制执行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e06597f54209_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "当事人逾期不履行处罚决定的" && !excepted && true then some "作出处罚决定的机关可申请人民法院强制执行" else none
theorem rule_e06597f54209_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e06597f54209_40 s c e stage).isSome = true ↔
    s = true ∧ c "当事人逾期不履行处罚决定的" = true ∧ e = false := by
  simp [check_e06597f54209_40, and_assoc, apply_ite Option.isSome]
example : check_e06597f54209_40 true (fun _ => true) false 0 = some "作出处罚决定的机关可申请人民法院强制执行" := rfl
example : check_e06597f54209_40 true (fun _ => false) false 0 = none := rfl
example : check_e06597f54209_40 true (fun _ => true) true 0 = none := rfl
example : check_e06597f54209_40 false (fun _ => true) false 1 = none := rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第四十七条（节选）　夫妻双方书面约定婚姻关系存续期间所得财产归各自所有的，不影响女方在离婚时因抚育子女、照料老人、协助男方工作等付出较多义务而向男方依法提出经济补偿要求，并不因女方接受男方经济帮助或补偿而影响对夫妻共同财产的分割。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9d665c54bbbc_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "夫妻双方书面约定婚姻关系存续期间所得财产归各自所有的" && !excepted && true then some "不影响女方在离婚时因抚育子女、照料老人、协助男方工作等付出较多义务而向男方依法提出经济补偿要求，并不因女方接受男方经济帮助或补偿而影响对夫妻共同财产的分割" else none
theorem rule_9d665c54bbbc_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9d665c54bbbc_47 s c e stage).isSome = true ↔
    s = true ∧ c "夫妻双方书面约定婚姻关系存续期间所得财产归各自所有的" = true ∧ e = false := by
  simp [check_9d665c54bbbc_47, and_assoc, apply_ite Option.isSome]
example : check_9d665c54bbbc_47 true (fun _ => true) false 0 = some "不影响女方在离婚时因抚育子女、照料老人、协助男方工作等付出较多义务而向男方依法提出经济补偿要求，并不因女方接受男方经济帮助或补偿而影响对夫妻共同财产的分割" := rfl
example : check_9d665c54bbbc_47 true (fun _ => false) false 0 = none := rfl
example : check_9d665c54bbbc_47 true (fun _ => true) true 0 = none := rfl
example : check_9d665c54bbbc_47 false (fun _ => true) false 1 = none := rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第五十二条（节选）　受害妇女由于各种原因不能申诉、起诉或申请仲裁的，各级妇女联合会、工会、共青团，机关、企业事业单位和其他社会团体，以及城乡基层群众自治性组织，可依法接受本人及其近亲属的委托，代为申诉、起诉或申请仲裁。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9d665c54bbbc_52 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "受害妇女由于各种原因不能申诉、起诉或申请仲裁的" && !excepted && true then some "各级妇女联合会、工会、共青团，机关、企业事业单位和其他社会团体，以及城乡基层群众自治性组织，可依法接受本人及其近亲属的委托，代为申诉、起诉或申请仲裁" else none
theorem rule_9d665c54bbbc_52 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9d665c54bbbc_52 s c e stage).isSome = true ↔
    s = true ∧ c "受害妇女由于各种原因不能申诉、起诉或申请仲裁的" = true ∧ e = false := by
  simp [check_9d665c54bbbc_52, and_assoc, apply_ite Option.isSome]
example : check_9d665c54bbbc_52 true (fun _ => true) false 0 = some "各级妇女联合会、工会、共青团，机关、企业事业单位和其他社会团体，以及城乡基层群众自治性组织，可依法接受本人及其近亲属的委托，代为申诉、起诉或申请仲裁" := rfl
example : check_9d665c54bbbc_52 true (fun _ => false) false 0 = none := rfl
example : check_9d665c54bbbc_52 true (fun _ => true) true 0 = none := rfl
example : check_9d665c54bbbc_52 false (fun _ => true) false 1 = none := rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第四十六条（节选）　公民、法人和其他组织通过公益性社会团体或者县级以上人民政府及其部门，捐赠财产用于公共文化服务的，依法享受税收优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e5e70d0fa486_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公民、法人和其他组织通过公益性社会团体或者县级以上人民政府及其部门，捐赠财产用于公共文化服务的" && !excepted && true then some "依法享受税收优惠" else none
theorem rule_e5e70d0fa486_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e5e70d0fa486_46 s c e stage).isSome = true ↔
    s = true ∧ c "公民、法人和其他组织通过公益性社会团体或者县级以上人民政府及其部门，捐赠财产用于公共文化服务的" = true ∧ e = false := by
  simp [check_e5e70d0fa486_46, and_assoc, apply_ite Option.isSome]
example : check_e5e70d0fa486_46 true (fun _ => true) false 0 = some "依法享受税收优惠" := rfl
example : check_e5e70d0fa486_46 true (fun _ => false) false 0 = none := rfl
example : check_e5e70d0fa486_46 true (fun _ => true) true 0 = none := rfl
example : check_e5e70d0fa486_46 false (fun _ => true) false 1 = none := rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第二十二条（节选）　专项工作报告不能如期送交的，或者报告人不符合本办法要求的，报告机关应当说明原因，由主任会议决定是否列入本次人大常委会会议议程。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5da8a2c44507_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "专项工作报告不能如期送交的，或者报告人不符合本办法要求的" && !excepted && true then some "报告机关应当说明原因，由主任会议决定是否列入本次人大常委会会议议程" else none
theorem rule_5da8a2c44507_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5da8a2c44507_22 s c e stage).isSome = true ↔
    s = true ∧ c "专项工作报告不能如期送交的，或者报告人不符合本办法要求的" = true ∧ e = false := by
  simp [check_5da8a2c44507_22, and_assoc, apply_ite Option.isSome]
example : check_5da8a2c44507_22 true (fun _ => true) false 0 = some "报告机关应当说明原因，由主任会议决定是否列入本次人大常委会会议议程" := rfl
example : check_5da8a2c44507_22 true (fun _ => false) false 0 = none := rfl
example : check_5da8a2c44507_22 true (fun _ => true) true 0 = none := rfl
example : check_5da8a2c44507_22 false (fun _ => true) false 1 = none := rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第五条（节选）　行政机关及其工作人员在行使职权时有国家赔偿法第三条、第四条规定情形之一的，受害人有依法取得国家赔偿的权利。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c9128369c006_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "行政机关及其工作人员在行使职权时有国家赔偿法第三条、第四条规定情形之一的" && !excepted && true then some "受害人有依法取得国家赔偿的权利" else none
theorem rule_c9128369c006_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c9128369c006_5 s c e stage).isSome = true ↔
    s = true ∧ c "行政机关及其工作人员在行使职权时有国家赔偿法第三条、第四条规定情形之一的" = true ∧ e = false := by
  simp [check_c9128369c006_5, and_assoc, apply_ite Option.isSome]
example : check_c9128369c006_5 true (fun _ => true) false 0 = some "受害人有依法取得国家赔偿的权利" := rfl
example : check_c9128369c006_5 true (fun _ => false) false 0 = none := rfl
example : check_c9128369c006_5 true (fun _ => true) true 0 = none := rfl
example : check_c9128369c006_5 false (fun _ => true) false 1 = none := rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第八条（节选）　赔偿请求人有国家赔偿法第十九条第一项规定情形的，赔偿义务机关不承担国家赔偿责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c9128369c006_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "赔偿请求人有国家赔偿法第十九条第一项规定情形的" && !excepted && true then some "赔偿义务机关不承担国家赔偿责任" else none
theorem rule_c9128369c006_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c9128369c006_8 s c e stage).isSome = true ↔
    s = true ∧ c "赔偿请求人有国家赔偿法第十九条第一项规定情形的" = true ∧ e = false := by
  simp [check_c9128369c006_8, and_assoc, apply_ite Option.isSome]
example : check_c9128369c006_8 true (fun _ => true) false 0 = some "赔偿义务机关不承担国家赔偿责任" := rfl
example : check_c9128369c006_8 true (fun _ => false) false 0 = none := rfl
example : check_c9128369c006_8 true (fun _ => true) true 0 = none := rfl
example : check_c9128369c006_8 false (fun _ => true) false 1 = none := rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第二十八条（节选）　赔偿请求人撤回复议申请的，经复议机关审查同意后，终止复议程序。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c9128369c006_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "赔偿请求人撤回复议申请的，经复议机关审查同意后" && !excepted && (stage == 3) then some "终止复议程序" else none
theorem rule_c9128369c006_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c9128369c006_28 s c e stage).isSome = true ↔
    s = true ∧ c "赔偿请求人撤回复议申请的，经复议机关审查同意后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_c9128369c006_28, and_assoc, apply_ite Option.isSome]
example : check_c9128369c006_28 true (fun _ => true) false 3 = some "终止复议程序" := rfl
example : check_c9128369c006_28 true (fun _ => false) false 3 = none := rfl
example : check_c9128369c006_28 true (fun _ => true) true 3 = none := rfl
example : check_c9128369c006_28 true (fun _ => true) false 0 = none := rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第四十六条（节选）　侵犯公民人身自由权的，每日赔偿金按国家上年度职工日平均工资计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c9128369c006_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "侵犯公民人身自由权的" && !excepted && true then some "每日赔偿金按国家上年度职工日平均工资计算" else none
theorem rule_c9128369c006_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c9128369c006_46 s c e stage).isSome = true ↔
    s = true ∧ c "侵犯公民人身自由权的" = true ∧ e = false := by
  simp [check_c9128369c006_46, and_assoc, apply_ite Option.isSome]
example : check_c9128369c006_46 true (fun _ => true) false 0 = some "每日赔偿金按国家上年度职工日平均工资计算" := rfl
example : check_c9128369c006_46 true (fun _ => false) false 0 = none := rfl
example : check_c9128369c006_46 true (fun _ => true) true 0 = none := rfl
example : check_c9128369c006_46 false (fun _ => true) false 1 = none := rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第十九条（节选）　不享受公费医疗和劳保医疗的，接受免费服务，费用在当地财政拨出的专项资金中解决；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e957d3c4857e_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "不享受公费医疗和劳保医疗的" && !excepted && true then some "接受免费服务，费用在当地财政拨出的专项资金中解决" else none
theorem rule_e957d3c4857e_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e957d3c4857e_19 s c e stage).isSome = true ↔
    s = true ∧ c "不享受公费医疗和劳保医疗的" = true ∧ e = false := by
  simp [check_e957d3c4857e_19, and_assoc, apply_ite Option.isSome]
example : check_e957d3c4857e_19 true (fun _ => true) false 0 = some "接受免费服务，费用在当地财政拨出的专项资金中解决" := rfl
example : check_e957d3c4857e_19 true (fun _ => false) false 0 = none := rfl
example : check_e957d3c4857e_19 true (fun _ => true) true 0 = none := rfl
example : check_e957d3c4857e_19 false (fun _ => true) false 1 = none := rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第五十六条（节选）　市和区县（自治县）人民政府及有关部门应大力支持库区经济建设和社会事业发展，在安排建设项目、分配各类资金时，对库区及移民安置区应予以优先照顾。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_540e00300e52_56 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市和区县（自治县）人民政府及有关部门应大力支持库区经济建设和社会事业发展，在安排建设项目、分配各类资金时" && !excepted && (stage == 2) then some "对库区及移民安置区应予以优先照顾" else none
theorem rule_540e00300e52_56 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_540e00300e52_56 s c e stage).isSome = true ↔
    s = true ∧ c "市和区县（自治县）人民政府及有关部门应大力支持库区经济建设和社会事业发展，在安排建设项目、分配各类资金时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_540e00300e52_56, and_assoc, apply_ite Option.isSome]
example : check_540e00300e52_56 true (fun _ => true) false 2 = some "对库区及移民安置区应予以优先照顾" := rfl
example : check_540e00300e52_56 true (fun _ => false) false 2 = none := rfl
example : check_540e00300e52_56 true (fun _ => true) true 2 = none := rfl
example : check_540e00300e52_56 true (fun _ => true) false 0 = none := rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第六十二条（节选）　经教育不改的，给予警告、责令限期搬迁；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_540e00300e52_62 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "经教育不改的" && !excepted && true then some "给予警告、责令限期搬迁" else none
theorem rule_540e00300e52_62 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_540e00300e52_62 s c e stage).isSome = true ↔
    s = true ∧ c "经教育不改的" = true ∧ e = false := by
  simp [check_540e00300e52_62, and_assoc, apply_ite Option.isSome]
example : check_540e00300e52_62 true (fun _ => true) false 0 = some "给予警告、责令限期搬迁" := rfl
example : check_540e00300e52_62 true (fun _ => false) false 0 = none := rfl
example : check_540e00300e52_62 true (fun _ => true) true 0 = none := rfl
example : check_540e00300e52_62 false (fun _ => true) false 1 = none := rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第四十三条（节选）　其所需费用，实行社会统筹的，由单位负担的部分纳入财政预算，由同级财政统一支付，未实行社会统筹的，由同级财政负担。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bbaa37f8d789_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "其所需费用，实行社会统筹的，由单位负担的部分纳入财政预算，由同级财政统一支付，未实行社会统筹的" && !excepted && true then some "由同级财政负担" else none
theorem rule_bbaa37f8d789_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bbaa37f8d789_43 s c e stage).isSome = true ↔
    s = true ∧ c "其所需费用，实行社会统筹的，由单位负担的部分纳入财政预算，由同级财政统一支付，未实行社会统筹的" = true ∧ e = false := by
  simp [check_bbaa37f8d789_43, and_assoc, apply_ite Option.isSome]
example : check_bbaa37f8d789_43 true (fun _ => true) false 0 = some "由同级财政负担" := rfl
example : check_bbaa37f8d789_43 true (fun _ => false) false 0 = none := rfl
example : check_bbaa37f8d789_43 true (fun _ => true) true 0 = none := rfl
example : check_bbaa37f8d789_43 false (fun _ => true) false 1 = none := rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第二十一条（节选）　技术市场主管部门认定的独立核算的技术贸易组织，经税务机关审核后，从认定之日起两年内免征所得税。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a3e27370ee86_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "技术市场主管部门认定的独立核算的技术贸易组织，经税务机关审核后" && !excepted && (stage == 3) then some "从认定之日起两年内免征所得税" else none
theorem rule_a3e27370ee86_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a3e27370ee86_21 s c e stage).isSome = true ↔
    s = true ∧ c "技术市场主管部门认定的独立核算的技术贸易组织，经税务机关审核后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_a3e27370ee86_21, and_assoc, apply_ite Option.isSome]
example : check_a3e27370ee86_21 true (fun _ => true) false 3 = some "从认定之日起两年内免征所得税" := rfl
example : check_a3e27370ee86_21 true (fun _ => false) false 3 = none := rfl
example : check_a3e27370ee86_21 true (fun _ => true) true 3 = none := rfl
example : check_a3e27370ee86_21 true (fun _ => true) false 0 = none := rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第五十七条（节选）　景区开放前，景区主管部门应当会同有关部门依法组织对景区应当具备的开放条件进行评估，并听取旅游主管部门的意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f9de6045d20c_57 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "景区开放前" && !excepted && (stage == 1) then some "景区主管部门应当会同有关部门依法组织对景区应当具备的开放条件进行评估，并听取旅游主管部门的意见" else none
theorem rule_f9de6045d20c_57 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f9de6045d20c_57 s c e stage).isSome = true ↔
    s = true ∧ c "景区开放前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_f9de6045d20c_57, and_assoc, apply_ite Option.isSome]
example : check_f9de6045d20c_57 true (fun _ => true) false 1 = some "景区主管部门应当会同有关部门依法组织对景区应当具备的开放条件进行评估，并听取旅游主管部门的意见" := rfl
example : check_f9de6045d20c_57 true (fun _ => false) false 1 = none := rfl
example : check_f9de6045d20c_57 true (fun _ => true) true 1 = none := rfl
example : check_f9de6045d20c_57 true (fun _ => true) false 0 = none := rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第二十条（节选）　尚未进行物权登记的，按照测绘机构的实测面积计算；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_53b44a05d5c7_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "尚未进行物权登记的" && !excepted && true then some "按照测绘机构的实测面积计算" else none
theorem rule_53b44a05d5c7_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_53b44a05d5c7_20 s c e stage).isSome = true ↔
    s = true ∧ c "尚未进行物权登记的" = true ∧ e = false := by
  simp [check_53b44a05d5c7_20, and_assoc, apply_ite Option.isSome]
example : check_53b44a05d5c7_20 true (fun _ => true) false 0 = some "按照测绘机构的实测面积计算" := rfl
example : check_53b44a05d5c7_20 true (fun _ => false) false 0 = none := rfl
example : check_53b44a05d5c7_20 true (fun _ => true) true 0 = none := rfl
example : check_53b44a05d5c7_20 false (fun _ => true) false 1 = none := rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第三十六条（节选）　企业事业单位和其他生产经营者违反法律法规规定，造成或者可能造成严重污染环境、破坏生态等后果，或者有关证据可能灭失、被隐匿的，生态环境主管部门和其他负有生态环境保护监督管理职责的部门，可以依法查封、扣押有关场所、船舶、设施、设备、工具、物品。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_35b3ceb95a12_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企业事业单位和其他生产经营者违反法律法规规定，造成或者可能造成严重污染环境、破坏生态等后果，或者有关证据可能灭失、被隐匿的" && !excepted && true then some "生态环境主管部门和其他负有生态环境保护监督管理职责的部门，可以依法查封、扣押有关场所、船舶、设施、设备、工具、物品" else none
theorem rule_35b3ceb95a12_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_35b3ceb95a12_36 s c e stage).isSome = true ↔
    s = true ∧ c "企业事业单位和其他生产经营者违反法律法规规定，造成或者可能造成严重污染环境、破坏生态等后果，或者有关证据可能灭失、被隐匿的" = true ∧ e = false := by
  simp [check_35b3ceb95a12_36, and_assoc, apply_ite Option.isSome]
example : check_35b3ceb95a12_36 true (fun _ => true) false 0 = some "生态环境主管部门和其他负有生态环境保护监督管理职责的部门，可以依法查封、扣押有关场所、船舶、设施、设备、工具、物品" := rfl
example : check_35b3ceb95a12_36 true (fun _ => false) false 0 = none := rfl
example : check_35b3ceb95a12_36 true (fun _ => true) true 0 = none := rfl
example : check_35b3ceb95a12_36 false (fun _ => true) false 1 = none := rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第七十三条（节选）　监测发现异常的，应当及时报告所在地区县（自治县）生态环境主管部门，所在地区县（自治县）生态环境主管部门应当及时处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_35b3ceb95a12_73 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "监测发现异常的" && !excepted && true then some "应当及时报告所在地区县（自治县）生态环境主管部门，所在地区县（自治县）生态环境主管部门应当及时处理" else none
theorem rule_35b3ceb95a12_73 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_35b3ceb95a12_73 s c e stage).isSome = true ↔
    s = true ∧ c "监测发现异常的" = true ∧ e = false := by
  simp [check_35b3ceb95a12_73, and_assoc, apply_ite Option.isSome]
example : check_35b3ceb95a12_73 true (fun _ => true) false 0 = some "应当及时报告所在地区县（自治县）生态环境主管部门，所在地区县（自治县）生态环境主管部门应当及时处理" := rfl
example : check_35b3ceb95a12_73 true (fun _ => false) false 0 = none := rfl
example : check_35b3ceb95a12_73 true (fun _ => true) true 0 = none := rfl
example : check_35b3ceb95a12_73 false (fun _ => true) false 1 = none := rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第三十七条（节选）　探矿权、采矿权转让后，勘查许可证、采矿许可证的有效期限，为原勘查许可证、采矿许可证的有效期减去已经进行勘查、采矿的期限。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6a8481b08d26_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "探矿权、采矿权转让后" && !excepted && (stage == 3) then some "勘查许可证、采矿许可证的有效期限，为原勘查许可证、采矿许可证的有效期减去已经进行勘查、采矿的期限" else none
theorem rule_6a8481b08d26_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6a8481b08d26_37 s c e stage).isSome = true ↔
    s = true ∧ c "探矿权、采矿权转让后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_6a8481b08d26_37, and_assoc, apply_ite Option.isSome]
example : check_6a8481b08d26_37 true (fun _ => true) false 3 = some "勘查许可证、采矿许可证的有效期限，为原勘查许可证、采矿许可证的有效期减去已经进行勘查、采矿的期限" := rfl
example : check_6a8481b08d26_37 true (fun _ => false) false 3 = none := rfl
example : check_6a8481b08d26_37 true (fun _ => true) true 3 = none := rfl
example : check_6a8481b08d26_37 true (fun _ => true) false 0 = none := rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第四十七条（节选）　机动车行经漫水路或者漫水桥时，应当停车察明水情，辨清道路轮廓，确认安全后，低速通过。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_01e10a361e8c_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "机动车行经漫水路或者漫水桥时，应当停车察明水情，辨清道路轮廓，确认安全后" && !excepted && (stage == 3) then some "低速通过" else none
theorem rule_01e10a361e8c_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_01e10a361e8c_47 s c e stage).isSome = true ↔
    s = true ∧ c "机动车行经漫水路或者漫水桥时，应当停车察明水情，辨清道路轮廓，确认安全后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_01e10a361e8c_47, and_assoc, apply_ite Option.isSome]
example : check_01e10a361e8c_47 true (fun _ => true) false 3 = some "低速通过" := rfl
example : check_01e10a361e8c_47 true (fun _ => false) false 3 = none := rfl
example : check_01e10a361e8c_47 true (fun _ => true) true 3 = none := rfl
example : check_01e10a361e8c_47 true (fun _ => true) false 0 = none := rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第二十七条（节选）　村民在自留山造林的，其林木所有权归村民所有。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_57f5748c07d4_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "村民在自留山造林的" && !excepted && true then some "其林木所有权归村民所有" else none
theorem rule_57f5748c07d4_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_57f5748c07d4_27 s c e stage).isSome = true ↔
    s = true ∧ c "村民在自留山造林的" = true ∧ e = false := by
  simp [check_57f5748c07d4_27, and_assoc, apply_ite Option.isSome]
example : check_57f5748c07d4_27 true (fun _ => true) false 0 = some "其林木所有权归村民所有" := rfl
example : check_57f5748c07d4_27 true (fun _ => false) false 0 = none := rfl
example : check_57f5748c07d4_27 true (fun _ => true) true 0 = none := rfl
example : check_57f5748c07d4_27 false (fun _ => true) false 1 = none := rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第三十六条（节选）　地震工作主管部门，或依照本条例规定行使监督管理权的发展改革、建设等部门，不依法作出行政许可或者办理批准文件的，发现违法行为或者接到对违法行为的举报后不予查处的，或者有其他未依照本条例规定履行职责的行为的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_552d0ab6a9d8_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "地震工作主管部门，或依照本条例规定行使监督管理权的发展改革、建设等部门，不依法作出行政许可或者办理批准文件的，发现违法行为或者接到对违法行为的举报后不予查处的，或者有其他未依照本条例规定履行职责的行为的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员，依法给予处分" else none
theorem rule_552d0ab6a9d8_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_552d0ab6a9d8_36 s c e stage).isSome = true ↔
    s = true ∧ c "地震工作主管部门，或依照本条例规定行使监督管理权的发展改革、建设等部门，不依法作出行政许可或者办理批准文件的，发现违法行为或者接到对违法行为的举报后不予查处的，或者有其他未依照本条例规定履行职责的行为的" = true ∧ e = false := by
  simp [check_552d0ab6a9d8_36, and_assoc, apply_ite Option.isSome]
example : check_552d0ab6a9d8_36 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员，依法给予处分" := rfl
example : check_552d0ab6a9d8_36 true (fun _ => false) false 0 = none := rfl
example : check_552d0ab6a9d8_36 true (fun _ => true) true 0 = none := rfl
example : check_552d0ab6a9d8_36 false (fun _ => true) false 1 = none := rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第六条（节选）　在市、区县（自治县）人民代表大会每届第一次会议召开时，各代表团推举二至三名代表作为本届预算审查监督联络员，在代表大会会议期间协助本代表团开展预算审查工作，闭会期间听取和反映关于预算方面的意见和建议，参与本级人大财经委、人大常委会预算工委组织的关于预算审查监督的相关活动。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cba3fcc5f6a4_6 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在市、区县（自治县）人民代表大会每届第一次会议召开时" && !excepted && (stage == 2) then some "各代表团推举二至三名代表作为本届预算审查监督联络员，在代表大会会议期间协助本代表团开展预算审查工作，闭会期间听取和反映关于预算方面的意见和建议，参与本级人大财经委、人大常委会预算工委组织的关于预算审查监督的相关活动" else none
theorem rule_cba3fcc5f6a4_6 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cba3fcc5f6a4_6 s c e stage).isSome = true ↔
    s = true ∧ c "在市、区县（自治县）人民代表大会每届第一次会议召开时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_cba3fcc5f6a4_6, and_assoc, apply_ite Option.isSome]
example : check_cba3fcc5f6a4_6 true (fun _ => true) false 2 = some "各代表团推举二至三名代表作为本届预算审查监督联络员，在代表大会会议期间协助本代表团开展预算审查工作，闭会期间听取和反映关于预算方面的意见和建议，参与本级人大财经委、人大常委会预算工委组织的关于预算审查监督的相关活动" := rfl
example : check_cba3fcc5f6a4_6 true (fun _ => false) false 2 = none := rfl
example : check_cba3fcc5f6a4_6 true (fun _ => true) true 2 = none := rfl
example : check_cba3fcc5f6a4_6 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
