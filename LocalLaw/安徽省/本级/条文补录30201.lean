import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第十四条（节选）　不得运入风景区
明示禁止分句的触发与排除
-/
def assess_e398a73395eb_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "运入风景区").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_e398a73395eb_14 (s c e : Bool) (f : String → Option Bool) :
    assess_e398a73395eb_14 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "运入风景区" = some true := by
  cases h : f "运入风景区" with
  | none => simp [assess_e398a73395eb_14, h]
  | some v => cases v <;> simp [assess_e398a73395eb_14, h, and_assoc]
example : assess_e398a73395eb_14 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_e398a73395eb_14 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_e398a73395eb_14 true true false (fun _ => none) = none := by decide
example : assess_e398a73395eb_14 true true true (fun _ => some true) = none := by decide
example : assess_e398a73395eb_14 true false false (fun _ => some true) = none := by decide

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第四十六条（节选）　鼓励多学科交叉融合、协同创新
明示鼓励分句的参与记录
-/
def assess_bf5cddcf6d71_46 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "多学科交叉融合、协同创新").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_bf5cddcf6d71_46 (s c e : Bool) (f : String → Option Bool) :
    assess_bf5cddcf6d71_46 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "多学科交叉融合、协同创新" = some true := by
  cases h : f "多学科交叉融合、协同创新" with
  | none => simp [assess_bf5cddcf6d71_46, h]
  | some v => cases v <;> simp [assess_bf5cddcf6d71_46, h, and_assoc]
example : assess_bf5cddcf6d71_46 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_bf5cddcf6d71_46 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_bf5cddcf6d71_46 true true false (fun _ => none) = none := by decide
example : assess_bf5cddcf6d71_46 true true true (fun _ => some true) = none := by decide
example : assess_bf5cddcf6d71_46 true false false (fun _ => some true) = none := by decide

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第十九条（节选）　可以采取询问、质询、组织特定问题的调查委员会等方式依法进行监督
明示选择分句的行使与保留
-/
def assess_696ac2433f5d_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "采取询问、质询、组织特定问题的调查委员会等方式依法进行监督").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_696ac2433f5d_19 (s c e : Bool) (f : String → Option Bool) :
    assess_696ac2433f5d_19 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "采取询问、质询、组织特定问题的调查委员会等方式依法进行监督" = some true := by
  cases h : f "采取询问、质询、组织特定问题的调查委员会等方式依法进行监督" with
  | none => simp [assess_696ac2433f5d_19, h]
  | some v => cases v <;> simp [assess_696ac2433f5d_19, h, and_assoc]
example : assess_696ac2433f5d_19 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_696ac2433f5d_19 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_696ac2433f5d_19 true true false (fun _ => none) = none := by decide
example : assess_696ac2433f5d_19 true true true (fun _ => some true) = none := by decide
example : assess_696ac2433f5d_19 true false false (fun _ => some true) = none := by decide

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第十一条（节选）　可以驾驶警用车辆、船艇等交通工具
明示选择分句的行使与保留
-/
def assess_ef64308d471f_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "驾驶警用车辆、船艇等交通工具").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_ef64308d471f_11 (s c e : Bool) (f : String → Option Bool) :
    assess_ef64308d471f_11 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "驾驶警用车辆、船艇等交通工具" = some true := by
  cases h : f "驾驶警用车辆、船艇等交通工具" with
  | none => simp [assess_ef64308d471f_11, h]
  | some v => cases v <;> simp [assess_ef64308d471f_11, h, and_assoc]
example : assess_ef64308d471f_11 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_ef64308d471f_11 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_ef64308d471f_11 true true false (fun _ => none) = none := by decide
example : assess_ef64308d471f_11 true true true (fun _ => some true) = none := by decide
example : assess_ef64308d471f_11 true false false (fun _ => some true) = none := by decide

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第二十条（节选）　禁止取用地下水
禁止性分句的行为核对
-/
def assess_49950c55d872_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "取用地下水").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_49950c55d872_20 (s c e : Bool) (f : String → Option Bool) :
    assess_49950c55d872_20 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "取用地下水" = some true := by
  cases h : f "取用地下水" with
  | none => simp [assess_49950c55d872_20, h]
  | some v => cases v <;> simp [assess_49950c55d872_20, h, and_assoc]
example : assess_49950c55d872_20 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_49950c55d872_20 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_49950c55d872_20 true true false (fun _ => none) = none := by decide
example : assess_49950c55d872_20 true true true (fun _ => some true) = none := by decide
example : assess_49950c55d872_20 true false false (fun _ => some true) = none := by decide

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第二十七条（节选）　不得将其混入城市生活废弃物或者任意堆放、倾倒、焚烧
明示禁止分句的触发与排除
-/
def assess_1c86b9f9bc44_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "将其混入城市生活废弃物或者任意堆放、倾倒、焚烧").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_1c86b9f9bc44_27 (s c e : Bool) (f : String → Option Bool) :
    assess_1c86b9f9bc44_27 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "将其混入城市生活废弃物或者任意堆放、倾倒、焚烧" = some true := by
  cases h : f "将其混入城市生活废弃物或者任意堆放、倾倒、焚烧" with
  | none => simp [assess_1c86b9f9bc44_27, h]
  | some v => cases v <;> simp [assess_1c86b9f9bc44_27, h, and_assoc]
example : assess_1c86b9f9bc44_27 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_1c86b9f9bc44_27 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_1c86b9f9bc44_27 true true false (fun _ => none) = none := by decide
example : assess_1c86b9f9bc44_27 true true true (fun _ => some true) = none := by decide
example : assess_1c86b9f9bc44_27 true false false (fun _ => some true) = none := by decide

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第十四条（节选）　应当立案查处
明示应办分句的履行与缺失
-/
def assess_3ba6a20c9171_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "立案查处").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_3ba6a20c9171_14 (s c e : Bool) (f : String → Option Bool) :
    assess_3ba6a20c9171_14 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "立案查处" = some true := by
  cases h : f "立案查处" with
  | none => simp [assess_3ba6a20c9171_14, h]
  | some v => cases v <;> simp [assess_3ba6a20c9171_14, h, and_assoc]
example : assess_3ba6a20c9171_14 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_3ba6a20c9171_14 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_3ba6a20c9171_14 true true false (fun _ => none) = none := by decide
example : assess_3ba6a20c9171_14 true true true (fun _ => some true) = none := by decide
example : assess_3ba6a20c9171_14 true false false (fun _ => some true) = none := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第四十六条（节选）　应当以出让等有偿使用方式取得
明示应办分句的履行与缺失
-/
def assess_9f8569187095_46 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "以出让等有偿使用方式取得").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_9f8569187095_46 (s c e : Bool) (f : String → Option Bool) :
    assess_9f8569187095_46 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "以出让等有偿使用方式取得" = some true := by
  cases h : f "以出让等有偿使用方式取得" with
  | none => simp [assess_9f8569187095_46, h]
  | some v => cases v <;> simp [assess_9f8569187095_46, h, and_assoc]
example : assess_9f8569187095_46 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_9f8569187095_46 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_9f8569187095_46 true true false (fun _ => none) = none := by decide
example : assess_9f8569187095_46 true true true (fun _ => some true) = none := by decide
example : assess_9f8569187095_46 true false false (fun _ => some true) = none := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第四十七条（节选）　应当以招标、拍卖、挂牌等竞争性方式确定土地使用权人
明示应办分句的履行与缺失
-/
def assess_9f8569187095_47 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "以招标、拍卖、挂牌等竞争性方式确定土地使用权人").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_9f8569187095_47 (s c e : Bool) (f : String → Option Bool) :
    assess_9f8569187095_47 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "以招标、拍卖、挂牌等竞争性方式确定土地使用权人" = some true := by
  cases h : f "以招标、拍卖、挂牌等竞争性方式确定土地使用权人" with
  | none => simp [assess_9f8569187095_47, h]
  | some v => cases v <;> simp [assess_9f8569187095_47, h, and_assoc]
example : assess_9f8569187095_47 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_9f8569187095_47 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_9f8569187095_47 true true false (fun _ => none) = none := by decide
example : assess_9f8569187095_47 true true true (fun _ => some true) = none := by decide
example : assess_9f8569187095_47 true false false (fun _ => some true) = none := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第四十八条（节选）　应当报有批准权的人民政府批准
明示应办分句的履行与缺失
-/
def assess_9f8569187095_48 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "报有批准权的人民政府批准").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_9f8569187095_48 (s c e : Bool) (f : String → Option Bool) :
    assess_9f8569187095_48 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "报有批准权的人民政府批准" = some true := by
  cases h : f "报有批准权的人民政府批准" with
  | none => simp [assess_9f8569187095_48, h]
  | some v => cases v <;> simp [assess_9f8569187095_48, h, and_assoc]
example : assess_9f8569187095_48 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_9f8569187095_48 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_9f8569187095_48 true true false (fun _ => none) = none := by decide
example : assess_9f8569187095_48 true true true (fun _ => some true) = none := by decide
example : assess_9f8569187095_48 true false false (fun _ => some true) = none := by decide

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第十三条（节选）　水产原种和良种场应当发挥技术、设备等优势
明示应办分句的履行与缺失
-/
def assess_8d566647e2ed_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "发挥技术、设备等优势").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_8d566647e2ed_13 (s c e : Bool) (f : String → Option Bool) :
    assess_8d566647e2ed_13 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "发挥技术、设备等优势" = some true := by
  cases h : f "发挥技术、设备等优势" with
  | none => simp [assess_8d566647e2ed_13, h]
  | some v => cases v <;> simp [assess_8d566647e2ed_13, h, and_assoc]
example : assess_8d566647e2ed_13 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_8d566647e2ed_13 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_8d566647e2ed_13 true true false (fun _ => none) = none := by decide
example : assess_8d566647e2ed_13 true true true (fun _ => some true) = none := by decide
example : assess_8d566647e2ed_13 true false false (fun _ => some true) = none := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第二十一条（节选）　不得拒绝实施、中断运行、擅自修改或者变更
明示禁止分句的触发与排除
-/
def assess_fe34fe33036a_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "拒绝实施、中断运行、擅自修改或者变更").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_fe34fe33036a_21 (s c e : Bool) (f : String → Option Bool) :
    assess_fe34fe33036a_21 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "拒绝实施、中断运行、擅自修改或者变更" = some true := by
  cases h : f "拒绝实施、中断运行、擅自修改或者变更" with
  | none => simp [assess_fe34fe33036a_21, h]
  | some v => cases v <;> simp [assess_fe34fe33036a_21, h, and_assoc]
example : assess_fe34fe33036a_21 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_fe34fe33036a_21 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_fe34fe33036a_21 true true false (fun _ => none) = none := by decide
example : assess_fe34fe33036a_21 true true true (fun _ => some true) = none := by decide
example : assess_fe34fe33036a_21 true false false (fun _ => some true) = none := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第三十三条（节选）　有权拒绝缴纳任何单位非法向其收取的费用
明示权利分句的行使与保留
-/
def assess_fe34fe33036a_33 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "拒绝缴纳任何单位非法向其收取的费用").map fun occurred => if occurred then "已行使该权利" else "未行使该权利"
  else none
theorem rule_fe34fe33036a_33 (s c e : Bool) (f : String → Option Bool) :
    assess_fe34fe33036a_33 s c e f = some "已行使该权利" ↔
    s = true ∧ c = true ∧ e = false ∧ f "拒绝缴纳任何单位非法向其收取的费用" = some true := by
  cases h : f "拒绝缴纳任何单位非法向其收取的费用" with
  | none => simp [assess_fe34fe33036a_33, h]
  | some v => cases v <;> simp [assess_fe34fe33036a_33, h, and_assoc]
example : assess_fe34fe33036a_33 true true false (fun _ => some true) = some "已行使该权利" := by decide
example : assess_fe34fe33036a_33 true true false (fun _ => some false) = some "未行使该权利" := by decide
example : assess_fe34fe33036a_33 true true false (fun _ => none) = none := by decide
example : assess_fe34fe33036a_33 true true true (fun _ => some true) = none := by decide
example : assess_fe34fe33036a_33 true false false (fun _ => some true) = none := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第六条（节选）　应当明确管理人员
明示应办分句的履行与缺失
-/
def assess_679c8df46a00_6 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "明确管理人员").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_679c8df46a00_6 (s c e : Bool) (f : String → Option Bool) :
    assess_679c8df46a00_6 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "明确管理人员" = some true := by
  cases h : f "明确管理人员" with
  | none => simp [assess_679c8df46a00_6, h]
  | some v => cases v <;> simp [assess_679c8df46a00_6, h, and_assoc]
example : assess_679c8df46a00_6 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_679c8df46a00_6 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_679c8df46a00_6 true true false (fun _ => none) = none := by decide
example : assess_679c8df46a00_6 true true true (fun _ => some true) = none := by decide
example : assess_679c8df46a00_6 true false false (fun _ => some true) = none := by decide

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第二十条（节选）　不得随意倾倒、堆放
明示禁止分句的触发与排除
-/
def assess_e5f7a5454c9e_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "随意倾倒、堆放").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_e5f7a5454c9e_20 (s c e : Bool) (f : String → Option Bool) :
    assess_e5f7a5454c9e_20 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "随意倾倒、堆放" = some true := by
  cases h : f "随意倾倒、堆放" with
  | none => simp [assess_e5f7a5454c9e_20, h]
  | some v => cases v <;> simp [assess_e5f7a5454c9e_20, h, and_assoc]
example : assess_e5f7a5454c9e_20 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_e5f7a5454c9e_20 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_e5f7a5454c9e_20 true true false (fun _ => none) = none := by decide
example : assess_e5f7a5454c9e_20 true true true (fun _ => some true) = none := by decide
example : assess_e5f7a5454c9e_20 true false false (fun _ => some true) = none := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第九十二条（节选）　应当向全体业主开放
明示应办分句的履行与缺失
-/
def assess_4e5abe519af4_92 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向全体业主开放").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_4e5abe519af4_92 (s c e : Bool) (f : String → Option Bool) :
    assess_4e5abe519af4_92 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向全体业主开放" = some true := by
  cases h : f "向全体业主开放" with
  | none => simp [assess_4e5abe519af4_92, h]
  | some v => cases v <;> simp [assess_4e5abe519af4_92, h, and_assoc]
example : assess_4e5abe519af4_92 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_4e5abe519af4_92 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_4e5abe519af4_92 true true false (fun _ => none) = none := by decide
example : assess_4e5abe519af4_92 true true true (fun _ => some true) = none := by decide
example : assess_4e5abe519af4_92 true false false (fun _ => some true) = none := by decide

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第二十四条（节选）　应当避免或者减少对经营者正常经营活动的影响
明示应办分句的履行与缺失
-/
def assess_87282fd196db_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "避免或者减少对经营者正常经营活动的影响").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_87282fd196db_24 (s c e : Bool) (f : String → Option Bool) :
    assess_87282fd196db_24 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "避免或者减少对经营者正常经营活动的影响" = some true := by
  cases h : f "避免或者减少对经营者正常经营活动的影响" with
  | none => simp [assess_87282fd196db_24, h]
  | some v => cases v <;> simp [assess_87282fd196db_24, h, and_assoc]
example : assess_87282fd196db_24 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_87282fd196db_24 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_87282fd196db_24 true true false (fun _ => none) = none := by decide
example : assess_87282fd196db_24 true true true (fun _ => some true) = none := by decide
example : assess_87282fd196db_24 true false false (fun _ => some true) = none := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第四十条（节选）　禁止无证经营的车辆进站从事经营活动
禁止性分句的行为核对
-/
def assess_36842c2a0965_40 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "无证经营的车辆进站从事经营活动").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_36842c2a0965_40 (s c e : Bool) (f : String → Option Bool) :
    assess_36842c2a0965_40 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "无证经营的车辆进站从事经营活动" = some true := by
  cases h : f "无证经营的车辆进站从事经营活动" with
  | none => simp [assess_36842c2a0965_40, h]
  | some v => cases v <;> simp [assess_36842c2a0965_40, h, and_assoc]
example : assess_36842c2a0965_40 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_36842c2a0965_40 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_36842c2a0965_40 true true false (fun _ => none) = none := by decide
example : assess_36842c2a0965_40 true true true (fun _ => some true) = none := by decide
example : assess_36842c2a0965_40 true false false (fun _ => some true) = none := by decide

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第十七条（节选）　禁止松科植物及其制品进入风景名胜区
禁止性分句的行为核对
-/
def assess_f60178427837_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "松科植物及其制品进入风景名胜区").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_f60178427837_17 (s c e : Bool) (f : String → Option Bool) :
    assess_f60178427837_17 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "松科植物及其制品进入风景名胜区" = some true := by
  cases h : f "松科植物及其制品进入风景名胜区" with
  | none => simp [assess_f60178427837_17, h]
  | some v => cases v <;> simp [assess_f60178427837_17, h, and_assoc]
example : assess_f60178427837_17 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_f60178427837_17 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_f60178427837_17 true true false (fun _ => none) = none := by decide
example : assess_f60178427837_17 true true true (fun _ => some true) = none := by decide
example : assess_f60178427837_17 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
