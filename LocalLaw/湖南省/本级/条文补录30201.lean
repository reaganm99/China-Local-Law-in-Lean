import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第十八条（节选）　鼓励企业在自贸试验区设立总部、地区总部及研发中心、结算中心和物流中心
明示鼓励分句的参与记录
-/
def assess_d2f6b02d9abf_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "企业在自贸试验区设立总部、地区总部及研发中心、结算中心和物流中心").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_d2f6b02d9abf_18 (s c e : Bool) (f : String → Option Bool) :
    assess_d2f6b02d9abf_18 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "企业在自贸试验区设立总部、地区总部及研发中心、结算中心和物流中心" = some true := by
  cases h : f "企业在自贸试验区设立总部、地区总部及研发中心、结算中心和物流中心" with
  | none => simp [assess_d2f6b02d9abf_18, h]
  | some v => cases v <;> simp [assess_d2f6b02d9abf_18, h, and_assoc]
example : assess_d2f6b02d9abf_18 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_d2f6b02d9abf_18 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_d2f6b02d9abf_18 true true false (fun _ => none) = none := by decide
example : assess_d2f6b02d9abf_18 true true true (fun _ => some true) = none := by decide
example : assess_d2f6b02d9abf_18 true false false (fun _ => some true) = none := by decide

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第十二条（节选）　不得批准引入
明示禁止分句的触发与排除
-/
def assess_a23e6517915b_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "批准引入").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_a23e6517915b_12 (s c e : Bool) (f : String → Option Bool) :
    assess_a23e6517915b_12 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "批准引入" = some true := by
  cases h : f "批准引入" with
  | none => simp [assess_a23e6517915b_12, h]
  | some v => cases v <;> simp [assess_a23e6517915b_12, h, and_assoc]
example : assess_a23e6517915b_12 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_a23e6517915b_12 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_a23e6517915b_12 true true false (fun _ => none) = none := by decide
example : assess_a23e6517915b_12 true true true (fun _ => some true) = none := by decide
example : assess_a23e6517915b_12 true false false (fun _ => some true) = none := by decide

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第九条（节选）　应当将预防和制止家庭暴力纳入业务培训和工作统计
明示应办分句的履行与缺失
-/
def assess_953d6b5ac9f7_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "将预防和制止家庭暴力纳入业务培训和工作统计").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_953d6b5ac9f7_9 (s c e : Bool) (f : String → Option Bool) :
    assess_953d6b5ac9f7_9 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "将预防和制止家庭暴力纳入业务培训和工作统计" = some true := by
  cases h : f "将预防和制止家庭暴力纳入业务培训和工作统计" with
  | none => simp [assess_953d6b5ac9f7_9, h]
  | some v => cases v <;> simp [assess_953d6b5ac9f7_9, h, and_assoc]
example : assess_953d6b5ac9f7_9 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_953d6b5ac9f7_9 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_953d6b5ac9f7_9 true true false (fun _ => none) = none := by decide
example : assess_953d6b5ac9f7_9 true true true (fun _ => some true) = none := by decide
example : assess_953d6b5ac9f7_9 true false false (fun _ => some true) = none := by decide

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第十三条（节选）　应当通知社区民警和村（居）民委员会对加害人、受害人进行查访
明示应办分句的履行与缺失
-/
def assess_953d6b5ac9f7_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "通知社区民警和村（居）民委员会对加害人、受害人进行查访").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_953d6b5ac9f7_13 (s c e : Bool) (f : String → Option Bool) :
    assess_953d6b5ac9f7_13 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "通知社区民警和村（居）民委员会对加害人、受害人进行查访" = some true := by
  cases h : f "通知社区民警和村（居）民委员会对加害人、受害人进行查访" with
  | none => simp [assess_953d6b5ac9f7_13, h]
  | some v => cases v <;> simp [assess_953d6b5ac9f7_13, h, and_assoc]
example : assess_953d6b5ac9f7_13 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_953d6b5ac9f7_13 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_953d6b5ac9f7_13 true true false (fun _ => none) = none := by decide
example : assess_953d6b5ac9f7_13 true true true (fun _ => some true) = none := by decide
example : assess_953d6b5ac9f7_13 true false false (fun _ => some true) = none := by decide

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第二十五条（节选）　可以免作健康检查
明示选择分句的行使与保留
-/
def assess_48b801e6f720_25 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "免作健康检查").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_48b801e6f720_25 (s c e : Bool) (f : String → Option Bool) :
    assess_48b801e6f720_25 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "免作健康检查" = some true := by
  cases h : f "免作健康检查" with
  | none => simp [assess_48b801e6f720_25, h]
  | some v => cases v <;> simp [assess_48b801e6f720_25, h, and_assoc]
example : assess_48b801e6f720_25 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_48b801e6f720_25 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_48b801e6f720_25 true true false (fun _ => none) = none := by decide
example : assess_48b801e6f720_25 true true true (fun _ => some true) = none := by decide
example : assess_48b801e6f720_25 true false false (fun _ => some true) = none := by decide

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第十条（节选）　上级人民政府应当帮助民族自治地方发展水利事业
明示应办分句的履行与缺失
-/
def assess_643b93908dd5_10 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "帮助民族自治地方发展水利事业").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_643b93908dd5_10 (s c e : Bool) (f : String → Option Bool) :
    assess_643b93908dd5_10 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "帮助民族自治地方发展水利事业" = some true := by
  cases h : f "帮助民族自治地方发展水利事业" with
  | none => simp [assess_643b93908dd5_10, h]
  | some v => cases v <;> simp [assess_643b93908dd5_10, h, and_assoc]
example : assess_643b93908dd5_10 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_643b93908dd5_10 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_643b93908dd5_10 true true false (fun _ => none) = none := by decide
example : assess_643b93908dd5_10 true true true (fun _ => some true) = none := by decide
example : assess_643b93908dd5_10 true false false (fun _ => some true) = none := by decide

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第十九条（节选）　应当予以制止
明示应办分句的履行与缺失
-/
def assess_796b1feae33f_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "予以制止").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_796b1feae33f_19 (s c e : Bool) (f : String → Option Bool) :
    assess_796b1feae33f_19 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "予以制止" = some true := by
  cases h : f "予以制止" with
  | none => simp [assess_796b1feae33f_19, h]
  | some v => cases v <;> simp [assess_796b1feae33f_19, h, and_assoc]
example : assess_796b1feae33f_19 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_796b1feae33f_19 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_796b1feae33f_19 true true false (fun _ => none) = none := by decide
example : assess_796b1feae33f_19 true true true (fun _ => some true) = none := by decide
example : assess_796b1feae33f_19 true false false (fun _ => some true) = none := by decide

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第十二条（节选）　鼓励高等学校结合教学和科研
明示鼓励分句的参与记录
-/
def assess_d743c0f69e36_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "高等学校结合教学和科研").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_d743c0f69e36_12 (s c e : Bool) (f : String → Option Bool) :
    assess_d743c0f69e36_12 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "高等学校结合教学和科研" = some true := by
  cases h : f "高等学校结合教学和科研" with
  | none => simp [assess_d743c0f69e36_12, h]
  | some v => cases v <;> simp [assess_d743c0f69e36_12, h, and_assoc]
example : assess_d743c0f69e36_12 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_d743c0f69e36_12 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_d743c0f69e36_12 true true false (fun _ => none) = none := by decide
example : assess_d743c0f69e36_12 true true true (fun _ => some true) = none := by decide
example : assess_d743c0f69e36_12 true false false (fun _ => some true) = none := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第五条（节选）　应当定期组织从业人员参加法律法规、专业知识、专业技能等培训和相关学科继续教育
明示应办分句的履行与缺失
-/
def assess_6541e4dba106_5 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "定期组织从业人员参加法律法规、专业知识、专业技能等培训和相关学科继续教育").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_6541e4dba106_5 (s c e : Bool) (f : String → Option Bool) :
    assess_6541e4dba106_5 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "定期组织从业人员参加法律法规、专业知识、专业技能等培训和相关学科继续教育" = some true := by
  cases h : f "定期组织从业人员参加法律法规、专业知识、专业技能等培训和相关学科继续教育" with
  | none => simp [assess_6541e4dba106_5, h]
  | some v => cases v <;> simp [assess_6541e4dba106_5, h, and_assoc]
example : assess_6541e4dba106_5 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_6541e4dba106_5 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_6541e4dba106_5 true true false (fun _ => none) = none := by decide
example : assess_6541e4dba106_5 true true true (fun _ => some true) = none := by decide
example : assess_6541e4dba106_5 true false false (fun _ => some true) = none := by decide

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第二十六条（节选）　有权予以批评教育
明示权利分句的行使与保留
-/
def assess_1a7c0d9fe3ff_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "予以批评教育").map fun occurred => if occurred then "已行使该权利" else "未行使该权利"
  else none
theorem rule_1a7c0d9fe3ff_26 (s c e : Bool) (f : String → Option Bool) :
    assess_1a7c0d9fe3ff_26 s c e f = some "已行使该权利" ↔
    s = true ∧ c = true ∧ e = false ∧ f "予以批评教育" = some true := by
  cases h : f "予以批评教育" with
  | none => simp [assess_1a7c0d9fe3ff_26, h]
  | some v => cases v <;> simp [assess_1a7c0d9fe3ff_26, h, and_assoc]
example : assess_1a7c0d9fe3ff_26 true true false (fun _ => some true) = some "已行使该权利" := by decide
example : assess_1a7c0d9fe3ff_26 true true false (fun _ => some false) = some "未行使该权利" := by decide
example : assess_1a7c0d9fe3ff_26 true true false (fun _ => none) = none := by decide
example : assess_1a7c0d9fe3ff_26 true true true (fun _ => some true) = none := by decide
example : assess_1a7c0d9fe3ff_26 true false false (fun _ => some true) = none := by decide

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第二十六条（节选）　不得挪作他用
明示禁止分句的触发与排除
-/
def assess_c7d028f60503_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "挪作他用").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_c7d028f60503_26 (s c e : Bool) (f : String → Option Bool) :
    assess_c7d028f60503_26 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "挪作他用" = some true := by
  cases h : f "挪作他用" with
  | none => simp [assess_c7d028f60503_26, h]
  | some v => cases v <;> simp [assess_c7d028f60503_26, h, and_assoc]
example : assess_c7d028f60503_26 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_c7d028f60503_26 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_c7d028f60503_26 true true false (fun _ => none) = none := by decide
example : assess_c7d028f60503_26 true true true (fun _ => some true) = none := by decide
example : assess_c7d028f60503_26 true false false (fun _ => some true) = none := by decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第二十条（节选）　应当妥善保管、及时回收用于承载、包装、铺垫、支撑、加固设备的松木材料
明示应办分句的履行与缺失
-/
def assess_0dada6e1046a_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "妥善保管、及时回收用于承载、包装、铺垫、支撑、加固设备的松木材料").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0dada6e1046a_20 (s c e : Bool) (f : String → Option Bool) :
    assess_0dada6e1046a_20 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "妥善保管、及时回收用于承载、包装、铺垫、支撑、加固设备的松木材料" = some true := by
  cases h : f "妥善保管、及时回收用于承载、包装、铺垫、支撑、加固设备的松木材料" with
  | none => simp [assess_0dada6e1046a_20, h]
  | some v => cases v <;> simp [assess_0dada6e1046a_20, h, and_assoc]
example : assess_0dada6e1046a_20 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0dada6e1046a_20 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0dada6e1046a_20 true true false (fun _ => none) = none := by decide
example : assess_0dada6e1046a_20 true true true (fun _ => some true) = none := by decide
example : assess_0dada6e1046a_20 true false false (fun _ => some true) = none := by decide

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第十七条（节选）　应当征求两型社会建设试验区领导协调工作机构的意见
明示应办分句的履行与缺失
-/
def assess_e14b7212c4f1_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "征求两型社会建设试验区领导协调工作机构的意见").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_e14b7212c4f1_17 (s c e : Bool) (f : String → Option Bool) :
    assess_e14b7212c4f1_17 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "征求两型社会建设试验区领导协调工作机构的意见" = some true := by
  cases h : f "征求两型社会建设试验区领导协调工作机构的意见" with
  | none => simp [assess_e14b7212c4f1_17, h]
  | some v => cases v <;> simp [assess_e14b7212c4f1_17, h, and_assoc]
example : assess_e14b7212c4f1_17 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_e14b7212c4f1_17 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_e14b7212c4f1_17 true true false (fun _ => none) = none := by decide
example : assess_e14b7212c4f1_17 true true true (fun _ => some true) = none := by decide
example : assess_e14b7212c4f1_17 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
