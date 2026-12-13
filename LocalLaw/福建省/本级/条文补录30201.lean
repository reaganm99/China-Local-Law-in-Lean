import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第二十三条（节选）　鼓励区内企业统筹开展国际贸易和国内贸易
明示鼓励分句的参与记录
-/
def assess_f566009be44a_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "区内企业统筹开展国际贸易和国内贸易").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_f566009be44a_23 (s c e : Bool) (f : String → Option Bool) :
    assess_f566009be44a_23 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "区内企业统筹开展国际贸易和国内贸易" = some true := by
  cases h : f "区内企业统筹开展国际贸易和国内贸易" with
  | none => simp [assess_f566009be44a_23, h]
  | some v => cases v <;> simp [assess_f566009be44a_23, h, and_assoc]
example : assess_f566009be44a_23 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_f566009be44a_23 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_f566009be44a_23 true true false (fun _ => none) = none := by decide
example : assess_f566009be44a_23 true true true (fun _ => some true) = none := by decide
example : assess_f566009be44a_23 true false false (fun _ => some true) = none := by decide

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第十六条（节选）　应当预先申请空域和作业时限
明示应办分句的履行与缺失
-/
def assess_a6343aa00a7a_16 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "预先申请空域和作业时限").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a6343aa00a7a_16 (s c e : Bool) (f : String → Option Bool) :
    assess_a6343aa00a7a_16 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "预先申请空域和作业时限" = some true := by
  cases h : f "预先申请空域和作业时限" with
  | none => simp [assess_a6343aa00a7a_16, h]
  | some v => cases v <;> simp [assess_a6343aa00a7a_16, h, and_assoc]
example : assess_a6343aa00a7a_16 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a6343aa00a7a_16 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a6343aa00a7a_16 true true false (fun _ => none) = none := by decide
example : assess_a6343aa00a7a_16 true true true (fun _ => some true) = none := by decide
example : assess_a6343aa00a7a_16 true false false (fun _ => some true) = none := by decide

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第二十五条（节选）　不得在不具备安全存放条件的场所存放
明示禁止分句的触发与排除
-/
def assess_a6343aa00a7a_25 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在不具备安全存放条件的场所存放").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_a6343aa00a7a_25 (s c e : Bool) (f : String → Option Bool) :
    assess_a6343aa00a7a_25 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在不具备安全存放条件的场所存放" = some true := by
  cases h : f "在不具备安全存放条件的场所存放" with
  | none => simp [assess_a6343aa00a7a_25, h]
  | some v => cases v <;> simp [assess_a6343aa00a7a_25, h, and_assoc]
example : assess_a6343aa00a7a_25 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_a6343aa00a7a_25 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_a6343aa00a7a_25 true true false (fun _ => none) = none := by decide
example : assess_a6343aa00a7a_25 true true true (fun _ => some true) = none := by decide
example : assess_a6343aa00a7a_25 true false false (fun _ => some true) = none := by decide

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第五十二条（节选）　不得随意抛弃
明示禁止分句的触发与排除
-/
def assess_6ab292aad60d_52 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "随意抛弃").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_6ab292aad60d_52 (s c e : Bool) (f : String → Option Bool) :
    assess_6ab292aad60d_52 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "随意抛弃" = some true := by
  cases h : f "随意抛弃" with
  | none => simp [assess_6ab292aad60d_52, h]
  | some v => cases v <;> simp [assess_6ab292aad60d_52, h, and_assoc]
example : assess_6ab292aad60d_52 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_6ab292aad60d_52 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_6ab292aad60d_52 true true false (fun _ => none) = none := by decide
example : assess_6ab292aad60d_52 true true true (fun _ => some true) = none := by decide
example : assess_6ab292aad60d_52 true false false (fun _ => some true) = none := by decide

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第十五条（节选）　禁止混入垃圾中
禁止性分句的行为核对
-/
def assess_a67a2579b4a4_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "混入垃圾中").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_a67a2579b4a4_15 (s c e : Bool) (f : String → Option Bool) :
    assess_a67a2579b4a4_15 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "混入垃圾中" = some true := by
  cases h : f "混入垃圾中" with
  | none => simp [assess_a67a2579b4a4_15, h]
  | some v => cases v <;> simp [assess_a67a2579b4a4_15, h, and_assoc]
example : assess_a67a2579b4a4_15 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_a67a2579b4a4_15 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_a67a2579b4a4_15 true true false (fun _ => none) = none := by decide
example : assess_a67a2579b4a4_15 true true true (fun _ => some true) = none := by decide
example : assess_a67a2579b4a4_15 true false false (fun _ => some true) = none := by decide

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第二十二条（节选）　应当建立安全生产班前会制度
明示应办分句的履行与缺失
-/
def assess_9fd29a9da5cc_22 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立安全生产班前会制度").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_9fd29a9da5cc_22 (s c e : Bool) (f : String → Option Bool) :
    assess_9fd29a9da5cc_22 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立安全生产班前会制度" = some true := by
  cases h : f "建立安全生产班前会制度" with
  | none => simp [assess_9fd29a9da5cc_22, h]
  | some v => cases v <;> simp [assess_9fd29a9da5cc_22, h, and_assoc]
example : assess_9fd29a9da5cc_22 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_9fd29a9da5cc_22 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_9fd29a9da5cc_22 true true false (fun _ => none) = none := by decide
example : assess_9fd29a9da5cc_22 true true true (fun _ => some true) = none := by decide
example : assess_9fd29a9da5cc_22 true false false (fun _ => some true) = none := by decide

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第二十三条（节选）　应当制定作业方案
明示应办分句的履行与缺失
-/
def assess_9fd29a9da5cc_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "制定作业方案").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_9fd29a9da5cc_23 (s c e : Bool) (f : String → Option Bool) :
    assess_9fd29a9da5cc_23 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "制定作业方案" = some true := by
  cases h : f "制定作业方案" with
  | none => simp [assess_9fd29a9da5cc_23, h]
  | some v => cases v <;> simp [assess_9fd29a9da5cc_23, h, and_assoc]
example : assess_9fd29a9da5cc_23 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_9fd29a9da5cc_23 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_9fd29a9da5cc_23 true true false (fun _ => none) = none := by decide
example : assess_9fd29a9da5cc_23 true true true (fun _ => some true) = none := by decide
example : assess_9fd29a9da5cc_23 true false false (fun _ => some true) = none := by decide

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第三十四条（节选）　不得新建建筑物、构筑物
明示禁止分句的触发与排除
-/
def assess_9fd29a9da5cc_34 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "新建建筑物、构筑物").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_9fd29a9da5cc_34 (s c e : Bool) (f : String → Option Bool) :
    assess_9fd29a9da5cc_34 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "新建建筑物、构筑物" = some true := by
  cases h : f "新建建筑物、构筑物" with
  | none => simp [assess_9fd29a9da5cc_34, h]
  | some v => cases v <;> simp [assess_9fd29a9da5cc_34, h, and_assoc]
example : assess_9fd29a9da5cc_34 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_9fd29a9da5cc_34 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_9fd29a9da5cc_34 true true false (fun _ => none) = none := by decide
example : assess_9fd29a9da5cc_34 true true true (fun _ => some true) = none := by decide
example : assess_9fd29a9da5cc_34 true false false (fun _ => some true) = none := by decide

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第三十条（节选）　不得在殿堂内设置开放式燃香点
明示禁止分句的触发与排除
-/
def assess_ac423f2b220e_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在殿堂内设置开放式燃香点").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_ac423f2b220e_30 (s c e : Bool) (f : String → Option Bool) :
    assess_ac423f2b220e_30 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在殿堂内设置开放式燃香点" = some true := by
  cases h : f "在殿堂内设置开放式燃香点" with
  | none => simp [assess_ac423f2b220e_30, h]
  | some v => cases v <;> simp [assess_ac423f2b220e_30, h, and_assoc]
example : assess_ac423f2b220e_30 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_ac423f2b220e_30 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_ac423f2b220e_30 true true false (fun _ => none) = none := by decide
example : assess_ac423f2b220e_30 true true true (fun _ => some true) = none := by decide
example : assess_ac423f2b220e_30 true false false (fun _ => some true) = none := by decide

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第十五条（节选）　必须统一指挥
明示必办分句的履行与缺失
-/
def assess_536d3066d874_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "统一指挥").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_536d3066d874_15 (s c e : Bool) (f : String → Option Bool) :
    assess_536d3066d874_15 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "统一指挥" = some true := by
  cases h : f "统一指挥" with
  | none => simp [assess_536d3066d874_15, h]
  | some v => cases v <;> simp [assess_536d3066d874_15, h, and_assoc]
example : assess_536d3066d874_15 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_536d3066d874_15 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_536d3066d874_15 true true false (fun _ => none) = none := by decide
example : assess_536d3066d874_15 true true true (fun _ => some true) = none := by decide
example : assess_536d3066d874_15 true false false (fun _ => some true) = none := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第二十六条（节选）　应当设置临时警示标志
明示应办分句的履行与缺失
-/
def assess_acc8978a5a84_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "设置临时警示标志").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_acc8978a5a84_26 (s c e : Bool) (f : String → Option Bool) :
    assess_acc8978a5a84_26 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "设置临时警示标志" = some true := by
  cases h : f "设置临时警示标志" with
  | none => simp [assess_acc8978a5a84_26, h]
  | some v => cases v <;> simp [assess_acc8978a5a84_26, h, and_assoc]
example : assess_acc8978a5a84_26 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_acc8978a5a84_26 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_acc8978a5a84_26 true true false (fun _ => none) = none := by decide
example : assess_acc8978a5a84_26 true true true (fun _ => some true) = none := by decide
example : assess_acc8978a5a84_26 true false false (fun _ => some true) = none := by decide

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第四十六条（节选）　可以在配偶户籍所在地安置
明示选择分句的行使与保留
-/
def assess_e28281b09d7b_46 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在配偶户籍所在地安置").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_e28281b09d7b_46 (s c e : Bool) (f : String → Option Bool) :
    assess_e28281b09d7b_46 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在配偶户籍所在地安置" = some true := by
  cases h : f "在配偶户籍所在地安置" with
  | none => simp [assess_e28281b09d7b_46, h]
  | some v => cases v <;> simp [assess_e28281b09d7b_46, h, and_assoc]
example : assess_e28281b09d7b_46 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_e28281b09d7b_46 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_e28281b09d7b_46 true true false (fun _ => none) = none := by decide
example : assess_e28281b09d7b_46 true true true (fun _ => some true) = none := by decide
example : assess_e28281b09d7b_46 true false false (fun _ => some true) = none := by decide

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第九条（节选）　可以建立保护区
明示选择分句的行使与保留
-/
def assess_8c2a5e439b99_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立保护区").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_8c2a5e439b99_9 (s c e : Bool) (f : String → Option Bool) :
    assess_8c2a5e439b99_9 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立保护区" = some true := by
  cases h : f "建立保护区" with
  | none => simp [assess_8c2a5e439b99_9, h]
  | some v => cases v <;> simp [assess_8c2a5e439b99_9, h, and_assoc]
example : assess_8c2a5e439b99_9 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_8c2a5e439b99_9 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_8c2a5e439b99_9 true true false (fun _ => none) = none := by decide
example : assess_8c2a5e439b99_9 true true true (fun _ => some true) = none := by decide
example : assess_8c2a5e439b99_9 true false false (fun _ => some true) = none := by decide

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第七条（节选）　鼓励测绘地理信息科学技术的创新和进步
明示鼓励分句的参与记录
-/
def assess_5ca802163610_7 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "测绘地理信息科学技术的创新和进步").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_5ca802163610_7 (s c e : Bool) (f : String → Option Bool) :
    assess_5ca802163610_7 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "测绘地理信息科学技术的创新和进步" = some true := by
  cases h : f "测绘地理信息科学技术的创新和进步" with
  | none => simp [assess_5ca802163610_7, h]
  | some v => cases v <;> simp [assess_5ca802163610_7, h, and_assoc]
example : assess_5ca802163610_7 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_5ca802163610_7 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_5ca802163610_7 true true false (fun _ => none) = none := by decide
example : assess_5ca802163610_7 true true true (fun _ => some true) = none := by decide
example : assess_5ca802163610_7 true false false (fun _ => some true) = none := by decide

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第二十一条（节选）　不得私藏、留用或者擅自处理
明示禁止分句的触发与排除
-/
def assess_2a297d8fe7c6_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "私藏、留用或者擅自处理").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_2a297d8fe7c6_21 (s c e : Bool) (f : String → Option Bool) :
    assess_2a297d8fe7c6_21 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "私藏、留用或者擅自处理" = some true := by
  cases h : f "私藏、留用或者擅自处理" with
  | none => simp [assess_2a297d8fe7c6_21, h]
  | some v => cases v <;> simp [assess_2a297d8fe7c6_21, h, and_assoc]
example : assess_2a297d8fe7c6_21 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_2a297d8fe7c6_21 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_2a297d8fe7c6_21 true true false (fun _ => none) = none := by decide
example : assess_2a297d8fe7c6_21 true true true (fun _ => some true) = none := by decide
example : assess_2a297d8fe7c6_21 true false false (fun _ => some true) = none := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第五十五条（节选）　有权进入有关单位和场所进行检查
明示权利分句的行使与保留
-/
def assess_ef8e53219b83_55 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "进入有关单位和场所进行检查").map fun occurred => if occurred then "已行使该权利" else "未行使该权利"
  else none
theorem rule_ef8e53219b83_55 (s c e : Bool) (f : String → Option Bool) :
    assess_ef8e53219b83_55 s c e f = some "已行使该权利" ↔
    s = true ∧ c = true ∧ e = false ∧ f "进入有关单位和场所进行检查" = some true := by
  cases h : f "进入有关单位和场所进行检查" with
  | none => simp [assess_ef8e53219b83_55, h]
  | some v => cases v <;> simp [assess_ef8e53219b83_55, h, and_assoc]
example : assess_ef8e53219b83_55 true true false (fun _ => some true) = some "已行使该权利" := by decide
example : assess_ef8e53219b83_55 true true false (fun _ => some false) = some "未行使该权利" := by decide
example : assess_ef8e53219b83_55 true true false (fun _ => none) = none := by decide
example : assess_ef8e53219b83_55 true true true (fun _ => some true) = none := by decide
example : assess_ef8e53219b83_55 true false false (fun _ => some true) = none := by decide

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第四十五条（节选）　应当在销售凭证中明确标识用途
明示应办分句的履行与缺失
-/
def assess_3eec6a90b5bc_45 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在销售凭证中明确标识用途").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_3eec6a90b5bc_45 (s c e : Bool) (f : String → Option Bool) :
    assess_3eec6a90b5bc_45 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在销售凭证中明确标识用途" = some true := by
  cases h : f "在销售凭证中明确标识用途" with
  | none => simp [assess_3eec6a90b5bc_45, h]
  | some v => cases v <;> simp [assess_3eec6a90b5bc_45, h, and_assoc]
example : assess_3eec6a90b5bc_45 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_3eec6a90b5bc_45 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_3eec6a90b5bc_45 true true false (fun _ => none) = none := by decide
example : assess_3eec6a90b5bc_45 true true true (fun _ => some true) = none := by decide
example : assess_3eec6a90b5bc_45 true false false (fun _ => some true) = none := by decide

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第三十七条（节选）　应当注重传承非物质文化遗产的工艺流程和核心技艺
明示应办分句的履行与缺失
-/
def assess_a7b32e078eb1_37 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "注重传承非物质文化遗产的工艺流程和核心技艺").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a7b32e078eb1_37 (s c e : Bool) (f : String → Option Bool) :
    assess_a7b32e078eb1_37 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "注重传承非物质文化遗产的工艺流程和核心技艺" = some true := by
  cases h : f "注重传承非物质文化遗产的工艺流程和核心技艺" with
  | none => simp [assess_a7b32e078eb1_37, h]
  | some v => cases v <;> simp [assess_a7b32e078eb1_37, h, and_assoc]
example : assess_a7b32e078eb1_37 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a7b32e078eb1_37 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a7b32e078eb1_37 true true false (fun _ => none) = none := by decide
example : assess_a7b32e078eb1_37 true true true (fun _ => some true) = none := by decide
example : assess_a7b32e078eb1_37 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
