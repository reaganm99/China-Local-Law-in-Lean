import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第十九条（节选）　鼓励基础研究、应用基础研究、科技成果转化等科技创新活动
明示鼓励分句的参与记录
-/
def assess_58ca21d3338a_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "基础研究、应用基础研究、科技成果转化等科技创新活动").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_58ca21d3338a_19 (s c e : Bool) (f : String → Option Bool) :
    assess_58ca21d3338a_19 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "基础研究、应用基础研究、科技成果转化等科技创新活动" = some true := by
  cases h : f "基础研究、应用基础研究、科技成果转化等科技创新活动" with
  | none => simp [assess_58ca21d3338a_19, h]
  | some v => cases v <;> simp [assess_58ca21d3338a_19, h, and_assoc]
example : assess_58ca21d3338a_19 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_58ca21d3338a_19 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_58ca21d3338a_19 true true false (fun _ => none) = none := by decide
example : assess_58ca21d3338a_19 true true true (fun _ => some true) = none := by decide
example : assess_58ca21d3338a_19 true false false (fun _ => some true) = none := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第二十一条（节选）　应当认定为饮酒或者醉酒后驾驶
明示应办分句的履行与缺失
-/
def assess_89eb25c392be_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "认定为饮酒或者醉酒后驾驶").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_89eb25c392be_21 (s c e : Bool) (f : String → Option Bool) :
    assess_89eb25c392be_21 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "认定为饮酒或者醉酒后驾驶" = some true := by
  cases h : f "认定为饮酒或者醉酒后驾驶" with
  | none => simp [assess_89eb25c392be_21, h]
  | some v => cases v <;> simp [assess_89eb25c392be_21, h, and_assoc]
example : assess_89eb25c392be_21 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_89eb25c392be_21 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_89eb25c392be_21 true true false (fun _ => none) = none := by decide
example : assess_89eb25c392be_21 true true true (fun _ => some true) = none := by decide
example : assess_89eb25c392be_21 true false false (fun _ => some true) = none := by decide

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第十六条（节选）　可以在附近设置有明显标志的临时警戒线
明示选择分句的行使与保留
-/
def assess_0e2e798f30d7_16 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在附近设置有明显标志的临时警戒线").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_0e2e798f30d7_16 (s c e : Bool) (f : String → Option Bool) :
    assess_0e2e798f30d7_16 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在附近设置有明显标志的临时警戒线" = some true := by
  cases h : f "在附近设置有明显标志的临时警戒线" with
  | none => simp [assess_0e2e798f30d7_16, h]
  | some v => cases v <;> simp [assess_0e2e798f30d7_16, h, and_assoc]
example : assess_0e2e798f30d7_16 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_0e2e798f30d7_16 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_0e2e798f30d7_16 true true false (fun _ => none) = none := by decide
example : assess_0e2e798f30d7_16 true true true (fun _ => some true) = none := by decide
example : assess_0e2e798f30d7_16 true false false (fun _ => some true) = none := by decide

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第六十七条（节选）　可以决定暂不付表决
明示选择分句的行使与保留
-/
def assess_1760ab9b4aa8_67 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "决定暂不付表决").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_1760ab9b4aa8_67 (s c e : Bool) (f : String → Option Bool) :
    assess_1760ab9b4aa8_67 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "决定暂不付表决" = some true := by
  cases h : f "决定暂不付表决" with
  | none => simp [assess_1760ab9b4aa8_67, h]
  | some v => cases v <;> simp [assess_1760ab9b4aa8_67, h, and_assoc]
example : assess_1760ab9b4aa8_67 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_1760ab9b4aa8_67 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_1760ab9b4aa8_67 true true false (fun _ => none) = none := by decide
example : assess_1760ab9b4aa8_67 true true true (fun _ => some true) = none := by decide
example : assess_1760ab9b4aa8_67 true false false (fun _ => some true) = none := by decide

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第五十八条（节选）　应当限期整改
明示应办分句的履行与缺失
-/
def assess_09cb5b8524e2_58 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "限期整改").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_09cb5b8524e2_58 (s c e : Bool) (f : String → Option Bool) :
    assess_09cb5b8524e2_58 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "限期整改" = some true := by
  cases h : f "限期整改" with
  | none => simp [assess_09cb5b8524e2_58, h]
  | some v => cases v <;> simp [assess_09cb5b8524e2_58, h, and_assoc]
example : assess_09cb5b8524e2_58 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_09cb5b8524e2_58 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_09cb5b8524e2_58 true true false (fun _ => none) = none := by decide
example : assess_09cb5b8524e2_58 true true true (fun _ => some true) = none := by decide
example : assess_09cb5b8524e2_58 true false false (fun _ => some true) = none := by decide

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第三十五条（节选）　不得擅自倾倒
明示禁止分句的触发与排除
-/
def assess_4c3f3d7c25e8_35 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "擅自倾倒").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_4c3f3d7c25e8_35 (s c e : Bool) (f : String → Option Bool) :
    assess_4c3f3d7c25e8_35 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "擅自倾倒" = some true := by
  cases h : f "擅自倾倒" with
  | none => simp [assess_4c3f3d7c25e8_35, h]
  | some v => cases v <;> simp [assess_4c3f3d7c25e8_35, h, and_assoc]
example : assess_4c3f3d7c25e8_35 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_4c3f3d7c25e8_35 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_4c3f3d7c25e8_35 true true false (fun _ => none) = none := by decide
example : assess_4c3f3d7c25e8_35 true true true (fun _ => some true) = none := by decide
example : assess_4c3f3d7c25e8_35 true false false (fun _ => some true) = none := by decide

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第六十二条（节选）　鼓励数据保护关键技术和安全监管技术创新研究
明示鼓励分句的参与记录
-/
def assess_183c35c39f87_62 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "数据保护关键技术和安全监管技术创新研究").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_183c35c39f87_62 (s c e : Bool) (f : String → Option Bool) :
    assess_183c35c39f87_62 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "数据保护关键技术和安全监管技术创新研究" = some true := by
  cases h : f "数据保护关键技术和安全监管技术创新研究" with
  | none => simp [assess_183c35c39f87_62, h]
  | some v => cases v <;> simp [assess_183c35c39f87_62, h, and_assoc]
example : assess_183c35c39f87_62 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_183c35c39f87_62 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_183c35c39f87_62 true true false (fun _ => none) = none := by decide
example : assess_183c35c39f87_62 true true true (fun _ => some true) = none := by decide
example : assess_183c35c39f87_62 true false false (fun _ => some true) = none := by decide

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第二十条（节选）　应当符合质量、卫生、节水、安全等相关标准
明示应办分句的履行与缺失
-/
def assess_1bf635de57c3_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合质量、卫生、节水、安全等相关标准").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_1bf635de57c3_20 (s c e : Bool) (f : String → Option Bool) :
    assess_1bf635de57c3_20 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合质量、卫生、节水、安全等相关标准" = some true := by
  cases h : f "符合质量、卫生、节水、安全等相关标准" with
  | none => simp [assess_1bf635de57c3_20, h]
  | some v => cases v <;> simp [assess_1bf635de57c3_20, h, and_assoc]
example : assess_1bf635de57c3_20 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_1bf635de57c3_20 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_1bf635de57c3_20 true true false (fun _ => none) = none := by decide
example : assess_1bf635de57c3_20 true true true (fun _ => some true) = none := by decide
example : assess_1bf635de57c3_20 true false false (fun _ => some true) = none := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第二十条（节选）　应当立即采取封锁、消灭措施
明示应办分句的履行与缺失
-/
def assess_e3255757ff90_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "立即采取封锁、消灭措施").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_e3255757ff90_20 (s c e : Bool) (f : String → Option Bool) :
    assess_e3255757ff90_20 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "立即采取封锁、消灭措施" = some true := by
  cases h : f "立即采取封锁、消灭措施" with
  | none => simp [assess_e3255757ff90_20, h]
  | some v => cases v <;> simp [assess_e3255757ff90_20, h, and_assoc]
example : assess_e3255757ff90_20 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_e3255757ff90_20 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_e3255757ff90_20 true true false (fun _ => none) = none := by decide
example : assess_e3255757ff90_20 true true true (fun _ => some true) = none := by decide
example : assess_e3255757ff90_20 true false false (fun _ => some true) = none := by decide

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第二十条（节选）　应当依法落实维护国家安全责任
明示应办分句的履行与缺失
-/
def assess_728a3ac85c09_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法落实维护国家安全责任").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_728a3ac85c09_20 (s c e : Bool) (f : String → Option Bool) :
    assess_728a3ac85c09_20 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法落实维护国家安全责任" = some true := by
  cases h : f "依法落实维护国家安全责任" with
  | none => simp [assess_728a3ac85c09_20, h]
  | some v => cases v <;> simp [assess_728a3ac85c09_20, h, and_assoc]
example : assess_728a3ac85c09_20 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_728a3ac85c09_20 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_728a3ac85c09_20 true true false (fun _ => none) = none := by decide
example : assess_728a3ac85c09_20 true true true (fun _ => some true) = none := by decide
example : assess_728a3ac85c09_20 true false false (fun _ => some true) = none := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第二十六条（节选）　应当进行分类收集和贮存
明示应办分句的履行与缺失
-/
def assess_a693e8884dc3_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "进行分类收集和贮存").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a693e8884dc3_26 (s c e : Bool) (f : String → Option Bool) :
    assess_a693e8884dc3_26 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "进行分类收集和贮存" = some true := by
  cases h : f "进行分类收集和贮存" with
  | none => simp [assess_a693e8884dc3_26, h]
  | some v => cases v <;> simp [assess_a693e8884dc3_26, h, and_assoc]
example : assess_a693e8884dc3_26 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a693e8884dc3_26 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a693e8884dc3_26 true true false (fun _ => none) = none := by decide
example : assess_a693e8884dc3_26 true true true (fun _ => some true) = none := by decide
example : assess_a693e8884dc3_26 true false false (fun _ => some true) = none := by decide

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第二十三条（节选）　三江新区应当围绕主导产业搭建校企协同合作平台
明示应办分句的履行与缺失
-/
def assess_0f9fd624a703_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "围绕主导产业搭建校企协同合作平台").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0f9fd624a703_23 (s c e : Bool) (f : String → Option Bool) :
    assess_0f9fd624a703_23 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "围绕主导产业搭建校企协同合作平台" = some true := by
  cases h : f "围绕主导产业搭建校企协同合作平台" with
  | none => simp [assess_0f9fd624a703_23, h]
  | some v => cases v <;> simp [assess_0f9fd624a703_23, h, and_assoc]
example : assess_0f9fd624a703_23 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0f9fd624a703_23 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0f9fd624a703_23 true true false (fun _ => none) = none := by decide
example : assess_0f9fd624a703_23 true true true (fun _ => some true) = none := by decide
example : assess_0f9fd624a703_23 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
