import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第十五条（节选）　政府设立的研究开发机构、高等院校和中等职业学校等将其拥有的专利，转让或者许可他人独占实施的，发明人、设计人在同等条件下享有优先权。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_22d3c53fcb99_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "政府设立的研究开发机构、高等院校和中等职业学校等将其拥有的专利，转让或者许可他人独占实施的" && !excepted && true then some "发明人、设计人在同等条件下享有优先权" else none
theorem rule_22d3c53fcb99_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_22d3c53fcb99_15 s c e stage).isSome = true ↔
    s = true ∧ c "政府设立的研究开发机构、高等院校和中等职业学校等将其拥有的专利，转让或者许可他人独占实施的" = true ∧ e = false := by
  simp [check_22d3c53fcb99_15, and_assoc, apply_ite Option.isSome]
example : check_22d3c53fcb99_15 true (fun _ => true) false 0 = some "发明人、设计人在同等条件下享有优先权" := rfl
example : check_22d3c53fcb99_15 true (fun _ => false) false 0 = none := rfl
example : check_22d3c53fcb99_15 true (fun _ => true) true 0 = none := rfl
example : check_22d3c53fcb99_15 false (fun _ => true) false 1 = none := rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第三十三条（节选）　知道或者应当知道属于本条例第八条规定的产品而为其提供生产场地、运输、保管、仓储等便利条件的，责令改正，没收全部提供生产场地、运输、保管、仓储等收入，并处违法收入百分之五十以上三倍以下的罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1987789056d3_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "知道或者应当知道属于本条例第八条规定的产品而为其提供生产场地、运输、保管、仓储等便利条件的" && !excepted && true then some "责令改正，没收全部提供生产场地、运输、保管、仓储等收入，并处违法收入百分之五十以上三倍以下的罚款" else none
theorem rule_1987789056d3_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1987789056d3_33 s c e stage).isSome = true ↔
    s = true ∧ c "知道或者应当知道属于本条例第八条规定的产品而为其提供生产场地、运输、保管、仓储等便利条件的" = true ∧ e = false := by
  simp [check_1987789056d3_33, and_assoc, apply_ite Option.isSome]
example : check_1987789056d3_33 true (fun _ => true) false 0 = some "责令改正，没收全部提供生产场地、运输、保管、仓储等收入，并处违法收入百分之五十以上三倍以下的罚款" := rfl
example : check_1987789056d3_33 true (fun _ => false) false 0 = none := rfl
example : check_1987789056d3_33 true (fun _ => true) true 0 = none := rfl
example : check_1987789056d3_33 false (fun _ => true) false 1 = none := rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第二十五条（节选）　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女的夫妻，经申请，生育服务管理所在地的乡镇人民政府或者街道办事处可继续发给《独生子女父母光荣证》。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d62b7261030a_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在国家提倡一对夫妻生育一个子女期间" && !excepted && (stage == 2) then some "自愿终身只生育一个子女的夫妻，经申请，生育服务管理所在地的乡镇人民政府或者街道办事处可继续发给《独生子女父母光荣证》" else none
theorem rule_d62b7261030a_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d62b7261030a_25 s c e stage).isSome = true ↔
    s = true ∧ c "在国家提倡一对夫妻生育一个子女期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_d62b7261030a_25, and_assoc, apply_ite Option.isSome]
example : check_d62b7261030a_25 true (fun _ => true) false 2 = some "自愿终身只生育一个子女的夫妻，经申请，生育服务管理所在地的乡镇人民政府或者街道办事处可继续发给《独生子女父母光荣证》" := rfl
example : check_d62b7261030a_25 true (fun _ => false) false 2 = none := rfl
example : check_d62b7261030a_25 true (fun _ => true) true 2 = none := rfl
example : check_d62b7261030a_25 true (fun _ => true) false 0 = none := rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第二十条（节选）　常务委员会全体会议听取提案人对议案的说明后，召开分组会议进行审议；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_47248d851c8c_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会全体会议听取提案人对议案的说明后" && !excepted && (stage == 3) then some "召开分组会议进行审议" else none
theorem rule_47248d851c8c_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_47248d851c8c_20 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会全体会议听取提案人对议案的说明后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_47248d851c8c_20, and_assoc, apply_ite Option.isSome]
example : check_47248d851c8c_20 true (fun _ => true) false 3 = some "召开分组会议进行审议" := rfl
example : check_47248d851c8c_20 true (fun _ => false) false 3 = none := rfl
example : check_47248d851c8c_20 true (fun _ => true) true 3 = none := rfl
example : check_47248d851c8c_20 true (fun _ => true) false 0 = none := rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第六十四条（节选）　在进行大会发言或者进行表决的省人民代表大会全体会议上，代表临时要求发言的，经会议执行主席许可，始得发言。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c378060d1ceb_64 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在进行大会发言或者进行表决的省人民代表大会全体会议上，代表临时要求发言的" && !excepted && true then some "经会议执行主席许可，始得发言" else none
theorem rule_c378060d1ceb_64 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c378060d1ceb_64 s c e stage).isSome = true ↔
    s = true ∧ c "在进行大会发言或者进行表决的省人民代表大会全体会议上，代表临时要求发言的" = true ∧ e = false := by
  simp [check_c378060d1ceb_64, and_assoc, apply_ite Option.isSome]
example : check_c378060d1ceb_64 true (fun _ => true) false 0 = some "经会议执行主席许可，始得发言" := rfl
example : check_c378060d1ceb_64 true (fun _ => false) false 0 = none := rfl
example : check_c378060d1ceb_64 true (fun _ => true) true 0 = none := rfl
example : check_c378060d1ceb_64 false (fun _ => true) false 1 = none := rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第四十七条（节选）　科技主管部门及其他有关部门工作人员在科技成果转化活动中滥用职权、玩忽职守、徇私舞弊的，依法予以处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5ba7229fe39b_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "科技主管部门及其他有关部门工作人员在科技成果转化活动中滥用职权、玩忽职守、徇私舞弊的" && !excepted && true then some "依法予以处理" else none
theorem rule_5ba7229fe39b_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5ba7229fe39b_47 s c e stage).isSome = true ↔
    s = true ∧ c "科技主管部门及其他有关部门工作人员在科技成果转化活动中滥用职权、玩忽职守、徇私舞弊的" = true ∧ e = false := by
  simp [check_5ba7229fe39b_47, and_assoc, apply_ite Option.isSome]
example : check_5ba7229fe39b_47 true (fun _ => true) false 0 = some "依法予以处理" := rfl
example : check_5ba7229fe39b_47 true (fun _ => false) false 0 = none := rfl
example : check_5ba7229fe39b_47 true (fun _ => true) true 0 = none := rfl
example : check_5ba7229fe39b_47 false (fun _ => true) false 1 = none := rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第二十七条（节选）　鼓励法律服务机构在提供有偿法律服务时，对本条例第十八条规定的特定群体和优抚对象减收或者免收法律服务费用。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_27f7e175cdb4_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "鼓励法律服务机构在提供有偿法律服务时" && !excepted && (stage == 2) then some "对本条例第十八条规定的特定群体和优抚对象减收或者免收法律服务费用" else none
theorem rule_27f7e175cdb4_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_27f7e175cdb4_27 s c e stage).isSome = true ↔
    s = true ∧ c "鼓励法律服务机构在提供有偿法律服务时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_27f7e175cdb4_27, and_assoc, apply_ite Option.isSome]
example : check_27f7e175cdb4_27 true (fun _ => true) false 2 = some "对本条例第十八条规定的特定群体和优抚对象减收或者免收法律服务费用" := rfl
example : check_27f7e175cdb4_27 true (fun _ => false) false 2 = none := rfl
example : check_27f7e175cdb4_27 true (fun _ => true) true 2 = none := rfl
example : check_27f7e175cdb4_27 true (fun _ => true) false 0 = none := rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第十八条（节选）　有字号的，以营业执照上登记的字号为当事人，同时在仲裁文书上注明该字号经营者的基本信息。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ab03911eb670_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "有字号的" && !excepted && true then some "以营业执照上登记的字号为当事人，同时在仲裁文书上注明该字号经营者的基本信息" else none
theorem rule_ab03911eb670_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ab03911eb670_18 s c e stage).isSome = true ↔
    s = true ∧ c "有字号的" = true ∧ e = false := by
  simp [check_ab03911eb670_18, and_assoc, apply_ite Option.isSome]
example : check_ab03911eb670_18 true (fun _ => true) false 0 = some "以营业执照上登记的字号为当事人，同时在仲裁文书上注明该字号经营者的基本信息" := rfl
example : check_ab03911eb670_18 true (fun _ => false) false 0 = none := rfl
example : check_ab03911eb670_18 true (fun _ => true) true 0 = none := rfl
example : check_ab03911eb670_18 false (fun _ => true) false 1 = none := rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第三十三条（节选）　基本医疗保险参保人员罹患的疾病属于基本医疗保险规定的慢性病的，适当提高基本医疗保险基金对其门诊医疗费用的支付比例。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_52971fd3a364_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "基本医疗保险参保人员罹患的疾病属于基本医疗保险规定的慢性病的" && !excepted && true then some "适当提高基本医疗保险基金对其门诊医疗费用的支付比例" else none
theorem rule_52971fd3a364_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_52971fd3a364_33 s c e stage).isSome = true ↔
    s = true ∧ c "基本医疗保险参保人员罹患的疾病属于基本医疗保险规定的慢性病的" = true ∧ e = false := by
  simp [check_52971fd3a364_33, and_assoc, apply_ite Option.isSome]
example : check_52971fd3a364_33 true (fun _ => true) false 0 = some "适当提高基本医疗保险基金对其门诊医疗费用的支付比例" := rfl
example : check_52971fd3a364_33 true (fun _ => false) false 0 = none := rfl
example : check_52971fd3a364_33 true (fun _ => true) true 0 = none := rfl
example : check_52971fd3a364_33 false (fun _ => true) false 1 = none := rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第十一条（节选）　捐赠人依照本条例捐赠财产的，依法减征或者免征关税和进口环节的增值税，依法享受所得税优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2e8ccd247d08_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "捐赠人依照本条例捐赠财产的" && !excepted && true then some "依法减征或者免征关税和进口环节的增值税，依法享受所得税优惠" else none
theorem rule_2e8ccd247d08_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2e8ccd247d08_11 s c e stage).isSome = true ↔
    s = true ∧ c "捐赠人依照本条例捐赠财产的" = true ∧ e = false := by
  simp [check_2e8ccd247d08_11, and_assoc, apply_ite Option.isSome]
example : check_2e8ccd247d08_11 true (fun _ => true) false 0 = some "依法减征或者免征关税和进口环节的增值税，依法享受所得税优惠" := rfl
example : check_2e8ccd247d08_11 true (fun _ => false) false 0 = none := rfl
example : check_2e8ccd247d08_11 true (fun _ => true) true 0 = none := rfl
example : check_2e8ccd247d08_11 false (fun _ => true) false 1 = none := rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第五十八条（节选）　代表在任期内调离或者迁出本行政区域的，其代表资格自行终止，缺额另行补选。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9ec180083ac7_58 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "代表在任期内调离或者迁出本行政区域的" && !excepted && true then some "其代表资格自行终止，缺额另行补选" else none
theorem rule_9ec180083ac7_58 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9ec180083ac7_58 s c e stage).isSome = true ↔
    s = true ∧ c "代表在任期内调离或者迁出本行政区域的" = true ∧ e = false := by
  simp [check_9ec180083ac7_58, and_assoc, apply_ite Option.isSome]
example : check_9ec180083ac7_58 true (fun _ => true) false 0 = some "其代表资格自行终止，缺额另行补选" := rfl
example : check_9ec180083ac7_58 true (fun _ => false) false 0 = none := rfl
example : check_9ec180083ac7_58 true (fun _ => true) true 0 = none := rfl
example : check_9ec180083ac7_58 false (fun _ => true) false 1 = none := rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第五十一条（节选）　常务委员会认为必要时，可以对人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况、执法检查报告研究处理情况或者执行决议情况组织开展跟踪监督，也可以委托有关专门委员会或者常务委员会工作机构组织开展跟踪监督，并可以根据需要开展满意度测评。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7dd7269b174e_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会认为必要时" && !excepted && (stage == 2) then some "可以对人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况、执法检查报告研究处理情况或者执行决议情况组织开展跟踪监督，也可以委托有关专门委员会或者常务委员会工作机构组织开展跟踪监督，并可以根据需要开展满意度测评" else none
theorem rule_7dd7269b174e_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7dd7269b174e_51 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会认为必要时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_7dd7269b174e_51, and_assoc, apply_ite Option.isSome]
example : check_7dd7269b174e_51 true (fun _ => true) false 2 = some "可以对人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况、执法检查报告研究处理情况或者执行决议情况组织开展跟踪监督，也可以委托有关专门委员会或者常务委员会工作机构组织开展跟踪监督，并可以根据需要开展满意度测评" := rfl
example : check_7dd7269b174e_51 true (fun _ => false) false 2 = none := rfl
example : check_7dd7269b174e_51 true (fun _ => true) true 2 = none := rfl
example : check_7dd7269b174e_51 true (fun _ => true) false 0 = none := rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第二十条（节选）　村庄规划由乡镇人民政府、街道办事处组织编制，经村民会议或者村民代表会议同意后，报县（市）人民政府批准；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_60cad60d0f0b_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "村庄规划由乡镇人民政府、街道办事处组织编制，经村民会议或者村民代表会议同意后" && !excepted && (stage == 3) then some "报县（市）人民政府批准" else none
theorem rule_60cad60d0f0b_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_60cad60d0f0b_20 s c e stage).isSome = true ↔
    s = true ∧ c "村庄规划由乡镇人民政府、街道办事处组织编制，经村民会议或者村民代表会议同意后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_60cad60d0f0b_20, and_assoc, apply_ite Option.isSome]
example : check_60cad60d0f0b_20 true (fun _ => true) false 3 = some "报县（市）人民政府批准" := rfl
example : check_60cad60d0f0b_20 true (fun _ => false) false 3 = none := rfl
example : check_60cad60d0f0b_20 true (fun _ => true) true 3 = none := rfl
example : check_60cad60d0f0b_20 true (fun _ => true) false 0 = none := rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第三十条（节选）　房屋登记未记载用途或者经自然资源主管部门依法批准改变用途但未作房屋用途变更登记的，按照自然资源主管部门批准的用途确定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_384a6841e707_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "房屋登记未记载用途或者经自然资源主管部门依法批准改变用途但未作房屋用途变更登记的" && !excepted && true then some "按照自然资源主管部门批准的用途确定" else none
theorem rule_384a6841e707_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_384a6841e707_30 s c e stage).isSome = true ↔
    s = true ∧ c "房屋登记未记载用途或者经自然资源主管部门依法批准改变用途但未作房屋用途变更登记的" = true ∧ e = false := by
  simp [check_384a6841e707_30, and_assoc, apply_ite Option.isSome]
example : check_384a6841e707_30 true (fun _ => true) false 0 = some "按照自然资源主管部门批准的用途确定" := rfl
example : check_384a6841e707_30 true (fun _ => false) false 0 = none := rfl
example : check_384a6841e707_30 true (fun _ => true) true 0 = none := rfl
example : check_384a6841e707_30 false (fun _ => true) false 1 = none := rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第二十条（节选）　下级土地管理部门管辖的土地违法案件，需要由上级土地管理部门处理的，可报请上级土地管理部门决定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_148161758c79_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "下级土地管理部门管辖的土地违法案件，需要由上级土地管理部门处理的" && !excepted && true then some "可报请上级土地管理部门决定" else none
theorem rule_148161758c79_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_148161758c79_20 s c e stage).isSome = true ↔
    s = true ∧ c "下级土地管理部门管辖的土地违法案件，需要由上级土地管理部门处理的" = true ∧ e = false := by
  simp [check_148161758c79_20, and_assoc, apply_ite Option.isSome]
example : check_148161758c79_20 true (fun _ => true) false 0 = some "可报请上级土地管理部门决定" := rfl
example : check_148161758c79_20 true (fun _ => false) false 0 = none := rfl
example : check_148161758c79_20 true (fun _ => true) true 0 = none := rfl
example : check_148161758c79_20 false (fun _ => true) false 1 = none := rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第七十一条（节选）　省人民代表大会常务委员会会议审查报请批准的地方性法规时，在全体会议上听取法制委员会关于该地方性法规审议结果的报告。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c36d7bfedabb_71 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "省人民代表大会常务委员会会议审查报请批准的地方性法规时" && !excepted && (stage == 2) then some "在全体会议上听取法制委员会关于该地方性法规审议结果的报告" else none
theorem rule_c36d7bfedabb_71 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c36d7bfedabb_71 s c e stage).isSome = true ↔
    s = true ∧ c "省人民代表大会常务委员会会议审查报请批准的地方性法规时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_c36d7bfedabb_71, and_assoc, apply_ite Option.isSome]
example : check_c36d7bfedabb_71 true (fun _ => true) false 2 = some "在全体会议上听取法制委员会关于该地方性法规审议结果的报告" := rfl
example : check_c36d7bfedabb_71 true (fun _ => false) false 2 = none := rfl
example : check_c36d7bfedabb_71 true (fun _ => true) true 2 = none := rfl
example : check_c36d7bfedabb_71 true (fun _ => true) false 0 = none := rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第四十三条（节选）　职工与用人单位或者失业人员与原用人单位因失业保险事项发生争议的，按照劳动争议处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_42b2993ab379_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "职工与用人单位或者失业人员与原用人单位因失业保险事项发生争议的" && !excepted && true then some "按照劳动争议处理" else none
theorem rule_42b2993ab379_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_42b2993ab379_43 s c e stage).isSome = true ↔
    s = true ∧ c "职工与用人单位或者失业人员与原用人单位因失业保险事项发生争议的" = true ∧ e = false := by
  simp [check_42b2993ab379_43, and_assoc, apply_ite Option.isSome]
example : check_42b2993ab379_43 true (fun _ => true) false 0 = some "按照劳动争议处理" := rfl
example : check_42b2993ab379_43 true (fun _ => false) false 0 = none := rfl
example : check_42b2993ab379_43 true (fun _ => true) true 0 = none := rfl
example : check_42b2993ab379_43 false (fun _ => true) false 1 = none := rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第三十条（节选）　国家工作人员在宗教事务管理工作中滥用职权、玩忽职守、徇私舞弊，应当给予处分的，依法给予处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_438661073c0e_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家工作人员在宗教事务管理工作中滥用职权、玩忽职守、徇私舞弊，应当给予处分的" && !excepted && true then some "依法给予处分" else none
theorem rule_438661073c0e_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_438661073c0e_30 s c e stage).isSome = true ↔
    s = true ∧ c "国家工作人员在宗教事务管理工作中滥用职权、玩忽职守、徇私舞弊，应当给予处分的" = true ∧ e = false := by
  simp [check_438661073c0e_30, and_assoc, apply_ite Option.isSome]
example : check_438661073c0e_30 true (fun _ => true) false 0 = some "依法给予处分" := rfl
example : check_438661073c0e_30 true (fun _ => false) false 0 = none := rfl
example : check_438661073c0e_30 true (fun _ => true) true 0 = none := rfl
example : check_438661073c0e_30 false (fun _ => true) false 1 = none := rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第五十三条（节选）　本办法实施前已经按照国家有关农村土地承包的规定承包农村集体土地的，本办法实施后继续有效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_368ae3638870_53 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本办法实施前已经按照国家有关农村土地承包的规定承包农村集体土地的" && !excepted && true then some "本办法实施后继续有效" else none
theorem rule_368ae3638870_53 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_368ae3638870_53 s c e stage).isSome = true ↔
    s = true ∧ c "本办法实施前已经按照国家有关农村土地承包的规定承包农村集体土地的" = true ∧ e = false := by
  simp [check_368ae3638870_53, and_assoc, apply_ite Option.isSome]
example : check_368ae3638870_53 true (fun _ => true) false 0 = some "本办法实施后继续有效" := rfl
example : check_368ae3638870_53 true (fun _ => false) false 0 = none := rfl
example : check_368ae3638870_53 true (fun _ => true) true 0 = none := rfl
example : check_368ae3638870_53 false (fun _ => true) false 1 = none := rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第三十四条（节选）　村民委员会成员、村务监督委员会成员丧失行为能力或者被判处刑罚的，其职务自行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d911870738d1_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "村民委员会成员、村务监督委员会成员丧失行为能力或者被判处刑罚的" && !excepted && true then some "其职务自行终止" else none
theorem rule_d911870738d1_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d911870738d1_34 s c e stage).isSome = true ↔
    s = true ∧ c "村民委员会成员、村务监督委员会成员丧失行为能力或者被判处刑罚的" = true ∧ e = false := by
  simp [check_d911870738d1_34, and_assoc, apply_ite Option.isSome]
example : check_d911870738d1_34 true (fun _ => true) false 0 = some "其职务自行终止" := rfl
example : check_d911870738d1_34 true (fun _ => false) false 0 = none := rfl
example : check_d911870738d1_34 true (fun _ => true) true 0 = none := rfl
example : check_d911870738d1_34 false (fun _ => true) false 1 = none := rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第十五条（节选）　以其他形式献血的，献血量和间隔时间按照国家有关规定执行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_652dc64df345_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "以其他形式献血的" && !excepted && true then some "献血量和间隔时间按照国家有关规定执行" else none
theorem rule_652dc64df345_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_652dc64df345_15 s c e stage).isSome = true ↔
    s = true ∧ c "以其他形式献血的" = true ∧ e = false := by
  simp [check_652dc64df345_15, and_assoc, apply_ite Option.isSome]
example : check_652dc64df345_15 true (fun _ => true) false 0 = some "献血量和间隔时间按照国家有关规定执行" := rfl
example : check_652dc64df345_15 true (fun _ => false) false 0 = none := rfl
example : check_652dc64df345_15 true (fun _ => true) true 0 = none := rfl
example : check_652dc64df345_15 false (fun _ => true) false 1 = none := rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第十九条（节选）　医疗机构不具备核销条件的，凭献血者的有效身份证明和用血收费凭据网上办理报销或者到献血管理机构报销。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_652dc64df345_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "医疗机构不具备核销条件的" && !excepted && true then some "凭献血者的有效身份证明和用血收费凭据网上办理报销或者到献血管理机构报销" else none
theorem rule_652dc64df345_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_652dc64df345_19 s c e stage).isSome = true ↔
    s = true ∧ c "医疗机构不具备核销条件的" = true ∧ e = false := by
  simp [check_652dc64df345_19, and_assoc, apply_ite Option.isSome]
example : check_652dc64df345_19 true (fun _ => true) false 0 = some "凭献血者的有效身份证明和用血收费凭据网上办理报销或者到献血管理机构报销" := rfl
example : check_652dc64df345_19 true (fun _ => false) false 0 = none := rfl
example : check_652dc64df345_19 true (fun _ => true) true 0 = none := rfl
example : check_652dc64df345_19 false (fun _ => true) false 1 = none := rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第二十八条（节选）　职工在同一用人单位连续工作期间多次发生工伤，符合规定享受一次性伤残补助金、一次性工伤医疗补助金和一次性伤残就业补助金的，一次性伤残补助金按照规定分别计发，一次性工伤医疗补助金和一次性伤残就业补助金按照最高伤残等级计发。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_01e6c2befb13_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "职工在同一用人单位连续工作期间多次发生工伤，符合规定享受一次性伤残补助金、一次性工伤医疗补助金和一次性伤残就业补助金的" && !excepted && true then some "一次性伤残补助金按照规定分别计发，一次性工伤医疗补助金和一次性伤残就业补助金按照最高伤残等级计发" else none
theorem rule_01e6c2befb13_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_01e6c2befb13_28 s c e stage).isSome = true ↔
    s = true ∧ c "职工在同一用人单位连续工作期间多次发生工伤，符合规定享受一次性伤残补助金、一次性工伤医疗补助金和一次性伤残就业补助金的" = true ∧ e = false := by
  simp [check_01e6c2befb13_28, and_assoc, apply_ite Option.isSome]
example : check_01e6c2befb13_28 true (fun _ => true) false 0 = some "一次性伤残补助金按照规定分别计发，一次性工伤医疗补助金和一次性伤残就业补助金按照最高伤残等级计发" := rfl
example : check_01e6c2befb13_28 true (fun _ => false) false 0 = none := rfl
example : check_01e6c2befb13_28 true (fun _ => true) true 0 = none := rfl
example : check_01e6c2befb13_28 false (fun _ => true) false 1 = none := rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第三十四条（节选）　一级至四级工伤职工按月领取工伤保险待遇后，要求变更为一次性领取的，其待遇额度为一次性待遇总额扣除已经领取的一次性伤残补助金、伤残津贴后的余额。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_01e6c2befb13_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "一级至四级工伤职工按月领取工伤保险待遇后，要求变更为一次性领取的" && !excepted && true then some "其待遇额度为一次性待遇总额扣除已经领取的一次性伤残补助金、伤残津贴后的余额" else none
theorem rule_01e6c2befb13_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_01e6c2befb13_34 s c e stage).isSome = true ↔
    s = true ∧ c "一级至四级工伤职工按月领取工伤保险待遇后，要求变更为一次性领取的" = true ∧ e = false := by
  simp [check_01e6c2befb13_34, and_assoc, apply_ite Option.isSome]
example : check_01e6c2befb13_34 true (fun _ => true) false 0 = some "其待遇额度为一次性待遇总额扣除已经领取的一次性伤残补助金、伤残津贴后的余额" := rfl
example : check_01e6c2befb13_34 true (fun _ => false) false 0 = none := rfl
example : check_01e6c2befb13_34 true (fun _ => true) true 0 = none := rfl
example : check_01e6c2befb13_34 false (fun _ => true) false 1 = none := rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第三十四条（节选）　广告主在其经营场所或者自有媒介发布违法广告，发布量少或者发布时间短，影响范围小的，依法从轻或者减轻行政处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f88a3c505d39_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "广告主在其经营场所或者自有媒介发布违法广告，发布量少或者发布时间短，影响范围小的" && !excepted && true then some "依法从轻或者减轻行政处罚" else none
theorem rule_f88a3c505d39_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f88a3c505d39_34 s c e stage).isSome = true ↔
    s = true ∧ c "广告主在其经营场所或者自有媒介发布违法广告，发布量少或者发布时间短，影响范围小的" = true ∧ e = false := by
  simp [check_f88a3c505d39_34, and_assoc, apply_ite Option.isSome]
example : check_f88a3c505d39_34 true (fun _ => true) false 0 = some "依法从轻或者减轻行政处罚" := rfl
example : check_f88a3c505d39_34 true (fun _ => false) false 0 = none := rfl
example : check_f88a3c505d39_34 true (fun _ => true) true 0 = none := rfl
example : check_f88a3c505d39_34 false (fun _ => true) false 1 = none := rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第三十四条（节选）　建设工程合同发生争议时，当事人可通过协商解决，也可依法申请仲裁机构仲裁，或直接向人民法院起诉。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f1f575bc8621_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "建设工程合同发生争议时" && !excepted && (stage == 2) then some "当事人可通过协商解决，也可依法申请仲裁机构仲裁，或直接向人民法院起诉" else none
theorem rule_f1f575bc8621_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f1f575bc8621_34 s c e stage).isSome = true ↔
    s = true ∧ c "建设工程合同发生争议时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_f1f575bc8621_34, and_assoc, apply_ite Option.isSome]
example : check_f1f575bc8621_34 true (fun _ => true) false 2 = some "当事人可通过协商解决，也可依法申请仲裁机构仲裁，或直接向人民法院起诉" := rfl
example : check_f1f575bc8621_34 true (fun _ => false) false 2 = none := rfl
example : check_f1f575bc8621_34 true (fun _ => true) true 2 = none := rfl
example : check_f1f575bc8621_34 true (fun _ => true) false 0 = none := rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第十七条（节选）　驾驶快递专用电动三轮车与行人或者非机动车驾驶人发生道路交通事故的，应当根据道路交通事故当事人的行为对发生道路交通事故所起的作用以及过错的严重程度，确定当事人的事故责任，根据情形可以适当加重快递经营企业、快递专用电动三轮车驾驶人的赔偿责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8621638f3179_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "驾驶快递专用电动三轮车与行人或者非机动车驾驶人发生道路交通事故的" && !excepted && true then some "应当根据道路交通事故当事人的行为对发生道路交通事故所起的作用以及过错的严重程度，确定当事人的事故责任，根据情形可以适当加重快递经营企业、快递专用电动三轮车驾驶人的赔偿责任" else none
theorem rule_8621638f3179_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8621638f3179_17 s c e stage).isSome = true ↔
    s = true ∧ c "驾驶快递专用电动三轮车与行人或者非机动车驾驶人发生道路交通事故的" = true ∧ e = false := by
  simp [check_8621638f3179_17, and_assoc, apply_ite Option.isSome]
example : check_8621638f3179_17 true (fun _ => true) false 0 = some "应当根据道路交通事故当事人的行为对发生道路交通事故所起的作用以及过错的严重程度，确定当事人的事故责任，根据情形可以适当加重快递经营企业、快递专用电动三轮车驾驶人的赔偿责任" := rfl
example : check_8621638f3179_17 true (fun _ => false) false 0 = none := rfl
example : check_8621638f3179_17 true (fun _ => true) true 0 = none := rfl
example : check_8621638f3179_17 false (fun _ => true) false 1 = none := rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第二十六条（节选）　因第三方侵权行为或者设计使用年限内的工程质量缺陷导致房屋危险的，解危费用由实施侵权行为的第三方或者建设单位承担，房屋价值减损由房地产估价机构评估确定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3386188d33d6_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因第三方侵权行为或者设计使用年限内的工程质量缺陷导致房屋危险的" && !excepted && true then some "解危费用由实施侵权行为的第三方或者建设单位承担，房屋价值减损由房地产估价机构评估确定" else none
theorem rule_3386188d33d6_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3386188d33d6_26 s c e stage).isSome = true ↔
    s = true ∧ c "因第三方侵权行为或者设计使用年限内的工程质量缺陷导致房屋危险的" = true ∧ e = false := by
  simp [check_3386188d33d6_26, and_assoc, apply_ite Option.isSome]
example : check_3386188d33d6_26 true (fun _ => true) false 0 = some "解危费用由实施侵权行为的第三方或者建设单位承担，房屋价值减损由房地产估价机构评估确定" := rfl
example : check_3386188d33d6_26 true (fun _ => false) false 0 = none := rfl
example : check_3386188d33d6_26 true (fun _ => true) true 0 = none := rfl
example : check_3386188d33d6_26 false (fun _ => true) false 1 = none := rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第三十九条（节选）　在另行选举中再次当选的，其当选无效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0a37f9b61e1a_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在另行选举中再次当选的" && !excepted && true then some "其当选无效" else none
theorem rule_0a37f9b61e1a_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0a37f9b61e1a_39 s c e stage).isSome = true ↔
    s = true ∧ c "在另行选举中再次当选的" = true ∧ e = false := by
  simp [check_0a37f9b61e1a_39, and_assoc, apply_ite Option.isSome]
example : check_0a37f9b61e1a_39 true (fun _ => true) false 0 = some "其当选无效" := rfl
example : check_0a37f9b61e1a_39 true (fun _ => false) false 0 = none := rfl
example : check_0a37f9b61e1a_39 true (fun _ => true) true 0 = none := rfl
example : check_0a37f9b61e1a_39 false (fun _ => true) false 1 = none := rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第十三条（节选）　检验机构从事没有国家标准、行业标准、地方标准和国际标准的新的检验服务项目，其检验能力及方法经省市场监督管理部门会同有关主管部门、专业机构或者人员评估和确认，符合通行技术规则并能够满足检验需要的，视为计量认证合格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_07db8d648960_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "检验机构从事没有国家标准、行业标准、地方标准和国际标准的新的检验服务项目，其检验能力及方法经省市场监督管理部门会同有关主管部门、专业机构或者人员评估和确认，符合通行技术规则并能够满足检验需要的" && !excepted && true then some "视为计量认证合格" else none
theorem rule_07db8d648960_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_07db8d648960_13 s c e stage).isSome = true ↔
    s = true ∧ c "检验机构从事没有国家标准、行业标准、地方标准和国际标准的新的检验服务项目，其检验能力及方法经省市场监督管理部门会同有关主管部门、专业机构或者人员评估和确认，符合通行技术规则并能够满足检验需要的" = true ∧ e = false := by
  simp [check_07db8d648960_13, and_assoc, apply_ite Option.isSome]
example : check_07db8d648960_13 true (fun _ => true) false 0 = some "视为计量认证合格" := rfl
example : check_07db8d648960_13 true (fun _ => false) false 0 = none := rfl
example : check_07db8d648960_13 true (fun _ => true) true 0 = none := rfl
example : check_07db8d648960_13 false (fun _ => true) false 1 = none := rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第二十二条（节选）　检验机构接受委托对送检样品检验的，其检验数据和结果只对送检样品负责，样品的代表性由委托人负责。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_07db8d648960_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "检验机构接受委托对送检样品检验的" && !excepted && true then some "其检验数据和结果只对送检样品负责，样品的代表性由委托人负责" else none
theorem rule_07db8d648960_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_07db8d648960_22 s c e stage).isSome = true ↔
    s = true ∧ c "检验机构接受委托对送检样品检验的" = true ∧ e = false := by
  simp [check_07db8d648960_22, and_assoc, apply_ite Option.isSome]
example : check_07db8d648960_22 true (fun _ => true) false 0 = some "其检验数据和结果只对送检样品负责，样品的代表性由委托人负责" := rfl
example : check_07db8d648960_22 true (fun _ => false) false 0 = none := rfl
example : check_07db8d648960_22 true (fun _ => true) true 0 = none := rfl
example : check_07db8d648960_22 false (fun _ => true) false 1 = none := rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第四十二条（节选）　另有协议或者合同的，按协议或者合同规定确定林木权属。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1c112990b7c6_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "另有协议或者合同的" && !excepted && true then some "按协议或者合同规定确定林木权属" else none
theorem rule_1c112990b7c6_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1c112990b7c6_42 s c e stage).isSome = true ↔
    s = true ∧ c "另有协议或者合同的" = true ∧ e = false := by
  simp [check_1c112990b7c6_42, and_assoc, apply_ite Option.isSome]
example : check_1c112990b7c6_42 true (fun _ => true) false 0 = some "按协议或者合同规定确定林木权属" := rfl
example : check_1c112990b7c6_42 true (fun _ => false) false 0 = none := rfl
example : check_1c112990b7c6_42 true (fun _ => true) true 0 = none := rfl
example : check_1c112990b7c6_42 false (fun _ => true) false 1 = none := rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第四十七条（节选）　本条例生效前，非林地所有权方在林地所有权方营造的林木，其营造的林木收益由造林方和林地所有权方按比例分成；
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1c112990b7c6_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "本条例生效前" && !excepted && (stage == 1) then some "非林地所有权方在林地所有权方营造的林木，其营造的林木收益由造林方和林地所有权方按比例分成" else none
theorem rule_1c112990b7c6_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1c112990b7c6_47 s c e stage).isSome = true ↔
    s = true ∧ c "本条例生效前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_1c112990b7c6_47, and_assoc, apply_ite Option.isSome]
example : check_1c112990b7c6_47 true (fun _ => true) false 1 = some "非林地所有权方在林地所有权方营造的林木，其营造的林木收益由造林方和林地所有权方按比例分成" := rfl
example : check_1c112990b7c6_47 true (fun _ => false) false 1 = none := rfl
example : check_1c112990b7c6_47 true (fun _ => true) true 1 = none := rfl
example : check_1c112990b7c6_47 true (fun _ => true) false 0 = none := rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第五十六条（节选）　利用天然阔叶林烧制木炭的，责令改正，没收非法烧制的木炭和违法所得，并可处非法烧制木炭价值一至三倍的罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1c112990b7c6_56 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "利用天然阔叶林烧制木炭的" && !excepted && true then some "责令改正，没收非法烧制的木炭和违法所得，并可处非法烧制木炭价值一至三倍的罚款" else none
theorem rule_1c112990b7c6_56 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1c112990b7c6_56 s c e stage).isSome = true ↔
    s = true ∧ c "利用天然阔叶林烧制木炭的" = true ∧ e = false := by
  simp [check_1c112990b7c6_56, and_assoc, apply_ite Option.isSome]
example : check_1c112990b7c6_56 true (fun _ => true) false 0 = some "责令改正，没收非法烧制的木炭和违法所得，并可处非法烧制木炭价值一至三倍的罚款" := rfl
example : check_1c112990b7c6_56 true (fun _ => false) false 0 = none := rfl
example : check_1c112990b7c6_56 true (fun _ => true) true 0 = none := rfl
example : check_1c112990b7c6_56 false (fun _ => true) false 1 = none := rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第十四条（节选）　用人单位伪造、变造、故意毁灭有关账册、材料，或者不设账册，致使基本养老保险费无法确定的，地方税务机关按该单位上月缴费数额的百分之一百一十确定应缴数额。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e81b1a594a42_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "用人单位伪造、变造、故意毁灭有关账册、材料，或者不设账册，致使基本养老保险费无法确定的" && !excepted && true then some "地方税务机关按该单位上月缴费数额的百分之一百一十确定应缴数额" else none
theorem rule_e81b1a594a42_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e81b1a594a42_14 s c e stage).isSome = true ↔
    s = true ∧ c "用人单位伪造、变造、故意毁灭有关账册、材料，或者不设账册，致使基本养老保险费无法确定的" = true ∧ e = false := by
  simp [check_e81b1a594a42_14, and_assoc, apply_ite Option.isSome]
example : check_e81b1a594a42_14 true (fun _ => true) false 0 = some "地方税务机关按该单位上月缴费数额的百分之一百一十确定应缴数额" := rfl
example : check_e81b1a594a42_14 true (fun _ => false) false 0 = none := rfl
example : check_e81b1a594a42_14 true (fun _ => true) true 0 = none := rfl
example : check_e81b1a594a42_14 false (fun _ => true) false 1 = none := rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第二十九条（节选）　参保人员死亡后，其个人账户中个人缴费部分的余额及其利息可以依法继承，由社会保险经办机构一次性支付给继承人。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e81b1a594a42_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "参保人员死亡后" && !excepted && (stage == 3) then some "其个人账户中个人缴费部分的余额及其利息可以依法继承，由社会保险经办机构一次性支付给继承人" else none
theorem rule_e81b1a594a42_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e81b1a594a42_29 s c e stage).isSome = true ↔
    s = true ∧ c "参保人员死亡后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_e81b1a594a42_29, and_assoc, apply_ite Option.isSome]
example : check_e81b1a594a42_29 true (fun _ => true) false 3 = some "其个人账户中个人缴费部分的余额及其利息可以依法继承，由社会保险经办机构一次性支付给继承人" := rfl
example : check_e81b1a594a42_29 true (fun _ => false) false 3 = none := rfl
example : check_e81b1a594a42_29 true (fun _ => true) true 3 = none := rfl
example : check_e81b1a594a42_29 true (fun _ => true) false 0 = none := rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第五十二条（节选）　造成严重后果的，对负有责任的主管人员和直接责任人员依法给予处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c27d52a2c860_52 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "造成严重后果的" && !excepted && true then some "对负有责任的主管人员和直接责任人员依法给予处分" else none
theorem rule_c27d52a2c860_52 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c27d52a2c860_52 s c e stage).isSome = true ↔
    s = true ∧ c "造成严重后果的" = true ∧ e = false := by
  simp [check_c27d52a2c860_52, and_assoc, apply_ite Option.isSome]
example : check_c27d52a2c860_52 true (fun _ => true) false 0 = some "对负有责任的主管人员和直接责任人员依法给予处分" := rfl
example : check_c27d52a2c860_52 true (fun _ => false) false 0 = none := rfl
example : check_c27d52a2c860_52 true (fun _ => true) true 0 = none := rfl
example : check_c27d52a2c860_52 false (fun _ => true) false 1 = none := rfl

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第九条（节选）　新选育的蚕品种在申请审定前需要试养的，应当在试养所在地农业农村主管部门指定的区域进行，每期试养数量不得超过一千张。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ea62e8493e30_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "新选育的蚕品种在申请审定前需要试养的" && !excepted && true then some "应当在试养所在地农业农村主管部门指定的区域进行，每期试养数量不得超过一千张" else none
theorem rule_ea62e8493e30_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ea62e8493e30_9 s c e stage).isSome = true ↔
    s = true ∧ c "新选育的蚕品种在申请审定前需要试养的" = true ∧ e = false := by
  simp [check_ea62e8493e30_9, and_assoc, apply_ite Option.isSome]
example : check_ea62e8493e30_9 true (fun _ => true) false 0 = some "应当在试养所在地农业农村主管部门指定的区域进行，每期试养数量不得超过一千张" := rfl
example : check_ea62e8493e30_9 true (fun _ => false) false 0 = none := rfl
example : check_ea62e8493e30_9 true (fun _ => true) true 0 = none := rfl
example : check_ea62e8493e30_9 false (fun _ => true) false 1 = none := rfl

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第十三条（节选）　属于刑事自诉案件的，告知受害人或者其法定代理人、近亲属向有管辖权的人民法院起诉。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_87c4c658a4ee_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "属于刑事自诉案件的" && !excepted && true then some "告知受害人或者其法定代理人、近亲属向有管辖权的人民法院起诉" else none
theorem rule_87c4c658a4ee_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_87c4c658a4ee_13 s c e stage).isSome = true ↔
    s = true ∧ c "属于刑事自诉案件的" = true ∧ e = false := by
  simp [check_87c4c658a4ee_13, and_assoc, apply_ite Option.isSome]
example : check_87c4c658a4ee_13 true (fun _ => true) false 0 = some "告知受害人或者其法定代理人、近亲属向有管辖权的人民法院起诉" := rfl
example : check_87c4c658a4ee_13 true (fun _ => false) false 0 = none := rfl
example : check_87c4c658a4ee_13 true (fun _ => true) true 0 = none := rfl
example : check_87c4c658a4ee_13 false (fun _ => true) false 1 = none := rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第二十一条（节选）　认为食品或者食用农产品质量不合格的，可以通过省食品安全追溯系统投诉、举报或者提出抽检建议，相应处理结果、抽检结果应当及时向消费者反馈。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d3d79a263e8a_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "认为食品或者食用农产品质量不合格的" && !excepted && true then some "可以通过省食品安全追溯系统投诉、举报或者提出抽检建议，相应处理结果、抽检结果应当及时向消费者反馈" else none
theorem rule_d3d79a263e8a_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d3d79a263e8a_21 s c e stage).isSome = true ↔
    s = true ∧ c "认为食品或者食用农产品质量不合格的" = true ∧ e = false := by
  simp [check_d3d79a263e8a_21, and_assoc, apply_ite Option.isSome]
example : check_d3d79a263e8a_21 true (fun _ => true) false 0 = some "可以通过省食品安全追溯系统投诉、举报或者提出抽检建议，相应处理结果、抽检结果应当及时向消费者反馈" := rfl
example : check_d3d79a263e8a_21 true (fun _ => false) false 0 = none := rfl
example : check_d3d79a263e8a_21 true (fun _ => true) true 0 = none := rfl
example : check_d3d79a263e8a_21 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
