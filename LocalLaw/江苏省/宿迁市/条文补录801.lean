import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第四条（节选）　人力资源和社会保障部门负责组织和指导产业工人技能培训、社会保险、劳动保障监察等工作。
直接负责事项
-/
def check_9dd47e6b6c41_4 : Rule := ⟨.direct, "人力资源和社会保障部门", "组织和指导产业工人技能培训、社会保险、劳动保障监察等工作"⟩
theorem rule_9dd47e6b6c41_4 (x : Record) :
    assess check_9dd47e6b6c41_4 x = .missing ↔
      x.inScope check_9dd47e6b6c41_4.office check_9dd47e6b6c41_4.matter = .yes ∧
      allocation check_9dd47e6b6c41_4 x = .yes ∧ x.performed check_9dd47e6b6c41_4.office check_9dd47e6b6c41_4.matter = .no :=
  missing_iff _ _
example : tests check_9dd47e6b6c41_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第六条（节选）　市交通运输主管部门负责全市农村公路建设、管理、养护、运营工作的监督和指导。
直接负责事项
-/
def check_0bdce701464a_6 : Rule := ⟨.direct, "市交通运输主管部门", "全市农村公路建设、管理、养护、运营工作的监督和指导"⟩
theorem rule_0bdce701464a_6 (x : Record) :
    assess check_0bdce701464a_6 x = .missing ↔
      x.inScope check_0bdce701464a_6.office check_0bdce701464a_6.matter = .yes ∧
      allocation check_0bdce701464a_6 x = .yes ∧ x.performed check_0bdce701464a_6.office check_0bdce701464a_6.matter = .no :=
  missing_iff _ _
example : tests check_0bdce701464a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第二十一条（节选）　县（区）交通运输主管部门负责县道养护。
直接负责事项
-/
def check_0bdce701464a_21 : Rule := ⟨.direct, "县（区）交通运输主管部门", "县道养护"⟩
theorem rule_0bdce701464a_21 (x : Record) :
    assess check_0bdce701464a_21 x = .missing ↔
      x.inScope check_0bdce701464a_21.office check_0bdce701464a_21.matter = .yes ∧
      allocation check_0bdce701464a_21 x = .yes ∧ x.performed check_0bdce701464a_21.office check_0bdce701464a_21.matter = .no :=
  missing_iff _ _
example : tests check_0bdce701464a_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第六条（节选）　财政、自然资源和规划、卫生健康、交通运输等部门按照各自职责，共同做好农村水体管护相关工作。
职责分工事项
-/
def check_29418b13b1a1_6 : Rule := ⟨.allocated, "财政、自然资源和规划、卫生健康、交通运输等部门", "共同做好农村水体管护相关工作"⟩
theorem rule_29418b13b1a1_6 (x : Record) :
    assess check_29418b13b1a1_6 x = .missing ↔
      x.inScope check_29418b13b1a1_6.office check_29418b13b1a1_6.matter = .yes ∧
      allocation check_29418b13b1a1_6 x = .yes ∧ x.performed check_29418b13b1a1_6.office check_29418b13b1a1_6.matter = .no :=
  missing_iff _ _
example : tests check_29418b13b1a1_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宿迁市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
原文节选
第六条（节选）　公安机关交通管理部门负责城市快速路的交通秩序维护、交通事故处理和交通安全违法行为查处等工作。
直接负责事项
-/
def check_e901fc46b3d8_6 : Rule := ⟨.direct, "公安机关交通管理部门", "城市快速路的交通秩序维护、交通事故处理和交通安全违法行为查处等工作"⟩
theorem rule_e901fc46b3d8_6 (x : Record) :
    assess check_e901fc46b3d8_6 x = .missing ↔
      x.inScope check_e901fc46b3d8_6.office check_e901fc46b3d8_6.matter = .yes ∧
      allocation check_e901fc46b3d8_6 x = .yes ∧ x.performed check_e901fc46b3d8_6.office check_e901fc46b3d8_6.matter = .no :=
  missing_iff _ _
example : tests check_e901fc46b3d8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第五条（节选）　发展和改革主管部门负责电力、热力管线的行业监督管理。
直接负责事项
-/
def check_2321b96cf4fd_5 : Rule := ⟨.direct, "发展和改革主管部门", "电力、热力管线的行业监督管理"⟩
theorem rule_2321b96cf4fd_5 (x : Record) :
    assess check_2321b96cf4fd_5 x = .missing ↔
      x.inScope check_2321b96cf4fd_5.office check_2321b96cf4fd_5.matter = .yes ∧
      allocation check_2321b96cf4fd_5 x = .yes ∧ x.performed check_2321b96cf4fd_5.office check_2321b96cf4fd_5.matter = .no :=
  missing_iff _ _
example : tests check_2321b96cf4fd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第五条（节选）　市、县绿化行政主管部门负责市、县城市规划区内绿地的保护工作。
直接负责事项
-/
def check_bd5ad874cf01_5 : Rule := ⟨.direct, "市、县绿化行政主管部门", "市、县城市规划区内绿地的保护工作"⟩
theorem rule_bd5ad874cf01_5 (x : Record) :
    assess check_bd5ad874cf01_5 x = .missing ↔
      x.inScope check_bd5ad874cf01_5.office check_bd5ad874cf01_5.matter = .yes ∧
      allocation check_bd5ad874cf01_5 x = .yes ∧ x.performed check_bd5ad874cf01_5.office check_bd5ad874cf01_5.matter = .no :=
  missing_iff _ _
example : tests check_bd5ad874cf01_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第四条（节选）　开发区（园区）、旅游度假区管理机构按照各自职责，做好区域内大运河文化遗产保护、传承和利用工作。
职责分工事项
-/
def check_d5a0f0e57234_4 : Rule := ⟨.allocated, "开发区（园区）、旅游度假区管理机构", "做好区域内大运河文化遗产保护、传承和利用工作"⟩
theorem rule_d5a0f0e57234_4 (x : Record) :
    assess check_d5a0f0e57234_4 x = .missing ↔
      x.inScope check_d5a0f0e57234_4.office check_d5a0f0e57234_4.matter = .yes ∧
      allocation check_d5a0f0e57234_4 x = .yes ∧ x.performed check_d5a0f0e57234_4.office check_d5a0f0e57234_4.matter = .no :=
  missing_iff _ _
example : tests check_d5a0f0e57234_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第五条（节选）　发展改革、工业和信息化、公安、交通运输、财政、税务、自然资源和规划、应急管理、商务、市场监督管理等主管部门在各自职责范围内负责工业固体废物污染环境防治的监督管理工作。
职责分工事项
-/
def check_ba91a7143633_5 : Rule := ⟨.allocated, "发展改革、工业和信息化、公安、交通运输、财政、税务、自然资源和规划、应急管理、商务、市场监督管理等主管部门", "负责工业固体废物污染环境防治的监督管理工作"⟩
theorem rule_ba91a7143633_5 (x : Record) :
    assess check_ba91a7143633_5 x = .missing ↔
      x.inScope check_ba91a7143633_5.office check_ba91a7143633_5.matter = .yes ∧
      allocation check_ba91a7143633_5 x = .yes ∧ x.performed check_ba91a7143633_5.office check_ba91a7143633_5.matter = .no :=
  missing_iff _ _
example : tests check_ba91a7143633_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第三条（节选）　市场监督管理、住房和城乡建设、自然资源和规划、文化广电和旅游、公安、生态环境、气象等部门应当按照各自职责，配合做好户外广告设施和店招标牌设置的相关管理工作。
职责分工事项
-/
def check_7efeecd3398a_3 : Rule := ⟨.allocated, "市场监督管理、住房和城乡建设、自然资源和规划、文化广电和旅游、公安、生态环境、气象等部门", "配合做好户外广告设施和店招标牌设置的相关管理工作"⟩
theorem rule_7efeecd3398a_3 (x : Record) :
    assess check_7efeecd3398a_3 x = .missing ↔
      x.inScope check_7efeecd3398a_3.office check_7efeecd3398a_3.matter = .yes ∧
      allocation check_7efeecd3398a_3 x = .yes ∧ x.performed check_7efeecd3398a_3.office check_7efeecd3398a_3.matter = .no :=
  missing_iff _ _
example : tests check_7efeecd3398a_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第二十一条（节选）　住房和城乡建设主管部门负责房屋及其附属设施建筑工程（含装饰装修）、市政工程、园林绿化工程、国有土地上房屋征收拆除工程等施工中的扬尘污染防治监督管理工作。
直接负责事项
-/
def check_b1c05b6a9296_21 : Rule := ⟨.direct, "住房和城乡建设主管部门", "房屋及其附属设施建筑工程（含装饰装修）、市政工程、园林绿化工程、国有土地上房屋征收拆除工程等施工中的扬尘污染防治监督管理工作"⟩
theorem rule_b1c05b6a9296_21 (x : Record) :
    assess check_b1c05b6a9296_21 x = .missing ↔
      x.inScope check_b1c05b6a9296_21.office check_b1c05b6a9296_21.matter = .yes ∧
      allocation check_b1c05b6a9296_21 x = .yes ∧ x.performed check_b1c05b6a9296_21.office check_b1c05b6a9296_21.matter = .no :=
  missing_iff _ _
example : tests check_b1c05b6a9296_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第五条（节选）　市、县（区）旅游主管部门负责促进旅游业发展的统筹协调、服务指导、宣传推广和规范管理等工作。
直接负责事项
-/
def check_7bd1d74e24e6_5 : Rule := ⟨.direct, "市、县（区）旅游主管部门", "促进旅游业发展的统筹协调、服务指导、宣传推广和规范管理等工作"⟩
theorem rule_7bd1d74e24e6_5 (x : Record) :
    assess check_7bd1d74e24e6_5 x = .missing ↔
      x.inScope check_7bd1d74e24e6_5.office check_7bd1d74e24e6_5.matter = .yes ∧
      allocation check_7bd1d74e24e6_5 x = .yes ∧ x.performed check_7bd1d74e24e6_5.office check_7bd1d74e24e6_5.matter = .no :=
  missing_iff _ _
example : tests check_7bd1d74e24e6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第五条（节选）　发展改革、工业和信息化、住房城乡建设、农业农村、城市管理、交通运输等主管部门按照各自职责，做好酒产区地下水保护相关工作。
职责分工事项
-/
def check_ec398fad8ef5_5 : Rule := ⟨.allocated, "发展改革、工业和信息化、住房城乡建设、农业农村、城市管理、交通运输等主管部门", "做好酒产区地下水保护相关工作"⟩
theorem rule_ec398fad8ef5_5 (x : Record) :
    assess check_ec398fad8ef5_5 x = .missing ↔
      x.inScope check_ec398fad8ef5_5.office check_ec398fad8ef5_5.matter = .yes ∧
      allocation check_ec398fad8ef5_5 x = .yes ∧ x.performed check_ec398fad8ef5_5.office check_ec398fad8ef5_5.matter = .no :=
  missing_iff _ _
example : tests check_ec398fad8ef5_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第六条（节选）　水行政部门负责海绵城市建设中水利工程的指导和监督工作。
直接负责事项
-/
def check_2e2b94654fd9_6 : Rule := ⟨.direct, "水行政部门", "海绵城市建设中水利工程的指导和监督工作"⟩
theorem rule_2e2b94654fd9_6 (x : Record) :
    assess check_2e2b94654fd9_6 x = .missing ↔
      x.inScope check_2e2b94654fd9_6.office check_2e2b94654fd9_6.matter = .yes ∧
      allocation check_2e2b94654fd9_6 x = .yes ∧ x.performed check_2e2b94654fd9_6.office check_2e2b94654fd9_6.matter = .no :=
  missing_iff _ _
example : tests check_2e2b94654fd9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第五条（节选）　住房和城乡建设主管部门负责职责范围内城市湿地的建设、保护、管理相关工作。
直接负责事项
-/
def check_9c2b30aeec61_5 : Rule := ⟨.direct, "住房和城乡建设主管部门", "职责范围内城市湿地的建设、保护、管理相关工作"⟩
theorem rule_9c2b30aeec61_5 (x : Record) :
    assess check_9c2b30aeec61_5 x = .missing ↔
      x.inScope check_9c2b30aeec61_5.office check_9c2b30aeec61_5.matter = .yes ∧
      allocation check_9c2b30aeec61_5 x = .yes ∧ x.performed check_9c2b30aeec61_5.office check_9c2b30aeec61_5.matter = .no :=
  missing_iff _ _
example : tests check_9c2b30aeec61_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第七条（节选）　规划主管部门负责生活垃圾分类收集、转运、处置等设施建设规划审批和用地保障工作。
直接负责事项
-/
def check_3d363891cc18_7 : Rule := ⟨.direct, "规划主管部门", "生活垃圾分类收集、转运、处置等设施建设规划审批和用地保障工作"⟩
theorem rule_3d363891cc18_7 (x : Record) :
    assess check_3d363891cc18_7 x = .missing ↔
      x.inScope check_3d363891cc18_7.office check_3d363891cc18_7.matter = .yes ∧
      allocation check_3d363891cc18_7 x = .yes ∧ x.performed check_3d363891cc18_7.office check_3d363891cc18_7.matter = .no :=
  missing_iff _ _
example : tests check_3d363891cc18_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第五条（节选）　商务部门负责本行政区域内电子商务产业综合协调和发展促进工作。
直接负责事项
-/
def check_6b46de890ed9_5 : Rule := ⟨.direct, "商务部门", "本行政区域内电子商务产业综合协调和发展促进工作"⟩
theorem rule_6b46de890ed9_5 (x : Record) :
    assess check_6b46de890ed9_5 x = .missing ↔
      x.inScope check_6b46de890ed9_5.office check_6b46de890ed9_5.matter = .yes ∧
      allocation check_6b46de890ed9_5 x = .yes ∧ x.performed check_6b46de890ed9_5.office check_6b46de890ed9_5.matter = .no :=
  missing_iff _ _
example : tests check_6b46de890ed9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第五条（节选）　城市管理、交通、市场监督管理、工业和信息化、应急管理、文化广电和旅游、水利、金融监管、教育、卫生健康、商务等部门按照各自职责，负责窨井盖安全管理工作。
职责分工事项
-/
def check_80136d626bf8_5 : Rule := ⟨.allocated, "城市管理、交通、市场监督管理、工业和信息化、应急管理、文化广电和旅游、水利、金融监管、教育、卫生健康、商务等部门", "负责窨井盖安全管理工作"⟩
theorem rule_80136d626bf8_5 (x : Record) :
    assess check_80136d626bf8_5 x = .missing ↔
      x.inScope check_80136d626bf8_5.office check_80136d626bf8_5.matter = .yes ∧
      allocation check_80136d626bf8_5 x = .yes ∧ x.performed check_80136d626bf8_5.office check_80136d626bf8_5.matter = .no :=
  missing_iff _ _
example : tests check_80136d626bf8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第五条（节选）　自然资源和规划主管部门负责骆马湖区域生态湿地保护与修复、林地保护利用的监督管理工作。
直接负责事项
-/
def check_2c8c98e524ed_5 : Rule := ⟨.direct, "自然资源和规划主管部门", "骆马湖区域生态湿地保护与修复、林地保护利用的监督管理工作"⟩
theorem rule_2c8c98e524ed_5 (x : Record) :
    assess check_2c8c98e524ed_5 x = .missing ↔
      x.inScope check_2c8c98e524ed_5.office check_2c8c98e524ed_5.matter = .yes ∧
      allocation check_2c8c98e524ed_5 x = .yes ∧ x.performed check_2c8c98e524ed_5.office check_2c8c98e524ed_5.matter = .no :=
  missing_iff _ _
example : tests check_2c8c98e524ed_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
