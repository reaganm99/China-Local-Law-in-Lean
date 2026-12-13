import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第三十一条（节选）　应当安排专门人员进行现场安全管理
明示应办分句的履行与缺失
-/
def assess_27bf1934bd0d_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "安排专门人员进行现场安全管理").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_27bf1934bd0d_31 (s c e : Bool) (f : String → Option Bool) :
    assess_27bf1934bd0d_31 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "安排专门人员进行现场安全管理" = some true := by
  cases h : f "安排专门人员进行现场安全管理" with
  | none => simp [assess_27bf1934bd0d_31, h]
  | some v => cases v <;> simp [assess_27bf1934bd0d_31, h, and_assoc]
example : assess_27bf1934bd0d_31 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_27bf1934bd0d_31 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_27bf1934bd0d_31 true true false (fun _ => none) = none := by decide
example : assess_27bf1934bd0d_31 true true true (fun _ => some true) = none := by decide
example : assess_27bf1934bd0d_31 true false false (fun _ => some true) = none := by decide

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第十五条（节选）　应当共同维护企业的正常生产、工作秩序
明示应办分句的履行与缺失
-/
def assess_835ef11d152a_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "共同维护企业的正常生产、工作秩序").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_835ef11d152a_15 (s c e : Bool) (f : String → Option Bool) :
    assess_835ef11d152a_15 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "共同维护企业的正常生产、工作秩序" = some true := by
  cases h : f "共同维护企业的正常生产、工作秩序" with
  | none => simp [assess_835ef11d152a_15, h]
  | some v => cases v <;> simp [assess_835ef11d152a_15, h, and_assoc]
example : assess_835ef11d152a_15 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_835ef11d152a_15 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_835ef11d152a_15 true true false (fun _ => none) = none := by decide
example : assess_835ef11d152a_15 true true true (fun _ => some true) = none := by decide
example : assess_835ef11d152a_15 true false false (fun _ => some true) = none := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第四条（节选）　出版事业和出版产业必须坚持为人民服务、为社会主义服务的方向
明示必办分句的履行与缺失
-/
def assess_246ea1019564_4 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "坚持为人民服务、为社会主义服务的方向").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_246ea1019564_4 (s c e : Bool) (f : String → Option Bool) :
    assess_246ea1019564_4 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "坚持为人民服务、为社会主义服务的方向" = some true := by
  cases h : f "坚持为人民服务、为社会主义服务的方向" with
  | none => simp [assess_246ea1019564_4, h]
  | some v => cases v <;> simp [assess_246ea1019564_4, h, and_assoc]
example : assess_246ea1019564_4 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_246ea1019564_4 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_246ea1019564_4 true true false (fun _ => none) = none := by decide
example : assess_246ea1019564_4 true true true (fun _ => some true) = none := by decide
example : assess_246ea1019564_4 true false false (fun _ => some true) = none := by decide

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第十三条（节选）　可以采取拍照、摄像、录音、保存窃电装置等方式收集和保留证据
明示选择分句的行使与保留
-/
def assess_d0bce740ef96_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "采取拍照、摄像、录音、保存窃电装置等方式收集和保留证据").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_d0bce740ef96_13 (s c e : Bool) (f : String → Option Bool) :
    assess_d0bce740ef96_13 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "采取拍照、摄像、录音、保存窃电装置等方式收集和保留证据" = some true := by
  cases h : f "采取拍照、摄像、录音、保存窃电装置等方式收集和保留证据" with
  | none => simp [assess_d0bce740ef96_13, h]
  | some v => cases v <;> simp [assess_d0bce740ef96_13, h, and_assoc]
example : assess_d0bce740ef96_13 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_d0bce740ef96_13 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_d0bce740ef96_13 true true false (fun _ => none) = none := by decide
example : assess_d0bce740ef96_13 true true true (fun _ => some true) = none := by decide
example : assess_d0bce740ef96_13 true false false (fun _ => some true) = none := by decide

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第十九条（节选）　禁止对老年人实施家庭暴力
禁止性分句的行为核对
-/
def assess_a0a3e8b3a550_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对老年人实施家庭暴力").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_a0a3e8b3a550_19 (s c e : Bool) (f : String → Option Bool) :
    assess_a0a3e8b3a550_19 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对老年人实施家庭暴力" = some true := by
  cases h : f "对老年人实施家庭暴力" with
  | none => simp [assess_a0a3e8b3a550_19, h]
  | some v => cases v <;> simp [assess_a0a3e8b3a550_19, h, and_assoc]
example : assess_a0a3e8b3a550_19 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_a0a3e8b3a550_19 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_a0a3e8b3a550_19 true true false (fun _ => none) = none := by decide
example : assess_a0a3e8b3a550_19 true true true (fun _ => some true) = none := by decide
example : assess_a0a3e8b3a550_19 true false false (fun _ => some true) = none := by decide

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第五条（节选）　不得使用暴力或煽动使用暴力
明示禁止分句的触发与排除
-/
def assess_406dceff1c4c_5 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "使用暴力或煽动使用暴力").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_406dceff1c4c_5 (s c e : Bool) (f : String → Option Bool) :
    assess_406dceff1c4c_5 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "使用暴力或煽动使用暴力" = some true := by
  cases h : f "使用暴力或煽动使用暴力" with
  | none => simp [assess_406dceff1c4c_5, h]
  | some v => cases v <;> simp [assess_406dceff1c4c_5, h, and_assoc]
example : assess_406dceff1c4c_5 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_406dceff1c4c_5 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_406dceff1c4c_5 true true false (fun _ => none) = none := by decide
example : assess_406dceff1c4c_5 true true true (fun _ => some true) = none := by decide
example : assess_406dceff1c4c_5 true false false (fun _ => some true) = none := by decide

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第二十二条（节选）　可以选派一至三名代表进入
明示选择分句的行使与保留
-/
def assess_406dceff1c4c_22 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "选派一至三名代表进入").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_406dceff1c4c_22 (s c e : Bool) (f : String → Option Bool) :
    assess_406dceff1c4c_22 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "选派一至三名代表进入" = some true := by
  cases h : f "选派一至三名代表进入" with
  | none => simp [assess_406dceff1c4c_22, h]
  | some v => cases v <;> simp [assess_406dceff1c4c_22, h, and_assoc]
example : assess_406dceff1c4c_22 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_406dceff1c4c_22 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_406dceff1c4c_22 true true false (fun _ => none) = none := by decide
example : assess_406dceff1c4c_22 true true true (fun _ => some true) = none := by decide
example : assess_406dceff1c4c_22 true false false (fun _ => some true) = none := by decide

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第四条（节选）　不得损害国家、集体和其他公民的合法权益
明示禁止分句的触发与排除
-/
def assess_a044e6e804ab_4 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "损害国家、集体和其他公民的合法权益").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_a044e6e804ab_4 (s c e : Bool) (f : String → Option Bool) :
    assess_a044e6e804ab_4 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "损害国家、集体和其他公民的合法权益" = some true := by
  cases h : f "损害国家、集体和其他公民的合法权益" with
  | none => simp [assess_a044e6e804ab_4, h]
  | some v => cases v <;> simp [assess_a044e6e804ab_4, h, and_assoc]
example : assess_a044e6e804ab_4 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_a044e6e804ab_4 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_a044e6e804ab_4 true true false (fun _ => none) = none := by decide
example : assess_a044e6e804ab_4 true true true (fun _ => some true) = none := by decide
example : assess_a044e6e804ab_4 true false false (fun _ => some true) = none := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第十三条（节选）　有权对保护旅游者权益工作提出批评、建议
明示权利分句的行使与保留
-/
def assess_eaf6eb99cbef_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对保护旅游者权益工作提出批评、建议").map fun occurred => if occurred then "已行使该权利" else "未行使该权利"
  else none
theorem rule_eaf6eb99cbef_13 (s c e : Bool) (f : String → Option Bool) :
    assess_eaf6eb99cbef_13 s c e f = some "已行使该权利" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对保护旅游者权益工作提出批评、建议" = some true := by
  cases h : f "对保护旅游者权益工作提出批评、建议" with
  | none => simp [assess_eaf6eb99cbef_13, h]
  | some v => cases v <;> simp [assess_eaf6eb99cbef_13, h, and_assoc]
example : assess_eaf6eb99cbef_13 true true false (fun _ => some true) = some "已行使该权利" := by decide
example : assess_eaf6eb99cbef_13 true true false (fun _ => some false) = some "未行使该权利" := by decide
example : assess_eaf6eb99cbef_13 true true false (fun _ => none) = none := by decide
example : assess_eaf6eb99cbef_13 true true true (fun _ => some true) = none := by decide
example : assess_eaf6eb99cbef_13 true false false (fun _ => some true) = none := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第三十二条（节选）　应当在当年或者次年内完成更新造林
明示应办分句的履行与缺失
-/
def assess_793c1186639c_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在当年或者次年内完成更新造林").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_793c1186639c_32 (s c e : Bool) (f : String → Option Bool) :
    assess_793c1186639c_32 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在当年或者次年内完成更新造林" = some true := by
  cases h : f "在当年或者次年内完成更新造林" with
  | none => simp [assess_793c1186639c_32, h]
  | some v => cases v <;> simp [assess_793c1186639c_32, h, and_assoc]
example : assess_793c1186639c_32 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_793c1186639c_32 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_793c1186639c_32 true true false (fun _ => none) = none := by decide
example : assess_793c1186639c_32 true true true (fun _ => some true) = none := by decide
example : assess_793c1186639c_32 true false false (fun _ => some true) = none := by decide

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第八条（节选）　可以依法继承、再转让
明示选择分句的行使与保留
-/
def assess_9b197cccc512_8 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法继承、再转让").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_9b197cccc512_8 (s c e : Bool) (f : String → Option Bool) :
    assess_9b197cccc512_8 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法继承、再转让" = some true := by
  cases h : f "依法继承、再转让" with
  | none => simp [assess_9b197cccc512_8, h]
  | some v => cases v <;> simp [assess_9b197cccc512_8, h, and_assoc]
example : assess_9b197cccc512_8 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_9b197cccc512_8 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_9b197cccc512_8 true true false (fun _ => none) = none := by decide
example : assess_9b197cccc512_8 true true true (fun _ => some true) = none := by decide
example : assess_9b197cccc512_8 true false false (fun _ => some true) = none := by decide

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第十五条（节选）　应当开展残疾人康复训练
明示应办分句的履行与缺失
-/
def assess_2d81521eaaf1_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "开展残疾人康复训练").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_2d81521eaaf1_15 (s c e : Bool) (f : String → Option Bool) :
    assess_2d81521eaaf1_15 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "开展残疾人康复训练" = some true := by
  cases h : f "开展残疾人康复训练" with
  | none => simp [assess_2d81521eaaf1_15, h]
  | some v => cases v <;> simp [assess_2d81521eaaf1_15, h, and_assoc]
example : assess_2d81521eaaf1_15 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_2d81521eaaf1_15 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_2d81521eaaf1_15 true true false (fun _ => none) = none := by decide
example : assess_2d81521eaaf1_15 true true true (fun _ => some true) = none := by decide
example : assess_2d81521eaaf1_15 true false false (fun _ => some true) = none := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第二十一条（节选）　应当立即停止销售
明示应办分句的履行与缺失
-/
def assess_e7b1b9dea823_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "立即停止销售").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_e7b1b9dea823_21 (s c e : Bool) (f : String → Option Bool) :
    assess_e7b1b9dea823_21 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "立即停止销售" = some true := by
  cases h : f "立即停止销售" with
  | none => simp [assess_e7b1b9dea823_21, h]
  | some v => cases v <;> simp [assess_e7b1b9dea823_21, h, and_assoc]
example : assess_e7b1b9dea823_21 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_e7b1b9dea823_21 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_e7b1b9dea823_21 true true false (fun _ => none) = none := by decide
example : assess_e7b1b9dea823_21 true true true (fun _ => some true) = none := by decide
example : assess_e7b1b9dea823_21 true false false (fun _ => some true) = none := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第十三条（节选）　不得招揽包车合同约定以外的旅客乘车
明示禁止分句的触发与排除
-/
def assess_27675f8628bd_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "招揽包车合同约定以外的旅客乘车").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_27675f8628bd_13 (s c e : Bool) (f : String → Option Bool) :
    assess_27675f8628bd_13 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "招揽包车合同约定以外的旅客乘车" = some true := by
  cases h : f "招揽包车合同约定以外的旅客乘车" with
  | none => simp [assess_27675f8628bd_13, h]
  | some v => cases v <;> simp [assess_27675f8628bd_13, h, and_assoc]
example : assess_27675f8628bd_13 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_27675f8628bd_13 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_27675f8628bd_13 true true false (fun _ => none) = none := by decide
example : assess_27675f8628bd_13 true true true (fun _ => some true) = none := by decide
example : assess_27675f8628bd_13 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
