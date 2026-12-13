import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第九条（节选）　鼓励开展平原天然林保护的科学研究、技术推广和国际合作
明示鼓励分句的参与记录
-/
def assess_4bcab60e3e1d_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "开展平原天然林保护的科学研究、技术推广和国际合作").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_4bcab60e3e1d_9 (s c e : Bool) (f : String → Option Bool) :
    assess_4bcab60e3e1d_9 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "开展平原天然林保护的科学研究、技术推广和国际合作" = some true := by
  cases h : f "开展平原天然林保护的科学研究、技术推广和国际合作" with
  | none => simp [assess_4bcab60e3e1d_9, h]
  | some v => cases v <;> simp [assess_4bcab60e3e1d_9, h, and_assoc]
example : assess_4bcab60e3e1d_9 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_4bcab60e3e1d_9 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_4bcab60e3e1d_9 true true false (fun _ => none) = none := by decide
example : assess_4bcab60e3e1d_9 true true true (fun _ => some true) = none := by decide
example : assess_4bcab60e3e1d_9 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第十六条（节选）　鼓励志愿者主动联系志愿服务岗位
明示鼓励分句的参与记录
-/
def assess_141abe6d9494_16 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "志愿者主动联系志愿服务岗位").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_141abe6d9494_16 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_16 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "志愿者主动联系志愿服务岗位" = some true := by
  cases h : f "志愿者主动联系志愿服务岗位" with
  | none => simp [assess_141abe6d9494_16, h]
  | some v => cases v <;> simp [assess_141abe6d9494_16, h, and_assoc]
example : assess_141abe6d9494_16 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_141abe6d9494_16 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_141abe6d9494_16 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_16 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_16 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第二十四条（节选）　鼓励公民、法人和其他组织向志愿服务事业进行各种形式的捐赠
明示鼓励分句的参与记录
-/
def assess_141abe6d9494_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "公民、法人和其他组织向志愿服务事业进行各种形式的捐赠").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_141abe6d9494_24 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_24 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "公民、法人和其他组织向志愿服务事业进行各种形式的捐赠" = some true := by
  cases h : f "公民、法人和其他组织向志愿服务事业进行各种形式的捐赠" with
  | none => simp [assess_141abe6d9494_24, h]
  | some v => cases v <;> simp [assess_141abe6d9494_24, h, and_assoc]
example : assess_141abe6d9494_24 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_141abe6d9494_24 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_141abe6d9494_24 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_24 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_24 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第三十一条（节选）　鼓励青少年利用课（业）余时间从事志愿服务活动
明示鼓励分句的参与记录
-/
def assess_141abe6d9494_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "青少年利用课（业）余时间从事志愿服务活动").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_141abe6d9494_31 (s c e : Bool) (f : String → Option Bool) :
    assess_141abe6d9494_31 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "青少年利用课（业）余时间从事志愿服务活动" = some true := by
  cases h : f "青少年利用课（业）余时间从事志愿服务活动" with
  | none => simp [assess_141abe6d9494_31, h]
  | some v => cases v <;> simp [assess_141abe6d9494_31, h, and_assoc]
example : assess_141abe6d9494_31 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_141abe6d9494_31 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_141abe6d9494_31 true true false (fun _ => none) = none := by decide
example : assess_141abe6d9494_31 true true true (fun _ => some true) = none := by decide
example : assess_141abe6d9494_31 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第十一条（节选）　鼓励艺术院校和其他有条件的各级各类学校
明示鼓励分句的参与记录
-/
def assess_76852e1327f0_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "艺术院校和其他有条件的各级各类学校").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_76852e1327f0_11 (s c e : Bool) (f : String → Option Bool) :
    assess_76852e1327f0_11 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "艺术院校和其他有条件的各级各类学校" = some true := by
  cases h : f "艺术院校和其他有条件的各级各类学校" with
  | none => simp [assess_76852e1327f0_11, h]
  | some v => cases v <;> simp [assess_76852e1327f0_11, h, and_assoc]
example : assess_76852e1327f0_11 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_76852e1327f0_11 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_76852e1327f0_11 true true false (fun _ => none) = none := by decide
example : assess_76852e1327f0_11 true true true (fun _ => some true) = none := by decide
example : assess_76852e1327f0_11 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第十七条（节选）　鼓励公民、法人和其他组织参与木卡姆艺术抢救、保护、研究等活动
明示鼓励分句的参与记录
-/
def assess_76852e1327f0_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "公民、法人和其他组织参与木卡姆艺术抢救、保护、研究等活动").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_76852e1327f0_17 (s c e : Bool) (f : String → Option Bool) :
    assess_76852e1327f0_17 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "公民、法人和其他组织参与木卡姆艺术抢救、保护、研究等活动" = some true := by
  cases h : f "公民、法人和其他组织参与木卡姆艺术抢救、保护、研究等活动" with
  | none => simp [assess_76852e1327f0_17, h]
  | some v => cases v <;> simp [assess_76852e1327f0_17, h, and_assoc]
example : assess_76852e1327f0_17 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_76852e1327f0_17 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_76852e1327f0_17 true true false (fun _ => none) = none := by decide
example : assess_76852e1327f0_17 true true true (fun _ => some true) = none := by decide
example : assess_76852e1327f0_17 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
