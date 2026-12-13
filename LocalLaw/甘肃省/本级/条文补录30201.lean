import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第七条（节选）　不得单独执法或者以个人名义执法
明示禁止分句的触发与排除
-/
def assess_0038ef84349d_7 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "单独执法或者以个人名义执法").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_0038ef84349d_7 (s c e : Bool) (f : String → Option Bool) :
    assess_0038ef84349d_7 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "单独执法或者以个人名义执法" = some true := by
  cases h : f "单独执法或者以个人名义执法" with
  | none => simp [assess_0038ef84349d_7, h]
  | some v => cases v <;> simp [assess_0038ef84349d_7, h, and_assoc]
example : assess_0038ef84349d_7 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_0038ef84349d_7 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_0038ef84349d_7 true true false (fun _ => none) = none := by decide
example : assess_0038ef84349d_7 true true true (fun _ => some true) = none := by decide
example : assess_0038ef84349d_7 true false false (fun _ => some true) = none := by decide

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第四十九条（节选）　应当遵守国家规定的公路保护安全距离标准
明示应办分句的履行与缺失
-/
def assess_85b302223cfa_49 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "遵守国家规定的公路保护安全距离标准").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_85b302223cfa_49 (s c e : Bool) (f : String → Option Bool) :
    assess_85b302223cfa_49 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "遵守国家规定的公路保护安全距离标准" = some true := by
  cases h : f "遵守国家规定的公路保护安全距离标准" with
  | none => simp [assess_85b302223cfa_49, h]
  | some v => cases v <;> simp [assess_85b302223cfa_49, h, and_assoc]
example : assess_85b302223cfa_49 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_85b302223cfa_49 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_85b302223cfa_49 true true false (fun _ => none) = none := by decide
example : assess_85b302223cfa_49 true true true (fun _ => some true) = none := by decide
example : assess_85b302223cfa_49 true false false (fun _ => some true) = none := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第十五条（节选）　不得拒绝或者阻碍
明示禁止分句的触发与排除
-/
def assess_d2738782f38e_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "拒绝或者阻碍").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_d2738782f38e_15 (s c e : Bool) (f : String → Option Bool) :
    assess_d2738782f38e_15 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "拒绝或者阻碍" = some true := by
  cases h : f "拒绝或者阻碍" with
  | none => simp [assess_d2738782f38e_15, h]
  | some v => cases v <;> simp [assess_d2738782f38e_15, h, and_assoc]
example : assess_d2738782f38e_15 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_d2738782f38e_15 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_d2738782f38e_15 true true false (fun _ => none) = none := by decide
example : assess_d2738782f38e_15 true true true (fun _ => some true) = none := by decide
example : assess_d2738782f38e_15 true false false (fun _ => some true) = none := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第三十七条（节选）　不得转运他地
明示禁止分句的触发与排除
-/
def assess_d2738782f38e_37 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "转运他地").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_d2738782f38e_37 (s c e : Bool) (f : String → Option Bool) :
    assess_d2738782f38e_37 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "转运他地" = some true := by
  cases h : f "转运他地" with
  | none => simp [assess_d2738782f38e_37, h]
  | some v => cases v <;> simp [assess_d2738782f38e_37, h, and_assoc]
example : assess_d2738782f38e_37 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_d2738782f38e_37 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_d2738782f38e_37 true true false (fun _ => none) = none := by decide
example : assess_d2738782f38e_37 true true true (fun _ => some true) = none := by decide
example : assess_d2738782f38e_37 true false false (fun _ => some true) = none := by decide

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第五条（节选）　禁止任何形式的家庭暴力
禁止性分句的行为核对
-/
def assess_861fa29a8974_5 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "任何形式的家庭暴力").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_861fa29a8974_5 (s c e : Bool) (f : String → Option Bool) :
    assess_861fa29a8974_5 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "任何形式的家庭暴力" = some true := by
  cases h : f "任何形式的家庭暴力" with
  | none => simp [assess_861fa29a8974_5, h]
  | some v => cases v <;> simp [assess_861fa29a8974_5, h, and_assoc]
example : assess_861fa29a8974_5 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_861fa29a8974_5 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_861fa29a8974_5 true true false (fun _ => none) = none := by decide
example : assess_861fa29a8974_5 true true true (fun _ => some true) = none := by decide
example : assess_861fa29a8974_5 true false false (fun _ => some true) = none := by decide

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第九条（节选）　应当进行地震安全性评价以外的一般建设工程
明示应办分句的履行与缺失
-/
def assess_d934c067feff_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "进行地震安全性评价以外的一般建设工程").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_d934c067feff_9 (s c e : Bool) (f : String → Option Bool) :
    assess_d934c067feff_9 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "进行地震安全性评价以外的一般建设工程" = some true := by
  cases h : f "进行地震安全性评价以外的一般建设工程" with
  | none => simp [assess_d934c067feff_9, h]
  | some v => cases v <;> simp [assess_d934c067feff_9, h, and_assoc]
example : assess_d934c067feff_9 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_d934c067feff_9 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_d934c067feff_9 true true false (fun _ => none) = none := by decide
example : assess_d934c067feff_9 true true true (fun _ => some true) = none := by decide
example : assess_d934c067feff_9 true false false (fun _ => some true) = none := by decide

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第三十一条（节选）　可以预警的自然灾害、事故灾难或者公共卫生事件
明示选择分句的行使与保留
-/
def assess_3d2631f4608e_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "预警的自然灾害、事故灾难或者公共卫生事件").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_3d2631f4608e_31 (s c e : Bool) (f : String → Option Bool) :
    assess_3d2631f4608e_31 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "预警的自然灾害、事故灾难或者公共卫生事件" = some true := by
  cases h : f "预警的自然灾害、事故灾难或者公共卫生事件" with
  | none => simp [assess_3d2631f4608e_31, h]
  | some v => cases v <;> simp [assess_3d2631f4608e_31, h, and_assoc]
example : assess_3d2631f4608e_31 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_3d2631f4608e_31 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_3d2631f4608e_31 true true false (fun _ => none) = none := by decide
example : assess_3d2631f4608e_31 true true true (fun _ => some true) = none := by decide
example : assess_3d2631f4608e_31 true false false (fun _ => some true) = none := by decide

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第三十七条（节选）　应当加强法治教育和道德教育
明示应办分句的履行与缺失
-/
def assess_7b990d1ddba2_37 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "加强法治教育和道德教育").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_7b990d1ddba2_37 (s c e : Bool) (f : String → Option Bool) :
    assess_7b990d1ddba2_37 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "加强法治教育和道德教育" = some true := by
  cases h : f "加强法治教育和道德教育" with
  | none => simp [assess_7b990d1ddba2_37, h]
  | some v => cases v <;> simp [assess_7b990d1ddba2_37, h, and_assoc]
example : assess_7b990d1ddba2_37 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_7b990d1ddba2_37 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_7b990d1ddba2_37 true true false (fun _ => none) = none := by decide
example : assess_7b990d1ddba2_37 true true true (fun _ => some true) = none := by decide
example : assess_7b990d1ddba2_37 true false false (fun _ => some true) = none := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第十一条（节选）　应当配备具有相应资格的专职测报员
明示应办分句的履行与缺失
-/
def assess_633c78c6f876_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "配备具有相应资格的专职测报员").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_633c78c6f876_11 (s c e : Bool) (f : String → Option Bool) :
    assess_633c78c6f876_11 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "配备具有相应资格的专职测报员" = some true := by
  cases h : f "配备具有相应资格的专职测报员" with
  | none => simp [assess_633c78c6f876_11, h]
  | some v => cases v <;> simp [assess_633c78c6f876_11, h, and_assoc]
example : assess_633c78c6f876_11 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_633c78c6f876_11 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_633c78c6f876_11 true true false (fun _ => none) = none := by decide
example : assess_633c78c6f876_11 true true true (fun _ => some true) = none := by decide
example : assess_633c78c6f876_11 true false false (fun _ => some true) = none := by decide

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第二十六条（节选）　应当符合伦理原则
明示应办分句的履行与缺失
-/
def assess_85c5596222b0_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合伦理原则").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_85c5596222b0_26 (s c e : Bool) (f : String → Option Bool) :
    assess_85c5596222b0_26 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合伦理原则" = some true := by
  cases h : f "符合伦理原则" with
  | none => simp [assess_85c5596222b0_26, h]
  | some v => cases v <;> simp [assess_85c5596222b0_26, h, and_assoc]
example : assess_85c5596222b0_26 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_85c5596222b0_26 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_85c5596222b0_26 true true false (fun _ => none) = none := by decide
example : assess_85c5596222b0_26 true true true (fun _ => some true) = none := by decide
example : assess_85c5596222b0_26 true false false (fun _ => some true) = none := by decide

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第七条（节选）　应当向施术单位提供本人身份证和县级以上民政、公安部门出具的证明或者人民法院生效的裁判文书
明示应办分句的履行与缺失
-/
def assess_53e39423bf9b_7 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "向施术单位提供本人身份证和县级以上民政、公安部门出具的证明或者人民法院生效的裁判文书").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_53e39423bf9b_7 (s c e : Bool) (f : String → Option Bool) :
    assess_53e39423bf9b_7 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "向施术单位提供本人身份证和县级以上民政、公安部门出具的证明或者人民法院生效的裁判文书" = some true := by
  cases h : f "向施术单位提供本人身份证和县级以上民政、公安部门出具的证明或者人民法院生效的裁判文书" with
  | none => simp [assess_53e39423bf9b_7, h]
  | some v => cases v <;> simp [assess_53e39423bf9b_7, h, and_assoc]
example : assess_53e39423bf9b_7 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_53e39423bf9b_7 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_53e39423bf9b_7 true true false (fun _ => none) = none := by decide
example : assess_53e39423bf9b_7 true true true (fun _ => some true) = none := by decide
example : assess_53e39423bf9b_7 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
