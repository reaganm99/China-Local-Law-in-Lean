import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第三十八条（节选）　中小企业参加国际性展览展销活动、申报国外知识产权、建立国外营销网络和研发机构、开展进出口业务培训，符合条件的，享受有关资金支持。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f5d37619ae8b_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "中小企业参加国际性展览展销活动、申报国外知识产权、建立国外营销网络和研发机构、开展进出口业务培训，符合条件的" && !excepted && true then some "享受有关资金支持" else none
theorem rule_f5d37619ae8b_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f5d37619ae8b_38 s c e stage).isSome = true ↔
    s = true ∧ c "中小企业参加国际性展览展销活动、申报国外知识产权、建立国外营销网络和研发机构、开展进出口业务培训，符合条件的" = true ∧ e = false := by
  simp [check_f5d37619ae8b_38, and_assoc, apply_ite Option.isSome]
example : check_f5d37619ae8b_38 true (fun _ => true) false 0 = some "享受有关资金支持" := rfl
example : check_f5d37619ae8b_38 true (fun _ => false) false 0 = none := rfl
example : check_f5d37619ae8b_38 true (fun _ => true) true 0 = none := rfl
example : check_f5d37619ae8b_38 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第二十二条（节选）　列入会议议程的代表议案，在交付表决前，提案人要求撤回的，经大会主席团同意，会议对该议案的审议即行终止；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6e1a6b7767d7_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "列入会议议程的代表议案，在交付表决前，提案人要求撤回的" && !excepted && true then some "经大会主席团同意，会议对该议案的审议即行终止" else none
theorem rule_6e1a6b7767d7_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6e1a6b7767d7_22 s c e stage).isSome = true ↔
    s = true ∧ c "列入会议议程的代表议案，在交付表决前，提案人要求撤回的" = true ∧ e = false := by
  simp [check_6e1a6b7767d7_22, and_assoc, apply_ite Option.isSome]
example : check_6e1a6b7767d7_22 true (fun _ => true) false 0 = some "经大会主席团同意，会议对该议案的审议即行终止" := rfl
example : check_6e1a6b7767d7_22 true (fun _ => false) false 0 = none := rfl
example : check_6e1a6b7767d7_22 true (fun _ => true) true 0 = none := rfl
example : check_6e1a6b7767d7_22 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第五十条（节选）　报请常务委员会批准的地方性法规、自治条例和单行条例，报请机关应当在拟审议通过一个月前，书面征求有关的专门委员会或者常务委员会有关工作机构的意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_da16ed88b4cb_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "报请常务委员会批准的地方性法规、自治条例和单行条例，报请机关应当在拟审议通过一个月前" && !excepted && (stage == 1) then some "书面征求有关的专门委员会或者常务委员会有关工作机构的意见" else none
theorem rule_da16ed88b4cb_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_da16ed88b4cb_50 s c e stage).isSome = true ↔
    s = true ∧ c "报请常务委员会批准的地方性法规、自治条例和单行条例，报请机关应当在拟审议通过一个月前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_da16ed88b4cb_50, and_assoc, apply_ite Option.isSome]
example : check_da16ed88b4cb_50 true (fun _ => true) false 1 = some "书面征求有关的专门委员会或者常务委员会有关工作机构的意见" := rfl
example : check_da16ed88b4cb_50 true (fun _ => false) false 1 = none := rfl
example : check_da16ed88b4cb_50 true (fun _ => true) true 1 = none := rfl
example : check_da16ed88b4cb_50 true (fun _ => true) false 0 = none := rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第四条（节选）　在自治区人民代表大会闭会期间，自治区人民代表大会常务委员会主任因为健康情况不能工作或者缺位的时候，常务委员会根据主任会议提名，在副主任中推选一人代理主任的职务，直到主任恢复健康或者自治区人民代表大会选出新的主任为止。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_297a9f0ac344_4 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在自治区人民代表大会闭会期间" && !excepted && (stage == 2) then some "自治区人民代表大会常务委员会主任因为健康情况不能工作或者缺位的时候，常务委员会根据主任会议提名，在副主任中推选一人代理主任的职务，直到主任恢复健康或者自治区人民代表大会选出新的主任为止" else none
theorem rule_297a9f0ac344_4 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_297a9f0ac344_4 s c e stage).isSome = true ↔
    s = true ∧ c "在自治区人民代表大会闭会期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_297a9f0ac344_4, and_assoc, apply_ite Option.isSome]
example : check_297a9f0ac344_4 true (fun _ => true) false 2 = some "自治区人民代表大会常务委员会主任因为健康情况不能工作或者缺位的时候，常务委员会根据主任会议提名，在副主任中推选一人代理主任的职务，直到主任恢复健康或者自治区人民代表大会选出新的主任为止" := rfl
example : check_297a9f0ac344_4 true (fun _ => false) false 2 = none := rfl
example : check_297a9f0ac344_4 true (fun _ => true) true 2 = none := rfl
example : check_297a9f0ac344_4 true (fun _ => true) false 0 = none := rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第二十六条（节选）　请求辞职的，附本人向常务委员会提出的书面请求；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_297a9f0ac344_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "请求辞职的" && !excepted && true then some "附本人向常务委员会提出的书面请求" else none
theorem rule_297a9f0ac344_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_297a9f0ac344_26 s c e stage).isSome = true ↔
    s = true ∧ c "请求辞职的" = true ∧ e = false := by
  simp [check_297a9f0ac344_26, and_assoc, apply_ite Option.isSome]
example : check_297a9f0ac344_26 true (fun _ => true) false 0 = some "附本人向常务委员会提出的书面请求" := rfl
example : check_297a9f0ac344_26 true (fun _ => false) false 0 = none := rfl
example : check_297a9f0ac344_26 true (fun _ => true) true 0 = none := rfl
example : check_297a9f0ac344_26 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第二十九条（节选）　在常务委员会会议审议任免案时，提请人或者提请机关应派负责人到会，介绍情况，解答提出的问题。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_297a9f0ac344_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在常务委员会会议审议任免案时" && !excepted && (stage == 2) then some "提请人或者提请机关应派负责人到会，介绍情况，解答提出的问题" else none
theorem rule_297a9f0ac344_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_297a9f0ac344_29 s c e stage).isSome = true ↔
    s = true ∧ c "在常务委员会会议审议任免案时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_297a9f0ac344_29, and_assoc, apply_ite Option.isSome]
example : check_297a9f0ac344_29 true (fun _ => true) false 2 = some "提请人或者提请机关应派负责人到会，介绍情况，解答提出的问题" := rfl
example : check_297a9f0ac344_29 true (fun _ => false) false 2 = none := rfl
example : check_297a9f0ac344_29 true (fun _ => true) true 2 = none := rfl
example : check_297a9f0ac344_29 true (fun _ => true) false 0 = none := rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第五十条（节选）　自治区人民代表大会选举或者通过的国家机构组成人员，在依照法定程序产生后，公开进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f3c0ede61e6b_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "自治区人民代表大会选举或者通过的国家机构组成人员，在依照法定程序产生后" && !excepted && (stage == 3) then some "公开进行宪法宣誓" else none
theorem rule_f3c0ede61e6b_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f3c0ede61e6b_50 s c e stage).isSome = true ↔
    s = true ∧ c "自治区人民代表大会选举或者通过的国家机构组成人员，在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_f3c0ede61e6b_50, and_assoc, apply_ite Option.isSome]
example : check_f3c0ede61e6b_50 true (fun _ => true) false 3 = some "公开进行宪法宣誓" := rfl
example : check_f3c0ede61e6b_50 true (fun _ => false) false 3 = none := rfl
example : check_f3c0ede61e6b_50 true (fun _ => true) true 3 = none := rfl
example : check_f3c0ede61e6b_50 true (fun _ => true) false 0 = none := rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第三十九条（节选）　违反本条例第十六条规定，研究开发机构、高等院校等事业单位未按照规定报送本单位上一年度科技成果转化情况的年度报告的，由主管部门责令改正;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f430d07044b0_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例第十六条规定，研究开发机构、高等院校等事业单位未按照规定报送本单位上一年度科技成果转化情况的年度报告的" && !excepted && true then some "由主管部门责令改正" else none
theorem rule_f430d07044b0_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f430d07044b0_39 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例第十六条规定，研究开发机构、高等院校等事业单位未按照规定报送本单位上一年度科技成果转化情况的年度报告的" = true ∧ e = false := by
  simp [check_f430d07044b0_39, and_assoc, apply_ite Option.isSome]
example : check_f430d07044b0_39 true (fun _ => true) false 0 = some "由主管部门责令改正" := rfl
example : check_f430d07044b0_39 true (fun _ => false) false 0 = none := rfl
example : check_f430d07044b0_39 true (fun _ => true) true 0 = none := rfl
example : check_f430d07044b0_39 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第四十五条（节选）　各级监察委员会对公职人员在保障农民工工资支付工作中履职情况进行监督，发现不依法履职的，依法予以处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fc13c1e6f29c_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "各级监察委员会对公职人员在保障农民工工资支付工作中履职情况进行监督，发现不依法履职的" && !excepted && true then some "依法予以处理" else none
theorem rule_fc13c1e6f29c_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fc13c1e6f29c_45 s c e stage).isSome = true ↔
    s = true ∧ c "各级监察委员会对公职人员在保障农民工工资支付工作中履职情况进行监督，发现不依法履职的" = true ∧ e = false := by
  simp [check_fc13c1e6f29c_45, and_assoc, apply_ite Option.isSome]
example : check_fc13c1e6f29c_45 true (fun _ => true) false 0 = some "依法予以处理" := rfl
example : check_fc13c1e6f29c_45 true (fun _ => false) false 0 = none := rfl
example : check_fc13c1e6f29c_45 true (fun _ => true) true 0 = none := rfl
example : check_fc13c1e6f29c_45 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第五十二条（节选）　违反本条例规定，人力资源社会保障行政部门在查处拖欠农民工工资案件时，对查证属实的欠薪行为，依法作出责令支付、罚款等行政处理或者行政处罚决定，情节严重的，从重处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fc13c1e6f29c_52 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定，人力资源社会保障行政部门在查处拖欠农民工工资案件时，对查证属实的欠薪行为，依法作出责令支付、罚款等行政处理或者行政处罚决定，情节严重的" && !excepted && true then some "从重处罚" else none
theorem rule_fc13c1e6f29c_52 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fc13c1e6f29c_52 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定，人力资源社会保障行政部门在查处拖欠农民工工资案件时，对查证属实的欠薪行为，依法作出责令支付、罚款等行政处理或者行政处罚决定，情节严重的" = true ∧ e = false := by
  simp [check_fc13c1e6f29c_52, and_assoc, apply_ite Option.isSome]
example : check_fc13c1e6f29c_52 true (fun _ => true) false 0 = some "从重处罚" := rfl
example : check_fc13c1e6f29c_52 true (fun _ => false) false 0 = none := rfl
example : check_fc13c1e6f29c_52 true (fun _ => true) true 0 = none := rfl
example : check_fc13c1e6f29c_52 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第十条（节选）　无居民身份证号码的，以其他有效身份证件号码作为关联匹配标识。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d3c87271b1e8_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "无居民身份证号码的" && !excepted && true then some "以其他有效身份证件号码作为关联匹配标识" else none
theorem rule_d3c87271b1e8_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d3c87271b1e8_10 s c e stage).isSome = true ↔
    s = true ∧ c "无居民身份证号码的" = true ∧ e = false := by
  simp [check_d3c87271b1e8_10, and_assoc, apply_ite Option.isSome]
example : check_d3c87271b1e8_10 true (fun _ => true) false 0 = some "以其他有效身份证件号码作为关联匹配标识" := rfl
example : check_d3c87271b1e8_10 true (fun _ => false) false 0 = none := rfl
example : check_d3c87271b1e8_10 true (fun _ => true) true 0 = none := rfl
example : check_d3c87271b1e8_10 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第三十三条（节选）　制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的，审查中止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_db7642a8880c_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的" && !excepted && true then some "审查中止" else none
theorem rule_db7642a8880c_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_db7642a8880c_33 s c e stage).isSome = true ↔
    s = true ∧ c "制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的" = true ∧ e = false := by
  simp [check_db7642a8880c_33, and_assoc, apply_ite Option.isSome]
example : check_db7642a8880c_33 true (fun _ => true) false 0 = some "审查中止" := rfl
example : check_db7642a8880c_33 true (fun _ => false) false 0 = none := rfl
example : check_db7642a8880c_33 true (fun _ => true) true 0 = none := rfl
example : check_db7642a8880c_33 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第二十四条（节选）　对选民经登记后迁出原选区的，列入新迁入的选区的选民名单；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7af522fa468a_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对选民经登记后迁出原选区的" && !excepted && true then some "列入新迁入的选区的选民名单" else none
theorem rule_7af522fa468a_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7af522fa468a_24 s c e stage).isSome = true ↔
    s = true ∧ c "对选民经登记后迁出原选区的" = true ∧ e = false := by
  simp [check_7af522fa468a_24, and_assoc, apply_ite Option.isSome]
example : check_7af522fa468a_24 true (fun _ => true) false 0 = some "列入新迁入的选区的选民名单" := rfl
example : check_7af522fa468a_24 true (fun _ => false) false 0 = none := rfl
example : check_7af522fa468a_24 true (fun _ => true) true 0 = none := rfl
example : check_7af522fa468a_24 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第六条（节选）　特定地区的规划，经法定程序审批后，纳入城镇体系规划、城市总体规划、镇总体规划。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cb61adabdd67_6 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "特定地区的规划，经法定程序审批后" && !excepted && (stage == 3) then some "纳入城镇体系规划、城市总体规划、镇总体规划" else none
theorem rule_cb61adabdd67_6 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cb61adabdd67_6 s c e stage).isSome = true ↔
    s = true ∧ c "特定地区的规划，经法定程序审批后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_cb61adabdd67_6, and_assoc, apply_ite Option.isSome]
example : check_cb61adabdd67_6 true (fun _ => true) false 3 = some "纳入城镇体系规划、城市总体规划、镇总体规划" := rfl
example : check_cb61adabdd67_6 true (fun _ => false) false 3 = none := rfl
example : check_cb61adabdd67_6 true (fun _ => true) true 3 = none := rfl
example : check_cb61adabdd67_6 true (fun _ => true) false 0 = none := rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第七条（节选）　单独编制的各类专项规划，经法定程序审批后，纳入城镇体系规划、城市总体规划、镇总体规划。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cb61adabdd67_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "单独编制的各类专项规划，经法定程序审批后" && !excepted && (stage == 3) then some "纳入城镇体系规划、城市总体规划、镇总体规划" else none
theorem rule_cb61adabdd67_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cb61adabdd67_7 s c e stage).isSome = true ↔
    s = true ∧ c "单独编制的各类专项规划，经法定程序审批后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_cb61adabdd67_7, and_assoc, apply_ite Option.isSome]
example : check_cb61adabdd67_7 true (fun _ => true) false 3 = some "纳入城镇体系规划、城市总体规划、镇总体规划" := rfl
example : check_cb61adabdd67_7 true (fun _ => false) false 3 = none := rfl
example : check_cb61adabdd67_7 true (fun _ => true) true 3 = none := rfl
example : check_cb61adabdd67_7 true (fun _ => true) false 0 = none := rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第十四条（节选）　基层工会组织具备民法典规定法人条件的，依法取得社会团体法人资格，工会主席为法定代表人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f543a1a9dfc6_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "基层工会组织具备民法典规定法人条件的" && !excepted && true then some "依法取得社会团体法人资格，工会主席为法定代表人" else none
theorem rule_f543a1a9dfc6_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f543a1a9dfc6_14 s c e stage).isSome = true ↔
    s = true ∧ c "基层工会组织具备民法典规定法人条件的" = true ∧ e = false := by
  simp [check_f543a1a9dfc6_14, and_assoc, apply_ite Option.isSome]
example : check_f543a1a9dfc6_14 true (fun _ => true) false 0 = some "依法取得社会团体法人资格，工会主席为法定代表人" := rfl
example : check_f543a1a9dfc6_14 true (fun _ => false) false 0 = none := rfl
example : check_f543a1a9dfc6_14 true (fun _ => true) true 0 = none := rfl
example : check_f543a1a9dfc6_14 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第二十条（节选）　教师退休或者退职后，享受国家规定的退休或者退职待遇。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ffca3d5b83f3_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "教师退休或者退职后" && !excepted && (stage == 3) then some "享受国家规定的退休或者退职待遇" else none
theorem rule_ffca3d5b83f3_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ffca3d5b83f3_20 s c e stage).isSome = true ↔
    s = true ∧ c "教师退休或者退职后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_ffca3d5b83f3_20, and_assoc, apply_ite Option.isSome]
example : check_ffca3d5b83f3_20 true (fun _ => true) false 3 = some "享受国家规定的退休或者退职待遇" := rfl
example : check_ffca3d5b83f3_20 true (fun _ => false) false 3 = none := rfl
example : check_ffca3d5b83f3_20 true (fun _ => true) true 3 = none := rfl
example : check_ffca3d5b83f3_20 true (fun _ => true) false 0 = none := rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第十六条（节选）　经营者聘用的从业人员在提供商品或者服务时，对商品或者服务的介绍、承诺，对消费者的询问或者投诉的答复，视为经营者的经营行为。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ea70e8b522a3_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "经营者聘用的从业人员在提供商品或者服务时" && !excepted && (stage == 2) then some "对商品或者服务的介绍、承诺，对消费者的询问或者投诉的答复，视为经营者的经营行为" else none
theorem rule_ea70e8b522a3_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ea70e8b522a3_16 s c e stage).isSome = true ↔
    s = true ∧ c "经营者聘用的从业人员在提供商品或者服务时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_ea70e8b522a3_16, and_assoc, apply_ite Option.isSome]
example : check_ea70e8b522a3_16 true (fun _ => true) false 2 = some "对商品或者服务的介绍、承诺，对消费者的询问或者投诉的答复，视为经营者的经营行为" := rfl
example : check_ea70e8b522a3_16 true (fun _ => false) false 2 = none := rfl
example : check_ea70e8b522a3_16 true (fun _ => true) true 2 = none := rfl
example : check_ea70e8b522a3_16 true (fun _ => true) false 0 = none := rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第四十四条（节选）　因商品存在质量问题符合退货条件，消费者要求退货的，遇价格下降时，按照原价格退还货款；
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ea70e8b522a3_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "因商品存在质量问题符合退货条件，消费者要求退货的，遇价格下降时" && !excepted && (stage == 2) then some "按照原价格退还货款" else none
theorem rule_ea70e8b522a3_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ea70e8b522a3_44 s c e stage).isSome = true ↔
    s = true ∧ c "因商品存在质量问题符合退货条件，消费者要求退货的，遇价格下降时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_ea70e8b522a3_44, and_assoc, apply_ite Option.isSome]
example : check_ea70e8b522a3_44 true (fun _ => true) false 2 = some "按照原价格退还货款" := rfl
example : check_ea70e8b522a3_44 true (fun _ => false) false 2 = none := rfl
example : check_ea70e8b522a3_44 true (fun _ => true) true 2 = none := rfl
example : check_ea70e8b522a3_44 true (fun _ => true) false 0 = none := rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第五十一条（节选）　公安机关、人民检察院、人民法院在办理案件过程中,发现未成年人存在严重不良行为或者实施犯罪行为,或者未成年人的父母或者其他监护人不正确实施家庭教育侵害未成年人合法权益的,根据情况对未成年人的父母或者其他监护人予以训诫,并可以责令其接受家庭教育指导。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_96cd3e3aa08c_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公安机关、人民检察院、人民法院在办理案件过程中,发现未成年人存在严重不良行为或者实施犯罪行为,或者未成年人的父母或者其他监护人不正确实施家庭教育侵害未成年人合法权益的" && !excepted && true then some "根据情况对未成年人的父母或者其他监护人予以训诫,并可以责令其接受家庭教育指导" else none
theorem rule_96cd3e3aa08c_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_96cd3e3aa08c_51 s c e stage).isSome = true ↔
    s = true ∧ c "公安机关、人民检察院、人民法院在办理案件过程中,发现未成年人存在严重不良行为或者实施犯罪行为,或者未成年人的父母或者其他监护人不正确实施家庭教育侵害未成年人合法权益的" = true ∧ e = false := by
  simp [check_96cd3e3aa08c_51, and_assoc, apply_ite Option.isSome]
example : check_96cd3e3aa08c_51 true (fun _ => true) false 0 = some "根据情况对未成年人的父母或者其他监护人予以训诫,并可以责令其接受家庭教育指导" := rfl
example : check_96cd3e3aa08c_51 true (fun _ => false) false 0 = none := rfl
example : check_96cd3e3aa08c_51 true (fun _ => true) true 0 = none := rfl
example : check_96cd3e3aa08c_51 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第五十二条（节选）　违反本条例规定，中小学校、幼儿园不履行或者不正确履行家庭教育指导服务职责的,由教育行政部门责令限期改正;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_96cd3e3aa08c_52 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定，中小学校、幼儿园不履行或者不正确履行家庭教育指导服务职责的" && !excepted && true then some "由教育行政部门责令限期改正" else none
theorem rule_96cd3e3aa08c_52 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_96cd3e3aa08c_52 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定，中小学校、幼儿园不履行或者不正确履行家庭教育指导服务职责的" = true ∧ e = false := by
  simp [check_96cd3e3aa08c_52, and_assoc, apply_ite Option.isSome]
example : check_96cd3e3aa08c_52 true (fun _ => true) false 0 = some "由教育行政部门责令限期改正" := rfl
example : check_96cd3e3aa08c_52 true (fun _ => false) false 0 = none := rfl
example : check_96cd3e3aa08c_52 true (fun _ => true) true 0 = none := rfl
example : check_96cd3e3aa08c_52 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第二十二条（节选）　在本级人民代表大会闭会期间，常务委员会决定撤销个别副旗长、副县长、副市长、副区长的职务。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_af4a7468d5b3_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在本级人民代表大会闭会期间" && !excepted && (stage == 2) then some "常务委员会决定撤销个别副旗长、副县长、副市长、副区长的职务" else none
theorem rule_af4a7468d5b3_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_af4a7468d5b3_22 s c e stage).isSome = true ↔
    s = true ∧ c "在本级人民代表大会闭会期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_af4a7468d5b3_22, and_assoc, apply_ite Option.isSome]
example : check_af4a7468d5b3_22 true (fun _ => true) false 2 = some "常务委员会决定撤销个别副旗长、副县长、副市长、副区长的职务" := rfl
example : check_af4a7468d5b3_22 true (fun _ => false) false 2 = none := rfl
example : check_af4a7468d5b3_22 true (fun _ => true) true 2 = none := rfl
example : check_af4a7468d5b3_22 true (fun _ => true) false 0 = none := rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第二十三条（节选）　在本级人民代表大会闭会期间，补选上一级人民代表大会出缺的代表，罢免个别代表，接受个别代表的辞职。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_af4a7468d5b3_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在本级人民代表大会闭会期间" && !excepted && (stage == 2) then some "补选上一级人民代表大会出缺的代表，罢免个别代表，接受个别代表的辞职" else none
theorem rule_af4a7468d5b3_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_af4a7468d5b3_23 s c e stage).isSome = true ↔
    s = true ∧ c "在本级人民代表大会闭会期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_af4a7468d5b3_23, and_assoc, apply_ite Option.isSome]
example : check_af4a7468d5b3_23 true (fun _ => true) false 2 = some "补选上一级人民代表大会出缺的代表，罢免个别代表，接受个别代表的辞职" := rfl
example : check_af4a7468d5b3_23 true (fun _ => false) false 2 = none := rfl
example : check_af4a7468d5b3_23 true (fun _ => true) true 2 = none := rfl
example : check_af4a7468d5b3_23 true (fun _ => true) false 0 = none := rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第三十条（节选）　质询案在受质询机关作出答复以前，提质询案的常务委员会组成人员要求撤回的，该质询案即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_875b7914b391_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "质询案在受质询机关作出答复以前，提质询案的常务委员会组成人员要求撤回的" && !excepted && true then some "该质询案即行终止" else none
theorem rule_875b7914b391_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_875b7914b391_30 s c e stage).isSome = true ↔
    s = true ∧ c "质询案在受质询机关作出答复以前，提质询案的常务委员会组成人员要求撤回的" = true ∧ e = false := by
  simp [check_875b7914b391_30, and_assoc, apply_ite Option.isSome]
example : check_875b7914b391_30 true (fun _ => true) false 0 = some "该质询案即行终止" := rfl
example : check_875b7914b391_30 true (fun _ => false) false 0 = none := rfl
example : check_875b7914b391_30 true (fun _ => true) true 0 = none := rfl
example : check_875b7914b391_30 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文节选
第七条（节选）　使用假冒伪劣商品为经营者和消费者提供服务，或者作为有奖销售活动奖品和促销活动赠品的，视为销售假冒伪劣商品的行为。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2593753e4812_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "使用假冒伪劣商品为经营者和消费者提供服务，或者作为有奖销售活动奖品和促销活动赠品的" && !excepted && true then some "视为销售假冒伪劣商品的行为" else none
theorem rule_2593753e4812_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2593753e4812_7 s c e stage).isSome = true ↔
    s = true ∧ c "使用假冒伪劣商品为经营者和消费者提供服务，或者作为有奖销售活动奖品和促销活动赠品的" = true ∧ e = false := by
  simp [check_2593753e4812_7, and_assoc, apply_ite Option.isSome]
example : check_2593753e4812_7 true (fun _ => true) false 0 = some "视为销售假冒伪劣商品的行为" := rfl
example : check_2593753e4812_7 true (fun _ => false) false 0 = none := rfl
example : check_2593753e4812_7 true (fun _ => true) true 0 = none := rfl
example : check_2593753e4812_7 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第四十五条（节选）　戒毒人员出所时无人领回，自行离所的，强制隔离戒毒场所应当及时通知强制隔离戒毒决定机关。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ebdd3694c9a4_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "戒毒人员出所时无人领回，自行离所的" && !excepted && true then some "强制隔离戒毒场所应当及时通知强制隔离戒毒决定机关" else none
theorem rule_ebdd3694c9a4_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ebdd3694c9a4_45 s c e stage).isSome = true ↔
    s = true ∧ c "戒毒人员出所时无人领回，自行离所的" = true ∧ e = false := by
  simp [check_ebdd3694c9a4_45, and_assoc, apply_ite Option.isSome]
example : check_ebdd3694c9a4_45 true (fun _ => true) false 0 = some "强制隔离戒毒场所应当及时通知强制隔离戒毒决定机关" := rfl
example : check_ebdd3694c9a4_45 true (fun _ => false) false 0 = none := rfl
example : check_ebdd3694c9a4_45 true (fun _ => true) true 0 = none := rfl
example : check_ebdd3694c9a4_45 false (fun _ => true) false 1 = none := rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第三十二条（节选）　统计检查机构负责人和统计检查员在行使职权中有违法行为的，要依法从重处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1ff5b670963e_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "统计检查机构负责人和统计检查员在行使职权中有违法行为的" && !excepted && true then some "要依法从重处理" else none
theorem rule_1ff5b670963e_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1ff5b670963e_32 s c e stage).isSome = true ↔
    s = true ∧ c "统计检查机构负责人和统计检查员在行使职权中有违法行为的" = true ∧ e = false := by
  simp [check_1ff5b670963e_32, and_assoc, apply_ite Option.isSome]
example : check_1ff5b670963e_32 true (fun _ => true) false 0 = some "要依法从重处理" := rfl
example : check_1ff5b670963e_32 true (fun _ => false) false 0 = none := rfl
example : check_1ff5b670963e_32 true (fun _ => true) true 0 = none := rfl
example : check_1ff5b670963e_32 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
