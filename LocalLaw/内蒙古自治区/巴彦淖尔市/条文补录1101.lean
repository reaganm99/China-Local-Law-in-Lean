import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第五条（节选）　市人民政府应当建立流域综合协调机制，统筹流域生态保护工作，协调跨地区跨部门重大事项；
并列三项任务
-/
def check_48e279dddc45_5 : Rule := ⟨"市人民政府", "建立流域综合协调机制", "统筹流域生态保护工作", ["协调跨地区跨部门重大事项"]⟩
theorem rule_48e279dddc45_5 (x : Record) :
    review check_48e279dddc45_5 x = .missing ↔ gap check_48e279dddc45_5 x :=
  missing_iff check_48e279dddc45_5 x
example : tests check_48e279dddc45_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第八条（节选）　市、旗县区人民政府应当鼓励、支持开展流域污染底泥治理、盐碱地改良改造、高效节水控水等先进适用技术的研究、开发和推广应用，提升科技创新支撑能力。
并列两项任务
-/
def check_48e279dddc45_8 : Rule := ⟨"市、旗县区人民政府", "鼓励、支持开展流域污染底泥治理、盐碱地改良改造、高效节水控水等先进适用技术的研究、开发和推广应用", "提升科技创新支撑能力", []⟩
theorem rule_48e279dddc45_8 (x : Record) :
    review check_48e279dddc45_8 x = .missing ↔ gap check_48e279dddc45_8 x :=
  missing_iff check_48e279dddc45_8 x
example : tests check_48e279dddc45_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第十五条（节选）　市、旗县区人民政府应当组织开展湿地保护与修复，合理配置水资源，保障湿地基本生态用水需求，维护湿地生态功能。
并列四项任务
-/
def check_48e279dddc45_15 : Rule := ⟨"市、旗县区人民政府", "组织开展湿地保护与修复", "合理配置水资源", ["保障湿地基本生态用水需求", "维护湿地生态功能"]⟩
theorem rule_48e279dddc45_15 (x : Record) :
    review check_48e279dddc45_15 x = .missing ↔ gap check_48e279dddc45_15 x :=
  missing_iff check_48e279dddc45_15 x
example : tests check_48e279dddc45_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第三十四条（节选）　市、旗县区人民政府应当组织推广应用先进适用的节水工艺、技术、装备、产品和材料，推进工业废水资源化利用，支持企业用水计量和节水技术改造，支持工业园区企业发展串联用水系统和循环用水系统，促进能源、化工、建材等高耗水产业节水。
并列五项任务
-/
def check_48e279dddc45_34 : Rule := ⟨"市、旗县区人民政府", "组织推广应用先进适用的节水工艺、技术、装备、产品和材料", "推进工业废水资源化利用", ["支持企业用水计量和节水技术改造", "支持工业园区企业发展串联用水系统和循环用水系统", "促进能源、化工、建材等高耗水产业节水"]⟩
theorem rule_48e279dddc45_34 (x : Record) :
    review check_48e279dddc45_34 x = .missing ↔ gap check_48e279dddc45_34 x :=
  missing_iff check_48e279dddc45_34 x
example : tests check_48e279dddc45_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第四十六条（节选）　市、旗县区人民政府及其有关部门应当建立流域大气污染联防联控联治机制，强化分区管控，实施精细化管理，提升流域大气环境质量监测和预警水平。
并列四项任务
-/
def check_48e279dddc45_46 : Rule := ⟨"市、旗县区人民政府及其有关部门", "建立流域大气污染联防联控联治机制", "强化分区管控", ["实施精细化管理", "提升流域大气环境质量监测和预警水平"]⟩
theorem rule_48e279dddc45_46 (x : Record) :
    review check_48e279dddc45_46 x = .missing ↔ gap check_48e279dddc45_46 x :=
  missing_iff check_48e279dddc45_46 x
example : tests check_48e279dddc45_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第五十条（节选）　市、旗县区人民政府应当健全流域生态保护补偿制度，支持流域内旗县区人民政府开展横向生态保护补偿。
并列两项任务
-/
def check_48e279dddc45_50 : Rule := ⟨"市、旗县区人民政府", "健全流域生态保护补偿制度", "支持流域内旗县区人民政府开展横向生态保护补偿", []⟩
theorem rule_48e279dddc45_50 (x : Record) :
    review check_48e279dddc45_50 x = .missing ↔ gap check_48e279dddc45_50 x :=
  missing_iff check_48e279dddc45_50 x
example : tests check_48e279dddc45_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第十三条（节选）　市、旗县区人民政府应当支持建立农田灌溉用水技术服务体系，推进农业节水灌溉领域科技创新，推广节水新技术、新产品、新设备，加强互联网、大数据、人工智能等技术应用，建立健全成熟适用技术遴选发布机制。
并列五项任务
-/
def check_9230279037de_13 : Rule := ⟨"市、旗县区人民政府", "支持建立农田灌溉用水技术服务体系", "推进农业节水灌溉领域科技创新", ["推广节水新技术、新产品、新设备", "加强互联网、大数据、人工智能等技术应用", "建立健全成熟适用技术遴选发布机制"]⟩
theorem rule_9230279037de_13 (x : Record) :
    review check_9230279037de_13 x = .missing ↔ gap check_9230279037de_13 x :=
  missing_iff check_9230279037de_13 x
example : tests check_9230279037de_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第十四条（节选）　市、旗县区人民政府应当推进农业节水服务产业发展，培育专业化技术服务队伍，鼓励和支持农田灌溉用水户通过合同节水管理实施节水改造，提升水资源节约集约利用能力。
并列四项任务
-/
def check_9230279037de_14 : Rule := ⟨"市、旗县区人民政府", "推进农业节水服务产业发展", "培育专业化技术服务队伍", ["鼓励和支持农田灌溉用水户通过合同节水管理实施节水改造", "提升水资源节约集约利用能力"]⟩
theorem rule_9230279037de_14 (x : Record) :
    review check_9230279037de_14 x = .missing ↔ gap check_9230279037de_14 x :=
  missing_iff check_9230279037de_14 x
example : tests check_9230279037de_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第三十一条（节选）　市、旗县区人民政府林业草原主管部门应当指导涉林涉草企业、合作社、农牧民科学用药，加强林业和草原农药安全宣传培训和技术服务。
并列两项任务
-/
def check_96e963d41a3b_31 : Rule := ⟨"市、旗县区人民政府林业草原主管部门", "指导涉林涉草企业、合作社、农牧民科学用药", "加强林业和草原农药安全宣传培训和技术服务", []⟩
theorem rule_96e963d41a3b_31 (x : Record) :
    review check_96e963d41a3b_31 x = .missing ↔ gap check_96e963d41a3b_31 x :=
  missing_iff check_96e963d41a3b_31 x
example : tests check_96e963d41a3b_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第七条（节选）　市、旗县区人民政府应当加强城市客运交通信息化、智能化建设，推广新技术、新能源、新装备，推进物联网、大数据、移动互联网等现代信息技术在城市客运交通运营、服务和管理方面的应用。
并列三项任务
-/
def check_b15b544c0e05_7 : Rule := ⟨"市、旗县区人民政府", "加强城市客运交通信息化、智能化建设", "推广新技术、新能源、新装备", ["推进物联网、大数据、移动互联网等现代信息技术在城市客运交通运营、服务和管理方面的应用"]⟩
theorem rule_b15b544c0e05_7 (x : Record) :
    review check_b15b544c0e05_7 x = .missing ↔ gap check_b15b544c0e05_7 x :=
  missing_iff check_b15b544c0e05_7 x
example : tests check_b15b544c0e05_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第二十四条（节选）　市、旗县区人民政府生态环境、水行政、住房城乡建设、自然资源、卫生健康等主管部门应当建立饮用水水源保护部门联动和执法协作机制，定期开展专项检查和联合执法。
并列两项任务
-/
def check_53f7e8d3f7b3_24 : Rule := ⟨"市、旗县区人民政府生态环境、水行政、住房城乡建设、自然资源、卫生健康等主管部门", "建立饮用水水源保护部门联动和执法协作机制", "定期开展专项检查和联合执法", []⟩
theorem rule_53f7e8d3f7b3_24 (x : Record) :
    review check_53f7e8d3f7b3_24 x = .missing ↔ gap check_53f7e8d3f7b3_24 x :=
  missing_iff check_53f7e8d3f7b3_24 x
example : tests check_53f7e8d3f7b3_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
