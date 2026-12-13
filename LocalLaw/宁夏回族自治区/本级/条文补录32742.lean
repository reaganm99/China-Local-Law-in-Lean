import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导
明示应办分句的履行与缺失
-/
def assess_0d2d23e4876d_3 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "坚持中国共产党的领导").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0d2d23e4876d_3 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_3 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "坚持中国共产党的领导" = some true := by
  cases h : f "坚持中国共产党的领导" with
  | none => simp [assess_0d2d23e4876d_3, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_3, h, and_assoc]
example : assess_0d2d23e4876d_3 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0d2d23e4876d_3 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0d2d23e4876d_3 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_3 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_3 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心
明示应办分句的履行与缺失
-/
def assess_0d2d23e4876d_4 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "坚持以经济建设为中心").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0d2d23e4876d_4 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_4 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "坚持以经济建设为中心" = some true := by
  cases h : f "坚持以经济建设为中心" with
  | none => simp [assess_0d2d23e4876d_4, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_4, h, and_assoc]
example : assess_0d2d23e4876d_4 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0d2d23e4876d_4 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0d2d23e4876d_4 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_4 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_4 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第九条（节选）　应当在会议举行的一个月前将法规草案发给代表
明示应办分句的履行与缺失
-/
def assess_0d2d23e4876d_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在会议举行的一个月前将法规草案发给代表").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0d2d23e4876d_9 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_9 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在会议举行的一个月前将法规草案发给代表" = some true := by
  cases h : f "在会议举行的一个月前将法规草案发给代表" with
  | none => simp [assess_0d2d23e4876d_9, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_9, h, and_assoc]
example : assess_0d2d23e4876d_9 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0d2d23e4876d_9 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0d2d23e4876d_9 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_9 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_9 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第二十四条（节选）　应当向有关专门委员会反馈
明示应办分句的履行与缺失
-/
def assess_0d2d23e4876d_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向有关专门委员会反馈").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0d2d23e4876d_24 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_24 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向有关专门委员会反馈" = some true := by
  cases h : f "向有关专门委员会反馈" with
  | none => simp [assess_0d2d23e4876d_24, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_24, h, and_assoc]
example : assess_0d2d23e4876d_24 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0d2d23e4876d_24 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0d2d23e4876d_24 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_24 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_24 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第二十五条（节选）　应当向主任会议报告
明示应办分句的履行与缺失
-/
def assess_0d2d23e4876d_25 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向主任会议报告").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0d2d23e4876d_25 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_25 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向主任会议报告" = some true := by
  cases h : f "向主任会议报告" with
  | none => simp [assess_0d2d23e4876d_25, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_25, h, and_assoc]
example : assess_0d2d23e4876d_25 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0d2d23e4876d_25 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0d2d23e4876d_25 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_25 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_25 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第三十四条（节选）　自治区人民代表大会常务委员会应当对报请批准的设区的市的地方性法规的合法性进行审查
明示应办分句的履行与缺失
-/
def assess_0d2d23e4876d_34 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对报请批准的设区的市的地方性法规的合法性进行审查").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0d2d23e4876d_34 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_34 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对报请批准的设区的市的地方性法规的合法性进行审查" = some true := by
  cases h : f "对报请批准的设区的市的地方性法规的合法性进行审查" with
  | none => simp [assess_0d2d23e4876d_34, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_34, h, and_assoc]
example : assess_0d2d23e4876d_34 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0d2d23e4876d_34 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0d2d23e4876d_34 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_34 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_34 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第三十九条（节选）　应当认真研究代表议案和建议
明示应办分句的履行与缺失
-/
def assess_0d2d23e4876d_39 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "认真研究代表议案和建议").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0d2d23e4876d_39 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_39 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "认真研究代表议案和建议" = some true := by
  cases h : f "认真研究代表议案和建议" with
  | none => simp [assess_0d2d23e4876d_39, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_39, h, and_assoc]
example : assess_0d2d23e4876d_39 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0d2d23e4876d_39 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0d2d23e4876d_39 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_39 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_39 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第四十三条（节选）　应当同时提出法规草案文本及其说明
明示应办分句的履行与缺失
-/
def assess_0d2d23e4876d_43 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "同时提出法规草案文本及其说明").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0d2d23e4876d_43 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_43 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "同时提出法规草案文本及其说明" = some true := by
  cases h : f "同时提出法规草案文本及其说明" with
  | none => simp [assess_0d2d23e4876d_43, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_43, h, and_assoc]
example : assess_0d2d23e4876d_43 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0d2d23e4876d_43 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0d2d23e4876d_43 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_43 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_43 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第四十五条（节选）　应当提请自治区人民代表大会审议决定
明示应办分句的履行与缺失
-/
def assess_0d2d23e4876d_45 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "提请自治区人民代表大会审议决定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0d2d23e4876d_45 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_45 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "提请自治区人民代表大会审议决定" = some true := by
  cases h : f "提请自治区人民代表大会审议决定" with
  | none => simp [assess_0d2d23e4876d_45, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_45, h, and_assoc]
example : assess_0d2d23e4876d_45 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0d2d23e4876d_45 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0d2d23e4876d_45 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_45 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_45 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第四十九条（节选）　应当公布新的法规文本
明示应办分句的履行与缺失
-/
def assess_0d2d23e4876d_49 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "公布新的法规文本").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0d2d23e4876d_49 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_49 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "公布新的法规文本" = some true := by
  cases h : f "公布新的法规文本" with
  | none => simp [assess_0d2d23e4876d_49, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_49, h, and_assoc]
example : assess_0d2d23e4876d_49 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0d2d23e4876d_49 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0d2d23e4876d_49 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_49 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_49 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第五十一条（节选）　应当依次载明修改机关、修改日期
明示应办分句的履行与缺失
-/
def assess_0d2d23e4876d_51 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依次载明修改机关、修改日期").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0d2d23e4876d_51 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_51 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依次载明修改机关、修改日期" = some true := by
  cases h : f "依次载明修改机关、修改日期" with
  | none => simp [assess_0d2d23e4876d_51, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_51, h, and_assoc]
example : assess_0d2d23e4876d_51 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0d2d23e4876d_51 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0d2d23e4876d_51 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_51 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_51 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第五十八条（节选）　应当报经主任会议同意
明示应办分句的履行与缺失
-/
def assess_0d2d23e4876d_58 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "报经主任会议同意").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0d2d23e4876d_58 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_58 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "报经主任会议同意" = some true := by
  cases h : f "报经主任会议同意" with
  | none => simp [assess_0d2d23e4876d_58, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_58, h, and_assoc]
example : assess_0d2d23e4876d_58 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0d2d23e4876d_58 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0d2d23e4876d_58 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_58 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_58 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第三条（节选）　公共卫生服务应当贯彻预防为主的方针
明示应办分句的履行与缺失
-/
def assess_fe6b5380da82_3 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "贯彻预防为主的方针").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_fe6b5380da82_3 (s c e : Bool) (f : String → Option Bool) :
    assess_fe6b5380da82_3 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "贯彻预防为主的方针" = some true := by
  cases h : f "贯彻预防为主的方针" with
  | none => simp [assess_fe6b5380da82_3, h]
  | some v => cases v <;> simp [assess_fe6b5380da82_3, h, and_assoc]
example : assess_fe6b5380da82_3 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_fe6b5380da82_3 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_fe6b5380da82_3 true true false (fun _ => none) = none := by decide
example : assess_fe6b5380da82_3 true true true (fun _ => some true) = none := by decide
example : assess_fe6b5380da82_3 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第三十条（节选）　应当建立合作机制
明示应办分句的履行与缺失
-/
def assess_fe6b5380da82_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立合作机制").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_fe6b5380da82_30 (s c e : Bool) (f : String → Option Bool) :
    assess_fe6b5380da82_30 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立合作机制" = some true := by
  cases h : f "建立合作机制" with
  | none => simp [assess_fe6b5380da82_30, h]
  | some v => cases v <;> simp [assess_fe6b5380da82_30, h, and_assoc]
example : assess_fe6b5380da82_30 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_fe6b5380da82_30 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_fe6b5380da82_30 true true false (fun _ => none) = none := by decide
example : assess_fe6b5380da82_30 true true true (fun _ => some true) = none := by decide
example : assess_fe6b5380da82_30 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第三十二条（节选）　县级以上人民政府及其卫生健康行政部门应当建立公众公共卫生服务需求征询制度和公众参与的公共卫生服务考核评价制度
明示应办分句的履行与缺失
-/
def assess_fe6b5380da82_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立公众公共卫生服务需求征询制度和公众参与的公共卫生服务考核评价制度").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_fe6b5380da82_32 (s c e : Bool) (f : String → Option Bool) :
    assess_fe6b5380da82_32 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立公众公共卫生服务需求征询制度和公众参与的公共卫生服务考核评价制度" = some true := by
  cases h : f "建立公众公共卫生服务需求征询制度和公众参与的公共卫生服务考核评价制度" with
  | none => simp [assess_fe6b5380da82_32, h]
  | some v => cases v <;> simp [assess_fe6b5380da82_32, h, and_assoc]
example : assess_fe6b5380da82_32 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_fe6b5380da82_32 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_fe6b5380da82_32 true true false (fun _ => none) = none := by decide
example : assess_fe6b5380da82_32 true true true (fun _ => some true) = none := by decide
example : assess_fe6b5380da82_32 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第六条（节选）　地名管理经费应当列入本级财政预算
明示应办分句的履行与缺失
-/
def assess_0397479e945d_6 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "列入本级财政预算").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0397479e945d_6 (s c e : Bool) (f : String → Option Bool) :
    assess_0397479e945d_6 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "列入本级财政预算" = some true := by
  cases h : f "列入本级财政预算" with
  | none => simp [assess_0397479e945d_6, h]
  | some v => cases v <;> simp [assess_0397479e945d_6, h, and_assoc]
example : assess_0397479e945d_6 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0397479e945d_6 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0397479e945d_6 true true false (fun _ => none) = none := by decide
example : assess_0397479e945d_6 true true true (fun _ => some true) = none := by decide
example : assess_0397479e945d_6 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第十一条（节选）　应当确定一个统一的名称和用字
明示应办分句的履行与缺失
-/
def assess_0397479e945d_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "确定一个统一的名称和用字").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0397479e945d_11 (s c e : Bool) (f : String → Option Bool) :
    assess_0397479e945d_11 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "确定一个统一的名称和用字" = some true := by
  cases h : f "确定一个统一的名称和用字" with
  | none => simp [assess_0397479e945d_11, h]
  | some v => cases v <;> simp [assess_0397479e945d_11, h, and_assoc]
example : assess_0397479e945d_11 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0397479e945d_11 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0397479e945d_11 true true false (fun _ => none) = none := by decide
example : assess_0397479e945d_11 true true true (fun _ => some true) = none := by decide
example : assess_0397479e945d_11 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第十九条（节选）　标准地名应当使用国家公布的规范汉字书写
明示应办分句的履行与缺失
-/
def assess_0397479e945d_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "使用国家公布的规范汉字书写").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0397479e945d_19 (s c e : Bool) (f : String → Option Bool) :
    assess_0397479e945d_19 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "使用国家公布的规范汉字书写" = some true := by
  cases h : f "使用国家公布的规范汉字书写" with
  | none => simp [assess_0397479e945d_19, h]
  | some v => cases v <;> simp [assess_0397479e945d_19, h, and_assoc]
example : assess_0397479e945d_19 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0397479e945d_19 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0397479e945d_19 true true false (fun _ => none) = none := by decide
example : assess_0397479e945d_19 true true true (fun _ => some true) = none := by decide
example : assess_0397479e945d_19 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第二十一条（节选）　应当要求其补办地名手续
明示应办分句的履行与缺失
-/
def assess_0397479e945d_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "要求其补办地名手续").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0397479e945d_21 (s c e : Bool) (f : String → Option Bool) :
    assess_0397479e945d_21 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "要求其补办地名手续" = some true := by
  cases h : f "要求其补办地名手续" with
  | none => simp [assess_0397479e945d_21, h]
  | some v => cases v <;> simp [assess_0397479e945d_21, h, and_assoc]
example : assess_0397479e945d_21 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0397479e945d_21 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0397479e945d_21 true true false (fun _ => none) = none := by decide
example : assess_0397479e945d_21 true true true (fun _ => some true) = none := by decide
example : assess_0397479e945d_21 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第二十七条（节选）　新建的道路、桥梁、街（路）巷、居民区、住宅区地名标志应当在工程竣工时设置完成
明示应办分句的履行与缺失
-/
def assess_0397479e945d_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在工程竣工时设置完成").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0397479e945d_27 (s c e : Bool) (f : String → Option Bool) :
    assess_0397479e945d_27 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在工程竣工时设置完成" = some true := by
  cases h : f "在工程竣工时设置完成" with
  | none => simp [assess_0397479e945d_27, h]
  | some v => cases v <;> simp [assess_0397479e945d_27, h, and_assoc]
example : assess_0397479e945d_27 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0397479e945d_27 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0397479e945d_27 true true false (fun _ => none) = none := by decide
example : assess_0397479e945d_27 true true true (fun _ => some true) = none := by decide
example : assess_0397479e945d_27 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第十一条（节选）　应当符合旅游发展规划
明示应办分句的履行与缺失
-/
def assess_19da1a6ddcf5_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合旅游发展规划").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_19da1a6ddcf5_11 (s c e : Bool) (f : String → Option Bool) :
    assess_19da1a6ddcf5_11 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合旅游发展规划" = some true := by
  cases h : f "符合旅游发展规划" with
  | none => simp [assess_19da1a6ddcf5_11, h]
  | some v => cases v <;> simp [assess_19da1a6ddcf5_11, h, and_assoc]
example : assess_19da1a6ddcf5_11 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_19da1a6ddcf5_11 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_19da1a6ddcf5_11 true true false (fun _ => none) = none := by decide
example : assess_19da1a6ddcf5_11 true true true (fun _ => some true) = none := by decide
example : assess_19da1a6ddcf5_11 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第十四条（节选）　应当符合有关法律法规的规定
明示应办分句的履行与缺失
-/
def assess_19da1a6ddcf5_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合有关法律法规的规定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_19da1a6ddcf5_14 (s c e : Bool) (f : String → Option Bool) :
    assess_19da1a6ddcf5_14 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合有关法律法规的规定" = some true := by
  cases h : f "符合有关法律法规的规定" with
  | none => simp [assess_19da1a6ddcf5_14, h]
  | some v => cases v <;> simp [assess_19da1a6ddcf5_14, h, and_assoc]
example : assess_19da1a6ddcf5_14 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_19da1a6ddcf5_14 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_19da1a6ddcf5_14 true true false (fun _ => none) = none := by decide
example : assess_19da1a6ddcf5_14 true true true (fun _ => some true) = none := by decide
example : assess_19da1a6ddcf5_14 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第十八条（节选）　县级以上人民政府应当在年度土地供应计划中统筹安排旅游业发展用地
明示应办分句的履行与缺失
-/
def assess_19da1a6ddcf5_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在年度土地供应计划中统筹安排旅游业发展用地").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_19da1a6ddcf5_18 (s c e : Bool) (f : String → Option Bool) :
    assess_19da1a6ddcf5_18 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在年度土地供应计划中统筹安排旅游业发展用地" = some true := by
  cases h : f "在年度土地供应计划中统筹安排旅游业发展用地" with
  | none => simp [assess_19da1a6ddcf5_18, h]
  | some v => cases v <;> simp [assess_19da1a6ddcf5_18, h, and_assoc]
example : assess_19da1a6ddcf5_18 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_19da1a6ddcf5_18 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_19da1a6ddcf5_18 true true false (fun _ => none) = none := by decide
example : assess_19da1a6ddcf5_18 true true true (fun _ => some true) = none := by decide
example : assess_19da1a6ddcf5_18 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第三十八条（节选）　旅游者应当遵守相关安全警示规定
明示应办分句的履行与缺失
-/
def assess_19da1a6ddcf5_38 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "遵守相关安全警示规定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_19da1a6ddcf5_38 (s c e : Bool) (f : String → Option Bool) :
    assess_19da1a6ddcf5_38 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "遵守相关安全警示规定" = some true := by
  cases h : f "遵守相关安全警示规定" with
  | none => simp [assess_19da1a6ddcf5_38, h]
  | some v => cases v <;> simp [assess_19da1a6ddcf5_38, h, and_assoc]
example : assess_19da1a6ddcf5_38 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_19da1a6ddcf5_38 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_19da1a6ddcf5_38 true true false (fun _ => none) = none := by decide
example : assess_19da1a6ddcf5_38 true true true (fun _ => some true) = none := by decide
example : assess_19da1a6ddcf5_38 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第四十三条（节选）　自治区人民政府应当对设区的市和县级人民政府促进旅游业发展工作进行考核
明示应办分句的履行与缺失
-/
def assess_19da1a6ddcf5_43 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对设区的市和县级人民政府促进旅游业发展工作进行考核").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_19da1a6ddcf5_43 (s c e : Bool) (f : String → Option Bool) :
    assess_19da1a6ddcf5_43 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对设区的市和县级人民政府促进旅游业发展工作进行考核" = some true := by
  cases h : f "对设区的市和县级人民政府促进旅游业发展工作进行考核" with
  | none => simp [assess_19da1a6ddcf5_43, h]
  | some v => cases v <;> simp [assess_19da1a6ddcf5_43, h, and_assoc]
example : assess_19da1a6ddcf5_43 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_19da1a6ddcf5_43 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_19da1a6ddcf5_43 true true false (fun _ => none) = none := by decide
example : assess_19da1a6ddcf5_43 true true true (fun _ => some true) = none := by decide
example : assess_19da1a6ddcf5_43 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
