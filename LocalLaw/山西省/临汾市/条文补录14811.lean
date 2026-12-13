import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第十七条（节选）　市人民政府可以根据经济社会发展水平、生活垃圾特性和处置利用需要，适时调整生活垃圾的具体分类标准。
机构身份与可选事项记录
-/
def check_d2161f2e7789_17 : Rule :=
  ⟨"市人民政府", "根据经济社会发展水平、生活垃圾特性和处置利用需要，适时调整生活垃圾的具体分类标准", .permission⟩
theorem rule_d2161f2e7789_17 (e : Evidence) :
    review check_d2161f2e7789_17 e = finding check_d2161f2e7789_17.role true ↔ e.sameCase = true ∧
    e.identity check_d2161f2e7789_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2161f2e7789_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2161f2e7789_17.office check_d2161f2e7789_17.remit = .yes :=
  seen_iff check_d2161f2e7789_17 e
example : tests check_d2161f2e7789_17 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对岩溶泉域水资源保护和管理工作的领导，将岩溶泉域水资源保护工作纳入国民经济和社会发展规划，建立岩溶泉域生态保护补偿制度。
机构身份与应办事项记录
-/
def check_d0f08edf5771_5 : Rule :=
  ⟨"市、县（市、区）人民政府", "加强对岩溶泉域水资源保护和管理工作的领导，将岩溶泉域水资源保护工作纳入国民经济和社会发展规划，建立岩溶泉域生态保护补偿制度", .duty⟩
theorem rule_d0f08edf5771_5 (e : Evidence) :
    review check_d0f08edf5771_5 e = finding check_d0f08edf5771_5.role true ↔ e.sameCase = true ∧
    e.identity check_d0f08edf5771_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d0f08edf5771_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d0f08edf5771_5.office check_d0f08edf5771_5.remit = .yes :=
  seen_iff check_d0f08edf5771_5 e
example : tests check_d0f08edf5771_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第十八条（节选）　市、县（市、区）人民政府应当加强岩溶泉域水环境综合治理，落实海绵城市建设要求，加强城镇污水集中处理设施及配套管网建设。
机构身份与应办事项记录
-/
def check_d0f08edf5771_18 : Rule :=
  ⟨"市、县（市、区）人民政府", "加强岩溶泉域水环境综合治理，落实海绵城市建设要求，加强城镇污水集中处理设施及配套管网建设", .duty⟩
theorem rule_d0f08edf5771_18 (e : Evidence) :
    review check_d0f08edf5771_18 e = finding check_d0f08edf5771_18.role true ↔ e.sameCase = true ∧
    e.identity check_d0f08edf5771_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d0f08edf5771_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d0f08edf5771_18.office check_d0f08edf5771_18.remit = .yes :=
  seen_iff check_d0f08edf5771_18 e
example : tests check_d0f08edf5771_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第十九条（节选）　市、县（市、区）人民政府应当统筹规划建设岩溶泉域保护范围内农村污水、垃圾集中统一处理设施，并保障其正常运行。
机构身份与应办事项记录
-/
def check_d0f08edf5771_19 : Rule :=
  ⟨"市、县（市、区）人民政府", "统筹规划建设岩溶泉域保护范围内农村污水、垃圾集中统一处理设施，并保障其正常运行", .duty⟩
theorem rule_d0f08edf5771_19 (e : Evidence) :
    review check_d0f08edf5771_19 e = finding check_d0f08edf5771_19.role true ↔ e.sameCase = true ∧
    e.identity check_d0f08edf5771_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d0f08edf5771_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d0f08edf5771_19.office check_d0f08edf5771_19.remit = .yes :=
  seen_iff check_d0f08edf5771_19 e
example : tests check_d0f08edf5771_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第八条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当会同规划和自然资源、城市管理、水利等部门编制海绵城市专项规划、海绵城市建设规划，报本级人民政府批准后实施。
机构身份与应办事项记录
-/
def check_8fd637efd0d6_8 : Rule :=
  ⟨"市、县（市、区）人民政府住房和城乡建设主管部门", "会同规划和自然资源、城市管理、水利等部门编制海绵城市专项规划、海绵城市建设规划，报本级人民政府批准后实施", .duty⟩
theorem rule_8fd637efd0d6_8 (e : Evidence) :
    review check_8fd637efd0d6_8 e = finding check_8fd637efd0d6_8.role true ↔ e.sameCase = true ∧
    e.identity check_8fd637efd0d6_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8fd637efd0d6_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8fd637efd0d6_8.office check_8fd637efd0d6_8.remit = .yes :=
  seen_iff check_8fd637efd0d6_8 e
example : tests check_8fd637efd0d6_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第十五条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当将海绵城市建设项目纳入工程质量监督的范围，加强监督管理。
机构身份与应办事项记录
-/
def check_8fd637efd0d6_15 : Rule :=
  ⟨"市、县（市、区）人民政府住房和城乡建设主管部门", "将海绵城市建设项目纳入工程质量监督的范围，加强监督管理", .duty⟩
theorem rule_8fd637efd0d6_15 (e : Evidence) :
    review check_8fd637efd0d6_15 e = finding check_8fd637efd0d6_15.role true ↔ e.sameCase = true ∧
    e.identity check_8fd637efd0d6_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8fd637efd0d6_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8fd637efd0d6_15.office check_8fd637efd0d6_15.remit = .yes :=
  seen_iff check_8fd637efd0d6_15 e
example : tests check_8fd637efd0d6_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其有关部门应当加强海绵城市建设技术管理和人员培训，开展海绵城市知识科普宣传，推广海绵城市建设经验。
机构身份与应办事项记录
-/
def check_8fd637efd0d6_23 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "加强海绵城市建设技术管理和人员培训，开展海绵城市知识科普宣传，推广海绵城市建设经验", .duty⟩
theorem rule_8fd637efd0d6_23 (e : Evidence) :
    review check_8fd637efd0d6_23 e = finding check_8fd637efd0d6_23.role true ↔ e.sameCase = true ∧
    e.identity check_8fd637efd0d6_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8fd637efd0d6_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8fd637efd0d6_23.office check_8fd637efd0d6_23.remit = .yes :=
  seen_iff check_8fd637efd0d6_23 e
example : tests check_8fd637efd0d6_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第二十五条（节选）　市、县（市、区）人民政府住房和城乡建设部门应当按照国家规定，将具有先进、适用、可行的新工艺、新材料、新技术纳入海绵城市建设先进适用技术与产品目录，定期向社会公布。
机构身份与应办事项记录
-/
def check_8fd637efd0d6_25 : Rule :=
  ⟨"市、县（市、区）人民政府住房和城乡建设部门", "按照国家规定，将具有先进、适用、可行的新工艺、新材料、新技术纳入海绵城市建设先进适用技术与产品目录，定期向社会公布", .duty⟩
theorem rule_8fd637efd0d6_25 (e : Evidence) :
    review check_8fd637efd0d6_25 e = finding check_8fd637efd0d6_25.role true ↔ e.sameCase = true ∧
    e.identity check_8fd637efd0d6_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8fd637efd0d6_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8fd637efd0d6_25.office check_8fd637efd0d6_25.remit = .yes :=
  seen_iff check_8fd637efd0d6_25 e
example : tests check_8fd637efd0d6_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第五条（节选）　市、县（市、区）人民政府生态环境行政主管部门负责本行政区域内饮用水水源保护区的划定及相关环境管理的具体工作，对饮用水水源污染防治实施统一监督管理。
机构身份与职责记录
-/
def check_95c4083e6d74_5 : Rule :=
  ⟨"市、县（市、区）人民政府生态环境行政主管部门", "本行政区域内饮用水水源保护区的划定及相关环境管理的具体工作，对饮用水水源污染防治实施统一监督管理", .responsible⟩
theorem rule_95c4083e6d74_5 (e : Evidence) :
    review check_95c4083e6d74_5 e = finding check_95c4083e6d74_5.role true ↔ e.sameCase = true ∧
    e.identity check_95c4083e6d74_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_95c4083e6d74_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_95c4083e6d74_5.office check_95c4083e6d74_5.remit = .yes :=
  seen_iff check_95c4083e6d74_5 e
example : tests check_95c4083e6d74_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
