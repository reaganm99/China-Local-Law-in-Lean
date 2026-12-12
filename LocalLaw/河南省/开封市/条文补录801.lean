import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第四条（节选）　区人民政府及其有关部门应当按照各自职责做好开封古城保护工作。
职责分工事项
-/
def check_fdace2a45291_4 : Rule := ⟨.allocated, "区人民政府及其有关部门", "做好开封古城保护工作"⟩
theorem rule_fdace2a45291_4 (x : Record) :
    assess check_fdace2a45291_4 x = .missing ↔
      x.inScope check_fdace2a45291_4.office check_fdace2a45291_4.matter = .yes ∧
      allocation check_fdace2a45291_4 x = .yes ∧ x.performed check_fdace2a45291_4.office check_fdace2a45291_4.matter = .no :=
  missing_iff _ _
example : tests check_fdace2a45291_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第十条（节选）　市住房和城乡建设主管部门负责组织开封古城保护名录编制工作。
直接负责事项
-/
def check_fdace2a45291_10 : Rule := ⟨.direct, "市住房和城乡建设主管部门", "组织开封古城保护名录编制工作"⟩
theorem rule_fdace2a45291_10 (x : Record) :
    assess check_fdace2a45291_10 x = .missing ↔
      x.inScope check_fdace2a45291_10.office check_fdace2a45291_10.matter = .yes ∧
      allocation check_fdace2a45291_10 x = .yes ∧ x.performed check_fdace2a45291_10.office check_fdace2a45291_10.matter = .no :=
  missing_iff _ _
example : tests check_fdace2a45291_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第十二条（节选）　市住房和城乡建设、文化广电和旅游、自然资源和规划、城市管理、工业和信息化、民政等部门以及区人民政府应当按照各自职责定期开展历史文化、文物等资源调查。
职责分工事项
-/
def check_fdace2a45291_12 : Rule := ⟨.allocated, "市住房和城乡建设、文化广电和旅游、自然资源和规划、城市管理、工业和信息化、民政等部门以及区人民政府", "定期开展历史文化、文物等资源调查"⟩
theorem rule_fdace2a45291_12 (x : Record) :
    assess check_fdace2a45291_12 x = .missing ↔
      x.inScope check_fdace2a45291_12.office check_fdace2a45291_12.matter = .yes ∧
      allocation check_fdace2a45291_12 x = .yes ∧ x.performed check_fdace2a45291_12.office check_fdace2a45291_12.matter = .no :=
  missing_iff _ _
example : tests check_fdace2a45291_12 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第五条（节选）　市、县（区）教育、资源规划、住房城乡建设主管部门按照各自职责共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作。
职责分工事项
-/
def check_07ae270b0e0c_5 : Rule := ⟨.allocated, "市、县（区）教育、资源规划、住房城乡建设主管部门", "共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作"⟩
theorem rule_07ae270b0e0c_5 (x : Record) :
    assess check_07ae270b0e0c_5 x = .missing ↔
      x.inScope check_07ae270b0e0c_5.office check_07ae270b0e0c_5.matter = .yes ∧
      allocation check_07ae270b0e0c_5 x = .yes ∧ x.performed check_07ae270b0e0c_5.office check_07ae270b0e0c_5.matter = .no :=
  missing_iff _ _
example : tests check_07ae270b0e0c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第十六条（节选）　市、县（区）人民政府负责本行政区域内所属中小学校、幼儿园年度建设计划的组织实施工作。
直接负责事项
-/
def check_07ae270b0e0c_16 : Rule := ⟨.direct, "市、县（区）人民政府", "本行政区域内所属中小学校、幼儿园年度建设计划的组织实施工作"⟩
theorem rule_07ae270b0e0c_16 (x : Record) :
    assess check_07ae270b0e0c_16 x = .missing ↔
      x.inScope check_07ae270b0e0c_16.office check_07ae270b0e0c_16.matter = .yes ∧
      allocation check_07ae270b0e0c_16 x = .yes ∧ x.performed check_07ae270b0e0c_16.office check_07ae270b0e0c_16.matter = .no :=
  missing_iff _ _
example : tests check_07ae270b0e0c_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第三条（节选）　市、县、区人民政府有关部门应当按照各自职责，做好优化营商环境相关工作。
职责分工事项
-/
def check_d65569935e14_3 : Rule := ⟨.allocated, "市、县、区人民政府有关部门", "做好优化营商环境相关工作"⟩
theorem rule_d65569935e14_3 (x : Record) :
    assess check_d65569935e14_3 x = .missing ↔
      x.inScope check_d65569935e14_3.office check_d65569935e14_3.matter = .yes ∧
      allocation check_d65569935e14_3 x = .yes ∧ x.performed check_d65569935e14_3.office check_d65569935e14_3.matter = .no :=
  missing_iff _ _
example : tests check_d65569935e14_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第二十六条（节选）　相关部门根据各自职责向机动车停车管理服务平台提供停车管理、服务等方面的信息。
职责分工事项
-/
def check_222aa06450e5_26 : Rule := ⟨.allocated, "相关部门", "向机动车停车管理服务平台提供停车管理、服务等方面的信息"⟩
theorem rule_222aa06450e5_26 (x : Record) :
    assess check_222aa06450e5_26 x = .missing ↔
      x.inScope check_222aa06450e5_26.office check_222aa06450e5_26.matter = .yes ∧
      allocation check_222aa06450e5_26 x = .yes ∧ x.performed check_222aa06450e5_26.office check_222aa06450e5_26.matter = .no :=
  missing_iff _ _
example : tests check_222aa06450e5_26 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第三条（节选）　市、县（区）人民政府市容环境卫生行政主管部门负责本行政区域内的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_9c5f62fb3172_3 : Rule := ⟨.direct, "市、县（区）人民政府市容环境卫生行政主管部门", "本行政区域内的城市市容和环境卫生管理工作"⟩
theorem rule_9c5f62fb3172_3 (x : Record) :
    assess check_9c5f62fb3172_3 x = .missing ↔
      x.inScope check_9c5f62fb3172_3.office check_9c5f62fb3172_3.matter = .yes ∧
      allocation check_9c5f62fb3172_3 x = .yes ∧ x.performed check_9c5f62fb3172_3.office check_9c5f62fb3172_3.matter = .no :=
  missing_iff _ _
example : tests check_9c5f62fb3172_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第三条（节选）　市、县（区）城市绿化行政主管部门负责本行政区域内的城市绿化工作。
直接负责事项
-/
def check_025ff1eca78b_3 : Rule := ⟨.direct, "市、县（区）城市绿化行政主管部门", "本行政区域内的城市绿化工作"⟩
theorem rule_025ff1eca78b_3 (x : Record) :
    assess check_025ff1eca78b_3 x = .missing ↔
      x.inScope check_025ff1eca78b_3.office check_025ff1eca78b_3.matter = .yes ∧
      allocation check_025ff1eca78b_3 x = .yes ∧ x.performed check_025ff1eca78b_3.office check_025ff1eca78b_3.matter = .no :=
  missing_iff _ _
example : tests check_025ff1eca78b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第五条（节选）　市生态环境主管部门负责城市饮用水水源保护工作的统一监督管理。
直接负责事项
-/
def check_bf13622f74fc_5 : Rule := ⟨.direct, "市生态环境主管部门", "城市饮用水水源保护工作的统一监督管理"⟩
theorem rule_bf13622f74fc_5 (x : Record) :
    assess check_bf13622f74fc_5 x = .missing ↔
      x.inScope check_bf13622f74fc_5.office check_bf13622f74fc_5.matter = .yes ∧
      allocation check_bf13622f74fc_5 x = .yes ∧ x.performed check_bf13622f74fc_5.office check_bf13622f74fc_5.matter = .no :=
  missing_iff _ _
example : tests check_bf13622f74fc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第二十七条（节选）　城市管理部门负责城市饮用水水源的供应运行保障、设施维护保养、水质监测、水量调度和安全巡视等工作。
直接负责事项
-/
def check_bf13622f74fc_27 : Rule := ⟨.direct, "城市管理部门", "城市饮用水水源的供应运行保障、设施维护保养、水质监测、水量调度和安全巡视等工作"⟩
theorem rule_bf13622f74fc_27 (x : Record) :
    assess check_bf13622f74fc_27 x = .missing ↔
      x.inScope check_bf13622f74fc_27.office check_bf13622f74fc_27.matter = .yes ∧
      allocation check_bf13622f74fc_27 x = .yes ∧ x.performed check_bf13622f74fc_27.office check_bf13622f74fc_27.matter = .no :=
  missing_iff _ _
example : tests check_bf13622f74fc_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第四条（节选）　尉氏县、祥符区人民政府负责本行政区域内贾鲁河保护管理工作。
直接负责事项
-/
def check_f66a9407ccef_4 : Rule := ⟨.direct, "尉氏县、祥符区人民政府", "本行政区域内贾鲁河保护管理工作"⟩
theorem rule_f66a9407ccef_4 (x : Record) :
    assess check_f66a9407ccef_4 x = .missing ↔
      x.inScope check_f66a9407ccef_4.office check_f66a9407ccef_4.matter = .yes ∧
      allocation check_f66a9407ccef_4 x = .yes ∧ x.performed check_f66a9407ccef_4.office check_f66a9407ccef_4.matter = .no :=
  missing_iff _ _
example : tests check_f66a9407ccef_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第五条（节选）　市、尉氏县、祥符区人民政府水行政主管部门负责贾鲁河流域水行政监督管理工作。
直接负责事项
-/
def check_f66a9407ccef_5 : Rule := ⟨.direct, "市、尉氏县、祥符区人民政府水行政主管部门", "贾鲁河流域水行政监督管理工作"⟩
theorem rule_f66a9407ccef_5 (x : Record) :
    assess check_f66a9407ccef_5 x = .missing ↔
      x.inScope check_f66a9407ccef_5.office check_f66a9407ccef_5.matter = .yes ∧
      allocation check_f66a9407ccef_5 x = .yes ∧ x.performed check_f66a9407ccef_5.office check_f66a9407ccef_5.matter = .no :=
  missing_iff _ _
example : tests check_f66a9407ccef_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
