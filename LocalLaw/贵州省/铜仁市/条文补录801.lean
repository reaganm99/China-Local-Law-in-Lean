import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第五条（节选）　林业主管部门负责对山体内森林防火、林地用途变更、林木采伐等行为的监督管理以及城市生态公园的管理维护。
直接负责事项
-/
def check_aa4f062b9e25_5 : Rule := ⟨.direct, "林业主管部门", "对山体内森林防火、林地用途变更、林木采伐等行为的监督管理以及城市生态公园的管理维护"⟩
theorem rule_aa4f062b9e25_5 (x : Record) :
    assess check_aa4f062b9e25_5 x = .missing ↔
      x.inScope check_aa4f062b9e25_5.office check_aa4f062b9e25_5.matter = .yes ∧
      allocation check_aa4f062b9e25_5 x = .yes ∧ x.performed check_aa4f062b9e25_5.office check_aa4f062b9e25_5.matter = .no :=
  missing_iff _ _
example : tests check_aa4f062b9e25_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜仁市中心城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d
原文节选
第八条（节选）　生态环境、应急管理、城市管理、市场监管、教育、文体广电旅游等部门应当按照各自职责，做好燃放烟花爆竹监督管理工作。
职责分工事项
-/
def check_f8ee2873cc6e_8 : Rule := ⟨.allocated, "生态环境、应急管理、城市管理、市场监管、教育、文体广电旅游等部门", "做好燃放烟花爆竹监督管理工作"⟩
theorem rule_f8ee2873cc6e_8 (x : Record) :
    assess check_f8ee2873cc6e_8 x = .missing ↔
      x.inScope check_f8ee2873cc6e_8.office check_f8ee2873cc6e_8.matter = .yes ∧
      allocation check_f8ee2873cc6e_8 x = .yes ∧ x.performed check_f8ee2873cc6e_8.office check_f8ee2873cc6e_8.matter = .no :=
  missing_iff _ _
example : tests check_f8ee2873cc6e_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第五条（节选）　文化旅游主管部门负责指导、监督传统村落内文物、非物质文化遗产保护利用和旅游发展等工作。
直接负责事项
-/
def check_04718a3f0212_5 : Rule := ⟨.direct, "文化旅游主管部门", "指导、监督传统村落内文物、非物质文化遗产保护利用和旅游发展等工作"⟩
theorem rule_04718a3f0212_5 (x : Record) :
    assess check_04718a3f0212_5 x = .missing ↔
      x.inScope check_04718a3f0212_5.office check_04718a3f0212_5.matter = .yes ∧
      allocation check_04718a3f0212_5 x = .yes ∧ x.performed check_04718a3f0212_5.office check_04718a3f0212_5.matter = .no :=
  missing_iff _ _
example : tests check_04718a3f0212_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文节选
第五条（节选）　市、县级人民政府卫生健康、生态环境、自然资源、发展改革、农业农村、住房城乡建设、林业等主管部门按照各自职责，做好农村饮用水管理的有关工作。
职责分工事项
-/
def check_d65ba0f938fb_5 : Rule := ⟨.allocated, "市、县级人民政府卫生健康、生态环境、自然资源、发展改革、农业农村、住房城乡建设、林业等主管部门", "做好农村饮用水管理的有关工作"⟩
theorem rule_d65ba0f938fb_5 (x : Record) :
    assess check_d65ba0f938fb_5 x = .missing ↔
      x.inScope check_d65ba0f938fb_5.office check_d65ba0f938fb_5.matter = .yes ∧
      allocation check_d65ba0f938fb_5 x = .yes ∧ x.performed check_d65ba0f938fb_5.office check_d65ba0f938fb_5.matter = .no :=
  missing_iff _ _
example : tests check_d65ba0f938fb_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第四条（节选）　市、县级人民政府有关部门应当按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_3a95945bff37_4 : Rule := ⟨.allocated, "市、县级人民政府有关部门", "做好文明行为促进工作"⟩
theorem rule_3a95945bff37_4 (x : Record) :
    assess check_3a95945bff37_4 x = .missing ↔
      x.inScope check_3a95945bff37_4.office check_3a95945bff37_4.matter = .yes ∧
      allocation check_3a95945bff37_4 x = .yes ∧ x.performed check_3a95945bff37_4.office check_3a95945bff37_4.matter = .no :=
  missing_iff _ _
example : tests check_3a95945bff37_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第二十四条（节选）　生态环境、民政、商务等主管部门以及公安机关、消防救援机构按照各自职责开展文明行为促进工作。
职责分工事项
-/
def check_3a95945bff37_24 : Rule := ⟨.allocated, "生态环境、民政、商务等主管部门以及公安机关、消防救援机构", "开展文明行为促进工作"⟩
theorem rule_3a95945bff37_24 (x : Record) :
    assess check_3a95945bff37_24 x = .missing ↔
      x.inScope check_3a95945bff37_24.office check_3a95945bff37_24.matter = .yes ∧
      allocation check_3a95945bff37_24 x = .yes ∧ x.performed check_3a95945bff37_24.office check_3a95945bff37_24.matter = .no :=
  missing_iff _ _
example : tests check_3a95945bff37_24 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第五条（节选）　公安机关交通管理部门负责电动摩托车登记、通行以及道路标志标线设置等管理工作。
直接负责事项
-/
def check_a1ac5bac45f4_5 : Rule := ⟨.direct, "公安机关交通管理部门", "电动摩托车登记、通行以及道路标志标线设置等管理工作"⟩
theorem rule_a1ac5bac45f4_5 (x : Record) :
    assess check_a1ac5bac45f4_5 x = .missing ↔
      x.inScope check_a1ac5bac45f4_5.office check_a1ac5bac45f4_5.matter = .yes ∧
      allocation check_a1ac5bac45f4_5 x = .yes ∧ x.performed check_a1ac5bac45f4_5.office check_a1ac5bac45f4_5.matter = .no :=
  missing_iff _ _
example : tests check_a1ac5bac45f4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第十四条（节选）　市人民政府公安机关交通管理部门负责监制备案登记电动摩托车的通行标识。
直接负责事项
-/
def check_a1ac5bac45f4_14 : Rule := ⟨.direct, "市人民政府公安机关交通管理部门", "监制备案登记电动摩托车的通行标识"⟩
theorem rule_a1ac5bac45f4_14 (x : Record) :
    assess check_a1ac5bac45f4_14 x = .missing ↔
      x.inScope check_a1ac5bac45f4_14.office check_a1ac5bac45f4_14.matter = .yes ∧
      allocation check_a1ac5bac45f4_14 x = .yes ∧ x.performed check_a1ac5bac45f4_14.office check_a1ac5bac45f4_14.matter = .no :=
  missing_iff _ _
example : tests check_a1ac5bac45f4_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第十五条（节选）　市人民政府公安机关交通管理部门负责建立备案登记电动摩托车的登记管理、违法处理等应用管控系统。
直接负责事项
-/
def check_a1ac5bac45f4_15 : Rule := ⟨.direct, "市人民政府公安机关交通管理部门", "建立备案登记电动摩托车的登记管理、违法处理等应用管控系统"⟩
theorem rule_a1ac5bac45f4_15 (x : Record) :
    assess check_a1ac5bac45f4_15 x = .missing ↔
      x.inScope check_a1ac5bac45f4_15.office check_a1ac5bac45f4_15.matter = .yes ∧
      allocation check_a1ac5bac45f4_15 x = .yes ∧ x.performed check_a1ac5bac45f4_15.office check_a1ac5bac45f4_15.matter = .no :=
  missing_iff _ _
example : tests check_a1ac5bac45f4_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第二十条（节选）　城市管理部门负责在城市行车道外市政公共区域适当位置划定电动摩托车停放地点。
直接负责事项
-/
def check_a1ac5bac45f4_20 : Rule := ⟨.direct, "城市管理部门", "在城市行车道外市政公共区域适当位置划定电动摩托车停放地点"⟩
theorem rule_a1ac5bac45f4_20 (x : Record) :
    assess check_a1ac5bac45f4_20 x = .missing ↔
      x.inScope check_a1ac5bac45f4_20.office check_a1ac5bac45f4_20.matter = .yes ∧
      allocation check_a1ac5bac45f4_20 x = .yes ∧ x.performed check_a1ac5bac45f4_20.office check_a1ac5bac45f4_20.matter = .no :=
  missing_iff _ _
example : tests check_a1ac5bac45f4_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第五条（节选）　退役军人事务主管部门负责红色遗址遗迹中烈士纪念设施的保护管理工作。
直接负责事项
-/
def check_810167d00c5b_5 : Rule := ⟨.direct, "退役军人事务主管部门", "红色遗址遗迹中烈士纪念设施的保护管理工作"⟩
theorem rule_810167d00c5b_5 (x : Record) :
    assess check_810167d00c5b_5 x = .missing ↔
      x.inScope check_810167d00c5b_5.office check_810167d00c5b_5.matter = .yes ∧
      allocation check_810167d00c5b_5 x = .yes ∧ x.performed check_810167d00c5b_5.office check_810167d00c5b_5.matter = .no :=
  missing_iff _ _
example : tests check_810167d00c5b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第五条（节选）　自然资源主管部门负责大江沿岸土地用途管制、非农村宅基地建设项目用地审查报批等工作。
直接负责事项
-/
def check_fb2863c7aff1_5 : Rule := ⟨.direct, "自然资源主管部门", "大江沿岸土地用途管制、非农村宅基地建设项目用地审查报批等工作"⟩
theorem rule_fb2863c7aff1_5 (x : Record) :
    assess check_fb2863c7aff1_5 x = .missing ↔
      x.inScope check_fb2863c7aff1_5.office check_fb2863c7aff1_5.matter = .yes ∧
      allocation check_fb2863c7aff1_5 x = .yes ∧ x.performed check_fb2863c7aff1_5.office check_fb2863c7aff1_5.matter = .no :=
  missing_iff _ _
example : tests check_fb2863c7aff1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第四条（节选）　市人民政府水行政主管部门负责锦江流域水资源、河道的统一管理和监督工作。
直接负责事项
-/
def check_93fc3bbf704f_4 : Rule := ⟨.direct, "市人民政府水行政主管部门", "锦江流域水资源、河道的统一管理和监督工作"⟩
theorem rule_93fc3bbf704f_4 (x : Record) :
    assess check_93fc3bbf704f_4 x = .missing ↔
      x.inScope check_93fc3bbf704f_4.office check_93fc3bbf704f_4.matter = .yes ∧
      allocation check_93fc3bbf704f_4 x = .yes ∧ x.performed check_93fc3bbf704f_4.office check_93fc3bbf704f_4.matter = .no :=
  missing_iff _ _
example : tests check_93fc3bbf704f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第十条（节选）　水行政主管部门负责锦江流域地表水和地下水取水许可、取水总量监控。
直接负责事项
-/
def check_93fc3bbf704f_10 : Rule := ⟨.direct, "水行政主管部门", "锦江流域地表水和地下水取水许可、取水总量监控"⟩
theorem rule_93fc3bbf704f_10 (x : Record) :
    assess check_93fc3bbf704f_10 x = .missing ↔
      x.inScope check_93fc3bbf704f_10.office check_93fc3bbf704f_10.matter = .yes ∧
      allocation check_93fc3bbf704f_10 x = .yes ∧ x.performed check_93fc3bbf704f_10.office check_93fc3bbf704f_10.matter = .no :=
  missing_iff _ _
example : tests check_93fc3bbf704f_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第三十条（节选）　县级人民政府城市管理、交通运输、渔业渔政主管部门和生态环境主管部门应当按照各自职责，负责锦江流域船舶污染物或者废弃物收集、处置的监督管理。
职责分工事项
-/
def check_93fc3bbf704f_30 : Rule := ⟨.allocated, "县级人民政府城市管理、交通运输、渔业渔政主管部门和生态环境主管部门", "负责锦江流域船舶污染物或者废弃物收集、处置的监督管理"⟩
theorem rule_93fc3bbf704f_30 (x : Record) :
    assess check_93fc3bbf704f_30 x = .missing ↔
      x.inScope check_93fc3bbf704f_30.office check_93fc3bbf704f_30.matter = .yes ∧
      allocation check_93fc3bbf704f_30 x = .yes ∧ x.performed check_93fc3bbf704f_30.office check_93fc3bbf704f_30.matter = .no :=
  missing_iff _ _
example : tests check_93fc3bbf704f_30 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第五条（节选）　县级人民政府文化主管部门负责本行政区域内非物质文化遗产的调查申报、保护管理、宣传利用等工作。
直接负责事项
-/
def check_98f66b22d8a6_5 : Rule := ⟨.direct, "县级人民政府文化主管部门", "本行政区域内非物质文化遗产的调查申报、保护管理、宣传利用等工作"⟩
theorem rule_98f66b22d8a6_5 (x : Record) :
    assess check_98f66b22d8a6_5 x = .missing ↔
      x.inScope check_98f66b22d8a6_5.office check_98f66b22d8a6_5.matter = .yes ∧
      allocation check_98f66b22d8a6_5 x = .yes ∧ x.performed check_98f66b22d8a6_5.office check_98f66b22d8a6_5.matter = .no :=
  missing_iff _ _
example : tests check_98f66b22d8a6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
