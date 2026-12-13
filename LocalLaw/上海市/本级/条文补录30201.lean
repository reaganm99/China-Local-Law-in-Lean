import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第二十条（节选）　应当全面、客观、公正
明示应办分句的履行与缺失
-/
def assess_36f69333fd7f_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "全面、客观、公正").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_36f69333fd7f_20 (s c e : Bool) (f : String → Option Bool) :
    assess_36f69333fd7f_20 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "全面、客观、公正" = some true := by
  cases h : f "全面、客观、公正" with
  | none => simp [assess_36f69333fd7f_20, h]
  | some v => cases v <;> simp [assess_36f69333fd7f_20, h, and_assoc]
example : assess_36f69333fd7f_20 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_36f69333fd7f_20 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_36f69333fd7f_20 true true false (fun _ => none) = none := by decide
example : assess_36f69333fd7f_20 true true true (fun _ => some true) = none := by decide
example : assess_36f69333fd7f_20 true false false (fun _ => some true) = none := by decide

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第十一条（节选）　本市鼓励安全生产科学技术研究
明示鼓励分句的参与记录
-/
def assess_52431c4bad2c_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "安全生产科学技术研究").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_52431c4bad2c_11 (s c e : Bool) (f : String → Option Bool) :
    assess_52431c4bad2c_11 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "安全生产科学技术研究" = some true := by
  cases h : f "安全生产科学技术研究" with
  | none => simp [assess_52431c4bad2c_11, h]
  | some v => cases v <;> simp [assess_52431c4bad2c_11, h, and_assoc]
example : assess_52431c4bad2c_11 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_52431c4bad2c_11 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_52431c4bad2c_11 true true false (fun _ => none) = none := by decide
example : assess_52431c4bad2c_11 true true true (fun _ => some true) = none := by decide
example : assess_52431c4bad2c_11 true false false (fun _ => some true) = none := by decide

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第十七条（节选）　农业科研单位和有关学校应当把农业生产中需要解决的技术问题列为研究课题
明示应办分句的履行与缺失
-/
def assess_ddc7d9b8d56c_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "把农业生产中需要解决的技术问题列为研究课题").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_ddc7d9b8d56c_17 (s c e : Bool) (f : String → Option Bool) :
    assess_ddc7d9b8d56c_17 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "把农业生产中需要解决的技术问题列为研究课题" = some true := by
  cases h : f "把农业生产中需要解决的技术问题列为研究课题" with
  | none => simp [assess_ddc7d9b8d56c_17, h]
  | some v => cases v <;> simp [assess_ddc7d9b8d56c_17, h, and_assoc]
example : assess_ddc7d9b8d56c_17 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_ddc7d9b8d56c_17 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_ddc7d9b8d56c_17 true true false (fun _ => none) = none := by decide
example : assess_ddc7d9b8d56c_17 true true true (fun _ => some true) = none := by decide
example : assess_ddc7d9b8d56c_17 true false false (fun _ => some true) = none := by decide

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第五十一条（节选）　鼓励高等学校、职业学校（含技工学校）、职业技能培训机构与用人单位建立校企合作、产教融合的人才培养机制
明示鼓励分句的参与记录
-/
def assess_cec54cbf2876_51 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "高等学校、职业学校（含技工学校）、职业技能培训机构与用人单位建立校企合作、产教融合的人才培养机制").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_cec54cbf2876_51 (s c e : Bool) (f : String → Option Bool) :
    assess_cec54cbf2876_51 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "高等学校、职业学校（含技工学校）、职业技能培训机构与用人单位建立校企合作、产教融合的人才培养机制" = some true := by
  cases h : f "高等学校、职业学校（含技工学校）、职业技能培训机构与用人单位建立校企合作、产教融合的人才培养机制" with
  | none => simp [assess_cec54cbf2876_51, h]
  | some v => cases v <;> simp [assess_cec54cbf2876_51, h, and_assoc]
example : assess_cec54cbf2876_51 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_cec54cbf2876_51 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_cec54cbf2876_51 true true false (fun _ => none) = none := by decide
example : assess_cec54cbf2876_51 true true true (fun _ => some true) = none := by decide
example : assess_cec54cbf2876_51 true false false (fun _ => some true) = none := by decide

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第五十二条（节选）　不得以新闻发布、广告推广等形式代替信息公开义务
明示禁止分句的触发与排除
-/
def assess_c72788648042_52 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "以新闻发布、广告推广等形式代替信息公开义务").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_c72788648042_52 (s c e : Bool) (f : String → Option Bool) :
    assess_c72788648042_52 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "以新闻发布、广告推广等形式代替信息公开义务" = some true := by
  cases h : f "以新闻发布、广告推广等形式代替信息公开义务" with
  | none => simp [assess_c72788648042_52, h]
  | some v => cases v <;> simp [assess_c72788648042_52, h, and_assoc]
example : assess_c72788648042_52 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_c72788648042_52 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_c72788648042_52 true true false (fun _ => none) = none := by decide
example : assess_c72788648042_52 true true true (fun _ => some true) = none := by decide
example : assess_c72788648042_52 true false false (fun _ => some true) = none := by decide

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第十三条（节选）　应当依法取得相应的经营许可证
明示应办分句的履行与缺失
-/
def assess_0ff6f9b14ffd_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法取得相应的经营许可证").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0ff6f9b14ffd_13 (s c e : Bool) (f : String → Option Bool) :
    assess_0ff6f9b14ffd_13 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法取得相应的经营许可证" = some true := by
  cases h : f "依法取得相应的经营许可证" with
  | none => simp [assess_0ff6f9b14ffd_13, h]
  | some v => cases v <;> simp [assess_0ff6f9b14ffd_13, h, and_assoc]
example : assess_0ff6f9b14ffd_13 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0ff6f9b14ffd_13 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0ff6f9b14ffd_13 true true false (fun _ => none) = none := by decide
example : assess_0ff6f9b14ffd_13 true true true (fun _ => some true) = none := by decide
example : assess_0ff6f9b14ffd_13 true false false (fun _ => some true) = none := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第六条（节选）　鼓励选育与引进适应本市自然条件的植物
明示鼓励分句的参与记录
-/
def assess_56ed3d6c96c9_6 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "选育与引进适应本市自然条件的植物").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_56ed3d6c96c9_6 (s c e : Bool) (f : String → Option Bool) :
    assess_56ed3d6c96c9_6 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "选育与引进适应本市自然条件的植物" = some true := by
  cases h : f "选育与引进适应本市自然条件的植物" with
  | none => simp [assess_56ed3d6c96c9_6, h]
  | some v => cases v <;> simp [assess_56ed3d6c96c9_6, h, and_assoc]
example : assess_56ed3d6c96c9_6 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_56ed3d6c96c9_6 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_56ed3d6c96c9_6 true true false (fun _ => none) = none := by decide
example : assess_56ed3d6c96c9_6 true true true (fun _ => some true) = none := by decide
example : assess_56ed3d6c96c9_6 true false false (fun _ => some true) = none := by decide

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第十二条（节选）　应当符合国家规定的程序和要求
明示应办分句的履行与缺失
-/
def assess_0b9a2e7e1cb4_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合国家规定的程序和要求").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0b9a2e7e1cb4_12 (s c e : Bool) (f : String → Option Bool) :
    assess_0b9a2e7e1cb4_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合国家规定的程序和要求" = some true := by
  cases h : f "符合国家规定的程序和要求" with
  | none => simp [assess_0b9a2e7e1cb4_12, h]
  | some v => cases v <;> simp [assess_0b9a2e7e1cb4_12, h, and_assoc]
example : assess_0b9a2e7e1cb4_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0b9a2e7e1cb4_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0b9a2e7e1cb4_12 true true false (fun _ => none) = none := by decide
example : assess_0b9a2e7e1cb4_12 true true true (fun _ => some true) = none := by decide
example : assess_0b9a2e7e1cb4_12 true false false (fun _ => some true) = none := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第四十七条（节选）　应当紧靠道路右侧
明示应办分句的履行与缺失
-/
def assess_6554fedcb342_47 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "紧靠道路右侧").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_6554fedcb342_47 (s c e : Bool) (f : String → Option Bool) :
    assess_6554fedcb342_47 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "紧靠道路右侧" = some true := by
  cases h : f "紧靠道路右侧" with
  | none => simp [assess_6554fedcb342_47, h]
  | some v => cases v <;> simp [assess_6554fedcb342_47, h, and_assoc]
example : assess_6554fedcb342_47 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_6554fedcb342_47 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_6554fedcb342_47 true true false (fun _ => none) = none := by decide
example : assess_6554fedcb342_47 true true true (fun _ => some true) = none := by decide
example : assess_6554fedcb342_47 true false false (fun _ => some true) = none := by decide

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第二十一条（节选）　可以采取迁地或者就地保护、重引入、建立资源库等措施
明示选择分句的行使与保留
-/
def assess_60f84f94d5f0_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "采取迁地或者就地保护、重引入、建立资源库等措施").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_60f84f94d5f0_21 (s c e : Bool) (f : String → Option Bool) :
    assess_60f84f94d5f0_21 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "采取迁地或者就地保护、重引入、建立资源库等措施" = some true := by
  cases h : f "采取迁地或者就地保护、重引入、建立资源库等措施" with
  | none => simp [assess_60f84f94d5f0_21, h]
  | some v => cases v <;> simp [assess_60f84f94d5f0_21, h, and_assoc]
example : assess_60f84f94d5f0_21 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_60f84f94d5f0_21 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_60f84f94d5f0_21 true true false (fun _ => none) = none := by decide
example : assess_60f84f94d5f0_21 true true true (fun _ => some true) = none := by decide
example : assess_60f84f94d5f0_21 true false false (fun _ => some true) = none := by decide

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第三十六条（节选）　临港新片区应当强化科技创新策源功能
明示应办分句的履行与缺失
-/
def assess_cfdad18b2283_36 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "强化科技创新策源功能").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_cfdad18b2283_36 (s c e : Bool) (f : String → Option Bool) :
    assess_cfdad18b2283_36 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "强化科技创新策源功能" = some true := by
  cases h : f "强化科技创新策源功能" with
  | none => simp [assess_cfdad18b2283_36, h]
  | some v => cases v <;> simp [assess_cfdad18b2283_36, h, and_assoc]
example : assess_cfdad18b2283_36 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_cfdad18b2283_36 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_cfdad18b2283_36 true true false (fun _ => none) = none := by decide
example : assess_cfdad18b2283_36 true true true (fun _ => some true) = none := by decide
example : assess_cfdad18b2283_36 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
