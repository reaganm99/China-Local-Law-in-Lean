import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第二十五条（节选）　税务、人力资源和社会保障、住房和城乡建设、医疗保障等部门应当优化申报程序和流程，实行税（费）种综合申报，探索税费合并申报，拓展非接触式办税缴费服务，推行电子票据凭证。
明示主体的整句履行义务
-/
def check_0a599f01b7f1_25 : Rule :=
  ⟨"税务、人力资源和社会保障、住房和城乡建设、医疗保障等部门", "税务、人力资源和社会保障、住房和城乡建设、医疗保障等部门", "", "优化申报程序和流程，实行税（费）种综合申报，探索税费合并申报，拓展非接触式办税缴费服务，推行电子票据凭证", .duty⟩
theorem rule_0a599f01b7f1_25 (e : Evidence) :
    review check_0a599f01b7f1_25 e = outcome check_0a599f01b7f1_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a599f01b7f1_25.context = .yes ∧ e.party check_0a599f01b7f1_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a599f01b7f1_25.action = .yes ∧ qualification check_0a599f01b7f1_25 e = .yes :=
  review_iff check_0a599f01b7f1_25 e
example : tests check_0a599f01b7f1_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第三十三条（节选）　市、县（区）人民政府及其有关部门应当对市场需求的各类高层次人才在职称评定、医疗服务、社会保障、住房安居、配偶安置、子女入学等方面提供便利，为吸引、留住、用好人才提供政策支持，为市场主体营造良好的人才环境。
明示主体的整句履行义务
-/
def check_0a599f01b7f1_33 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "市、县（区）人民政府及其有关部门", "", "对市场需求的各类高层次人才在职称评定、医疗服务、社会保障、住房安居、配偶安置、子女入学等方面提供便利，为吸引、留住、用好人才提供政策支持，为市场主体营造良好的人才环境", .duty⟩
theorem rule_0a599f01b7f1_33 (e : Evidence) :
    review check_0a599f01b7f1_33 e = outcome check_0a599f01b7f1_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a599f01b7f1_33.context = .yes ∧ e.party check_0a599f01b7f1_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a599f01b7f1_33.action = .yes ∧ qualification check_0a599f01b7f1_33 e = .yes :=
  review_iff check_0a599f01b7f1_33 e
example : tests check_0a599f01b7f1_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第二十四条（节选）　价格主管部门应当根据有关规定建立供热成本监审制度，并根据供热成本监审情况，按照法定程序适时调整热价，并向社会公布。
明示主体的整句履行义务
-/
def check_bc7809cddabc_24 : Rule :=
  ⟨"价格主管部门", "价格主管部门", "", "根据有关规定建立供热成本监审制度，并根据供热成本监审情况，按照法定程序适时调整热价，并向社会公布", .duty⟩
theorem rule_bc7809cddabc_24 (e : Evidence) :
    review check_bc7809cddabc_24 e = outcome check_bc7809cddabc_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc7809cddabc_24.context = .yes ∧ e.party check_bc7809cddabc_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc7809cddabc_24.action = .yes ∧ qualification check_bc7809cddabc_24 e = .yes :=
  review_iff check_bc7809cddabc_24 e
example : tests check_bc7809cddabc_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第十三条（节选）　市、县（区）人民政府应当以环境符合儿童心理特点、设施符合儿童生理需求、建筑符合儿童安全要求、医疗保健服务更加优质高效为重点，开展儿童友好医院建设。
明示主体的整句履行义务
-/
def check_6fca230784dc_13 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "以环境符合儿童心理特点、设施符合儿童生理需求、建筑符合儿童安全要求、医疗保健服务更加优质高效为重点，开展儿童友好医院建设", .duty⟩
theorem rule_6fca230784dc_13 (e : Evidence) :
    review check_6fca230784dc_13 e = outcome check_6fca230784dc_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fca230784dc_13.context = .yes ∧ e.party check_6fca230784dc_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fca230784dc_13.action = .yes ∧ qualification check_6fca230784dc_13 e = .yes :=
  review_iff check_6fca230784dc_13 e
example : tests check_6fca230784dc_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第九条（节选）　水行政主管部门应当会同有关部门落实用水统计管理要求，开展用水统计工作。
明示主体的整句履行义务
-/
def check_dcde4a77fc55_9 : Rule :=
  ⟨"水行政主管部门", "水行政主管部门", "", "会同有关部门落实用水统计管理要求，开展用水统计工作", .duty⟩
theorem rule_dcde4a77fc55_9 (e : Evidence) :
    review check_dcde4a77fc55_9 e = outcome check_dcde4a77fc55_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcde4a77fc55_9.context = .yes ∧ e.party check_dcde4a77fc55_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcde4a77fc55_9.action = .yes ∧ qualification check_dcde4a77fc55_9 e = .yes :=
  review_iff check_dcde4a77fc55_9 e
example : tests check_dcde4a77fc55_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
