import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第二十四条（节选）　参保人员间断缴纳基本养老保险费期间，其个人账户予以保留，并不间断计息；
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4f0a86bc985c_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "参保人员间断缴纳基本养老保险费期间" && !excepted && (stage == 2) then some "其个人账户予以保留，并不间断计息" else none
theorem rule_4f0a86bc985c_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4f0a86bc985c_24 s c e stage).isSome = true ↔
    s = true ∧ c "参保人员间断缴纳基本养老保险费期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_4f0a86bc985c_24, and_assoc, apply_ite Option.isSome]
example : check_4f0a86bc985c_24 true (fun _ => true) false 2 = some "其个人账户予以保留，并不间断计息" := rfl
example : check_4f0a86bc985c_24 true (fun _ => false) false 2 = none := rfl
example : check_4f0a86bc985c_24 true (fun _ => true) true 2 = none := rfl
example : check_4f0a86bc985c_24 true (fun _ => true) false 0 = none := rfl

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第二十六条（节选）　参保人员死亡后，个人账户基金结存额中个人缴费部分的本息余额，一次性支付给死亡者生前指定的受益人或法定继承人；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4f0a86bc985c_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "参保人员死亡后" && !excepted && (stage == 3) then some "个人账户基金结存额中个人缴费部分的本息余额，一次性支付给死亡者生前指定的受益人或法定继承人" else none
theorem rule_4f0a86bc985c_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4f0a86bc985c_26 s c e stage).isSome = true ↔
    s = true ∧ c "参保人员死亡后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_4f0a86bc985c_26, and_assoc, apply_ite Option.isSome]
example : check_4f0a86bc985c_26 true (fun _ => true) false 3 = some "个人账户基金结存额中个人缴费部分的本息余额，一次性支付给死亡者生前指定的受益人或法定继承人" := rfl
example : check_4f0a86bc985c_26 true (fun _ => false) false 3 = none := rfl
example : check_4f0a86bc985c_26 true (fun _ => true) true 3 = none := rfl
example : check_4f0a86bc985c_26 true (fun _ => true) false 0 = none := rfl

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第三十二条（节选）　退休、退职人员死亡的，其丧葬补助费、一次性抚恤金、遗属生活补助费和供养直系亲属丧葬补助费，按国家和省规定的标准和办法支付。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4f0a86bc985c_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "退休、退职人员死亡的" && !excepted && true then some "其丧葬补助费、一次性抚恤金、遗属生活补助费和供养直系亲属丧葬补助费，按国家和省规定的标准和办法支付" else none
theorem rule_4f0a86bc985c_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4f0a86bc985c_32 s c e stage).isSome = true ↔
    s = true ∧ c "退休、退职人员死亡的" = true ∧ e = false := by
  simp [check_4f0a86bc985c_32, and_assoc, apply_ite Option.isSome]
example : check_4f0a86bc985c_32 true (fun _ => true) false 0 = some "其丧葬补助费、一次性抚恤金、遗属生活补助费和供养直系亲属丧葬补助费，按国家和省规定的标准和办法支付" := rfl
example : check_4f0a86bc985c_32 true (fun _ => false) false 0 = none := rfl
example : check_4f0a86bc985c_32 true (fun _ => true) true 0 = none := rfl
example : check_4f0a86bc985c_32 false (fun _ => true) false 1 = none := rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第十三条（节选）　公有房屋拆除、倒塌、焚毁或其他原因灭失的，房屋所有权人应在三个月内持不动产权属证书到不动产登记机构办理注销登记手续。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_412aa4014a8c_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公有房屋拆除、倒塌、焚毁或其他原因灭失的" && !excepted && true then some "房屋所有权人应在三个月内持不动产权属证书到不动产登记机构办理注销登记手续" else none
theorem rule_412aa4014a8c_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_412aa4014a8c_13 s c e stage).isSome = true ↔
    s = true ∧ c "公有房屋拆除、倒塌、焚毁或其他原因灭失的" = true ∧ e = false := by
  simp [check_412aa4014a8c_13, and_assoc, apply_ite Option.isSome]
example : check_412aa4014a8c_13 true (fun _ => true) false 0 = some "房屋所有权人应在三个月内持不动产权属证书到不动产登记机构办理注销登记手续" := rfl
example : check_412aa4014a8c_13 true (fun _ => false) false 0 = none := rfl
example : check_412aa4014a8c_13 true (fun _ => true) true 0 = none := rfl
example : check_412aa4014a8c_13 false (fun _ => true) false 1 = none := rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第十六条（节选）　代管房屋在代管期间因自然灾害或其他不可抗力因素遭受损失的，房产管理部门不承担赔偿责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_412aa4014a8c_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "代管房屋在代管期间因自然灾害或其他不可抗力因素遭受损失的" && !excepted && true then some "房产管理部门不承担赔偿责任" else none
theorem rule_412aa4014a8c_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_412aa4014a8c_16 s c e stage).isSome = true ↔
    s = true ∧ c "代管房屋在代管期间因自然灾害或其他不可抗力因素遭受损失的" = true ∧ e = false := by
  simp [check_412aa4014a8c_16, and_assoc, apply_ite Option.isSome]
example : check_412aa4014a8c_16 true (fun _ => true) false 0 = some "房产管理部门不承担赔偿责任" := rfl
example : check_412aa4014a8c_16 true (fun _ => false) false 0 = none := rfl
example : check_412aa4014a8c_16 true (fun _ => true) true 0 = none := rfl
example : check_412aa4014a8c_16 false (fun _ => true) false 1 = none := rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第二十六条（节选）　教育督导机构及督学在教育督导中发现被督导单位有其他违反法律、法规的行为的，建议有关部门依法处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e4da6c259e93_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "教育督导机构及督学在教育督导中发现被督导单位有其他违反法律、法规的行为的" && !excepted && true then some "建议有关部门依法处理" else none
theorem rule_e4da6c259e93_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e4da6c259e93_26 s c e stage).isSome = true ↔
    s = true ∧ c "教育督导机构及督学在教育督导中发现被督导单位有其他违反法律、法规的行为的" = true ∧ e = false := by
  simp [check_e4da6c259e93_26, and_assoc, apply_ite Option.isSome]
example : check_e4da6c259e93_26 true (fun _ => true) false 0 = some "建议有关部门依法处理" := rfl
example : check_e4da6c259e93_26 true (fun _ => false) false 0 = none := rfl
example : check_e4da6c259e93_26 true (fun _ => true) true 0 = none := rfl
example : check_e4da6c259e93_26 false (fun _ => true) false 1 = none := rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第十三条（节选）　全民所有制单位和城镇集体所有制单位兼并农民集体企业涉及土地权属变更的，经具有土地所有权的农民集体经济组织同意，报市、县（市）人民政府批准，原农民集体企业使用的农民集体所有土地确认为国有土地。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3a24525bf72e_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "全民所有制单位和城镇集体所有制单位兼并农民集体企业涉及土地权属变更的" && !excepted && true then some "经具有土地所有权的农民集体经济组织同意，报市、县（市）人民政府批准，原农民集体企业使用的农民集体所有土地确认为国有土地" else none
theorem rule_3a24525bf72e_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3a24525bf72e_13 s c e stage).isSome = true ↔
    s = true ∧ c "全民所有制单位和城镇集体所有制单位兼并农民集体企业涉及土地权属变更的" = true ∧ e = false := by
  simp [check_3a24525bf72e_13, and_assoc, apply_ite Option.isSome]
example : check_3a24525bf72e_13 true (fun _ => true) false 0 = some "经具有土地所有权的农民集体经济组织同意，报市、县（市）人民政府批准，原农民集体企业使用的农民集体所有土地确认为国有土地" := rfl
example : check_3a24525bf72e_13 true (fun _ => false) false 0 = none := rfl
example : check_3a24525bf72e_13 true (fun _ => true) true 0 = none := rfl
example : check_3a24525bf72e_13 false (fun _ => true) false 1 = none := rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第十七条（节选）　1988年12月郑州市清查非农业建设用地结束前，全民所有制单位、城镇集体所有制单位和城市非农业户口居民占用农民集体所有的土地，已经县级以上人民政府在清查非农业建设用地时作出处理决定，批准为国家所有的土地，属国有土地。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3a24525bf72e_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "1988年12月郑州市清查非农业建设用地结束前" && !excepted && (stage == 1) then some "全民所有制单位、城镇集体所有制单位和城市非农业户口居民占用农民集体所有的土地，已经县级以上人民政府在清查非农业建设用地时作出处理决定，批准为国家所有的土地，属国有土地" else none
theorem rule_3a24525bf72e_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3a24525bf72e_17 s c e stage).isSome = true ↔
    s = true ∧ c "1988年12月郑州市清查非农业建设用地结束前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_3a24525bf72e_17, and_assoc, apply_ite Option.isSome]
example : check_3a24525bf72e_17 true (fun _ => true) false 1 = some "全民所有制单位、城镇集体所有制单位和城市非农业户口居民占用农民集体所有的土地，已经县级以上人民政府在清查非农业建设用地时作出处理决定，批准为国家所有的土地，属国有土地" := rfl
example : check_3a24525bf72e_17 true (fun _ => false) false 1 = none := rfl
example : check_3a24525bf72e_17 true (fun _ => true) true 1 = none := rfl
example : check_3a24525bf72e_17 true (fun _ => true) false 0 = none := rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第二十一条（节选）　国有土地由农民集体经济组织、个人耕种、使用的，其所有权不变。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3a24525bf72e_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国有土地由农民集体经济组织、个人耕种、使用的" && !excepted && true then some "其所有权不变" else none
theorem rule_3a24525bf72e_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3a24525bf72e_21 s c e stage).isSome = true ↔
    s = true ∧ c "国有土地由农民集体经济组织、个人耕种、使用的" = true ∧ e = false := by
  simp [check_3a24525bf72e_21, and_assoc, apply_ite Option.isSome]
example : check_3a24525bf72e_21 true (fun _ => true) false 0 = some "其所有权不变" := rfl
example : check_3a24525bf72e_21 true (fun _ => false) false 0 = none := rfl
example : check_3a24525bf72e_21 true (fun _ => true) true 0 = none := rfl
example : check_3a24525bf72e_21 false (fun _ => true) false 1 = none := rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第三十九条（节选）　确定给农民集体经济组织所有的土地，由于乡村行政区划调整、农田基本建设、农民集体兴办企事业、国家建设征地、自然灾害等原因，使用土地所有权发生变化的，按最后一次调整的权属界线确认土地所有权。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3a24525bf72e_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "确定给农民集体经济组织所有的土地，由于乡村行政区划调整、农田基本建设、农民集体兴办企事业、国家建设征地、自然灾害等原因，使用土地所有权发生变化的" && !excepted && true then some "按最后一次调整的权属界线确认土地所有权" else none
theorem rule_3a24525bf72e_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3a24525bf72e_39 s c e stage).isSome = true ↔
    s = true ∧ c "确定给农民集体经济组织所有的土地，由于乡村行政区划调整、农田基本建设、农民集体兴办企事业、国家建设征地、自然灾害等原因，使用土地所有权发生变化的" = true ∧ e = false := by
  simp [check_3a24525bf72e_39, and_assoc, apply_ite Option.isSome]
example : check_3a24525bf72e_39 true (fun _ => true) false 0 = some "按最后一次调整的权属界线确认土地所有权" := rfl
example : check_3a24525bf72e_39 true (fun _ => false) false 0 = none := rfl
example : check_3a24525bf72e_39 true (fun _ => true) true 0 = none := rfl
example : check_3a24525bf72e_39 false (fun _ => true) false 1 = none := rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第四十一条（节选）　乡（镇）企业使用本乡（镇）内村集体所有的土地，经县级以上人民政府批准，依照有关规定进行过补偿或安置的，土地所有权确认为乡（镇）农民集体所有。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3a24525bf72e_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "乡（镇）企业使用本乡（镇）内村集体所有的土地，经县级以上人民政府批准，依照有关规定进行过补偿或安置的" && !excepted && true then some "土地所有权确认为乡（镇）农民集体所有" else none
theorem rule_3a24525bf72e_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3a24525bf72e_41 s c e stage).isSome = true ↔
    s = true ∧ c "乡（镇）企业使用本乡（镇）内村集体所有的土地，经县级以上人民政府批准，依照有关规定进行过补偿或安置的" = true ∧ e = false := by
  simp [check_3a24525bf72e_41, and_assoc, apply_ite Option.isSome]
example : check_3a24525bf72e_41 true (fun _ => true) false 0 = some "土地所有权确认为乡（镇）农民集体所有" := rfl
example : check_3a24525bf72e_41 true (fun _ => false) false 0 = none := rfl
example : check_3a24525bf72e_41 true (fun _ => true) true 0 = none := rfl
example : check_3a24525bf72e_41 false (fun _ => true) false 1 = none := rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第四十二条（节选）　农民集体经济组织使用其他农民集体经济组织所有的土地，连续使用不足二十年的，所有权属原农民集体经济组织。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3a24525bf72e_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "农民集体经济组织使用其他农民集体经济组织所有的土地，连续使用不足二十年的" && !excepted && true then some "所有权属原农民集体经济组织" else none
theorem rule_3a24525bf72e_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3a24525bf72e_42 s c e stage).isSome = true ↔
    s = true ∧ c "农民集体经济组织使用其他农民集体经济组织所有的土地，连续使用不足二十年的" = true ∧ e = false := by
  simp [check_3a24525bf72e_42, and_assoc, apply_ite Option.isSome]
example : check_3a24525bf72e_42 true (fun _ => true) false 0 = some "所有权属原农民集体经济组织" := rfl
example : check_3a24525bf72e_42 true (fun _ => false) false 0 = none := rfl
example : check_3a24525bf72e_42 true (fun _ => true) true 0 = none := rfl
example : check_3a24525bf72e_42 false (fun _ => true) false 1 = none := rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第五十条（节选）　不符合分户条件的，超过标准的宅基地使用权确认给土地所有者。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3a24525bf72e_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "不符合分户条件的" && !excepted && true then some "超过标准的宅基地使用权确认给土地所有者" else none
theorem rule_3a24525bf72e_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3a24525bf72e_50 s c e stage).isSome = true ↔
    s = true ∧ c "不符合分户条件的" = true ∧ e = false := by
  simp [check_3a24525bf72e_50, and_assoc, apply_ite Option.isSome]
example : check_3a24525bf72e_50 true (fun _ => true) false 0 = some "超过标准的宅基地使用权确认给土地所有者" := rfl
example : check_3a24525bf72e_50 true (fun _ => false) false 0 = none := rfl
example : check_3a24525bf72e_50 true (fun _ => true) true 0 = none := rfl
example : check_3a24525bf72e_50 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
