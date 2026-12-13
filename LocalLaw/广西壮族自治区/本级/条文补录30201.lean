import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第二十九条（节选）　鼓励企业升级加工贸易产业装备
明示鼓励分句的参与记录
-/
def assess_c0adb6b0108b_29 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "企业升级加工贸易产业装备").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_c0adb6b0108b_29 (s c e : Bool) (f : String → Option Bool) :
    assess_c0adb6b0108b_29 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "企业升级加工贸易产业装备" = some true := by
  cases h : f "企业升级加工贸易产业装备" with
  | none => simp [assess_c0adb6b0108b_29, h]
  | some v => cases v <;> simp [assess_c0adb6b0108b_29, h, and_assoc]
example : assess_c0adb6b0108b_29 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_c0adb6b0108b_29 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_c0adb6b0108b_29 true true false (fun _ => none) = none := by decide
example : assess_c0adb6b0108b_29 true true true (fun _ => some true) = none := by decide
example : assess_c0adb6b0108b_29 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第三条（节选）　优化营商环境应当遵循市场化、法治化、国际化原则
明示应办分句的履行与缺失
-/
def assess_07de1756cc35_3 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "遵循市场化、法治化、国际化原则").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_07de1756cc35_3 (s c e : Bool) (f : String → Option Bool) :
    assess_07de1756cc35_3 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "遵循市场化、法治化、国际化原则" = some true := by
  cases h : f "遵循市场化、法治化、国际化原则" with
  | none => simp [assess_07de1756cc35_3, h]
  | some v => cases v <;> simp [assess_07de1756cc35_3, h, and_assoc]
example : assess_07de1756cc35_3 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_07de1756cc35_3 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_07de1756cc35_3 true true false (fun _ => none) = none := by decide
example : assess_07de1756cc35_3 true true true (fun _ => some true) = none := by decide
example : assess_07de1756cc35_3 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第九条（节选）　不得单独执法或者以个人名义执法
明示禁止分句的触发与排除
-/
def assess_0725ff15442c_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "单独执法或者以个人名义执法").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_0725ff15442c_9 (s c e : Bool) (f : String → Option Bool) :
    assess_0725ff15442c_9 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "单独执法或者以个人名义执法" = some true := by
  cases h : f "单独执法或者以个人名义执法" with
  | none => simp [assess_0725ff15442c_9, h]
  | some v => cases v <;> simp [assess_0725ff15442c_9, h, and_assoc]
example : assess_0725ff15442c_9 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_0725ff15442c_9 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_0725ff15442c_9 true true false (fun _ => none) = none := by decide
example : assess_0725ff15442c_9 true true true (fun _ => some true) = none := by decide
example : assess_0725ff15442c_9 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第三十一条（节选）　不得瞒报、漏报或者拖延不报
明示禁止分句的触发与排除
-/
def assess_0725ff15442c_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "瞒报、漏报或者拖延不报").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_0725ff15442c_31 (s c e : Bool) (f : String → Option Bool) :
    assess_0725ff15442c_31 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "瞒报、漏报或者拖延不报" = some true := by
  cases h : f "瞒报、漏报或者拖延不报" with
  | none => simp [assess_0725ff15442c_31, h]
  | some v => cases v <;> simp [assess_0725ff15442c_31, h, and_assoc]
example : assess_0725ff15442c_31 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_0725ff15442c_31 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_0725ff15442c_31 true true false (fun _ => none) = none := by decide
example : assess_0725ff15442c_31 true true true (fun _ => some true) = none := by decide
example : assess_0725ff15442c_31 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第十条（节选）　鼓励社会投资、捐资
明示鼓励分句的参与记录
-/
def assess_a762b80d8c52_10 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "社会投资、捐资").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_a762b80d8c52_10 (s c e : Bool) (f : String → Option Bool) :
    assess_a762b80d8c52_10 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "社会投资、捐资" = some true := by
  cases h : f "社会投资、捐资" with
  | none => simp [assess_a762b80d8c52_10, h]
  | some v => cases v <;> simp [assess_a762b80d8c52_10, h, and_assoc]
example : assess_a762b80d8c52_10 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_a762b80d8c52_10 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_a762b80d8c52_10 true true false (fun _ => none) = none := by decide
example : assess_a762b80d8c52_10 true true true (fun _ => some true) = none := by decide
example : assess_a762b80d8c52_10 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第十八条（节选）　鼓励用人单位将反家庭暴力纳入员工管理行为规范
明示鼓励分句的参与记录
-/
def assess_4857007dc93b_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "用人单位将反家庭暴力纳入员工管理行为规范").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_4857007dc93b_18 (s c e : Bool) (f : String → Option Bool) :
    assess_4857007dc93b_18 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "用人单位将反家庭暴力纳入员工管理行为规范" = some true := by
  cases h : f "用人单位将反家庭暴力纳入员工管理行为规范" with
  | none => simp [assess_4857007dc93b_18, h]
  | some v => cases v <;> simp [assess_4857007dc93b_18, h, and_assoc]
example : assess_4857007dc93b_18 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_4857007dc93b_18 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_4857007dc93b_18 true true false (fun _ => none) = none := by decide
example : assess_4857007dc93b_18 true true true (fun _ => some true) = none := by decide
example : assess_4857007dc93b_18 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第十八条（节选）　应当向人大常委会作出书面说明
明示应办分句的履行与缺失
-/
def assess_4bcaa70420bf_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向人大常委会作出书面说明").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_4bcaa70420bf_18 (s c e : Bool) (f : String → Option Bool) :
    assess_4bcaa70420bf_18 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向人大常委会作出书面说明" = some true := by
  cases h : f "向人大常委会作出书面说明" with
  | none => simp [assess_4bcaa70420bf_18, h]
  | some v => cases v <;> simp [assess_4bcaa70420bf_18, h, and_assoc]
example : assess_4bcaa70420bf_18 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_4bcaa70420bf_18 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_4bcaa70420bf_18 true true false (fun _ => none) = none := by decide
example : assess_4bcaa70420bf_18 true true true (fun _ => some true) = none := by decide
example : assess_4bcaa70420bf_18 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第四条（节选）　可以只参加县、自治县、不设区的市、市辖区人民代表大会代表的选举
明示选择分句的行使与保留
-/
def assess_d618a471594d_4 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "只参加县、自治县、不设区的市、市辖区人民代表大会代表的选举").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_d618a471594d_4 (s c e : Bool) (f : String → Option Bool) :
    assess_d618a471594d_4 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "只参加县、自治县、不设区的市、市辖区人民代表大会代表的选举" = some true := by
  cases h : f "只参加县、自治县、不设区的市、市辖区人民代表大会代表的选举" with
  | none => simp [assess_d618a471594d_4, h]
  | some v => cases v <;> simp [assess_d618a471594d_4, h, and_assoc]
example : assess_d618a471594d_4 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_d618a471594d_4 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_d618a471594d_4 true true false (fun _ => none) = none := by decide
example : assess_d618a471594d_4 true true true (fun _ => some true) = none := by decide
example : assess_d618a471594d_4 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第三十二条（节选）　应当予以劝阻、调解
明示应办分句的履行与缺失
-/
def assess_33663d30cb0a_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "予以劝阻、调解").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_33663d30cb0a_32 (s c e : Bool) (f : String → Option Bool) :
    assess_33663d30cb0a_32 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "予以劝阻、调解" = some true := by
  cases h : f "予以劝阻、调解" with
  | none => simp [assess_33663d30cb0a_32, h]
  | some v => cases v <;> simp [assess_33663d30cb0a_32, h, and_assoc]
example : assess_33663d30cb0a_32 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_33663d30cb0a_32 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_33663d30cb0a_32 true true false (fun _ => none) = none := by decide
example : assess_33663d30cb0a_32 true true true (fun _ => some true) = none := by decide
example : assess_33663d30cb0a_32 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第二十七条（节选）　不得招录、聘用为国有企业和事业单位工作人员
明示禁止分句的触发与排除
-/
def assess_e77a4d17dba5_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "招录、聘用为国有企业和事业单位工作人员").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_e77a4d17dba5_27 (s c e : Bool) (f : String → Option Bool) :
    assess_e77a4d17dba5_27 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "招录、聘用为国有企业和事业单位工作人员" = some true := by
  cases h : f "招录、聘用为国有企业和事业单位工作人员" with
  | none => simp [assess_e77a4d17dba5_27, h]
  | some v => cases v <;> simp [assess_e77a4d17dba5_27, h, and_assoc]
example : assess_e77a4d17dba5_27 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_e77a4d17dba5_27 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_e77a4d17dba5_27 true true false (fun _ => none) = none := by decide
example : assess_e77a4d17dba5_27 true true true (fun _ => some true) = none := by decide
example : assess_e77a4d17dba5_27 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第二十三条（节选）　不得利用工作之便谋取私利、索取财物或者刁难死者家属
明示禁止分句的触发与排除
-/
def assess_357a4e09601b_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "利用工作之便谋取私利、索取财物或者刁难死者家属").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_357a4e09601b_23 (s c e : Bool) (f : String → Option Bool) :
    assess_357a4e09601b_23 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "利用工作之便谋取私利、索取财物或者刁难死者家属" = some true := by
  cases h : f "利用工作之便谋取私利、索取财物或者刁难死者家属" with
  | none => simp [assess_357a4e09601b_23, h]
  | some v => cases v <;> simp [assess_357a4e09601b_23, h, and_assoc]
example : assess_357a4e09601b_23 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_357a4e09601b_23 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_357a4e09601b_23 true true false (fun _ => none) = none := by decide
example : assess_357a4e09601b_23 true true true (fun _ => some true) = none := by decide
example : assess_357a4e09601b_23 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第二十九条（节选）　不得直接向外排放或者排入城镇污水收集管网
明示禁止分句的触发与排除
-/
def assess_3d2ad24e5d8b_29 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "直接向外排放或者排入城镇污水收集管网").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_3d2ad24e5d8b_29 (s c e : Bool) (f : String → Option Bool) :
    assess_3d2ad24e5d8b_29 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "直接向外排放或者排入城镇污水收集管网" = some true := by
  cases h : f "直接向外排放或者排入城镇污水收集管网" with
  | none => simp [assess_3d2ad24e5d8b_29, h]
  | some v => cases v <;> simp [assess_3d2ad24e5d8b_29, h, and_assoc]
example : assess_3d2ad24e5d8b_29 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_3d2ad24e5d8b_29 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_3d2ad24e5d8b_29 true true false (fun _ => none) = none := by decide
example : assess_3d2ad24e5d8b_29 true true true (fun _ => some true) = none := by decide
example : assess_3d2ad24e5d8b_29 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第九条（节选）　禁止规划设置水能资源开发利用项目
禁止性分句的行为核对
-/
def assess_dcc5af0d7460_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "规划设置水能资源开发利用项目").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_dcc5af0d7460_9 (s c e : Bool) (f : String → Option Bool) :
    assess_dcc5af0d7460_9 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "规划设置水能资源开发利用项目" = some true := by
  cases h : f "规划设置水能资源开发利用项目" with
  | none => simp [assess_dcc5af0d7460_9, h]
  | some v => cases v <;> simp [assess_dcc5af0d7460_9, h, and_assoc]
example : assess_dcc5af0d7460_9 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_dcc5af0d7460_9 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_dcc5af0d7460_9 true true false (fun _ => none) = none := by decide
example : assess_dcc5af0d7460_9 true true true (fun _ => some true) = none := by decide
example : assess_dcc5af0d7460_9 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第二十八条（节选）　不得以任何方式故意传播艾滋病
明示禁止分句的触发与排除
-/
def assess_6bd0c9510954_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "以任何方式故意传播艾滋病").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_6bd0c9510954_28 (s c e : Bool) (f : String → Option Bool) :
    assess_6bd0c9510954_28 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "以任何方式故意传播艾滋病" = some true := by
  cases h : f "以任何方式故意传播艾滋病" with
  | none => simp [assess_6bd0c9510954_28, h]
  | some v => cases v <;> simp [assess_6bd0c9510954_28, h, and_assoc]
example : assess_6bd0c9510954_28 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_6bd0c9510954_28 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_6bd0c9510954_28 true true false (fun _ => none) = none := by decide
example : assess_6bd0c9510954_28 true true true (fun _ => some true) = none := by decide
example : assess_6bd0c9510954_28 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第十三条（节选）　应当立即派员进行现场调查和处理
明示应办分句的履行与缺失
-/
def assess_bb4dc76cee02_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "立即派员进行现场调查和处理").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_bb4dc76cee02_13 (s c e : Bool) (f : String → Option Bool) :
    assess_bb4dc76cee02_13 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "立即派员进行现场调查和处理" = some true := by
  cases h : f "立即派员进行现场调查和处理" with
  | none => simp [assess_bb4dc76cee02_13, h]
  | some v => cases v <;> simp [assess_bb4dc76cee02_13, h, and_assoc]
example : assess_bb4dc76cee02_13 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_bb4dc76cee02_13 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_bb4dc76cee02_13 true true false (fun _ => none) = none := by decide
example : assess_bb4dc76cee02_13 true true true (fun _ => some true) = none := by decide
example : assess_bb4dc76cee02_13 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第十五条（节选）　应当在实施活动前向当地移民管理机构、公安机关报告
明示应办分句的履行与缺失
-/
def assess_a3235f4120e7_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在实施活动前向当地移民管理机构、公安机关报告").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a3235f4120e7_15 (s c e : Bool) (f : String → Option Bool) :
    assess_a3235f4120e7_15 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在实施活动前向当地移民管理机构、公安机关报告" = some true := by
  cases h : f "在实施活动前向当地移民管理机构、公安机关报告" with
  | none => simp [assess_a3235f4120e7_15, h]
  | some v => cases v <;> simp [assess_a3235f4120e7_15, h, and_assoc]
example : assess_a3235f4120e7_15 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a3235f4120e7_15 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a3235f4120e7_15 true true false (fun _ => none) = none := by decide
example : assess_a3235f4120e7_15 true true true (fun _ => some true) = none := by decide
example : assess_a3235f4120e7_15 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第十条（节选）　鼓励单位和个人在公安机关交通管理部门的统一组织下提供志愿服务
明示鼓励分句的参与记录
-/
def assess_2ae4e0e4396f_10 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "单位和个人在公安机关交通管理部门的统一组织下提供志愿服务").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_2ae4e0e4396f_10 (s c e : Bool) (f : String → Option Bool) :
    assess_2ae4e0e4396f_10 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "单位和个人在公安机关交通管理部门的统一组织下提供志愿服务" = some true := by
  cases h : f "单位和个人在公安机关交通管理部门的统一组织下提供志愿服务" with
  | none => simp [assess_2ae4e0e4396f_10, h]
  | some v => cases v <;> simp [assess_2ae4e0e4396f_10, h, and_assoc]
example : assess_2ae4e0e4396f_10 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_2ae4e0e4396f_10 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_2ae4e0e4396f_10 true true false (fun _ => none) = none := by decide
example : assess_2ae4e0e4396f_10 true true true (fun _ => some true) = none := by decide
example : assess_2ae4e0e4396f_10 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第七十八条（节选）　不得进行处罚
明示禁止分句的触发与排除
-/
def assess_2ae4e0e4396f_78 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "进行处罚").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_2ae4e0e4396f_78 (s c e : Bool) (f : String → Option Bool) :
    assess_2ae4e0e4396f_78 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "进行处罚" = some true := by
  cases h : f "进行处罚" with
  | none => simp [assess_2ae4e0e4396f_78, h]
  | some v => cases v <;> simp [assess_2ae4e0e4396f_78, h, and_assoc]
example : assess_2ae4e0e4396f_78 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_2ae4e0e4396f_78 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_2ae4e0e4396f_78 true true false (fun _ => none) = none := by decide
example : assess_2ae4e0e4396f_78 true true true (fun _ => some true) = none := by decide
example : assess_2ae4e0e4396f_78 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第十八条（节选）　鼓励道路运输经营者采用现代科学技术手段
明示鼓励分句的参与记录
-/
def assess_80f6237fcd7d_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "道路运输经营者采用现代科学技术手段").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_80f6237fcd7d_18 (s c e : Bool) (f : String → Option Bool) :
    assess_80f6237fcd7d_18 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "道路运输经营者采用现代科学技术手段" = some true := by
  cases h : f "道路运输经营者采用现代科学技术手段" with
  | none => simp [assess_80f6237fcd7d_18, h]
  | some v => cases v <;> simp [assess_80f6237fcd7d_18, h, and_assoc]
example : assess_80f6237fcd7d_18 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_80f6237fcd7d_18 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_80f6237fcd7d_18 true true false (fun _ => none) = none := by decide
example : assess_80f6237fcd7d_18 true true true (fun _ => some true) = none := by decide
example : assess_80f6237fcd7d_18 true false false (fun _ => some true) = none := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第三十九条（节选）　应当避开饮用水水源保护区
明示应办分句的履行与缺失
-/
def assess_7196138b4e4e_39 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "避开饮用水水源保护区").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_7196138b4e4e_39 (s c e : Bool) (f : String → Option Bool) :
    assess_7196138b4e4e_39 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "避开饮用水水源保护区" = some true := by
  cases h : f "避开饮用水水源保护区" with
  | none => simp [assess_7196138b4e4e_39, h]
  | some v => cases v <;> simp [assess_7196138b4e4e_39, h, and_assoc]
example : assess_7196138b4e4e_39 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_7196138b4e4e_39 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_7196138b4e4e_39 true true false (fun _ => none) = none := by decide
example : assess_7196138b4e4e_39 true true true (fun _ => some true) = none := by decide
example : assess_7196138b4e4e_39 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
