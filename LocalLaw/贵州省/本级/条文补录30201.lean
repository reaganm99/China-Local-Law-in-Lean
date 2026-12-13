import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第十三条（节选）　人工影响天气固定作业站及专业配套设施所需用地应当纳入所在地人民政府公共服务设施用地规划
明示应办分句的履行与缺失
-/
def assess_ee558237ce8d_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "纳入所在地人民政府公共服务设施用地规划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_ee558237ce8d_13 (s c e : Bool) (f : String → Option Bool) :
    assess_ee558237ce8d_13 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "纳入所在地人民政府公共服务设施用地规划" = some true := by
  cases h : f "纳入所在地人民政府公共服务设施用地规划" with
  | none => simp [assess_ee558237ce8d_13, h]
  | some v => cases v <;> simp [assess_ee558237ce8d_13, h, and_assoc]
example : assess_ee558237ce8d_13 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_ee558237ce8d_13 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_ee558237ce8d_13 true true false (fun _ => none) = none := by decide
example : assess_ee558237ce8d_13 true true true (fun _ => some true) = none := by decide
example : assess_ee558237ce8d_13 true false false (fun _ => some true) = none := by decide

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第三十三条（节选）　可以参照本条例执行
明示选择分句的行使与保留
-/
def assess_4e438a91b81e_33 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "参照本条例执行").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_4e438a91b81e_33 (s c e : Bool) (f : String → Option Bool) :
    assess_4e438a91b81e_33 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "参照本条例执行" = some true := by
  cases h : f "参照本条例执行" with
  | none => simp [assess_4e438a91b81e_33, h]
  | some v => cases v <;> simp [assess_4e438a91b81e_33, h, and_assoc]
example : assess_4e438a91b81e_33 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_4e438a91b81e_33 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_4e438a91b81e_33 true true false (fun _ => none) = none := by decide
example : assess_4e438a91b81e_33 true true true (fun _ => some true) = none := by decide
example : assess_4e438a91b81e_33 true false false (fun _ => some true) = none := by decide

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第十五条（节选）　乡镇人民政府、街道办事处（社区服务管理机构）应当引导、指导村（居）民委员会将反家庭暴力宣传教育作为对村民、居民进行自我教育的重要内容
明示应办分句的履行与缺失
-/
def assess_3bca8d2c5830_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "引导、指导村（居）民委员会将反家庭暴力宣传教育作为对村民、居民进行自我教育的重要内容").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_3bca8d2c5830_15 (s c e : Bool) (f : String → Option Bool) :
    assess_3bca8d2c5830_15 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "引导、指导村（居）民委员会将反家庭暴力宣传教育作为对村民、居民进行自我教育的重要内容" = some true := by
  cases h : f "引导、指导村（居）民委员会将反家庭暴力宣传教育作为对村民、居民进行自我教育的重要内容" with
  | none => simp [assess_3bca8d2c5830_15, h]
  | some v => cases v <;> simp [assess_3bca8d2c5830_15, h, and_assoc]
example : assess_3bca8d2c5830_15 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_3bca8d2c5830_15 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_3bca8d2c5830_15 true true false (fun _ => none) = none := by decide
example : assess_3bca8d2c5830_15 true true true (fun _ => some true) = none := by decide
example : assess_3bca8d2c5830_15 true false false (fun _ => some true) = none := by decide

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第二十二条（节选）　可以依法拍卖、转让、租赁、承包
明示选择分句的行使与保留
-/
def assess_7a1225cc6167_22 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法拍卖、转让、租赁、承包").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_7a1225cc6167_22 (s c e : Bool) (f : String → Option Bool) :
    assess_7a1225cc6167_22 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法拍卖、转让、租赁、承包" = some true := by
  cases h : f "依法拍卖、转让、租赁、承包" with
  | none => simp [assess_7a1225cc6167_22, h]
  | some v => cases v <;> simp [assess_7a1225cc6167_22, h, and_assoc]
example : assess_7a1225cc6167_22 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_7a1225cc6167_22 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_7a1225cc6167_22 true true false (fun _ => none) = none := by decide
example : assess_7a1225cc6167_22 true true true (fun _ => some true) = none := by decide
example : assess_7a1225cc6167_22 true false false (fun _ => some true) = none := by decide

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第十五条（节选）　应当建立湿地自然保护区
明示应办分句的履行与缺失
-/
def assess_e9596a42e5c3_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立湿地自然保护区").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_e9596a42e5c3_15 (s c e : Bool) (f : String → Option Bool) :
    assess_e9596a42e5c3_15 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立湿地自然保护区" = some true := by
  cases h : f "建立湿地自然保护区" with
  | none => simp [assess_e9596a42e5c3_15, h]
  | some v => cases v <;> simp [assess_e9596a42e5c3_15, h, and_assoc]
example : assess_e9596a42e5c3_15 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_e9596a42e5c3_15 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_e9596a42e5c3_15 true true false (fun _ => none) = none := by decide
example : assess_e9596a42e5c3_15 true true true (fun _ => some true) = none := by decide
example : assess_e9596a42e5c3_15 true false false (fun _ => some true) = none := by decide

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第九条（节选）　不得混入生活垃圾中
明示禁止分句的触发与排除
-/
def assess_75633743746a_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "混入生活垃圾中").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_75633743746a_9 (s c e : Bool) (f : String → Option Bool) :
    assess_75633743746a_9 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "混入生活垃圾中" = some true := by
  cases h : f "混入生活垃圾中" with
  | none => simp [assess_75633743746a_9, h]
  | some v => cases v <;> simp [assess_75633743746a_9, h, and_assoc]
example : assess_75633743746a_9 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_75633743746a_9 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_75633743746a_9 true true false (fun _ => none) = none := by decide
example : assess_75633743746a_9 true true true (fun _ => some true) = none := by decide
example : assess_75633743746a_9 true false false (fun _ => some true) = none := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第三十八条（节选）　应当给予表彰和奖励
明示应办分句的履行与缺失
-/
def assess_e776f1680922_38 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "给予表彰和奖励").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_e776f1680922_38 (s c e : Bool) (f : String → Option Bool) :
    assess_e776f1680922_38 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "给予表彰和奖励" = some true := by
  cases h : f "给予表彰和奖励" with
  | none => simp [assess_e776f1680922_38, h]
  | some v => cases v <;> simp [assess_e776f1680922_38, h, and_assoc]
example : assess_e776f1680922_38 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_e776f1680922_38 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_e776f1680922_38 true true false (fun _ => none) = none := by decide
example : assess_e776f1680922_38 true true true (fun _ => some true) = none := by decide
example : assess_e776f1680922_38 true false false (fun _ => some true) = none := by decide

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第二十八条（节选）　应当保持林种结构和景观的稳定
明示应办分句的履行与缺失
-/
def assess_e9f8a6ff89a5_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "保持林种结构和景观的稳定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_e9f8a6ff89a5_28 (s c e : Bool) (f : String → Option Bool) :
    assess_e9f8a6ff89a5_28 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "保持林种结构和景观的稳定" = some true := by
  cases h : f "保持林种结构和景观的稳定" with
  | none => simp [assess_e9f8a6ff89a5_28, h]
  | some v => cases v <;> simp [assess_e9f8a6ff89a5_28, h, and_assoc]
example : assess_e9f8a6ff89a5_28 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_e9f8a6ff89a5_28 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_e9f8a6ff89a5_28 true true false (fun _ => none) = none := by decide
example : assess_e9f8a6ff89a5_28 true true true (fun _ => some true) = none := by decide
example : assess_e9f8a6ff89a5_28 true false false (fun _ => some true) = none := by decide

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第十一条（节选）　可以申请国家和省相应专项资金支持
明示选择分句的行使与保留
-/
def assess_bb0aaecca007_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "申请国家和省相应专项资金支持").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_bb0aaecca007_11 (s c e : Bool) (f : String → Option Bool) :
    assess_bb0aaecca007_11 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "申请国家和省相应专项资金支持" = some true := by
  cases h : f "申请国家和省相应专项资金支持" with
  | none => simp [assess_bb0aaecca007_11, h]
  | some v => cases v <;> simp [assess_bb0aaecca007_11, h, and_assoc]
example : assess_bb0aaecca007_11 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_bb0aaecca007_11 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_bb0aaecca007_11 true true false (fun _ => none) = none := by decide
example : assess_bb0aaecca007_11 true true true (fun _ => some true) = none := by decide
example : assess_bb0aaecca007_11 true false false (fun _ => some true) = none := by decide

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第十七条（节选）　应当征求黔中水利建管机构意见
明示应办分句的履行与缺失
-/
def assess_707974229dac_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "征求黔中水利建管机构意见").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_707974229dac_17 (s c e : Bool) (f : String → Option Bool) :
    assess_707974229dac_17 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "征求黔中水利建管机构意见" = some true := by
  cases h : f "征求黔中水利建管机构意见" with
  | none => simp [assess_707974229dac_17, h]
  | some v => cases v <;> simp [assess_707974229dac_17, h, and_assoc]
example : assess_707974229dac_17 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_707974229dac_17 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_707974229dac_17 true true false (fun _ => none) = none := by decide
example : assess_707974229dac_17 true true true (fun _ => some true) = none := by decide
example : assess_707974229dac_17 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
