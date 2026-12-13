import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第十三条（节选）　可以列席会议
明示选择分句的行使与保留
-/
def assess_2cc02d9c2927_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "列席会议").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_2cc02d9c2927_13 (s c e : Bool) (f : String → Option Bool) :
    assess_2cc02d9c2927_13 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "列席会议" = some true := by
  cases h : f "列席会议" with
  | none => simp [assess_2cc02d9c2927_13, h]
  | some v => cases v <;> simp [assess_2cc02d9c2927_13, h, and_assoc]
example : assess_2cc02d9c2927_13 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_2cc02d9c2927_13 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_2cc02d9c2927_13 true true false (fun _ => none) = none := by decide
example : assess_2cc02d9c2927_13 true true true (fun _ => some true) = none := by decide
example : assess_2cc02d9c2927_13 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第十七条（节选）　乡、镇人民代表大会主席、乡长、镇长的候选人数可以多一人
明示选择分句的行使与保留
-/
def assess_2cc02d9c2927_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "多一人").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_2cc02d9c2927_17 (s c e : Bool) (f : String → Option Bool) :
    assess_2cc02d9c2927_17 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "多一人" = some true := by
  cases h : f "多一人" with
  | none => simp [assess_2cc02d9c2927_17, h]
  | some v => cases v <;> simp [assess_2cc02d9c2927_17, h, and_assoc]
example : assess_2cc02d9c2927_17 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_2cc02d9c2927_17 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_2cc02d9c2927_17 true true false (fun _ => none) = none := by decide
example : assess_2cc02d9c2927_17 true true true (fun _ => some true) = none := by decide
example : assess_2cc02d9c2927_17 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第十八条（节选）　可以提出对主席、副主席和主席团其他成员
明示选择分句的行使与保留
-/
def assess_2cc02d9c2927_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "提出对主席、副主席和主席团其他成员").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_2cc02d9c2927_18 (s c e : Bool) (f : String → Option Bool) :
    assess_2cc02d9c2927_18 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "提出对主席、副主席和主席团其他成员" = some true := by
  cases h : f "提出对主席、副主席和主席团其他成员" with
  | none => simp [assess_2cc02d9c2927_18, h]
  | some v => cases v <;> simp [assess_2cc02d9c2927_18, h, and_assoc]
example : assess_2cc02d9c2927_18 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_2cc02d9c2927_18 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_2cc02d9c2927_18 true true false (fun _ => none) = none := by decide
example : assess_2cc02d9c2927_18 true true true (fun _ => some true) = none := by decide
example : assess_2cc02d9c2927_18 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第三十二条（节选）　乡、镇人民代表大会主席、副主席和主席团其他成员可以向本级人民代表大会提出辞职
明示选择分句的行使与保留
-/
def assess_2cc02d9c2927_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向本级人民代表大会提出辞职").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_2cc02d9c2927_32 (s c e : Bool) (f : String → Option Bool) :
    assess_2cc02d9c2927_32 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向本级人民代表大会提出辞职" = some true := by
  cases h : f "向本级人民代表大会提出辞职" with
  | none => simp [assess_2cc02d9c2927_32, h]
  | some v => cases v <;> simp [assess_2cc02d9c2927_32, h, and_assoc]
example : assess_2cc02d9c2927_32 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_2cc02d9c2927_32 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_2cc02d9c2927_32 true true false (fun _ => none) = none := by decide
example : assess_2cc02d9c2927_32 true true true (fun _ => some true) = none := by decide
example : assess_2cc02d9c2927_32 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第三十八条（节选）　可以联合编组
明示选择分句的行使与保留
-/
def assess_2cc02d9c2927_38 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "联合编组").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_2cc02d9c2927_38 (s c e : Bool) (f : String → Option Bool) :
    assess_2cc02d9c2927_38 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "联合编组" = some true := by
  cases h : f "联合编组" with
  | none => simp [assess_2cc02d9c2927_38, h]
  | some v => cases v <;> simp [assess_2cc02d9c2927_38, h, and_assoc]
example : assess_2cc02d9c2927_38 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_2cc02d9c2927_38 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_2cc02d9c2927_38 true true false (fun _ => none) = none := by decide
example : assess_2cc02d9c2927_38 true true true (fun _ => some true) = none := by decide
example : assess_2cc02d9c2927_38 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第六条（节选）　自治区人民代表大会主席团可以向自治区人民代表大会提出法规案
明示选择分句的行使与保留
-/
def assess_0d2d23e4876d_6 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向自治区人民代表大会提出法规案").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_0d2d23e4876d_6 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_6 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向自治区人民代表大会提出法规案" = some true := by
  cases h : f "向自治区人民代表大会提出法规案" with
  | none => simp [assess_0d2d23e4876d_6, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_6, h, and_assoc]
example : assess_0d2d23e4876d_6 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_0d2d23e4876d_6 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_0d2d23e4876d_6 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_6 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_6 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第十八条（节选）　主任会议可以向常务委员会提出法规案
明示选择分句的行使与保留
-/
def assess_0d2d23e4876d_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向常务委员会提出法规案").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_0d2d23e4876d_18 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_18 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向常务委员会提出法规案" = some true := by
  cases h : f "向常务委员会提出法规案" with
  | none => simp [assess_0d2d23e4876d_18, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_18, h, and_assoc]
example : assess_0d2d23e4876d_18 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_0d2d23e4876d_18 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_0d2d23e4876d_18 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_18 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_18 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第十九条（节选）　可以邀请提案人列席会议
明示选择分句的行使与保留
-/
def assess_0d2d23e4876d_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "邀请提案人列席会议").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_0d2d23e4876d_19 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_19 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "邀请提案人列席会议" = some true := by
  cases h : f "邀请提案人列席会议" with
  | none => simp [assess_0d2d23e4876d_19, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_19, h, and_assoc]
example : assess_0d2d23e4876d_19 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_0d2d23e4876d_19 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_0d2d23e4876d_19 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_19 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_19 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第二十三条（节选）　可以邀请其他专门委员会成员、常务委员会工作机构负责人员列席会议
明示选择分句的行使与保留
-/
def assess_0d2d23e4876d_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "邀请其他专门委员会成员、常务委员会工作机构负责人员列席会议").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_0d2d23e4876d_23 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_23 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "邀请其他专门委员会成员、常务委员会工作机构负责人员列席会议" = some true := by
  cases h : f "邀请其他专门委员会成员、常务委员会工作机构负责人员列席会议" with
  | none => simp [assess_0d2d23e4876d_23, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_23, h, and_assoc]
example : assess_0d2d23e4876d_23 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_0d2d23e4876d_23 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_0d2d23e4876d_23 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_23 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_23 true false false (fun _ => some true) = none := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第三十条（节选）　可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决
明示选择分句的行使与保留
-/
def assess_0d2d23e4876d_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_0d2d23e4876d_30 (s c e : Bool) (f : String → Option Bool) :
    assess_0d2d23e4876d_30 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决" = some true := by
  cases h : f "决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决" with
  | none => simp [assess_0d2d23e4876d_30, h]
  | some v => cases v <;> simp [assess_0d2d23e4876d_30, h, and_assoc]
example : assess_0d2d23e4876d_30 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_0d2d23e4876d_30 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_0d2d23e4876d_30 true true false (fun _ => none) = none := by decide
example : assess_0d2d23e4876d_30 true true true (fun _ => some true) = none := by decide
example : assess_0d2d23e4876d_30 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
