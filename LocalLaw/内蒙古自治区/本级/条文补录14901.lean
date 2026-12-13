import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第六十一条（节选）　监察机关、审判机关、检察机关、公安机关、国家安全机关应当依法保障各民族公民的合法权益，依法严厉打击破坏民族团结、破坏社会稳定的违法犯罪行为，为民族团结进步事业提供法治保障。
明示主体的整句履行义务
-/
def check_097263a8fa0a_61 : Rule :=
  ⟨"监察机关、审判机关、检察机关、公安机关、国家安全机关", "监察机关、审判机关、检察机关、公安机关、国家安全机关", "", "依法保障各民族公民的合法权益，依法严厉打击破坏民族团结、破坏社会稳定的违法犯罪行为，为民族团结进步事业提供法治保障", .duty⟩
theorem rule_097263a8fa0a_61 (e : Evidence) :
    review check_097263a8fa0a_61 e = outcome check_097263a8fa0a_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_097263a8fa0a_61.context = .yes ∧ e.party check_097263a8fa0a_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_097263a8fa0a_61.action = .yes ∧ qualification check_097263a8fa0a_61 e = .yes :=
  review_iff check_097263a8fa0a_61 e
example : tests check_097263a8fa0a_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第三十五条（节选）　旗县级以上人民政府及其民政、卫生健康、文化和旅游、医疗保障、体育等部门应当在政策体系、设施布局、人才培养、合作机制等方面推动医养康养相结合，保障老年人的养老服务需求。
明示主体的整句履行义务
-/
def check_91f81fe3da07_35 : Rule :=
  ⟨"旗县级以上人民政府及其民政、卫生健康、文化和旅游、医疗保障、体育等部门", "旗县级以上人民政府及其民政、卫生健康、文化和旅游、医疗保障、体育等部门", "", "在政策体系、设施布局、人才培养、合作机制等方面推动医养康养相结合，保障老年人的养老服务需求", .duty⟩
theorem rule_91f81fe3da07_35 (e : Evidence) :
    review check_91f81fe3da07_35 e = outcome check_91f81fe3da07_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_91f81fe3da07_35.context = .yes ∧ e.party check_91f81fe3da07_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91f81fe3da07_35.action = .yes ∧ qualification check_91f81fe3da07_35 e = .yes :=
  review_iff check_91f81fe3da07_35 e
example : tests check_91f81fe3da07_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第三十八条（节选）　旗县级以上人民政府卫生健康、民政等部门应当推动养老机构与医疗机构开展合作，建立预约就诊、双向转诊、急诊就诊等医疗服务绿色通道，为老年人接受医疗服务提供便利。
明示主体的整句履行义务
-/
def check_91f81fe3da07_38 : Rule :=
  ⟨"旗县级以上人民政府卫生健康、民政等部门", "旗县级以上人民政府卫生健康、民政等部门", "", "推动养老机构与医疗机构开展合作，建立预约就诊、双向转诊、急诊就诊等医疗服务绿色通道，为老年人接受医疗服务提供便利", .duty⟩
theorem rule_91f81fe3da07_38 (e : Evidence) :
    review check_91f81fe3da07_38 e = outcome check_91f81fe3da07_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_91f81fe3da07_38.context = .yes ∧ e.party check_91f81fe3da07_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91f81fe3da07_38.action = .yes ∧ qualification check_91f81fe3da07_38 e = .yes :=
  review_iff check_91f81fe3da07_38 e
example : tests check_91f81fe3da07_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第四十八条（节选）　旗县级以上人民政府人力资源和社会保障、卫生健康、民政等部门应当依托职业院校、医疗卫生机构、养老机构等建立养老服务实训基地，加强养老服务从业人员技能培训。
明示主体的整句履行义务
-/
def check_91f81fe3da07_48 : Rule :=
  ⟨"旗县级以上人民政府人力资源和社会保障、卫生健康、民政等部门", "旗县级以上人民政府人力资源和社会保障、卫生健康、民政等部门", "", "依托职业院校、医疗卫生机构、养老机构等建立养老服务实训基地，加强养老服务从业人员技能培训", .duty⟩
theorem rule_91f81fe3da07_48 (e : Evidence) :
    review check_91f81fe3da07_48 e = outcome check_91f81fe3da07_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_91f81fe3da07_48.context = .yes ∧ e.party check_91f81fe3da07_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91f81fe3da07_48.action = .yes ∧ qualification check_91f81fe3da07_48 e = .yes :=
  review_iff check_91f81fe3da07_48 e
example : tests check_91f81fe3da07_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第二十三条（节选）　公安机关应当将告诫书及有关档案信息录入执法办案信息系统。
明示主体的整句履行义务
-/
def check_ac0b4c0a419e_23 : Rule :=
  ⟨"公安机关", "公安机关", "", "将告诫书及有关档案信息录入执法办案信息系统", .duty⟩
theorem rule_ac0b4c0a419e_23 (e : Evidence) :
    review check_ac0b4c0a419e_23 e = outcome check_ac0b4c0a419e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac0b4c0a419e_23.context = .yes ∧ e.party check_ac0b4c0a419e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac0b4c0a419e_23.action = .yes ∧ qualification check_ac0b4c0a419e_23 e = .yes :=
  review_iff check_ac0b4c0a419e_23 e
example : tests check_ac0b4c0a419e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第四十八条（节选）　自治区人民政府、盟行政公署、设区的市人民政府生态环境主管部门应当对固体废物管理、生态环境执法、生态环境影响评价、排污许可等相关人员进行培训和指导，对危险废物产生和经营单位的相关人员进行固体废物污染防治法律、法规和技术培训。
明示主体的整句履行义务
-/
def check_36263f3e8730_48 : Rule :=
  ⟨"自治区人民政府、盟行政公署、设区的市人民政府生态环境主管部门", "自治区人民政府、盟行政公署、设区的市人民政府生态环境主管部门", "", "对固体废物管理、生态环境执法、生态环境影响评价、排污许可等相关人员进行培训和指导，对危险废物产生和经营单位的相关人员进行固体废物污染防治法律、法规和技术培训", .duty⟩
theorem rule_36263f3e8730_48 (e : Evidence) :
    review check_36263f3e8730_48 e = outcome check_36263f3e8730_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_36263f3e8730_48.context = .yes ∧ e.party check_36263f3e8730_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36263f3e8730_48.action = .yes ∧ qualification check_36263f3e8730_48 e = .yes :=
  review_iff check_36263f3e8730_48 e
example : tests check_36263f3e8730_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第八条（节选）　医疗保健机构应当在边远农村、牧区开展巡回婚前保健服务。
明示主体的整句履行义务
-/
def check_1465f11e94df_8 : Rule :=
  ⟨"医疗保健机构", "医疗保健机构", "", "在边远农村、牧区开展巡回婚前保健服务", .duty⟩
theorem rule_1465f11e94df_8 (e : Evidence) :
    review check_1465f11e94df_8 e = outcome check_1465f11e94df_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1465f11e94df_8.context = .yes ∧ e.party check_1465f11e94df_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1465f11e94df_8.action = .yes ∧ qualification check_1465f11e94df_8 e = .yes :=
  review_iff check_1465f11e94df_8 e
example : tests check_1465f11e94df_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第四十三条（节选）　公安机关应当协助做好安置衔接工作。
明示主体的整句履行义务
-/
def check_ebdd3694c9a4_43 : Rule :=
  ⟨"公安机关", "公安机关", "", "协助做好安置衔接工作", .duty⟩
theorem rule_ebdd3694c9a4_43 (e : Evidence) :
    review check_ebdd3694c9a4_43 e = outcome check_ebdd3694c9a4_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebdd3694c9a4_43.context = .yes ∧ e.party check_ebdd3694c9a4_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebdd3694c9a4_43.action = .yes ∧ qualification check_ebdd3694c9a4_43 e = .yes :=
  review_iff check_ebdd3694c9a4_43 e
example : tests check_ebdd3694c9a4_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第十三条（节选）　医疗卫生、计划生育、环境保护、国土资源、体育、气象、地震、文物、旅游等国家机关、事业单位应当结合各自的工作开展科普活动。
明示主体的整句履行义务
-/
def check_f6e0eb5eba3b_13 : Rule :=
  ⟨"医疗卫生、计划生育、环境保护、国土资源、体育、气象、地震、文物、旅游等国家机关、事业单位", "医疗卫生、计划生育、环境保护、国土资源、体育、气象、地震、文物、旅游等国家机关、事业单位", "", "结合各自的工作开展科普活动", .duty⟩
theorem rule_f6e0eb5eba3b_13 (e : Evidence) :
    review check_f6e0eb5eba3b_13 e = outcome check_f6e0eb5eba3b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6e0eb5eba3b_13.context = .yes ∧ e.party check_f6e0eb5eba3b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6e0eb5eba3b_13.action = .yes ∧ qualification check_f6e0eb5eba3b_13 e = .yes :=
  review_iff check_f6e0eb5eba3b_13 e
example : tests check_f6e0eb5eba3b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第十七条（节选）　旗县级以上人民政府地震工作主管部门或者机构应当将地震监测设施分布地点及其保护范围，报告当地人民政府，并会同同级公安、城乡规划、国土资源等有关部门，设立保护标志，标明保护要求。
明示主体的整句履行义务
-/
def check_92768b507d8b_17 : Rule :=
  ⟨"旗县级以上人民政府地震工作主管部门或者机构", "旗县级以上人民政府地震工作主管部门或者机构", "", "将地震监测设施分布地点及其保护范围，报告当地人民政府，并会同同级公安、城乡规划、国土资源等有关部门，设立保护标志，标明保护要求", .duty⟩
theorem rule_92768b507d8b_17 (e : Evidence) :
    review check_92768b507d8b_17 e = outcome check_92768b507d8b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_92768b507d8b_17.context = .yes ∧ e.party check_92768b507d8b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92768b507d8b_17.action = .yes ∧ qualification check_92768b507d8b_17 e = .yes :=
  review_iff check_92768b507d8b_17 e
example : tests check_92768b507d8b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
