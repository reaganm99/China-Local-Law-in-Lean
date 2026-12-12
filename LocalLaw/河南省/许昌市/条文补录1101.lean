import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第七条（节选）　市、区人民政府应当制定水系保护应急预案，定期组织演练，做好应急准备。
并列三项任务
-/
def check_27ec65d568d8_7 : Rule := ⟨"市、区人民政府", "制定水系保护应急预案", "定期组织演练", ["做好应急准备"]⟩
theorem rule_27ec65d568d8_7 (x : Record) :
    review check_27ec65d568d8_7 x = .missing ↔ gap check_27ec65d568d8_7 x :=
  missing_iff check_27ec65d568d8_7 x
example : tests check_27ec65d568d8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第三十四条（节选）　市、县（市）、区人民政府应当定期开展政务服务常态化监测和效能评估工作，构建多元化监督评价体系。
并列两项任务
-/
def check_c8ebe208d210_34 : Rule := ⟨"市、县（市）、区人民政府", "定期开展政务服务常态化监测和效能评估工作", "构建多元化监督评价体系", []⟩
theorem rule_c8ebe208d210_34 (x : Record) :
    review check_c8ebe208d210_34 x = .missing ↔ gap check_c8ebe208d210_34 x :=
  missing_iff check_c8ebe208d210_34 x
example : tests check_c8ebe208d210_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第二十六条（节选）　市、县（市）、区人民政府及其相关部门、精神文明建设指导委员会办事机构应当建立长效机制，做好文明城市建设工作，推进文明单位、文明村镇、文明家庭等创建活动。
并列三项任务
-/
def check_f5baf8e9b95c_26 : Rule := ⟨"市、县（市）、区人民政府及其相关部门、精神文明建设指导委员会办事机构", "建立长效机制", "做好文明城市建设工作", ["推进文明单位、文明村镇、文明家庭等创建活动"]⟩
theorem rule_f5baf8e9b95c_26 (x : Record) :
    review check_f5baf8e9b95c_26 x = .missing ↔ gap check_f5baf8e9b95c_26 x :=
  missing_iff check_f5baf8e9b95c_26 x
example : tests check_f5baf8e9b95c_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第二十八条（节选）　市、县（市）、区人民政府应当加大对文明促进基础设施的投入，加强城乡基础设施、公共服务设施和无障碍设施的规划、建设和管理。
并列两项任务
-/
def check_f5baf8e9b95c_28 : Rule := ⟨"市、县（市）、区人民政府", "加大对文明促进基础设施的投入", "加强城乡基础设施、公共服务设施和无障碍设施的规划、建设和管理", []⟩
theorem rule_f5baf8e9b95c_28 (x : Record) :
    review check_f5baf8e9b95c_28 x = .missing ↔ gap check_f5baf8e9b95c_28 x :=
  missing_iff check_f5baf8e9b95c_28 x
example : tests check_f5baf8e9b95c_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第九条（节选）　市、县（市、区）人民政府应当加强规划引导，优化产业创新空间布局,推动高新技术产业开发区、创新型产业集群、农业科技园区等产业创新载体建设。
并列两项任务
-/
def check_feeca2d03bf8_9 : Rule := ⟨"市、县（市、区）人民政府", "加强规划引导", "优化产业创新空间布局,推动高新技术产业开发区、创新型产业集群、农业科技园区等产业创新载体建设", []⟩
theorem rule_feeca2d03bf8_9 (x : Record) :
    review check_feeca2d03bf8_9 x = .missing ↔ gap check_feeca2d03bf8_9 x :=
  missing_iff check_feeca2d03bf8_9 x
example : tests check_feeca2d03bf8_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第十条（节选）　市、县（市、区）人民政府科学技术主管部门应当建立健全科技创新引导促进和创新型企业梯次培育机制，引导创新要素向企业集聚，培育形成以创新龙头企业为引领、高新技术企业为支撑、科技型中小企业为基础的创新型企业集群。
并列三项任务
-/
def check_feeca2d03bf8_10 : Rule := ⟨"市、县（市、区）人民政府科学技术主管部门", "建立健全科技创新引导促进和创新型企业梯次培育机制", "引导创新要素向企业集聚", ["培育形成以创新龙头企业为引领、高新技术企业为支撑、科技型中小企业为基础的创新型企业集群"]⟩
theorem rule_feeca2d03bf8_10 (x : Record) :
    review check_feeca2d03bf8_10 x = .missing ↔ gap check_feeca2d03bf8_10 x :=
  missing_iff check_feeca2d03bf8_10 x
example : tests check_feeca2d03bf8_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第十四条（节选）　市、县（市、区）人民政府应当建立健全本土人才培养保障机制，加快高等院校、科研机构建设，完善学科设置和人才培养模式，保障符合本地产业创新发展需求的创新型、应用型、技能型人才有效供给。
并列四项任务
-/
def check_feeca2d03bf8_14 : Rule := ⟨"市、县（市、区）人民政府", "建立健全本土人才培养保障机制", "加快高等院校、科研机构建设", ["完善学科设置和人才培养模式", "保障符合本地产业创新发展需求的创新型、应用型、技能型人才有效供给"]⟩
theorem rule_feeca2d03bf8_14 (x : Record) :
    review check_feeca2d03bf8_14 x = .missing ↔ gap check_feeca2d03bf8_14 x :=
  missing_iff check_feeca2d03bf8_14 x
example : tests check_feeca2d03bf8_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立健全科技成果入乡转化机制，加强粮食增产、特色产业、生态环保等方面先进适用技术的示范、推广和普及，推动农业农村高质量发展。
并列三项任务
-/
def check_feeca2d03bf8_19 : Rule := ⟨"市、县（市、区）人民政府", "建立健全科技成果入乡转化机制", "加强粮食增产、特色产业、生态环保等方面先进适用技术的示范、推广和普及", ["推动农业农村高质量发展"]⟩
theorem rule_feeca2d03bf8_19 (x : Record) :
    review check_feeca2d03bf8_19 x = .missing ↔ gap check_feeca2d03bf8_19 x :=
  missing_iff check_feeca2d03bf8_19 x
example : tests check_feeca2d03bf8_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当创新财政科技投入方式，引导建立多元化科技投融资体系。
并列两项任务
-/
def check_feeca2d03bf8_22 : Rule := ⟨"市、县（市、区）人民政府", "创新财政科技投入方式", "引导建立多元化科技投融资体系", []⟩
theorem rule_feeca2d03bf8_22 (x : Record) :
    review check_feeca2d03bf8_22 x = .missing ↔ gap check_feeca2d03bf8_22 x :=
  missing_iff check_feeca2d03bf8_22 x
example : tests check_feeca2d03bf8_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当鼓励和引导企业、高等院校、科研机构等创新主体制定完善知识产权创造、运用、保护、管理、服务全链条制度，促进科技创新能力提升和成果保护。
并列两项任务
-/
def check_feeca2d03bf8_23 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和引导企业、高等院校、科研机构等创新主体制定完善知识产权创造、运用、保护、管理、服务全链条制度", "促进科技创新能力提升和成果保护", []⟩
theorem rule_feeca2d03bf8_23 (x : Record) :
    review check_feeca2d03bf8_23 x = .missing ↔ gap check_feeca2d03bf8_23 x :=
  missing_iff check_feeca2d03bf8_23 x
example : tests check_feeca2d03bf8_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第二十条（节选）　市、贾鲁河流域县级人民政府及其有关部门应当编制突发生态环境事件应急预案并按照规定备案，做好突发水污染事故的应急准备、应急处置和事后恢复等工作。
并列两项任务
-/
def check_603d82e533de_20 : Rule := ⟨"市、贾鲁河流域县级人民政府及其有关部门", "编制突发生态环境事件应急预案并按照规定备案", "做好突发水污染事故的应急准备、应急处置和事后恢复等工作", []⟩
theorem rule_603d82e533de_20 (x : Record) :
    review check_603d82e533de_20 x = .missing ↔ gap check_603d82e533de_20 x :=
  missing_iff check_603d82e533de_20 x
example : tests check_603d82e533de_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第二十一条（节选）　市、贾鲁河流域县级人民政府水行政主管部门应当加强贾鲁河流域控制性水工程、标准化堤防等防洪工程体系建设，实施病险水库水闸除险加固，加强防洪工程的运行管护，实行水量调度和防洪排涝的动态监测与数据信息共享，保障工程安全稳定运行。
并列五项任务
-/
def check_603d82e533de_21 : Rule := ⟨"市、贾鲁河流域县级人民政府水行政主管部门", "加强贾鲁河流域控制性水工程、标准化堤防等防洪工程体系建设", "实施病险水库水闸除险加固", ["加强防洪工程的运行管护", "实行水量调度和防洪排涝的动态监测与数据信息共享", "保障工程安全稳定运行"]⟩
theorem rule_603d82e533de_21 (x : Record) :
    review check_603d82e533de_21 x = .missing ↔ gap check_603d82e533de_21 x :=
  missing_iff check_603d82e533de_21 x
example : tests check_603d82e533de_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第十七条（节选）　许昌市、禹州市人民政府应当制定促进钧瓷文化产业创新发展的措施，优化钧瓷文化产业结构和布局，完善钧瓷文化产业供应链体系，推动钧瓷文化产业高质量发展。
并列四项任务
-/
def check_947351cf4aa2_17 : Rule := ⟨"许昌市、禹州市人民政府", "制定促进钧瓷文化产业创新发展的措施", "优化钧瓷文化产业结构和布局", ["完善钧瓷文化产业供应链体系", "推动钧瓷文化产业高质量发展"]⟩
theorem rule_947351cf4aa2_17 (x : Record) :
    review check_947351cf4aa2_17 x = .missing ↔ gap check_947351cf4aa2_17 x :=
  missing_iff check_947351cf4aa2_17 x
example : tests check_947351cf4aa2_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第二十一条（节选）　许昌市、禹州市人民政府应当组织有关部门依法开展钧瓷文化资源的调查、整理、建档和更新等工作，推动钧瓷文化资源进行数字化保护管理。
并列两项任务
-/
def check_947351cf4aa2_21 : Rule := ⟨"许昌市、禹州市人民政府", "组织有关部门依法开展钧瓷文化资源的调查、整理、建档和更新等工作", "推动钧瓷文化资源进行数字化保护管理", []⟩
theorem rule_947351cf4aa2_21 (x : Record) :
    review check_947351cf4aa2_21 x = .missing ↔ gap check_947351cf4aa2_21 x :=
  missing_iff check_947351cf4aa2_21 x
example : tests check_947351cf4aa2_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第二十八条（节选）　许昌市、禹州市人民政府应当建立健全钧瓷文化人才培养评价体系、引才聚才政策体系和人才发展优先保障机制、奖励激励机制等，支持钧瓷文化产业人才发展。
并列两项任务
-/
def check_947351cf4aa2_28 : Rule := ⟨"许昌市、禹州市人民政府", "建立健全钧瓷文化人才培养评价体系、引才聚才政策体系和人才发展优先保障机制、奖励激励机制等", "支持钧瓷文化产业人才发展", []⟩
theorem rule_947351cf4aa2_28 (x : Record) :
    review check_947351cf4aa2_28 x = .missing ↔ gap check_947351cf4aa2_28 x :=
  missing_iff check_947351cf4aa2_28 x
example : tests check_947351cf4aa2_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第三十条（节选）　许昌市、禹州市人民政府应当组织有关部门挖掘整合神垕古镇、禹县钧窑址、鸠山闵庄村等钧瓷文化资源，推动开发钧瓷文化观光、休闲、体验、研学等多种形式的文旅项目和多元化的钧瓷文创产品，提升钧瓷文化旅游的配套服务，促进钧瓷文旅文创融合发展。
并列四项任务
-/
def check_947351cf4aa2_30 : Rule := ⟨"许昌市、禹州市人民政府", "组织有关部门挖掘整合神垕古镇、禹县钧窑址、鸠山闵庄村等钧瓷文化资源", "推动开发钧瓷文化观光、休闲、体验、研学等多种形式的文旅项目和多元化的钧瓷文创产品", ["提升钧瓷文化旅游的配套服务", "促进钧瓷文旅文创融合发展"]⟩
theorem rule_947351cf4aa2_30 (x : Record) :
    review check_947351cf4aa2_30 x = .missing ↔ gap check_947351cf4aa2_30 x :=
  missing_iff check_947351cf4aa2_30 x
example : tests check_947351cf4aa2_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
