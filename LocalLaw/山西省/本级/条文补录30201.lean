import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第八条（节选）　应当事先征求引黄工程管理单位的意见
明示应办分句的履行与缺失
-/
def assess_8e94426cd2ad_8 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "事先征求引黄工程管理单位的意见").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_8e94426cd2ad_8 (s c e : Bool) (f : String → Option Bool) :
    assess_8e94426cd2ad_8 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "事先征求引黄工程管理单位的意见" = some true := by
  cases h : f "事先征求引黄工程管理单位的意见" with
  | none => simp [assess_8e94426cd2ad_8, h]
  | some v => cases v <;> simp [assess_8e94426cd2ad_8, h, and_assoc]
example : assess_8e94426cd2ad_8 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_8e94426cd2ad_8 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_8e94426cd2ad_8 true true false (fun _ => none) = none := by decide
example : assess_8e94426cd2ad_8 true true true (fun _ => some true) = none := by decide
example : assess_8e94426cd2ad_8 true false false (fun _ => some true) = none := by decide

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第二十七条（节选）　不得录用有性侵害、虐待、拐卖、暴力伤害等违法犯罪记录的人员
明示禁止分句的触发与排除
-/
def assess_fac3b17b4d69_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "录用有性侵害、虐待、拐卖、暴力伤害等违法犯罪记录的人员").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_fac3b17b4d69_27 (s c e : Bool) (f : String → Option Bool) :
    assess_fac3b17b4d69_27 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "录用有性侵害、虐待、拐卖、暴力伤害等违法犯罪记录的人员" = some true := by
  cases h : f "录用有性侵害、虐待、拐卖、暴力伤害等违法犯罪记录的人员" with
  | none => simp [assess_fac3b17b4d69_27, h]
  | some v => cases v <;> simp [assess_fac3b17b4d69_27, h, and_assoc]
example : assess_fac3b17b4d69_27 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_fac3b17b4d69_27 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_fac3b17b4d69_27 true true false (fun _ => none) = none := by decide
example : assess_fac3b17b4d69_27 true true true (fun _ => some true) = none := by decide
example : assess_fac3b17b4d69_27 true false false (fun _ => some true) = none := by decide

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第十九条（节选）　县级或者乡镇人民政府可以聘用护林员
明示选择分句的行使与保留
-/
def assess_06e6f8ea9e51_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "聘用护林员").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_06e6f8ea9e51_19 (s c e : Bool) (f : String → Option Bool) :
    assess_06e6f8ea9e51_19 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "聘用护林员" = some true := by
  cases h : f "聘用护林员" with
  | none => simp [assess_06e6f8ea9e51_19, h]
  | some v => cases v <;> simp [assess_06e6f8ea9e51_19, h, and_assoc]
example : assess_06e6f8ea9e51_19 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_06e6f8ea9e51_19 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_06e6f8ea9e51_19 true true false (fun _ => none) = none := by decide
example : assess_06e6f8ea9e51_19 true true true (fun _ => some true) = none := by decide
example : assess_06e6f8ea9e51_19 true false false (fun _ => some true) = none := by decide

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第三十条（节选）　应当予以赔偿
明示应办分句的履行与缺失
-/
def assess_5926530a6f55_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "予以赔偿").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_5926530a6f55_30 (s c e : Bool) (f : String → Option Bool) :
    assess_5926530a6f55_30 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "予以赔偿" = some true := by
  cases h : f "予以赔偿" with
  | none => simp [assess_5926530a6f55_30, h]
  | some v => cases v <;> simp [assess_5926530a6f55_30, h, and_assoc]
example : assess_5926530a6f55_30 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_5926530a6f55_30 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_5926530a6f55_30 true true false (fun _ => none) = none := by decide
example : assess_5926530a6f55_30 true true true (fun _ => some true) = none := by decide
example : assess_5926530a6f55_30 true false false (fun _ => some true) = none := by decide

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第三十八条（节选）　应当停放在空旷、安全的场所
明示应办分句的履行与缺失
-/
def assess_4729a5747ba5_38 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "停放在空旷、安全的场所").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_4729a5747ba5_38 (s c e : Bool) (f : String → Option Bool) :
    assess_4729a5747ba5_38 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "停放在空旷、安全的场所" = some true := by
  cases h : f "停放在空旷、安全的场所" with
  | none => simp [assess_4729a5747ba5_38, h]
  | some v => cases v <;> simp [assess_4729a5747ba5_38, h, and_assoc]
example : assess_4729a5747ba5_38 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_4729a5747ba5_38 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_4729a5747ba5_38 true true false (fun _ => none) = none := by decide
example : assess_4729a5747ba5_38 true true true (fun _ => some true) = none := by decide
example : assess_4729a5747ba5_38 true false false (fun _ => some true) = none := by decide

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第三十条（节选）　应当优先从符合国家规定条件的退役士兵中招录
明示应办分句的履行与缺失
-/
def assess_a825328a09d5_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "优先从符合国家规定条件的退役士兵中招录").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a825328a09d5_30 (s c e : Bool) (f : String → Option Bool) :
    assess_a825328a09d5_30 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "优先从符合国家规定条件的退役士兵中招录" = some true := by
  cases h : f "优先从符合国家规定条件的退役士兵中招录" with
  | none => simp [assess_a825328a09d5_30, h]
  | some v => cases v <;> simp [assess_a825328a09d5_30, h, and_assoc]
example : assess_a825328a09d5_30 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a825328a09d5_30 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a825328a09d5_30 true true false (fun _ => none) = none := by decide
example : assess_a825328a09d5_30 true true true (fun _ => some true) = none := by decide
example : assess_a825328a09d5_30 true false false (fun _ => some true) = none := by decide

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第五条（节选）　鼓励开展多层次、多渠道、多形式的技术贸易活动
明示鼓励分句的参与记录
-/
def assess_6dd7ebcc7278_5 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "开展多层次、多渠道、多形式的技术贸易活动").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_6dd7ebcc7278_5 (s c e : Bool) (f : String → Option Bool) :
    assess_6dd7ebcc7278_5 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "开展多层次、多渠道、多形式的技术贸易活动" = some true := by
  cases h : f "开展多层次、多渠道、多形式的技术贸易活动" with
  | none => simp [assess_6dd7ebcc7278_5, h]
  | some v => cases v <;> simp [assess_6dd7ebcc7278_5, h, and_assoc]
example : assess_6dd7ebcc7278_5 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_6dd7ebcc7278_5 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_6dd7ebcc7278_5 true true false (fun _ => none) = none := by decide
example : assess_6dd7ebcc7278_5 true true true (fun _ => some true) = none := by decide
example : assess_6dd7ebcc7278_5 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
