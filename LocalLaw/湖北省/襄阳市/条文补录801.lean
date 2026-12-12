import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第四条（节选）　居（村）民委员会负责协助街道办事处（乡镇人民政府）做好建筑垃圾治理相关工作。
直接负责事项
-/
def check_98cb4917326c_4 : Rule := ⟨.direct, "居（村）民委员会", "协助街道办事处（乡镇人民政府）做好建筑垃圾治理相关工作"⟩
theorem rule_98cb4917326c_4 (x : Record) :
    assess check_98cb4917326c_4 x = .missing ↔
      x.inScope check_98cb4917326c_4.office check_98cb4917326c_4.matter = .yes ∧
      allocation check_98cb4917326c_4 x = .yes ∧ x.performed check_98cb4917326c_4.office check_98cb4917326c_4.matter = .no :=
  missing_iff _ _
example : tests check_98cb4917326c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第五条（节选）　发展改革、财政、住房和城市更新、公安、交通运输、经济和信息化、自然资源和城乡建设、生态环境、市场监管等相关部门按照各自职责依法做好建筑垃圾治理的相关工作。
职责分工事项
-/
def check_98cb4917326c_5 : Rule := ⟨.allocated, "发展改革、财政、住房和城市更新、公安、交通运输、经济和信息化、自然资源和城乡建设、生态环境、市场监管等相关部门", "依法做好建筑垃圾治理的相关工作"⟩
theorem rule_98cb4917326c_5 (x : Record) :
    assess check_98cb4917326c_5 x = .missing ↔
      x.inScope check_98cb4917326c_5.office check_98cb4917326c_5.matter = .yes ∧
      allocation check_98cb4917326c_5 x = .yes ∧ x.performed check_98cb4917326c_5.office check_98cb4917326c_5.matter = .no :=
  missing_iff _ _
example : tests check_98cb4917326c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第四条（节选）　市、县（市、区）精神文明建设工作机构负责本行政区域内文明行为促进工作的组织协调、宣传指导和监督检查。
直接负责事项
-/
def check_67eb48eeb82e_4 : Rule := ⟨.direct, "市、县（市、区）精神文明建设工作机构", "本行政区域内文明行为促进工作的组织协调、宣传指导和监督检查"⟩
theorem rule_67eb48eeb82e_4 (x : Record) :
    assess check_67eb48eeb82e_4 x = .missing ↔
      x.inScope check_67eb48eeb82e_4.office check_67eb48eeb82e_4.matter = .yes ∧
      allocation check_67eb48eeb82e_4 x = .yes ∧ x.performed check_67eb48eeb82e_4.office check_67eb48eeb82e_4.matter = .no :=
  missing_iff _ _
example : tests check_67eb48eeb82e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第九条（节选）　市、县（市、区）人民政府发改、经信、公安、监察、财政、旅游、行政审批、工商等有关部门根据各自职责，对水污染防治和水生态保护实施监督管理。
职责分工事项
-/
def check_2abe3c5e78cf_9 : Rule := ⟨.allocated, "市、县（市、区）人民政府发改、经信、公安、监察、财政、旅游、行政审批、工商等有关部门", "对水污染防治和水生态保护实施监督管理"⟩
theorem rule_2abe3c5e78cf_9 (x : Record) :
    assess check_2abe3c5e78cf_9 x = .missing ↔
      x.inScope check_2abe3c5e78cf_9.office check_2abe3c5e78cf_9.matter = .yes ∧
      allocation check_2abe3c5e78cf_9 x = .yes ∧ x.performed check_2abe3c5e78cf_9.office check_2abe3c5e78cf_9.matter = .no :=
  missing_iff _ _
example : tests check_2abe3c5e78cf_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第五条（节选）　水行政主管部门负责流域水安全、水资源、生态流量、水土保持、水域岸线等的管理、保护与综合利用工作。
直接负责事项
-/
def check_44290cc1c61a_5 : Rule := ⟨.direct, "水行政主管部门", "流域水安全、水资源、生态流量、水土保持、水域岸线等的管理、保护与综合利用工作"⟩
theorem rule_44290cc1c61a_5 (x : Record) :
    assess check_44290cc1c61a_5 x = .missing ↔
      x.inScope check_44290cc1c61a_5.office check_44290cc1c61a_5.matter = .yes ∧
      allocation check_44290cc1c61a_5 x = .yes ∧ x.performed check_44290cc1c61a_5.office check_44290cc1c61a_5.matter = .no :=
  missing_iff _ _
example : tests check_44290cc1c61a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第五条（节选）　发展改革、财政、自然资源和城乡建设、水行政、生态环境、行政审批、文化和旅游、交通运输、应急管理、城市管理、气象等部门应当根据各自职责，做好海绵城市建设管理相关工作。
职责分工事项
-/
def check_bc82e1c760da_5 : Rule := ⟨.allocated, "发展改革、财政、自然资源和城乡建设、水行政、生态环境、行政审批、文化和旅游、交通运输、应急管理、城市管理、气象等部门", "做好海绵城市建设管理相关工作"⟩
theorem rule_bc82e1c760da_5 (x : Record) :
    assess check_bc82e1c760da_5 x = .missing ↔
      x.inScope check_bc82e1c760da_5.office check_bc82e1c760da_5.matter = .yes ∧
      allocation check_bc82e1c760da_5 x = .yes ∧ x.performed check_bc82e1c760da_5.office check_bc82e1c760da_5.matter = .no :=
  missing_iff _ _
example : tests check_bc82e1c760da_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第五条（节选）　公安机关负责电动自行车登记、通行等道路交通安全管理工作。
直接负责事项
-/
def check_21b60e3b6c96_5 : Rule := ⟨.direct, "公安机关", "电动自行车登记、通行等道路交通安全管理工作"⟩
theorem rule_21b60e3b6c96_5 (x : Record) :
    assess check_21b60e3b6c96_5 x = .missing ↔
      x.inScope check_21b60e3b6c96_5.office check_21b60e3b6c96_5.matter = .yes ∧
      allocation check_21b60e3b6c96_5 x = .yes ∧ x.performed check_21b60e3b6c96_5.office check_21b60e3b6c96_5.matter = .no :=
  missing_iff _ _
example : tests check_21b60e3b6c96_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第五条（节选）　发展改革、教育、公安、民政、财政、自然资源和城乡建设、生态环境、住房和城市更新、城市管理、交通运输、农业农村、文化和旅游等部门按照各自职责，做好长渠遗产保护管理相关工作。
职责分工事项
-/
def check_43be02072cd9_5 : Rule := ⟨.allocated, "发展改革、教育、公安、民政、财政、自然资源和城乡建设、生态环境、住房和城市更新、城市管理、交通运输、农业农村、文化和旅游等部门", "做好长渠遗产保护管理相关工作"⟩
theorem rule_43be02072cd9_5 (x : Record) :
    assess check_43be02072cd9_5 x = .missing ↔
      x.inScope check_43be02072cd9_5.office check_43be02072cd9_5.matter = .yes ∧
      allocation check_43be02072cd9_5 x = .yes ∧ x.performed check_43be02072cd9_5.office check_43be02072cd9_5.matter = .no :=
  missing_iff _ _
example : tests check_43be02072cd9_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文节选
第六条（节选）　文化主管部门负责本行政区域内非物质文化遗产保护及相关管理工作。
直接负责事项
-/
def check_0211900403ca_6 : Rule := ⟨.direct, "文化主管部门", "本行政区域内非物质文化遗产保护及相关管理工作"⟩
theorem rule_0211900403ca_6 (x : Record) :
    assess check_0211900403ca_6 x = .missing ↔
      x.inScope check_0211900403ca_6.office check_0211900403ca_6.matter = .yes ∧
      allocation check_0211900403ca_6 x = .yes ∧ x.performed check_0211900403ca_6.office check_0211900403ca_6.matter = .no :=
  missing_iff _ _
example : tests check_0211900403ca_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
