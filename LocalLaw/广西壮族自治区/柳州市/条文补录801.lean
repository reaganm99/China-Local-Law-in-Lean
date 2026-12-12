import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第五条（节选）　市、县（区）相关主管部门应当按照各自职责，共同做好传统村落保护和发展工作。
职责分工事项
-/
def check_26db3c0682d0_5 : Rule := ⟨.allocated, "市、县（区）相关主管部门", "共同做好传统村落保护和发展工作"⟩
theorem rule_26db3c0682d0_5 (x : Record) :
    assess check_26db3c0682d0_5 x = .missing ↔
      x.inScope check_26db3c0682d0_5.office check_26db3c0682d0_5.matter = .yes ∧
      allocation check_26db3c0682d0_5 x = .yes ∧ x.performed check_26db3c0682d0_5.office check_26db3c0682d0_5.matter = .no :=
  missing_iff _ _
example : tests check_26db3c0682d0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第六条（节选）　县（区）园林绿化主管部门负责本辖区内县（区）级公园广场的监督管理工作。
直接负责事项
-/
def check_fdcc39418e9d_6 : Rule := ⟨.direct, "县（区）园林绿化主管部门", "本辖区内县（区）级公园广场的监督管理工作"⟩
theorem rule_fdcc39418e9d_6 (x : Record) :
    assess check_fdcc39418e9d_6 x = .missing ↔
      x.inScope check_fdcc39418e9d_6.office check_fdcc39418e9d_6.matter = .yes ∧
      allocation check_fdcc39418e9d_6 x = .yes ∧ x.performed check_fdcc39418e9d_6.office check_fdcc39418e9d_6.matter = .no :=
  missing_iff _ _
example : tests check_fdcc39418e9d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
原文节选
第三条（节选）　城市管理综合执法等部门按照各自职责做好垂钓的相关管理工作。
职责分工事项
-/
def check_c07b507d3d43_3 : Rule := ⟨.allocated, "城市管理综合执法等部门", "做好垂钓的相关管理工作"⟩
theorem rule_c07b507d3d43_3 (x : Record) :
    assess check_c07b507d3d43_3 x = .missing ↔
      x.inScope check_c07b507d3d43_3.office check_c07b507d3d43_3.matter = .yes ∧
      allocation check_c07b507d3d43_3 x = .yes ∧ x.performed check_c07b507d3d43_3.office check_c07b507d3d43_3.matter = .no :=
  missing_iff _ _
example : tests check_c07b507d3d43_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第六条（节选）　市、县（区）人民政府住房和城乡建设主管部门负责充电基础设施建设的监督管理等工作。
直接负责事项
-/
def check_3d6189a46710_6 : Rule := ⟨.direct, "市、县（区）人民政府住房和城乡建设主管部门", "充电基础设施建设的监督管理等工作"⟩
theorem rule_3d6189a46710_6 (x : Record) :
    assess check_3d6189a46710_6 x = .missing ↔
      x.inScope check_3d6189a46710_6.office check_3d6189a46710_6.matter = .yes ∧
      allocation check_3d6189a46710_6 x = .yes ∧ x.performed check_3d6189a46710_6.office check_3d6189a46710_6.matter = .no :=
  missing_iff _ _
example : tests check_3d6189a46710_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第六条（节选）　自然资源和规划、住房和城乡建设、行政审批、市场监督管理、交通运输、大数据发展、应急管理、人民防空等主管部门按照各自职责，负责机动车停车管理的相关工作。
职责分工事项
-/
def check_892e1d1ea7c3_6 : Rule := ⟨.allocated, "自然资源和规划、住房和城乡建设、行政审批、市场监督管理、交通运输、大数据发展、应急管理、人民防空等主管部门", "负责机动车停车管理的相关工作"⟩
theorem rule_892e1d1ea7c3_6 (x : Record) :
    assess check_892e1d1ea7c3_6 x = .missing ↔
      x.inScope check_892e1d1ea7c3_6.office check_892e1d1ea7c3_6.matter = .yes ∧
      allocation check_892e1d1ea7c3_6 x = .yes ∧ x.performed check_892e1d1ea7c3_6.office check_892e1d1ea7c3_6.matter = .no :=
  missing_iff _ _
example : tests check_892e1d1ea7c3_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第四条（节选）　县（区）人民政府负责本行政区域内柳江流域生态环境保护、生态系统修复和环境治理、促进资源高效合理利用、优化产业结构和布局、维护柳江流域生态安全等工作。
直接负责事项
-/
def check_ced97e37df00_4 : Rule := ⟨.direct, "县（区）人民政府", "本行政区域内柳江流域生态环境保护、生态系统修复和环境治理、促进资源高效合理利用、优化产业结构和布局、维护柳江流域生态安全等工作"⟩
theorem rule_ced97e37df00_4 (x : Record) :
    assess check_ced97e37df00_4 x = .missing ↔
      x.inScope check_ced97e37df00_4.office check_ced97e37df00_4.matter = .yes ∧
      allocation check_ced97e37df00_4 x = .yes ∧ x.performed check_ced97e37df00_4.office check_ced97e37df00_4.matter = .no :=
  missing_iff _ _
example : tests check_ced97e37df00_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第五条（节选）　生态环境、水行政、农业农村、住房城乡建设、城市管理执法、自然资源和规划等主管部门在各自职责范围内，做好柳江流域生态环境保护工作。
职责分工事项
-/
def check_ced97e37df00_5 : Rule := ⟨.allocated, "生态环境、水行政、农业农村、住房城乡建设、城市管理执法、自然资源和规划等主管部门", "做好柳江流域生态环境保护工作"⟩
theorem rule_ced97e37df00_5 (x : Record) :
    assess check_ced97e37df00_5 x = .missing ↔
      x.inScope check_ced97e37df00_5.office check_ced97e37df00_5.matter = .yes ∧
      allocation check_ced97e37df00_5 x = .yes ∧ x.performed check_ced97e37df00_5.office check_ced97e37df00_5.matter = .no :=
  missing_iff _ _
example : tests check_ced97e37df00_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第十一条（节选）　常务委员会法制工作机构负责编制立法规划和拟订立法计划。
直接负责事项
-/
def check_625dff11d637_11 : Rule := ⟨.direct, "常务委员会法制工作机构", "编制立法规划和拟订立法计划"⟩
theorem rule_625dff11d637_11 (x : Record) :
    assess check_625dff11d637_11 x = .missing ↔
      x.inScope check_625dff11d637_11.office check_625dff11d637_11.matter = .yes ∧
      allocation check_625dff11d637_11 x = .yes ∧ x.performed check_625dff11d637_11.office check_625dff11d637_11.matter = .no :=
  missing_iff _ _
example : tests check_625dff11d637_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第五条（节选）　市、县（区）人民政府教育、人力资源社会保障行政部门负责职业教育产教融合的业务指导、服务保障和监督管理等工作。
直接负责事项
-/
def check_e7f245f3fbe7_5 : Rule := ⟨.direct, "市、县（区）人民政府教育、人力资源社会保障行政部门", "职业教育产教融合的业务指导、服务保障和监督管理等工作"⟩
theorem rule_e7f245f3fbe7_5 (x : Record) :
    assess check_e7f245f3fbe7_5 x = .missing ↔
      x.inScope check_e7f245f3fbe7_5.office check_e7f245f3fbe7_5.matter = .yes ∧
      allocation check_e7f245f3fbe7_5 x = .yes ∧ x.performed check_e7f245f3fbe7_5.office check_e7f245f3fbe7_5.matter = .no :=
  missing_iff _ _
example : tests check_e7f245f3fbe7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
