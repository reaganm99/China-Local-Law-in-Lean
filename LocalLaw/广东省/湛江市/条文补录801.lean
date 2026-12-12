import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第三条（节选）　其他有关部门应当按照各自职责，共同做好优化营商环境相关工作。
职责分工事项
-/
def check_5f37970b3d5d_3 : Rule := ⟨.allocated, "其他有关部门", "共同做好优化营商环境相关工作"⟩
theorem rule_5f37970b3d5d_3 (x : Record) :
    assess check_5f37970b3d5d_3 x = .missing ↔
      x.inScope check_5f37970b3d5d_3.office check_5f37970b3d5d_3.matter = .yes ∧
      allocation check_5f37970b3d5d_3 x = .yes ∧ x.performed check_5f37970b3d5d_3.office check_5f37970b3d5d_3.matter = .no :=
  missing_iff _ _
example : tests check_5f37970b3d5d_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第五条（节选）　县（市、区）园林行政主管部门负责本行政区域公园管理工作的指导和监督。
直接负责事项
-/
def check_ef5102b19337_5 : Rule := ⟨.direct, "县（市、区）园林行政主管部门", "本行政区域公园管理工作的指导和监督"⟩
theorem rule_ef5102b19337_5 (x : Record) :
    assess check_ef5102b19337_5 x = .missing ↔
      x.inScope check_ef5102b19337_5.office check_ef5102b19337_5.matter = .yes ∧
      allocation check_ef5102b19337_5 x = .yes ∧ x.performed check_ef5102b19337_5.office check_ef5102b19337_5.matter = .no :=
  missing_iff _ _
example : tests check_ef5102b19337_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第二十一条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构在各自职责范围内组织实施。
职责分工事项
-/
def check_8f14e4ea4198_21 : Rule := ⟨.allocated, "市人民代表大会有关专门委员会、常务委员会有关工作机构", "组织实施"⟩
theorem rule_8f14e4ea4198_21 (x : Record) :
    assess check_8f14e4ea4198_21 x = .missing ↔
      x.inScope check_8f14e4ea4198_21.office check_8f14e4ea4198_21.matter = .yes ∧
      allocation check_8f14e4ea4198_21 x = .yes ∧ x.performed check_8f14e4ea4198_21.office check_8f14e4ea4198_21.matter = .no :=
  missing_iff _ _
example : tests check_8f14e4ea4198_21 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第四条（节选）　自然资源主管部门负责历史建筑的普查调查、申报、名录管理、编制保护规划等工作。
直接负责事项
-/
def check_80df0ed8ef3c_4 : Rule := ⟨.direct, "自然资源主管部门", "历史建筑的普查调查、申报、名录管理、编制保护规划等工作"⟩
theorem rule_80df0ed8ef3c_4 (x : Record) :
    assess check_80df0ed8ef3c_4 x = .missing ↔
      x.inScope check_80df0ed8ef3c_4.office check_80df0ed8ef3c_4.matter = .yes ∧
      allocation check_80df0ed8ef3c_4 x = .yes ∧ x.performed check_80df0ed8ef3c_4.office check_80df0ed8ef3c_4.matter = .no :=
  missing_iff _ _
example : tests check_80df0ed8ef3c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第五条（节选）　市、县（市、区）人民政府住房城乡建设主管部门负责本行政区域内物业管理活动的监督管理工作。
直接负责事项
-/
def check_fe565ba2ea69_5 : Rule := ⟨.direct, "市、县（市、区）人民政府住房城乡建设主管部门", "本行政区域内物业管理活动的监督管理工作"⟩
theorem rule_fe565ba2ea69_5 (x : Record) :
    assess check_fe565ba2ea69_5 x = .missing ↔
      x.inScope check_fe565ba2ea69_5.office check_fe565ba2ea69_5.matter = .yes ∧
      allocation check_fe565ba2ea69_5 x = .yes ∧ x.performed check_fe565ba2ea69_5.office check_fe565ba2ea69_5.matter = .no :=
  missing_iff _ _
example : tests check_fe565ba2ea69_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第四条（节选）　市、县（市、区）农业农村主管部门负责指导本行政区域农村生活垃圾分类工作和村庄保洁长效机制建设。
直接负责事项
-/
def check_2c29fa8beeac_4 : Rule := ⟨.direct, "市、县（市、区）农业农村主管部门", "指导本行政区域农村生活垃圾分类工作和村庄保洁长效机制建设"⟩
theorem rule_2c29fa8beeac_4 (x : Record) :
    assess check_2c29fa8beeac_4 x = .missing ↔
      x.inScope check_2c29fa8beeac_4.office check_2c29fa8beeac_4.matter = .yes ∧
      allocation check_2c29fa8beeac_4 x = .yes ∧ x.performed check_2c29fa8beeac_4.office check_2c29fa8beeac_4.matter = .no :=
  missing_iff _ _
example : tests check_2c29fa8beeac_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第四条（节选）　公安机关交通管理部门负责电动自行车登记、通行等道路交通安全管理工作。
直接负责事项
-/
def check_78d00f07eaef_4 : Rule := ⟨.direct, "公安机关交通管理部门", "电动自行车登记、通行等道路交通安全管理工作"⟩
theorem rule_78d00f07eaef_4 (x : Record) :
    assess check_78d00f07eaef_4 x = .missing ↔
      x.inScope check_78d00f07eaef_4.office check_78d00f07eaef_4.matter = .yes ∧
      allocation check_78d00f07eaef_4 x = .yes ∧ x.performed check_78d00f07eaef_4.office check_78d00f07eaef_4.matter = .no :=
  missing_iff _ _
example : tests check_78d00f07eaef_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
原文节选
第三条（节选）　发展改革、教育、科学技术、公安、财政、生态环境、住房城乡建设、交通运输、水务、农业农村、文广旅体、海洋综合执法等相关部门按照各自职责，做好红树林湿地保护和管理工作。
职责分工事项
-/
def check_40ff8699c5b7_3 : Rule := ⟨.allocated, "发展改革、教育、科学技术、公安、财政、生态环境、住房城乡建设、交通运输、水务、农业农村、文广旅体、海洋综合执法等相关部门", "做好红树林湿地保护和管理工作"⟩
theorem rule_40ff8699c5b7_3 (x : Record) :
    assess check_40ff8699c5b7_3 x = .missing ↔
      x.inScope check_40ff8699c5b7_3.office check_40ff8699c5b7_3.matter = .yes ∧
      allocation check_40ff8699c5b7_3 x = .yes ∧ x.performed check_40ff8699c5b7_3.office check_40ff8699c5b7_3.matter = .no :=
  missing_iff _ _
example : tests check_40ff8699c5b7_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第四条（节选）　自然资源、水行政、农业农村、住房和城乡建设、卫生健康、市场监督管理、交通运输等主管部门在各自职责范围内，负责鹤地水库饮用水水源保护的有关监督管理工作。
职责分工事项
-/
def check_ee0619a55864_4 : Rule := ⟨.allocated, "自然资源、水行政、农业农村、住房和城乡建设、卫生健康、市场监督管理、交通运输等主管部门", "负责鹤地水库饮用水水源保护的有关监督管理工作"⟩
theorem rule_ee0619a55864_4 (x : Record) :
    assess check_ee0619a55864_4 x = .missing ↔
      x.inScope check_ee0619a55864_4.office check_ee0619a55864_4.matter = .yes ∧
      allocation check_ee0619a55864_4 x = .yes ∧ x.performed check_ee0619a55864_4.office check_ee0619a55864_4.matter = .no :=
  missing_iff _ _
example : tests check_ee0619a55864_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第五条（节选）　鹤地水库管理机构负责鹤地水库饮用水水源的日常保护和管理工作。
直接负责事项
-/
def check_ee0619a55864_5 : Rule := ⟨.direct, "鹤地水库管理机构", "鹤地水库饮用水水源的日常保护和管理工作"⟩
theorem rule_ee0619a55864_5 (x : Record) :
    assess check_ee0619a55864_5 x = .missing ↔
      x.inScope check_ee0619a55864_5.office check_ee0619a55864_5.matter = .yes ∧
      allocation check_ee0619a55864_5 x = .yes ∧ x.performed check_ee0619a55864_5.office check_ee0619a55864_5.matter = .no :=
  missing_iff _ _
example : tests check_ee0619a55864_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第二十七条（节选）　鹤地水库管理机构负责对其管理范围内的水库饮用水水源进行日常巡查管理。
直接负责事项
-/
def check_ee0619a55864_27 : Rule := ⟨.direct, "鹤地水库管理机构", "对其管理范围内的水库饮用水水源进行日常巡查管理"⟩
theorem rule_ee0619a55864_27 (x : Record) :
    assess check_ee0619a55864_27 x = .missing ↔
      x.inScope check_ee0619a55864_27.office check_ee0619a55864_27.matter = .yes ∧
      allocation check_ee0619a55864_27 x = .yes ∧ x.performed check_ee0619a55864_27.office check_ee0619a55864_27.matter = .no :=
  missing_iff _ _
example : tests check_ee0619a55864_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
