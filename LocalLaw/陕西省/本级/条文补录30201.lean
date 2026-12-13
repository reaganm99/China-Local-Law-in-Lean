import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第三十九条（节选）　自贸试验区应当发挥区位优势
明示应办分句的履行与缺失
-/
def assess_614625c854e5_39 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "发挥区位优势").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_614625c854e5_39 (s c e : Bool) (f : String → Option Bool) :
    assess_614625c854e5_39 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "发挥区位优势" = some true := by
  cases h : f "发挥区位优势" with
  | none => simp [assess_614625c854e5_39, h]
  | some v => cases v <;> simp [assess_614625c854e5_39, h, and_assoc]
example : assess_614625c854e5_39 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_614625c854e5_39 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_614625c854e5_39 true true false (fun _ => none) = none := by decide
example : assess_614625c854e5_39 true true true (fun _ => some true) = none := by decide
example : assess_614625c854e5_39 true false false (fun _ => some true) = none := by decide

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第三十一条（节选）　不得拒绝或者阻挠
明示禁止分句的触发与排除
-/
def assess_0abbfd823baa_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "拒绝或者阻挠").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_0abbfd823baa_31 (s c e : Bool) (f : String → Option Bool) :
    assess_0abbfd823baa_31 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "拒绝或者阻挠" = some true := by
  cases h : f "拒绝或者阻挠" with
  | none => simp [assess_0abbfd823baa_31, h]
  | some v => cases v <;> simp [assess_0abbfd823baa_31, h, and_assoc]
example : assess_0abbfd823baa_31 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_0abbfd823baa_31 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_0abbfd823baa_31 true true false (fun _ => none) = none := by decide
example : assess_0abbfd823baa_31 true true true (fun _ => some true) = none := by decide
example : assess_0abbfd823baa_31 true false false (fun _ => some true) = none := by decide

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第八条（节选）　鼓励单位和个人通过举办养老服务机构、开展志愿活动、慈善捐助等多种形式提供、参与和支持养老服务
明示鼓励分句的参与记录
-/
def assess_a2b3d4085241_8 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "单位和个人通过举办养老服务机构、开展志愿活动、慈善捐助等多种形式提供、参与和支持养老服务").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_a2b3d4085241_8 (s c e : Bool) (f : String → Option Bool) :
    assess_a2b3d4085241_8 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "单位和个人通过举办养老服务机构、开展志愿活动、慈善捐助等多种形式提供、参与和支持养老服务" = some true := by
  cases h : f "单位和个人通过举办养老服务机构、开展志愿活动、慈善捐助等多种形式提供、参与和支持养老服务" with
  | none => simp [assess_a2b3d4085241_8, h]
  | some v => cases v <;> simp [assess_a2b3d4085241_8, h, and_assoc]
example : assess_a2b3d4085241_8 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_a2b3d4085241_8 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_a2b3d4085241_8 true true false (fun _ => none) = none := by decide
example : assess_a2b3d4085241_8 true true true (fun _ => some true) = none := by decide
example : assess_a2b3d4085241_8 true false false (fun _ => some true) = none := by decide

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第三十七条（节选）　鼓励保险机构开展古树名木保险业务
明示鼓励分句的参与记录
-/
def assess_b81869629ec6_37 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "保险机构开展古树名木保险业务").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_b81869629ec6_37 (s c e : Bool) (f : String → Option Bool) :
    assess_b81869629ec6_37 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "保险机构开展古树名木保险业务" = some true := by
  cases h : f "保险机构开展古树名木保险业务" with
  | none => simp [assess_b81869629ec6_37, h]
  | some v => cases v <;> simp [assess_b81869629ec6_37, h, and_assoc]
example : assess_b81869629ec6_37 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_b81869629ec6_37 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_b81869629ec6_37 true true false (fun _ => none) = none := by decide
example : assess_b81869629ec6_37 true true true (fun _ => some true) = none := by decide
example : assess_b81869629ec6_37 true false false (fun _ => some true) = none := by decide

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第四十八条（节选）　不得随意倾倒
明示禁止分句的触发与排除
-/
def assess_6f3bf14badb0_48 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "随意倾倒").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_6f3bf14badb0_48 (s c e : Bool) (f : String → Option Bool) :
    assess_6f3bf14badb0_48 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "随意倾倒" = some true := by
  cases h : f "随意倾倒" with
  | none => simp [assess_6f3bf14badb0_48, h]
  | some v => cases v <;> simp [assess_6f3bf14badb0_48, h, and_assoc]
example : assess_6f3bf14badb0_48 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_6f3bf14badb0_48 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_6f3bf14badb0_48 true true false (fun _ => none) = none := by decide
example : assess_6f3bf14badb0_48 true true true (fun _ => some true) = none := by decide
example : assess_6f3bf14badb0_48 true false false (fun _ => some true) = none := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第五十四条（节选）　禁止混入生活垃圾、建筑垃圾和工程渣土
禁止性分句的行为核对
-/
def assess_2e08932e9c88_54 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "混入生活垃圾、建筑垃圾和工程渣土").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_2e08932e9c88_54 (s c e : Bool) (f : String → Option Bool) :
    assess_2e08932e9c88_54 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "混入生活垃圾、建筑垃圾和工程渣土" = some true := by
  cases h : f "混入生活垃圾、建筑垃圾和工程渣土" with
  | none => simp [assess_2e08932e9c88_54, h]
  | some v => cases v <;> simp [assess_2e08932e9c88_54, h, and_assoc]
example : assess_2e08932e9c88_54 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_2e08932e9c88_54 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_2e08932e9c88_54 true true false (fun _ => none) = none := by decide
example : assess_2e08932e9c88_54 true true true (fun _ => some true) = none := by decide
example : assess_2e08932e9c88_54 true false false (fun _ => some true) = none := by decide

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第三十二条（节选）　可以向社会化、专业化组织购买专业管护服务或者采取专业承包管护的方式进行管护
明示选择分句的行使与保留
-/
def assess_06f6b2a2872b_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向社会化、专业化组织购买专业管护服务或者采取专业承包管护的方式进行管护").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_06f6b2a2872b_32 (s c e : Bool) (f : String → Option Bool) :
    assess_06f6b2a2872b_32 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向社会化、专业化组织购买专业管护服务或者采取专业承包管护的方式进行管护" = some true := by
  cases h : f "向社会化、专业化组织购买专业管护服务或者采取专业承包管护的方式进行管护" with
  | none => simp [assess_06f6b2a2872b_32, h]
  | some v => cases v <;> simp [assess_06f6b2a2872b_32, h, and_assoc]
example : assess_06f6b2a2872b_32 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_06f6b2a2872b_32 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_06f6b2a2872b_32 true true false (fun _ => none) = none := by decide
example : assess_06f6b2a2872b_32 true true true (fun _ => some true) = none := by decide
example : assess_06f6b2a2872b_32 true false false (fun _ => some true) = none := by decide

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第二十六条（节选）　应当先进行风险分析
明示应办分句的履行与缺失
-/
def assess_a97f9804cb12_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "先进行风险分析").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a97f9804cb12_26 (s c e : Bool) (f : String → Option Bool) :
    assess_a97f9804cb12_26 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "先进行风险分析" = some true := by
  cases h : f "先进行风险分析" with
  | none => simp [assess_a97f9804cb12_26, h]
  | some v => cases v <;> simp [assess_a97f9804cb12_26, h, and_assoc]
example : assess_a97f9804cb12_26 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a97f9804cb12_26 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a97f9804cb12_26 true true false (fun _ => none) = none := by decide
example : assess_a97f9804cb12_26 true true true (fun _ => some true) = none := by decide
example : assess_a97f9804cb12_26 true false false (fun _ => some true) = none := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第三十九条（节选）　应当在备案的区域内从业
明示应办分句的履行与缺失
-/
def assess_ea4629deffd2_39 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在备案的区域内从业").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_ea4629deffd2_39 (s c e : Bool) (f : String → Option Bool) :
    assess_ea4629deffd2_39 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在备案的区域内从业" = some true := by
  cases h : f "在备案的区域内从业" with
  | none => simp [assess_ea4629deffd2_39, h]
  | some v => cases v <;> simp [assess_ea4629deffd2_39, h, and_assoc]
example : assess_ea4629deffd2_39 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_ea4629deffd2_39 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_ea4629deffd2_39 true true false (fun _ => none) = none := by decide
example : assess_ea4629deffd2_39 true true true (fun _ => some true) = none := by decide
example : assess_ea4629deffd2_39 true false false (fun _ => some true) = none := by decide

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第十九条（节选）　家庭暴力受害人及其法定代理人、近亲属可以向加害人或者受害人所在单位、居民委员会、村民委员会、妇女联合会、工会、共产主义青年团、残疾人联合会等有关单位投诉、反映或者求助
明示选择分句的行使与保留
-/
def assess_9820746e7b81_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向加害人或者受害人所在单位、居民委员会、村民委员会、妇女联合会、工会、共产主义青年团、残疾人联合会等有关单位投诉、反映或者求助").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_9820746e7b81_19 (s c e : Bool) (f : String → Option Bool) :
    assess_9820746e7b81_19 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向加害人或者受害人所在单位、居民委员会、村民委员会、妇女联合会、工会、共产主义青年团、残疾人联合会等有关单位投诉、反映或者求助" = some true := by
  cases h : f "向加害人或者受害人所在单位、居民委员会、村民委员会、妇女联合会、工会、共产主义青年团、残疾人联合会等有关单位投诉、反映或者求助" with
  | none => simp [assess_9820746e7b81_19, h]
  | some v => cases v <;> simp [assess_9820746e7b81_19, h, and_assoc]
example : assess_9820746e7b81_19 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_9820746e7b81_19 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_9820746e7b81_19 true true false (fun _ => none) = none := by decide
example : assess_9820746e7b81_19 true true true (fun _ => some true) = none := by decide
example : assess_9820746e7b81_19 true false false (fun _ => some true) = none := by decide

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第十四条（节选）　不得收取其他费用
明示禁止分句的触发与排除
-/
def assess_ab29e1352fde_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "收取其他费用").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_ab29e1352fde_14 (s c e : Bool) (f : String → Option Bool) :
    assess_ab29e1352fde_14 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "收取其他费用" = some true := by
  cases h : f "收取其他费用" with
  | none => simp [assess_ab29e1352fde_14, h]
  | some v => cases v <;> simp [assess_ab29e1352fde_14, h, and_assoc]
example : assess_ab29e1352fde_14 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_ab29e1352fde_14 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_ab29e1352fde_14 true true false (fun _ => none) = none := by decide
example : assess_ab29e1352fde_14 true true true (fun _ => some true) = none := by decide
example : assess_ab29e1352fde_14 true false false (fun _ => some true) = none := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第十八条（节选）　鼓励支持林业生产经营者优化树种结构
明示鼓励分句的参与记录
-/
def assess_c71534bd0c83_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "支持林业生产经营者优化树种结构").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_c71534bd0c83_18 (s c e : Bool) (f : String → Option Bool) :
    assess_c71534bd0c83_18 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "支持林业生产经营者优化树种结构" = some true := by
  cases h : f "支持林业生产经营者优化树种结构" with
  | none => simp [assess_c71534bd0c83_18, h]
  | some v => cases v <;> simp [assess_c71534bd0c83_18, h, and_assoc]
example : assess_c71534bd0c83_18 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_c71534bd0c83_18 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_c71534bd0c83_18 true true false (fun _ => none) = none := by decide
example : assess_c71534bd0c83_18 true true true (fun _ => some true) = none := by decide
example : assess_c71534bd0c83_18 true false false (fun _ => some true) = none := by decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第二十五条（节选）　应当采取冷冻或者冷藏等措施予以储存
明示应办分句的履行与缺失
-/
def assess_68a00af2e0b4_25 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "采取冷冻或者冷藏等措施予以储存").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_68a00af2e0b4_25 (s c e : Bool) (f : String → Option Bool) :
    assess_68a00af2e0b4_25 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "采取冷冻或者冷藏等措施予以储存" = some true := by
  cases h : f "采取冷冻或者冷藏等措施予以储存" with
  | none => simp [assess_68a00af2e0b4_25, h]
  | some v => cases v <;> simp [assess_68a00af2e0b4_25, h, and_assoc]
example : assess_68a00af2e0b4_25 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_68a00af2e0b4_25 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_68a00af2e0b4_25 true true false (fun _ => none) = none := by decide
example : assess_68a00af2e0b4_25 true true true (fun _ => some true) = none := by decide
example : assess_68a00af2e0b4_25 true false false (fun _ => some true) = none := by decide

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第二十九条（节选）　应当依法惩处
明示应办分句的履行与缺失
-/
def assess_ef23a25d815c_29 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法惩处").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_ef23a25d815c_29 (s c e : Bool) (f : String → Option Bool) :
    assess_ef23a25d815c_29 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法惩处" = some true := by
  cases h : f "依法惩处" with
  | none => simp [assess_ef23a25d815c_29, h]
  | some v => cases v <;> simp [assess_ef23a25d815c_29, h, and_assoc]
example : assess_ef23a25d815c_29 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_ef23a25d815c_29 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_ef23a25d815c_29 true true false (fun _ => none) = none := by decide
example : assess_ef23a25d815c_29 true true true (fun _ => some true) = none := by decide
example : assess_ef23a25d815c_29 true false false (fun _ => some true) = none := by decide

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第五十三条（节选）　应当如实告知对方病情
明示应办分句的履行与缺失
-/
def assess_cd25b39cb4e5_53 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "如实告知对方病情").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_cd25b39cb4e5_53 (s c e : Bool) (f : String → Option Bool) :
    assess_cd25b39cb4e5_53 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "如实告知对方病情" = some true := by
  cases h : f "如实告知对方病情" with
  | none => simp [assess_cd25b39cb4e5_53, h]
  | some v => cases v <;> simp [assess_cd25b39cb4e5_53, h, and_assoc]
example : assess_cd25b39cb4e5_53 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_cd25b39cb4e5_53 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_cd25b39cb4e5_53 true true false (fun _ => none) = none := by decide
example : assess_cd25b39cb4e5_53 true true true (fun _ => some true) = none := by decide
example : assess_cd25b39cb4e5_53 true false false (fun _ => some true) = none := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第十九条（节选）　食品小作坊应当对新投产、停产后重新生产以及改变生产工艺后生产的首批食品
明示应办分句的履行与缺失
-/
def assess_24bcf4fbd2f5_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对新投产、停产后重新生产以及改变生产工艺后生产的首批食品").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_24bcf4fbd2f5_19 (s c e : Bool) (f : String → Option Bool) :
    assess_24bcf4fbd2f5_19 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对新投产、停产后重新生产以及改变生产工艺后生产的首批食品" = some true := by
  cases h : f "对新投产、停产后重新生产以及改变生产工艺后生产的首批食品" with
  | none => simp [assess_24bcf4fbd2f5_19, h]
  | some v => cases v <;> simp [assess_24bcf4fbd2f5_19, h, and_assoc]
example : assess_24bcf4fbd2f5_19 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_24bcf4fbd2f5_19 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_24bcf4fbd2f5_19 true true false (fun _ => none) = none := by decide
example : assess_24bcf4fbd2f5_19 true true true (fun _ => some true) = none := by decide
example : assess_24bcf4fbd2f5_19 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
