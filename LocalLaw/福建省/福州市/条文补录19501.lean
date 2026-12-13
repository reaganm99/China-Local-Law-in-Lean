import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第十三条（节选）　采用上述料、件加工增值的产品出口，经管委会确认后，视同保税区产品出口，享受保税区优惠待遇。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_de36b2fe3259_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "采用上述料、件加工增值的产品出口，经管委会确认后" && !excepted && (stage == 3) then some "视同保税区产品出口，享受保税区优惠待遇" else none
theorem rule_de36b2fe3259_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_de36b2fe3259_13 s c e stage).isSome = true ↔
    s = true ∧ c "采用上述料、件加工增值的产品出口，经管委会确认后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_de36b2fe3259_13, and_assoc, apply_ite Option.isSome]
example : check_de36b2fe3259_13 true (fun _ => true) false 3 = some "视同保税区产品出口，享受保税区优惠待遇" := rfl
example : check_de36b2fe3259_13 true (fun _ => false) false 3 = none := rfl
example : check_de36b2fe3259_13 true (fun _ => true) true 3 = none := rfl
example : check_de36b2fe3259_13 true (fun _ => true) false 0 = none := rfl

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第二十九条（节选）　使用保税区土地，有下列情形之一的，经管委会批准，注销土地使用者的土地使用证或建设用地许可证，无偿收回土地使用权。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_de36b2fe3259_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "使用保税区土地，有下列情形之一的" && !excepted && true then some "经管委会批准，注销土地使用者的土地使用证或建设用地许可证，无偿收回土地使用权" else none
theorem rule_de36b2fe3259_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_de36b2fe3259_29 s c e stage).isSome = true ↔
    s = true ∧ c "使用保税区土地，有下列情形之一的" = true ∧ e = false := by
  simp [check_de36b2fe3259_29, and_assoc, apply_ite Option.isSome]
example : check_de36b2fe3259_29 true (fun _ => true) false 0 = some "经管委会批准，注销土地使用者的土地使用证或建设用地许可证，无偿收回土地使用权" := rfl
example : check_de36b2fe3259_29 true (fun _ => false) false 0 = none := rfl
example : check_de36b2fe3259_29 true (fun _ => true) true 0 = none := rfl
example : check_de36b2fe3259_29 false (fun _ => true) false 1 = none := rfl

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第十条（节选）　台湾同胞投资者在台湾地区已取得有效小型汽车驾驶执照的，经市公安交通车辆管理部门确认，可领取小型机动车驾驶证。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5c8eb3e0c3f6_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "台湾同胞投资者在台湾地区已取得有效小型汽车驾驶执照的" && !excepted && true then some "经市公安交通车辆管理部门确认，可领取小型机动车驾驶证" else none
theorem rule_5c8eb3e0c3f6_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5c8eb3e0c3f6_10 s c e stage).isSome = true ↔
    s = true ∧ c "台湾同胞投资者在台湾地区已取得有效小型汽车驾驶执照的" = true ∧ e = false := by
  simp [check_5c8eb3e0c3f6_10, and_assoc, apply_ite Option.isSome]
example : check_5c8eb3e0c3f6_10 true (fun _ => true) false 0 = some "经市公安交通车辆管理部门确认，可领取小型机动车驾驶证" := rfl
example : check_5c8eb3e0c3f6_10 true (fun _ => false) false 0 = none := rfl
example : check_5c8eb3e0c3f6_10 true (fun _ => true) true 0 = none := rfl
example : check_5c8eb3e0c3f6_10 false (fun _ => true) false 1 = none := rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第七条（节选）　凡变更勘查项目的，应重新办理手续。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_dd06532b5e90_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "凡变更勘查项目的" && !excepted && true then some "应重新办理手续" else none
theorem rule_dd06532b5e90_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_dd06532b5e90_7 s c e stage).isSome = true ↔
    s = true ∧ c "凡变更勘查项目的" = true ∧ e = false := by
  simp [check_dd06532b5e90_7, and_assoc, apply_ite Option.isSome]
example : check_dd06532b5e90_7 true (fun _ => true) false 0 = some "应重新办理手续" := rfl
example : check_dd06532b5e90_7 true (fun _ => false) false 0 = none := rfl
example : check_dd06532b5e90_7 true (fun _ => true) true 0 = none := rfl
example : check_dd06532b5e90_7 false (fun _ => true) false 1 = none := rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第八条（节选）　勘查单位和地质矿产部门应按国家规定，向市有关部门提供温泉规划、开发利用和管理保护所必需的，经国家或省有关部门鉴定、批准的温泉勘查报告及有关技术资料。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_dd06532b5e90_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "勘查单位和地质矿产部门应按国家规定，向市有关部门提供温泉规划、开发利用和管理保护所必需的" && !excepted && true then some "经国家或省有关部门鉴定、批准的温泉勘查报告及有关技术资料" else none
theorem rule_dd06532b5e90_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_dd06532b5e90_8 s c e stage).isSome = true ↔
    s = true ∧ c "勘查单位和地质矿产部门应按国家规定，向市有关部门提供温泉规划、开发利用和管理保护所必需的" = true ∧ e = false := by
  simp [check_dd06532b5e90_8, and_assoc, apply_ite Option.isSome]
example : check_dd06532b5e90_8 true (fun _ => true) false 0 = some "经国家或省有关部门鉴定、批准的温泉勘查报告及有关技术资料" := rfl
example : check_dd06532b5e90_8 true (fun _ => false) false 0 = none := rfl
example : check_dd06532b5e90_8 true (fun _ => true) true 0 = none := rfl
example : check_dd06532b5e90_8 false (fun _ => true) false 1 = none := rfl

/- 《福州市城市部分社会事业设施建设和保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
原文节选
第五条（节选）　国家和地方政府所属的大、中专学校、中学、小学、幼儿园、图书馆、文化宫（馆）、影剧院、青少年宫、医院、卫生院、电视台(站)、广播电台(站)、报社、新华书店的建设预留用地，由城市规划主管部门会同社会事业设施主管部门，依照城市规划确定规划红线，报同级人民政府批准后，予以控制性保护。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e974e3eb899a_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "国家和地方政府所属的大、中专学校、中学、小学、幼儿园、图书馆、文化宫（馆）、影剧院、青少年宫、医院、卫生院、电视台(站)、广播电台(站)、报社、新华书店的建设预留用地，由城市规划主管部门会同社会事业设施主管部门，依照城市规划确定规划红线，报同级人民政府批准后" && !excepted && (stage == 3) then some "予以控制性保护" else none
theorem rule_e974e3eb899a_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e974e3eb899a_5 s c e stage).isSome = true ↔
    s = true ∧ c "国家和地方政府所属的大、中专学校、中学、小学、幼儿园、图书馆、文化宫（馆）、影剧院、青少年宫、医院、卫生院、电视台(站)、广播电台(站)、报社、新华书店的建设预留用地，由城市规划主管部门会同社会事业设施主管部门，依照城市规划确定规划红线，报同级人民政府批准后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_e974e3eb899a_5, and_assoc, apply_ite Option.isSome]
example : check_e974e3eb899a_5 true (fun _ => true) false 3 = some "予以控制性保护" := rfl
example : check_e974e3eb899a_5 true (fun _ => false) false 3 = none := rfl
example : check_e974e3eb899a_5 true (fun _ => true) true 3 = none := rfl
example : check_e974e3eb899a_5 true (fun _ => true) false 0 = none := rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第三十一条（节选）　市场监督管理部门在受理餐饮服务项目市场主体登记申请时，应当告知申请人必须遵守的生态环境法律、法规。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d6b2df6b6a33_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市场监督管理部门在受理餐饮服务项目市场主体登记申请时" && !excepted && (stage == 2) then some "应当告知申请人必须遵守的生态环境法律、法规" else none
theorem rule_d6b2df6b6a33_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d6b2df6b6a33_31 s c e stage).isSome = true ↔
    s = true ∧ c "市场监督管理部门在受理餐饮服务项目市场主体登记申请时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_d6b2df6b6a33_31, and_assoc, apply_ite Option.isSome]
example : check_d6b2df6b6a33_31 true (fun _ => true) false 2 = some "应当告知申请人必须遵守的生态环境法律、法规" := rfl
example : check_d6b2df6b6a33_31 true (fun _ => false) false 2 = none := rfl
example : check_d6b2df6b6a33_31 true (fun _ => true) true 2 = none := rfl
example : check_d6b2df6b6a33_31 true (fun _ => true) false 0 = none := rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第二十一条（节选）　委托环境卫生管理部门清扫、保洁，清运垃圾、粪便，清掏化粪池的，实行有偿服务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_37220ab34002_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "委托环境卫生管理部门清扫、保洁，清运垃圾、粪便，清掏化粪池的" && !excepted && true then some "实行有偿服务" else none
theorem rule_37220ab34002_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_37220ab34002_21 s c e stage).isSome = true ↔
    s = true ∧ c "委托环境卫生管理部门清扫、保洁，清运垃圾、粪便，清掏化粪池的" = true ∧ e = false := by
  simp [check_37220ab34002_21, and_assoc, apply_ite Option.isSome]
example : check_37220ab34002_21 true (fun _ => true) false 0 = some "实行有偿服务" := rfl
example : check_37220ab34002_21 true (fun _ => false) false 0 = none := rfl
example : check_37220ab34002_21 true (fun _ => true) true 0 = none := rfl
example : check_37220ab34002_21 false (fun _ => true) false 1 = none := rfl

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第二十三条（节选）　违反本规定其他规定的,依照有关法律法规处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_30e244866e2f_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本规定其他规定的" && !excepted && true then some "依照有关法律法规处罚" else none
theorem rule_30e244866e2f_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_30e244866e2f_23 s c e stage).isSome = true ↔
    s = true ∧ c "违反本规定其他规定的" = true ∧ e = false := by
  simp [check_30e244866e2f_23, and_assoc, apply_ite Option.isSome]
example : check_30e244866e2f_23 true (fun _ => true) false 0 = some "依照有关法律法规处罚" := rfl
example : check_30e244866e2f_23 true (fun _ => false) false 0 = none := rfl
example : check_30e244866e2f_23 true (fun _ => true) true 0 = none := rfl
example : check_30e244866e2f_23 false (fun _ => true) false 1 = none := rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第二十六条（节选）　建筑垃圾运输企业所辖运输车辆在运输过程中因严重违法行为受到城市管理执法部门或者公安机关交通管理部门处罚的，作出处罚的部门应当将该运输企业、车辆及其驾驶员记入本市公共信用信息平台失信主体记录，由市市容环境卫生行政主管部门吊销该企业准运资格，十年内不予核准其许可申请。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f4ed72f05a64_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建筑垃圾运输企业所辖运输车辆在运输过程中因严重违法行为受到城市管理执法部门或者公安机关交通管理部门处罚的" && !excepted && true then some "作出处罚的部门应当将该运输企业、车辆及其驾驶员记入本市公共信用信息平台失信主体记录，由市市容环境卫生行政主管部门吊销该企业准运资格，十年内不予核准其许可申请" else none
theorem rule_f4ed72f05a64_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f4ed72f05a64_26 s c e stage).isSome = true ↔
    s = true ∧ c "建筑垃圾运输企业所辖运输车辆在运输过程中因严重违法行为受到城市管理执法部门或者公安机关交通管理部门处罚的" = true ∧ e = false := by
  simp [check_f4ed72f05a64_26, and_assoc, apply_ite Option.isSome]
example : check_f4ed72f05a64_26 true (fun _ => true) false 0 = some "作出处罚的部门应当将该运输企业、车辆及其驾驶员记入本市公共信用信息平台失信主体记录，由市市容环境卫生行政主管部门吊销该企业准运资格，十年内不予核准其许可申请" := rfl
example : check_f4ed72f05a64_26 true (fun _ => false) false 0 = none := rfl
example : check_f4ed72f05a64_26 true (fun _ => true) true 0 = none := rfl
example : check_f4ed72f05a64_26 false (fun _ => true) false 1 = none := rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第八条（节选）　规划部门在燃气工程选址审查时，应征求燃气行政主管部门和劳动、公安消防等部门的意见，经认可后核发建设项目《选址意见书》。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_101afdfa5aa6_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "规划部门在燃气工程选址审查时" && !excepted && (stage == 2) then some "应征求燃气行政主管部门和劳动、公安消防等部门的意见，经认可后核发建设项目《选址意见书》" else none
theorem rule_101afdfa5aa6_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_101afdfa5aa6_8 s c e stage).isSome = true ↔
    s = true ∧ c "规划部门在燃气工程选址审查时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_101afdfa5aa6_8, and_assoc, apply_ite Option.isSome]
example : check_101afdfa5aa6_8 true (fun _ => true) false 2 = some "应征求燃气行政主管部门和劳动、公安消防等部门的意见，经认可后核发建设项目《选址意见书》" := rfl
example : check_101afdfa5aa6_8 true (fun _ => false) false 2 = none := rfl
example : check_101afdfa5aa6_8 true (fun _ => true) true 2 = none := rfl
example : check_101afdfa5aa6_8 true (fun _ => true) false 0 = none := rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第十五条（节选）　外商将其从企业所得的利润，直接再投资于该企业，增加注册资本，或者作为资本投资兴办其他外商投资企业，经营期不少于五年的，经企业申请，税务机关批准，可退还其再投资部分已缴纳所得税款的40%；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_de5e858c9b1f_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "外商将其从企业所得的利润，直接再投资于该企业，增加注册资本，或者作为资本投资兴办其他外商投资企业，经营期不少于五年的" && !excepted && true then some "经企业申请，税务机关批准，可退还其再投资部分已缴纳所得税款的40%" else none
theorem rule_de5e858c9b1f_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_de5e858c9b1f_15 s c e stage).isSome = true ↔
    s = true ∧ c "外商将其从企业所得的利润，直接再投资于该企业，增加注册资本，或者作为资本投资兴办其他外商投资企业，经营期不少于五年的" = true ∧ e = false := by
  simp [check_de5e858c9b1f_15, and_assoc, apply_ite Option.isSome]
example : check_de5e858c9b1f_15 true (fun _ => true) false 0 = some "经企业申请，税务机关批准，可退还其再投资部分已缴纳所得税款的40%" := rfl
example : check_de5e858c9b1f_15 true (fun _ => false) false 0 = none := rfl
example : check_de5e858c9b1f_15 true (fun _ => true) true 0 = none := rfl
example : check_de5e858c9b1f_15 false (fun _ => true) false 1 = none := rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第十九条（节选）　外商投资企业的固定资产由于震动、腐蚀等特殊原因需要缩短折旧年限的，经税务机关批准可缩短折旧年限。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_de5e858c9b1f_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "外商投资企业的固定资产由于震动、腐蚀等特殊原因需要缩短折旧年限的" && !excepted && true then some "经税务机关批准可缩短折旧年限" else none
theorem rule_de5e858c9b1f_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_de5e858c9b1f_19 s c e stage).isSome = true ↔
    s = true ∧ c "外商投资企业的固定资产由于震动、腐蚀等特殊原因需要缩短折旧年限的" = true ∧ e = false := by
  simp [check_de5e858c9b1f_19, and_assoc, apply_ite Option.isSome]
example : check_de5e858c9b1f_19 true (fun _ => true) false 0 = some "经税务机关批准可缩短折旧年限" := rfl
example : check_de5e858c9b1f_19 true (fun _ => false) false 0 = none := rfl
example : check_de5e858c9b1f_19 true (fun _ => true) true 0 = none := rfl
example : check_de5e858c9b1f_19 false (fun _ => true) false 1 = none := rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第十七条（节选）　实行分时电价的用户，以改变分时计价时段窃电的，窃电金额按照改变时段的用电量乘以最高时段的电价来计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3bb53ac0bd19_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "实行分时电价的用户，以改变分时计价时段窃电的" && !excepted && true then some "窃电金额按照改变时段的用电量乘以最高时段的电价来计算" else none
theorem rule_3bb53ac0bd19_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3bb53ac0bd19_17 s c e stage).isSome = true ↔
    s = true ∧ c "实行分时电价的用户，以改变分时计价时段窃电的" = true ∧ e = false := by
  simp [check_3bb53ac0bd19_17, and_assoc, apply_ite Option.isSome]
example : check_3bb53ac0bd19_17 true (fun _ => true) false 0 = some "窃电金额按照改变时段的用电量乘以最高时段的电价来计算" := rfl
example : check_3bb53ac0bd19_17 true (fun _ => false) false 0 = none := rfl
example : check_3bb53ac0bd19_17 true (fun _ => true) true 0 = none := rfl
example : check_3bb53ac0bd19_17 false (fun _ => true) false 1 = none := rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第三十一条（节选）　外商投资企业的固定资产由于腐蚀、震动等特殊原因，需要缩短折旧年限的，经企业申请，税务机关批准，可缩短折旧年限。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_30687452a989_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "外商投资企业的固定资产由于腐蚀、震动等特殊原因，需要缩短折旧年限的" && !excepted && true then some "经企业申请，税务机关批准，可缩短折旧年限" else none
theorem rule_30687452a989_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_30687452a989_31 s c e stage).isSome = true ↔
    s = true ∧ c "外商投资企业的固定资产由于腐蚀、震动等特殊原因，需要缩短折旧年限的" = true ∧ e = false := by
  simp [check_30687452a989_31, and_assoc, apply_ite Option.isSome]
example : check_30687452a989_31 true (fun _ => true) false 0 = some "经企业申请，税务机关批准，可缩短折旧年限" := rfl
example : check_30687452a989_31 true (fun _ => false) false 0 = none := rfl
example : check_30687452a989_31 true (fun _ => true) true 0 = none := rfl
example : check_30687452a989_31 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
