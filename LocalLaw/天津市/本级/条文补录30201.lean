import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第六十二条（节选）　禁止违法违规买卖、利用宅基地
禁止性分句的行为核对
-/
def assess_a8975c7c9aa4_62 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "违法违规买卖、利用宅基地").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_a8975c7c9aa4_62 (s c e : Bool) (f : String → Option Bool) :
    assess_a8975c7c9aa4_62 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "违法违规买卖、利用宅基地" = some true := by
  cases h : f "违法违规买卖、利用宅基地" with
  | none => simp [assess_a8975c7c9aa4_62, h]
  | some v => cases v <;> simp [assess_a8975c7c9aa4_62, h, and_assoc]
example : assess_a8975c7c9aa4_62 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_a8975c7c9aa4_62 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_a8975c7c9aa4_62 true true false (fun _ => none) = none := by decide
example : assess_a8975c7c9aa4_62 true true true (fun _ => some true) = none := by decide
example : assess_a8975c7c9aa4_62 true false false (fun _ => some true) = none := by decide

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第十四条（节选）　本市鼓励安全生产科学技术研究
明示鼓励分句的参与记录
-/
def assess_7628bfb9f148_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "安全生产科学技术研究").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_7628bfb9f148_14 (s c e : Bool) (f : String → Option Bool) :
    assess_7628bfb9f148_14 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "安全生产科学技术研究" = some true := by
  cases h : f "安全生产科学技术研究" with
  | none => simp [assess_7628bfb9f148_14, h]
  | some v => cases v <;> simp [assess_7628bfb9f148_14, h, and_assoc]
example : assess_7628bfb9f148_14 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_7628bfb9f148_14 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_7628bfb9f148_14 true true false (fun _ => none) = none := by decide
example : assess_7628bfb9f148_14 true true true (fun _ => some true) = none := by decide
example : assess_7628bfb9f148_14 true false false (fun _ => some true) = none := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第二十一条（节选）　应当暂停对外开放和举办集体宗教活动
明示应办分句的履行与缺失
-/
def assess_8b3b780d39d7_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "暂停对外开放和举办集体宗教活动").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_8b3b780d39d7_21 (s c e : Bool) (f : String → Option Bool) :
    assess_8b3b780d39d7_21 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "暂停对外开放和举办集体宗教活动" = some true := by
  cases h : f "暂停对外开放和举办集体宗教活动" with
  | none => simp [assess_8b3b780d39d7_21, h]
  | some v => cases v <;> simp [assess_8b3b780d39d7_21, h, and_assoc]
example : assess_8b3b780d39d7_21 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_8b3b780d39d7_21 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_8b3b780d39d7_21 true true false (fun _ => none) = none := by decide
example : assess_8b3b780d39d7_21 true true true (fun _ => some true) = none := by decide
example : assess_8b3b780d39d7_21 true false false (fun _ => some true) = none := by decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第三十五条（节选）　可以对违法的客运出租汽车经营者或者驾驶员依法予以处罚
明示选择分句的行使与保留
-/
def assess_1dfc1a041c05_35 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对违法的客运出租汽车经营者或者驾驶员依法予以处罚").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_1dfc1a041c05_35 (s c e : Bool) (f : String → Option Bool) :
    assess_1dfc1a041c05_35 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对违法的客运出租汽车经营者或者驾驶员依法予以处罚" = some true := by
  cases h : f "对违法的客运出租汽车经营者或者驾驶员依法予以处罚" with
  | none => simp [assess_1dfc1a041c05_35, h]
  | some v => cases v <;> simp [assess_1dfc1a041c05_35, h, and_assoc]
example : assess_1dfc1a041c05_35 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_1dfc1a041c05_35 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_1dfc1a041c05_35 true true false (fun _ => none) = none := by decide
example : assess_1dfc1a041c05_35 true true true (fun _ => some true) = none := by decide
example : assess_1dfc1a041c05_35 true false false (fun _ => some true) = none := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第十三条（节选）　不得挪作他用
明示禁止分句的触发与排除
-/
def assess_a0e88c5e36be_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "挪作他用").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_a0e88c5e36be_13 (s c e : Bool) (f : String → Option Bool) :
    assess_a0e88c5e36be_13 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "挪作他用" = some true := by
  cases h : f "挪作他用" with
  | none => simp [assess_a0e88c5e36be_13, h]
  | some v => cases v <;> simp [assess_a0e88c5e36be_13, h, and_assoc]
example : assess_a0e88c5e36be_13 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_a0e88c5e36be_13 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_a0e88c5e36be_13 true true false (fun _ => none) = none := by decide
example : assess_a0e88c5e36be_13 true true true (fun _ => some true) = none := by decide
example : assess_a0e88c5e36be_13 true false false (fun _ => some true) = none := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第五十三条（节选）　不得排入城镇污水管网或者直接排入水体
明示禁止分句的触发与排除
-/
def assess_6796228f520e_53 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "排入城镇污水管网或者直接排入水体").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_6796228f520e_53 (s c e : Bool) (f : String → Option Bool) :
    assess_6796228f520e_53 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "排入城镇污水管网或者直接排入水体" = some true := by
  cases h : f "排入城镇污水管网或者直接排入水体" with
  | none => simp [assess_6796228f520e_53, h]
  | some v => cases v <;> simp [assess_6796228f520e_53, h, and_assoc]
example : assess_6796228f520e_53 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_6796228f520e_53 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_6796228f520e_53 true true false (fun _ => none) = none := by decide
example : assess_6796228f520e_53 true true true (fun _ => some true) = none := by decide
example : assess_6796228f520e_53 true false false (fun _ => some true) = none := by decide

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第三十条（节选）　可以依法扣押涉案船舶
明示选择分句的行使与保留
-/
def assess_93b9635b56c0_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法扣押涉案船舶").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_93b9635b56c0_30 (s c e : Bool) (f : String → Option Bool) :
    assess_93b9635b56c0_30 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法扣押涉案船舶" = some true := by
  cases h : f "依法扣押涉案船舶" with
  | none => simp [assess_93b9635b56c0_30, h]
  | some v => cases v <;> simp [assess_93b9635b56c0_30, h, and_assoc]
example : assess_93b9635b56c0_30 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_93b9635b56c0_30 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_93b9635b56c0_30 true true false (fun _ => none) = none := by decide
example : assess_93b9635b56c0_30 true true true (fun _ => some true) = none := by decide
example : assess_93b9635b56c0_30 true false false (fun _ => some true) = none := by decide

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第二十四条（节选）　应当符合产品质量的有关规范和标准
明示应办分句的履行与缺失
-/
def assess_cdf1fbc5e57d_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合产品质量的有关规范和标准").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_cdf1fbc5e57d_24 (s c e : Bool) (f : String → Option Bool) :
    assess_cdf1fbc5e57d_24 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合产品质量的有关规范和标准" = some true := by
  cases h : f "符合产品质量的有关规范和标准" with
  | none => simp [assess_cdf1fbc5e57d_24, h]
  | some v => cases v <;> simp [assess_cdf1fbc5e57d_24, h, and_assoc]
example : assess_cdf1fbc5e57d_24 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_cdf1fbc5e57d_24 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_cdf1fbc5e57d_24 true true false (fun _ => none) = none := by decide
example : assess_cdf1fbc5e57d_24 true true true (fun _ => some true) = none := by decide
example : assess_cdf1fbc5e57d_24 true false false (fun _ => some true) = none := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第四十一条（节选）　不得推荐或者监制、监销特种设备
明示禁止分句的触发与排除
-/
def assess_d171608ee244_41 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "推荐或者监制、监销特种设备").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_d171608ee244_41 (s c e : Bool) (f : String → Option Bool) :
    assess_d171608ee244_41 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "推荐或者监制、监销特种设备" = some true := by
  cases h : f "推荐或者监制、监销特种设备" with
  | none => simp [assess_d171608ee244_41, h]
  | some v => cases v <;> simp [assess_d171608ee244_41, h, and_assoc]
example : assess_d171608ee244_41 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_d171608ee244_41 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_d171608ee244_41 true true false (fun _ => none) = none := by decide
example : assess_d171608ee244_41 true true true (fun _ => some true) = none := by decide
example : assess_d171608ee244_41 true false false (fun _ => some true) = none := by decide

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第二十八条（节选）　不得改变用途或者非法转让
明示禁止分句的触发与排除
-/
def assess_f9fb3963a707_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "改变用途或者非法转让").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_f9fb3963a707_28 (s c e : Bool) (f : String → Option Bool) :
    assess_f9fb3963a707_28 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "改变用途或者非法转让" = some true := by
  cases h : f "改变用途或者非法转让" with
  | none => simp [assess_f9fb3963a707_28, h]
  | some v => cases v <;> simp [assess_f9fb3963a707_28, h, and_assoc]
example : assess_f9fb3963a707_28 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_f9fb3963a707_28 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_f9fb3963a707_28 true true false (fun _ => none) = none := by decide
example : assess_f9fb3963a707_28 true true true (fun _ => some true) = none := by decide
example : assess_f9fb3963a707_28 true false false (fun _ => some true) = none := by decide

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第八条（节选）　鼓励单位和个人向见义勇为人员及其家庭捐赠财物和提供志愿服务
明示鼓励分句的参与记录
-/
def assess_43572fc1f7f1_8 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "单位和个人向见义勇为人员及其家庭捐赠财物和提供志愿服务").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_43572fc1f7f1_8 (s c e : Bool) (f : String → Option Bool) :
    assess_43572fc1f7f1_8 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "单位和个人向见义勇为人员及其家庭捐赠财物和提供志愿服务" = some true := by
  cases h : f "单位和个人向见义勇为人员及其家庭捐赠财物和提供志愿服务" with
  | none => simp [assess_43572fc1f7f1_8, h]
  | some v => cases v <;> simp [assess_43572fc1f7f1_8, h, and_assoc]
example : assess_43572fc1f7f1_8 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_43572fc1f7f1_8 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_43572fc1f7f1_8 true true false (fun _ => none) = none := by decide
example : assess_43572fc1f7f1_8 true true true (fun _ => some true) = none := by decide
example : assess_43572fc1f7f1_8 true false false (fun _ => some true) = none := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第二十四条（节选）　旅客应当持有效客票凭证乘车
明示应办分句的履行与缺失
-/
def assess_b31ded5f9ff3_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "持有效客票凭证乘车").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_b31ded5f9ff3_24 (s c e : Bool) (f : String → Option Bool) :
    assess_b31ded5f9ff3_24 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "持有效客票凭证乘车" = some true := by
  cases h : f "持有效客票凭证乘车" with
  | none => simp [assess_b31ded5f9ff3_24, h]
  | some v => cases v <;> simp [assess_b31ded5f9ff3_24, h, and_assoc]
example : assess_b31ded5f9ff3_24 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_b31ded5f9ff3_24 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_b31ded5f9ff3_24 true true false (fun _ => none) = none := by decide
example : assess_b31ded5f9ff3_24 true true true (fun _ => some true) = none := by decide
example : assess_b31ded5f9ff3_24 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
