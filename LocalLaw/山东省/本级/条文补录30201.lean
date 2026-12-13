import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第三十三条（节选）　不得公开或者利用其个人信息
明示禁止分句的触发与排除
-/
def assess_f5bceec54f28_33 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "公开或者利用其个人信息").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_f5bceec54f28_33 (s c e : Bool) (f : String → Option Bool) :
    assess_f5bceec54f28_33 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "公开或者利用其个人信息" = some true := by
  cases h : f "公开或者利用其个人信息" with
  | none => simp [assess_f5bceec54f28_33, h]
  | some v => cases v <;> simp [assess_f5bceec54f28_33, h, and_assoc]
example : assess_f5bceec54f28_33 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_f5bceec54f28_33 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_f5bceec54f28_33 true true false (fun _ => none) = none := by decide
example : assess_f5bceec54f28_33 true true true (fun _ => some true) = none := by decide
example : assess_f5bceec54f28_33 true false false (fun _ => some true) = none := by decide

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第十五条（节选）　不得独立从事执法工作
明示禁止分句的触发与排除
-/
def assess_0ee12b4ac75d_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "独立从事执法工作").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_0ee12b4ac75d_15 (s c e : Bool) (f : String → Option Bool) :
    assess_0ee12b4ac75d_15 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "独立从事执法工作" = some true := by
  cases h : f "独立从事执法工作" with
  | none => simp [assess_0ee12b4ac75d_15, h]
  | some v => cases v <;> simp [assess_0ee12b4ac75d_15, h, and_assoc]
example : assess_0ee12b4ac75d_15 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_0ee12b4ac75d_15 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_0ee12b4ac75d_15 true true false (fun _ => none) = none := by decide
example : assess_0ee12b4ac75d_15 true true true (fun _ => some true) = none := by decide
example : assess_0ee12b4ac75d_15 true false false (fun _ => some true) = none := by decide

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第十一条（节选）　不得公开或者利用其个人信息
明示禁止分句的触发与排除
-/
def assess_7912c8cb29ce_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "公开或者利用其个人信息").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_7912c8cb29ce_11 (s c e : Bool) (f : String → Option Bool) :
    assess_7912c8cb29ce_11 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "公开或者利用其个人信息" = some true := by
  cases h : f "公开或者利用其个人信息" with
  | none => simp [assess_7912c8cb29ce_11, h]
  | some v => cases v <;> simp [assess_7912c8cb29ce_11, h, and_assoc]
example : assess_7912c8cb29ce_11 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_7912c8cb29ce_11 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_7912c8cb29ce_11 true true false (fun _ => none) = none := by decide
example : assess_7912c8cb29ce_11 true true true (fun _ => some true) = none := by decide
example : assess_7912c8cb29ce_11 true false false (fun _ => some true) = none := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第二十三条（节选）　应当给予批评教育
明示应办分句的履行与缺失
-/
def assess_056e36bc6b07_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "给予批评教育").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_056e36bc6b07_23 (s c e : Bool) (f : String → Option Bool) :
    assess_056e36bc6b07_23 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "给予批评教育" = some true := by
  cases h : f "给予批评教育" with
  | none => simp [assess_056e36bc6b07_23, h]
  | some v => cases v <;> simp [assess_056e36bc6b07_23, h, and_assoc]
example : assess_056e36bc6b07_23 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_056e36bc6b07_23 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_056e36bc6b07_23 true true false (fun _ => none) = none := by decide
example : assess_056e36bc6b07_23 true true true (fun _ => some true) = none := by decide
example : assess_056e36bc6b07_23 true false false (fun _ => some true) = none := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第五十九条（节选）　不得向车外抛洒物品
明示禁止分句的触发与排除
-/
def assess_f8d99323e4e3_59 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向车外抛洒物品").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_f8d99323e4e3_59 (s c e : Bool) (f : String → Option Bool) :
    assess_f8d99323e4e3_59 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向车外抛洒物品" = some true := by
  cases h : f "向车外抛洒物品" with
  | none => simp [assess_f8d99323e4e3_59, h]
  | some v => cases v <;> simp [assess_f8d99323e4e3_59, h, and_assoc]
example : assess_f8d99323e4e3_59 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_f8d99323e4e3_59 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_f8d99323e4e3_59 true true false (fun _ => none) = none := by decide
example : assess_f8d99323e4e3_59 true true true (fun _ => some true) = none := by decide
example : assess_f8d99323e4e3_59 true false false (fun _ => some true) = none := by decide

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第十条（节选）　应当依法划入国家公园、自然保护区、自然公园等自然保护地
明示应办分句的履行与缺失
-/
def assess_4f44749c8740_10 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法划入国家公园、自然保护区、自然公园等自然保护地").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_4f44749c8740_10 (s c e : Bool) (f : String → Option Bool) :
    assess_4f44749c8740_10 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法划入国家公园、自然保护区、自然公园等自然保护地" = some true := by
  cases h : f "依法划入国家公园、自然保护区、自然公园等自然保护地" with
  | none => simp [assess_4f44749c8740_10, h]
  | some v => cases v <;> simp [assess_4f44749c8740_10, h, and_assoc]
example : assess_4f44749c8740_10 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_4f44749c8740_10 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_4f44749c8740_10 true true false (fun _ => none) = none := by decide
example : assess_4f44749c8740_10 true true true (fun _ => some true) = none := by decide
example : assess_4f44749c8740_10 true false false (fun _ => some true) = none := by decide

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第十三条（节选）　禁止超标准排放工业污水、废气
禁止性分句的行为核对
-/
def assess_4f44749c8740_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "超标准排放工业污水、废气").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_4f44749c8740_13 (s c e : Bool) (f : String → Option Bool) :
    assess_4f44749c8740_13 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "超标准排放工业污水、废气" = some true := by
  cases h : f "超标准排放工业污水、废气" with
  | none => simp [assess_4f44749c8740_13, h]
  | some v => cases v <;> simp [assess_4f44749c8740_13, h, and_assoc]
example : assess_4f44749c8740_13 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_4f44749c8740_13 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_4f44749c8740_13 true true false (fun _ => none) = none := by decide
example : assess_4f44749c8740_13 true true true (fun _ => some true) = none := by decide
example : assess_4f44749c8740_13 true false false (fun _ => some true) = none := by decide

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第五条（节选）　不得使用暴力或者煽动使用暴力
明示禁止分句的触发与排除
-/
def assess_97c81e100efc_5 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "使用暴力或者煽动使用暴力").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_97c81e100efc_5 (s c e : Bool) (f : String → Option Bool) :
    assess_97c81e100efc_5 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "使用暴力或者煽动使用暴力" = some true := by
  cases h : f "使用暴力或者煽动使用暴力" with
  | none => simp [assess_97c81e100efc_5, h]
  | some v => cases v <;> simp [assess_97c81e100efc_5, h, and_assoc]
example : assess_97c81e100efc_5 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_97c81e100efc_5 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_97c81e100efc_5 true true false (fun _ => none) = none := by decide
example : assess_97c81e100efc_5 true true true (fun _ => some true) = none := by decide
example : assess_97c81e100efc_5 true false false (fun _ => some true) = none := by decide

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第七条（节选）　应当进行身体目测、病史调查和政治、文化初步审查
明示应办分句的履行与缺失
-/
def assess_75da99fbd1ba_7 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "进行身体目测、病史调查和政治、文化初步审查").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_75da99fbd1ba_7 (s c e : Bool) (f : String → Option Bool) :
    assess_75da99fbd1ba_7 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "进行身体目测、病史调查和政治、文化初步审查" = some true := by
  cases h : f "进行身体目测、病史调查和政治、文化初步审查" with
  | none => simp [assess_75da99fbd1ba_7, h]
  | some v => cases v <;> simp [assess_75da99fbd1ba_7, h, and_assoc]
example : assess_75da99fbd1ba_7 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_75da99fbd1ba_7 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_75da99fbd1ba_7 true true false (fun _ => none) = none := by decide
example : assess_75da99fbd1ba_7 true true true (fun _ => some true) = none := by decide
example : assess_75da99fbd1ba_7 true false false (fun _ => some true) = none := by decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第三十一条（节选）　不得排入排水管网或者违法倾倒、排放
明示禁止分句的触发与排除
-/
def assess_8979e7549857_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "排入排水管网或者违法倾倒、排放").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_8979e7549857_31 (s c e : Bool) (f : String → Option Bool) :
    assess_8979e7549857_31 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "排入排水管网或者违法倾倒、排放" = some true := by
  cases h : f "排入排水管网或者违法倾倒、排放" with
  | none => simp [assess_8979e7549857_31, h]
  | some v => cases v <;> simp [assess_8979e7549857_31, h, and_assoc]
example : assess_8979e7549857_31 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_8979e7549857_31 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_8979e7549857_31 true true false (fun _ => none) = none := by decide
example : assess_8979e7549857_31 true true true (fun _ => some true) = none := by decide
example : assess_8979e7549857_31 true false false (fun _ => some true) = none := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第四十五条（节选）　应当熟练掌握业务技能
明示应办分句的履行与缺失
-/
def assess_be691cf34257_45 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "熟练掌握业务技能").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_be691cf34257_45 (s c e : Bool) (f : String → Option Bool) :
    assess_be691cf34257_45 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "熟练掌握业务技能" = some true := by
  cases h : f "熟练掌握业务技能" with
  | none => simp [assess_be691cf34257_45, h]
  | some v => cases v <;> simp [assess_be691cf34257_45, h, and_assoc]
example : assess_be691cf34257_45 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_be691cf34257_45 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_be691cf34257_45 true true false (fun _ => none) = none := by decide
example : assess_be691cf34257_45 true true true (fun _ => some true) = none := by decide
example : assess_be691cf34257_45 true false false (fun _ => some true) = none := by decide

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第十七条（节选）　严禁随意倾倒
明示严禁分句的触发与排除
-/
def assess_ed99be269c28_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "随意倾倒").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_ed99be269c28_17 (s c e : Bool) (f : String → Option Bool) :
    assess_ed99be269c28_17 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "随意倾倒" = some true := by
  cases h : f "随意倾倒" with
  | none => simp [assess_ed99be269c28_17, h]
  | some v => cases v <;> simp [assess_ed99be269c28_17, h, and_assoc]
example : assess_ed99be269c28_17 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_ed99be269c28_17 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_ed99be269c28_17 true true false (fun _ => none) = none := by decide
example : assess_ed99be269c28_17 true true true (fun _ => some true) = none := by decide
example : assess_ed99be269c28_17 true false false (fun _ => some true) = none := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第二十七条（节选）　应当建立内部管理制度
明示应办分句的履行与缺失
-/
def assess_6858842852fa_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立内部管理制度").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_6858842852fa_27 (s c e : Bool) (f : String → Option Bool) :
    assess_6858842852fa_27 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立内部管理制度" = some true := by
  cases h : f "建立内部管理制度" with
  | none => simp [assess_6858842852fa_27, h]
  | some v => cases v <;> simp [assess_6858842852fa_27, h, and_assoc]
example : assess_6858842852fa_27 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_6858842852fa_27 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_6858842852fa_27 true true false (fun _ => none) = none := by decide
example : assess_6858842852fa_27 true true true (fun _ => some true) = none := by decide
example : assess_6858842852fa_27 true false false (fun _ => some true) = none := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第三十条（节选）　应当予以收缴、处理
明示应办分句的履行与缺失
-/
def assess_6858842852fa_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "予以收缴、处理").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_6858842852fa_30 (s c e : Bool) (f : String → Option Bool) :
    assess_6858842852fa_30 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "予以收缴、处理" = some true := by
  cases h : f "予以收缴、处理" with
  | none => simp [assess_6858842852fa_30, h]
  | some v => cases v <;> simp [assess_6858842852fa_30, h, and_assoc]
example : assess_6858842852fa_30 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_6858842852fa_30 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_6858842852fa_30 true true false (fun _ => none) = none := by decide
example : assess_6858842852fa_30 true true true (fun _ => some true) = none := by decide
example : assess_6858842852fa_30 true false false (fun _ => some true) = none := by decide

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第十四条（节选）　应当事先通知胶东调水运行管理单位
明示应办分句的履行与缺失
-/
def assess_9575b7730ced_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "事先通知胶东调水运行管理单位").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_9575b7730ced_14 (s c e : Bool) (f : String → Option Bool) :
    assess_9575b7730ced_14 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "事先通知胶东调水运行管理单位" = some true := by
  cases h : f "事先通知胶东调水运行管理单位" with
  | none => simp [assess_9575b7730ced_14, h]
  | some v => cases v <;> simp [assess_9575b7730ced_14, h, and_assoc]
example : assess_9575b7730ced_14 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_9575b7730ced_14 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_9575b7730ced_14 true true false (fun _ => none) = none := by decide
example : assess_9575b7730ced_14 true true true (fun _ => some true) = none := by decide
example : assess_9575b7730ced_14 true false false (fun _ => some true) = none := by decide

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第三十二条（节选）　鼓励企业和科研机构参与国防科研、生产
明示鼓励分句的参与记录
-/
def assess_6408202c07ad_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "企业和科研机构参与国防科研、生产").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_6408202c07ad_32 (s c e : Bool) (f : String → Option Bool) :
    assess_6408202c07ad_32 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "企业和科研机构参与国防科研、生产" = some true := by
  cases h : f "企业和科研机构参与国防科研、生产" with
  | none => simp [assess_6408202c07ad_32, h]
  | some v => cases v <;> simp [assess_6408202c07ad_32, h, and_assoc]
example : assess_6408202c07ad_32 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_6408202c07ad_32 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_6408202c07ad_32 true true false (fun _ => none) = none := by decide
example : assess_6408202c07ad_32 true true true (fun _ => some true) = none := by decide
example : assess_6408202c07ad_32 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
