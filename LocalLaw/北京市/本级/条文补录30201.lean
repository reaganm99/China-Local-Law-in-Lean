import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第三十二条（节选）　不得随意丢弃、填埋
明示禁止分句的触发与排除
-/
def assess_e7a45bffd17e_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "随意丢弃、填埋").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_e7a45bffd17e_32 (s c e : Bool) (f : String → Option Bool) :
    assess_e7a45bffd17e_32 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "随意丢弃、填埋" = some true := by
  cases h : f "随意丢弃、填埋" with
  | none => simp [assess_e7a45bffd17e_32, h]
  | some v => cases v <;> simp [assess_e7a45bffd17e_32, h, and_assoc]
example : assess_e7a45bffd17e_32 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_e7a45bffd17e_32 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_e7a45bffd17e_32 true true false (fun _ => none) = none := by decide
example : assess_e7a45bffd17e_32 true true true (fun _ => some true) = none := by decide
example : assess_e7a45bffd17e_32 true false false (fun _ => some true) = none := by decide

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第二十四条（节选）　应当符合有关法律、法规、规章和相关标准的规定
明示应办分句的履行与缺失
-/
def assess_714a6aeecc12_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合有关法律、法规、规章和相关标准的规定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_714a6aeecc12_24 (s c e : Bool) (f : String → Option Bool) :
    assess_714a6aeecc12_24 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合有关法律、法规、规章和相关标准的规定" = some true := by
  cases h : f "符合有关法律、法规、规章和相关标准的规定" with
  | none => simp [assess_714a6aeecc12_24, h]
  | some v => cases v <;> simp [assess_714a6aeecc12_24, h, and_assoc]
example : assess_714a6aeecc12_24 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_714a6aeecc12_24 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_714a6aeecc12_24 true true false (fun _ => none) = none := by decide
example : assess_714a6aeecc12_24 true true true (fun _ => some true) = none := by decide
example : assess_714a6aeecc12_24 true false false (fun _ => some true) = none := by decide

/- 《北京市实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
原文节选
第二十一条（节选）　不得随意丢弃
明示禁止分句的触发与排除
-/
def assess_d211d8a36e15_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "随意丢弃").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_d211d8a36e15_21 (s c e : Bool) (f : String → Option Bool) :
    assess_d211d8a36e15_21 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "随意丢弃" = some true := by
  cases h : f "随意丢弃" with
  | none => simp [assess_d211d8a36e15_21, h]
  | some v => cases v <;> simp [assess_d211d8a36e15_21, h, and_assoc]
example : assess_d211d8a36e15_21 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_d211d8a36e15_21 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_d211d8a36e15_21 true true false (fun _ => none) = none := by decide
example : assess_d211d8a36e15_21 true true true (fun _ => some true) = none := by decide
example : assess_d211d8a36e15_21 true false false (fun _ => some true) = none := by decide

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第三十八条（节选）　有权向公安机关、民政部门、司法行政部门、妇女联合会、居民委员会、村民委员会及其所在单位提出救助请求
明示权利分句的行使与保留
-/
def assess_608c67bfe4b5_38 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向公安机关、民政部门、司法行政部门、妇女联合会、居民委员会、村民委员会及其所在单位提出救助请求").map fun occurred => if occurred then "已行使该权利" else "未行使该权利"
  else none
theorem rule_608c67bfe4b5_38 (s c e : Bool) (f : String → Option Bool) :
    assess_608c67bfe4b5_38 s c e f = some "已行使该权利" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向公安机关、民政部门、司法行政部门、妇女联合会、居民委员会、村民委员会及其所在单位提出救助请求" = some true := by
  cases h : f "向公安机关、民政部门、司法行政部门、妇女联合会、居民委员会、村民委员会及其所在单位提出救助请求" with
  | none => simp [assess_608c67bfe4b5_38, h]
  | some v => cases v <;> simp [assess_608c67bfe4b5_38, h, and_assoc]
example : assess_608c67bfe4b5_38 true true false (fun _ => some true) = some "已行使该权利" := by decide
example : assess_608c67bfe4b5_38 true true false (fun _ => some false) = some "未行使该权利" := by decide
example : assess_608c67bfe4b5_38 true true false (fun _ => none) = none := by decide
example : assess_608c67bfe4b5_38 true true true (fun _ => some true) = none := by decide
example : assess_608c67bfe4b5_38 true false false (fun _ => some true) = none := by decide

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第四十六条（节选）　不得销售假冒伪劣商品
明示禁止分句的触发与排除
-/
def assess_4c578a87a59e_46 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "销售假冒伪劣商品").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_4c578a87a59e_46 (s c e : Bool) (f : String → Option Bool) :
    assess_4c578a87a59e_46 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "销售假冒伪劣商品" = some true := by
  cases h : f "销售假冒伪劣商品" with
  | none => simp [assess_4c578a87a59e_46, h]
  | some v => cases v <;> simp [assess_4c578a87a59e_46, h, and_assoc]
example : assess_4c578a87a59e_46 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_4c578a87a59e_46 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_4c578a87a59e_46 true true false (fun _ => none) = none := by decide
example : assess_4c578a87a59e_46 true true true (fun _ => some true) = none := by decide
example : assess_4c578a87a59e_46 true false false (fun _ => some true) = none := by decide

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第十八条（节选）　不得继续存放
明示禁止分句的触发与排除
-/
def assess_5f1c931419f0_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "继续存放").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_5f1c931419f0_18 (s c e : Bool) (f : String → Option Bool) :
    assess_5f1c931419f0_18 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "继续存放" = some true := by
  cases h : f "继续存放" with
  | none => simp [assess_5f1c931419f0_18, h]
  | some v => cases v <;> simp [assess_5f1c931419f0_18, h, and_assoc]
example : assess_5f1c931419f0_18 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_5f1c931419f0_18 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_5f1c931419f0_18 true true false (fun _ => none) = none := by decide
example : assess_5f1c931419f0_18 true true true (fun _ => some true) = none := by decide
example : assess_5f1c931419f0_18 true false false (fun _ => some true) = none := by decide

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第四十三条（节选）　不得泄露或者非法向他人提供
明示禁止分句的触发与排除
-/
def assess_ea0d759128f0_43 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "泄露或者非法向他人提供").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_ea0d759128f0_43 (s c e : Bool) (f : String → Option Bool) :
    assess_ea0d759128f0_43 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "泄露或者非法向他人提供" = some true := by
  cases h : f "泄露或者非法向他人提供" with
  | none => simp [assess_ea0d759128f0_43, h]
  | some v => cases v <;> simp [assess_ea0d759128f0_43, h, and_assoc]
example : assess_ea0d759128f0_43 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_ea0d759128f0_43 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_ea0d759128f0_43 true true false (fun _ => none) = none := by decide
example : assess_ea0d759128f0_43 true true true (fun _ => some true) = none := by decide
example : assess_ea0d759128f0_43 true false false (fun _ => some true) = none := by decide

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第四十九条（节选）　可以参照本条例有关规定执行
明示选择分句的行使与保留
-/
def assess_bb64a57ec8c1_49 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "参照本条例有关规定执行").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_bb64a57ec8c1_49 (s c e : Bool) (f : String → Option Bool) :
    assess_bb64a57ec8c1_49 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "参照本条例有关规定执行" = some true := by
  cases h : f "参照本条例有关规定执行" with
  | none => simp [assess_bb64a57ec8c1_49, h]
  | some v => cases v <;> simp [assess_bb64a57ec8c1_49, h, and_assoc]
example : assess_bb64a57ec8c1_49 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_bb64a57ec8c1_49 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_bb64a57ec8c1_49 true true false (fun _ => none) = none := by decide
example : assess_bb64a57ec8c1_49 true true true (fun _ => some true) = none := by decide
example : assess_bb64a57ec8c1_49 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
