import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第三十条（节选）　可以同意提案人在交付表决前要求撤回已经列入常务委员会会议议程的议案
明示选择分句的行使与保留
-/
def assess_896b435b3e96_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "同意提案人在交付表决前要求撤回已经列入常务委员会会议议程的议案").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_896b435b3e96_30 (s c e : Bool) (f : String → Option Bool) :
    assess_896b435b3e96_30 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "同意提案人在交付表决前要求撤回已经列入常务委员会会议议程的议案" = some true := by
  cases h : f "同意提案人在交付表决前要求撤回已经列入常务委员会会议议程的议案" with
  | none => simp [assess_896b435b3e96_30, h]
  | some v => cases v <;> simp [assess_896b435b3e96_30, h, and_assoc]
example : assess_896b435b3e96_30 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_896b435b3e96_30 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_896b435b3e96_30 true true false (fun _ => none) = none := by decide
example : assess_896b435b3e96_30 true true true (fun _ => some true) = none := by decide
example : assess_896b435b3e96_30 true false false (fun _ => some true) = none := by decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第三十二条（节选）　应当计入村或者组（社）的公积金
明示应办分句的履行与缺失
-/
def assess_a225ee1f527c_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "计入村或者组（社）的公积金").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a225ee1f527c_32 (s c e : Bool) (f : String → Option Bool) :
    assess_a225ee1f527c_32 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "计入村或者组（社）的公积金" = some true := by
  cases h : f "计入村或者组（社）的公积金" with
  | none => simp [assess_a225ee1f527c_32, h]
  | some v => cases v <;> simp [assess_a225ee1f527c_32, h, and_assoc]
example : assess_a225ee1f527c_32 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a225ee1f527c_32 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a225ee1f527c_32 true true false (fun _ => none) = none := by decide
example : assess_a225ee1f527c_32 true true true (fun _ => some true) = none := by decide
example : assess_a225ee1f527c_32 true false false (fun _ => some true) = none := by decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第三十三条（节选）　应当补充完备
明示应办分句的履行与缺失
-/
def assess_a225ee1f527c_33 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "补充完备").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a225ee1f527c_33 (s c e : Bool) (f : String → Option Bool) :
    assess_a225ee1f527c_33 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "补充完备" = some true := by
  cases h : f "补充完备" with
  | none => simp [assess_a225ee1f527c_33, h]
  | some v => cases v <;> simp [assess_a225ee1f527c_33, h, and_assoc]
example : assess_a225ee1f527c_33 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a225ee1f527c_33 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a225ee1f527c_33 true true false (fun _ => none) = none := by decide
example : assess_a225ee1f527c_33 true true true (fun _ => some true) = none := by decide
example : assess_a225ee1f527c_33 true false false (fun _ => some true) = none := by decide

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第九条（节选）　县级以上人民政府有关部门、司法机关、妇联等应当将预防和制止家庭暴力纳入业务统计
明示应办分句的履行与缺失
-/
def assess_11c9488d5318_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "将预防和制止家庭暴力纳入业务统计").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_11c9488d5318_9 (s c e : Bool) (f : String → Option Bool) :
    assess_11c9488d5318_9 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "将预防和制止家庭暴力纳入业务统计" = some true := by
  cases h : f "将预防和制止家庭暴力纳入业务统计" with
  | none => simp [assess_11c9488d5318_9, h]
  | some v => cases v <;> simp [assess_11c9488d5318_9, h, and_assoc]
example : assess_11c9488d5318_9 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_11c9488d5318_9 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_11c9488d5318_9 true true false (fun _ => none) = none := by decide
example : assess_11c9488d5318_9 true true true (fun _ => some true) = none := by decide
example : assess_11c9488d5318_9 true false false (fun _ => some true) = none := by decide

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第二十九条（节选）　工会、共青团、妇联、残联、居（村）民委员会等应当对实施家庭暴力的加害人进行法治教育
明示应办分句的履行与缺失
-/
def assess_11c9488d5318_29 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对实施家庭暴力的加害人进行法治教育").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_11c9488d5318_29 (s c e : Bool) (f : String → Option Bool) :
    assess_11c9488d5318_29 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对实施家庭暴力的加害人进行法治教育" = some true := by
  cases h : f "对实施家庭暴力的加害人进行法治教育" with
  | none => simp [assess_11c9488d5318_29, h]
  | some v => cases v <;> simp [assess_11c9488d5318_29, h, and_assoc]
example : assess_11c9488d5318_29 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_11c9488d5318_29 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_11c9488d5318_29 true true false (fun _ => none) = none := by decide
example : assess_11c9488d5318_29 true true true (fun _ => some true) = none := by decide
example : assess_11c9488d5318_29 true false false (fun _ => some true) = none := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第三十四条（节选）　不得划拨或者出让国有土地使用权
明示禁止分句的触发与排除
-/
def assess_65f2c8c814b3_34 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "划拨或者出让国有土地使用权").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_65f2c8c814b3_34 (s c e : Bool) (f : String → Option Bool) :
    assess_65f2c8c814b3_34 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "划拨或者出让国有土地使用权" = some true := by
  cases h : f "划拨或者出让国有土地使用权" with
  | none => simp [assess_65f2c8c814b3_34, h]
  | some v => cases v <;> simp [assess_65f2c8c814b3_34, h, and_assoc]
example : assess_65f2c8c814b3_34 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_65f2c8c814b3_34 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_65f2c8c814b3_34 true true false (fun _ => none) = none := by decide
example : assess_65f2c8c814b3_34 true true true (fun _ => some true) = none := by decide
example : assess_65f2c8c814b3_34 true false false (fun _ => some true) = none := by decide

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第四十三条（节选）　可以邀请律师事务所、基层法律服务所、公证机构、司法鉴定机构、行业协会、教育机构、心理咨询机构、村（居）民委员会等参与多元化解纠纷联席会议
明示选择分句的行使与保留
-/
def assess_7e9aa5386f95_43 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "邀请律师事务所、基层法律服务所、公证机构、司法鉴定机构、行业协会、教育机构、心理咨询机构、村（居）民委员会等参与多元化解纠纷联席会议").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_7e9aa5386f95_43 (s c e : Bool) (f : String → Option Bool) :
    assess_7e9aa5386f95_43 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "邀请律师事务所、基层法律服务所、公证机构、司法鉴定机构、行业协会、教育机构、心理咨询机构、村（居）民委员会等参与多元化解纠纷联席会议" = some true := by
  cases h : f "邀请律师事务所、基层法律服务所、公证机构、司法鉴定机构、行业协会、教育机构、心理咨询机构、村（居）民委员会等参与多元化解纠纷联席会议" with
  | none => simp [assess_7e9aa5386f95_43, h]
  | some v => cases v <;> simp [assess_7e9aa5386f95_43, h, and_assoc]
example : assess_7e9aa5386f95_43 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_7e9aa5386f95_43 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_7e9aa5386f95_43 true true false (fun _ => none) = none := by decide
example : assess_7e9aa5386f95_43 true true true (fun _ => some true) = none := by decide
example : assess_7e9aa5386f95_43 true false false (fun _ => some true) = none := by decide

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第四十八条（节选）　应当立即采取救护措施
明示应办分句的履行与缺失
-/
def assess_fa9cb7ce2361_48 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "立即采取救护措施").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_fa9cb7ce2361_48 (s c e : Bool) (f : String → Option Bool) :
    assess_fa9cb7ce2361_48 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "立即采取救护措施" = some true := by
  cases h : f "立即采取救护措施" with
  | none => simp [assess_fa9cb7ce2361_48, h]
  | some v => cases v <;> simp [assess_fa9cb7ce2361_48, h, and_assoc]
example : assess_fa9cb7ce2361_48 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_fa9cb7ce2361_48 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_fa9cb7ce2361_48 true true false (fun _ => none) = none := by decide
example : assess_fa9cb7ce2361_48 true true true (fun _ => some true) = none := by decide
example : assess_fa9cb7ce2361_48 true false false (fun _ => some true) = none := by decide

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第九条（节选）　禁止进入公共浴室和游泳池（馆）沐浴和游泳
禁止性分句的行为核对
-/
def assess_6af593f55ae3_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "进入公共浴室和游泳池（馆）沐浴和游泳").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_6af593f55ae3_9 (s c e : Bool) (f : String → Option Bool) :
    assess_6af593f55ae3_9 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "进入公共浴室和游泳池（馆）沐浴和游泳" = some true := by
  cases h : f "进入公共浴室和游泳池（馆）沐浴和游泳" with
  | none => simp [assess_6af593f55ae3_9, h]
  | some v => cases v <;> simp [assess_6af593f55ae3_9, h, and_assoc]
example : assess_6af593f55ae3_9 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_6af593f55ae3_9 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_6af593f55ae3_9 true true false (fun _ => none) = none := by decide
example : assess_6af593f55ae3_9 true true true (fun _ => some true) = none := by decide
example : assess_6af593f55ae3_9 true false false (fun _ => some true) = none := by decide

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第三十七条（节选）　鼓励专业技术人员和管理人员从事科技成果转化工作
明示鼓励分句的参与记录
-/
def assess_aa89eb196cb2_37 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "专业技术人员和管理人员从事科技成果转化工作").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_aa89eb196cb2_37 (s c e : Bool) (f : String → Option Bool) :
    assess_aa89eb196cb2_37 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "专业技术人员和管理人员从事科技成果转化工作" = some true := by
  cases h : f "专业技术人员和管理人员从事科技成果转化工作" with
  | none => simp [assess_aa89eb196cb2_37, h]
  | some v => cases v <;> simp [assess_aa89eb196cb2_37, h, and_assoc]
example : assess_aa89eb196cb2_37 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_aa89eb196cb2_37 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_aa89eb196cb2_37 true true false (fun _ => none) = none := by decide
example : assess_aa89eb196cb2_37 true true true (fun _ => some true) = none := by decide
example : assess_aa89eb196cb2_37 true false false (fun _ => some true) = none := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第六十四条（节选）　应当着装整齐
明示应办分句的履行与缺失
-/
def assess_788e56ce49a4_64 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "着装整齐").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_788e56ce49a4_64 (s c e : Bool) (f : String → Option Bool) :
    assess_788e56ce49a4_64 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "着装整齐" = some true := by
  cases h : f "着装整齐" with
  | none => simp [assess_788e56ce49a4_64, h]
  | some v => cases v <;> simp [assess_788e56ce49a4_64, h, and_assoc]
example : assess_788e56ce49a4_64 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_788e56ce49a4_64 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_788e56ce49a4_64 true true false (fun _ => none) = none := by decide
example : assess_788e56ce49a4_64 true true true (fun _ => some true) = none := by decide
example : assess_788e56ce49a4_64 true false false (fun _ => some true) = none := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第三十九条（节选）　应当建立联防联治工作机制
明示应办分句的履行与缺失
-/
def assess_49e360636412_39 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立联防联治工作机制").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_49e360636412_39 (s c e : Bool) (f : String → Option Bool) :
    assess_49e360636412_39 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立联防联治工作机制" = some true := by
  cases h : f "建立联防联治工作机制" with
  | none => simp [assess_49e360636412_39, h]
  | some v => cases v <;> simp [assess_49e360636412_39, h, and_assoc]
example : assess_49e360636412_39 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_49e360636412_39 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_49e360636412_39 true true false (fun _ => none) = none := by decide
example : assess_49e360636412_39 true true true (fun _ => some true) = none := by decide
example : assess_49e360636412_39 true false false (fun _ => some true) = none := by decide

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第三十一条（节选）　应当适地适树、适种源
明示应办分句的履行与缺失
-/
def assess_5ef15016643f_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "适地适树、适种源").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_5ef15016643f_31 (s c e : Bool) (f : String → Option Bool) :
    assess_5ef15016643f_31 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "适地适树、适种源" = some true := by
  cases h : f "适地适树、适种源" with
  | none => simp [assess_5ef15016643f_31, h]
  | some v => cases v <;> simp [assess_5ef15016643f_31, h, and_assoc]
example : assess_5ef15016643f_31 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_5ef15016643f_31 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_5ef15016643f_31 true true false (fun _ => none) = none := by decide
example : assess_5ef15016643f_31 true true true (fun _ => some true) = none := by decide
example : assess_5ef15016643f_31 true false false (fun _ => some true) = none := by decide

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第十二条（节选）　应当符合国家相关岗位执业资格的规定
明示应办分句的履行与缺失
-/
def assess_470db5baf8b0_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合国家相关岗位执业资格的规定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_470db5baf8b0_12 (s c e : Bool) (f : String → Option Bool) :
    assess_470db5baf8b0_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合国家相关岗位执业资格的规定" = some true := by
  cases h : f "符合国家相关岗位执业资格的规定" with
  | none => simp [assess_470db5baf8b0_12, h]
  | some v => cases v <;> simp [assess_470db5baf8b0_12, h, and_assoc]
example : assess_470db5baf8b0_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_470db5baf8b0_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_470db5baf8b0_12 true true false (fun _ => none) = none := by decide
example : assess_470db5baf8b0_12 true true true (fun _ => some true) = none := by decide
example : assess_470db5baf8b0_12 true false false (fun _ => some true) = none := by decide

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文节选
第十六条（节选）　广告内容应当符合有关法律法规的规定
明示应办分句的履行与缺失
-/
def assess_e6a6128832ef_16 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合有关法律法规的规定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_e6a6128832ef_16 (s c e : Bool) (f : String → Option Bool) :
    assess_e6a6128832ef_16 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合有关法律法规的规定" = some true := by
  cases h : f "符合有关法律法规的规定" with
  | none => simp [assess_e6a6128832ef_16, h]
  | some v => cases v <;> simp [assess_e6a6128832ef_16, h, and_assoc]
example : assess_e6a6128832ef_16 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_e6a6128832ef_16 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_e6a6128832ef_16 true true false (fun _ => none) = none := by decide
example : assess_e6a6128832ef_16 true true true (fun _ => some true) = none := by decide
example : assess_e6a6128832ef_16 true false false (fun _ => some true) = none := by decide

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第三十二条（节选）　不得以任何方式故意传播艾滋病
明示禁止分句的触发与排除
-/
def assess_5bf8b144e547_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "以任何方式故意传播艾滋病").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_5bf8b144e547_32 (s c e : Bool) (f : String → Option Bool) :
    assess_5bf8b144e547_32 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "以任何方式故意传播艾滋病" = some true := by
  cases h : f "以任何方式故意传播艾滋病" with
  | none => simp [assess_5bf8b144e547_32, h]
  | some v => cases v <;> simp [assess_5bf8b144e547_32, h, and_assoc]
example : assess_5bf8b144e547_32 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_5bf8b144e547_32 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_5bf8b144e547_32 true true false (fun _ => none) = none := by decide
example : assess_5bf8b144e547_32 true true true (fun _ => some true) = none := by decide
example : assess_5bf8b144e547_32 true false false (fun _ => some true) = none := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第二十三条（节选）　必须到原办理许可证的部门
明示必办分句的履行与缺失
-/
def assess_480a04fad682_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "到原办理许可证的部门").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_480a04fad682_23 (s c e : Bool) (f : String → Option Bool) :
    assess_480a04fad682_23 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "到原办理许可证的部门" = some true := by
  cases h : f "到原办理许可证的部门" with
  | none => simp [assess_480a04fad682_23, h]
  | some v => cases v <;> simp [assess_480a04fad682_23, h, and_assoc]
example : assess_480a04fad682_23 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_480a04fad682_23 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_480a04fad682_23 true true false (fun _ => none) = none := by decide
example : assess_480a04fad682_23 true true true (fun _ => some true) = none := by decide
example : assess_480a04fad682_23 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
