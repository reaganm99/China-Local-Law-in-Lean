import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第二十二条（节选）　设区的市、县（市、区）可以设立承包合同仲裁委员会。
适用语境与选择办理
-/
def check_5a3e4f3f5065_22 : Rule :=
  ⟨"设区的市、县（市、区）", "设区的市、县（市、区）", "", "设立承包合同仲裁委员会", .choice⟩
theorem rule_5a3e4f3f5065_22 (e : Evidence) :
    review check_5a3e4f3f5065_22 e = outcome check_5a3e4f3f5065_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a3e4f3f5065_22.context = .yes ∧ e.party check_5a3e4f3f5065_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a3e4f3f5065_22.action = .yes ∧ qualification check_5a3e4f3f5065_22 e = .yes :=
  review_iff check_5a3e4f3f5065_22 e
example : tests check_5a3e4f3f5065_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第五条（节选）　工会、共青团、妇联、工商联、残联以及其他社会组织，应当协助政府及其有关部门开展促进创业和就业工作，依法维护劳动者的劳动权利。
适用语境与履行义务
-/
def check_5f8ced0e476d_5 : Rule :=
  ⟨"工会、共青团、妇联、工商联、残联以及其他社会组织", "工会、共青团、妇联、工商联、残联以及其他社会组织", "", "协助政府及其有关部门开展促进创业和就业工作，依法维护劳动者的劳动权利", .duty⟩
theorem rule_5f8ced0e476d_5 (e : Evidence) :
    review check_5f8ced0e476d_5 e = outcome check_5f8ced0e476d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f8ced0e476d_5.context = .yes ∧ e.party check_5f8ced0e476d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f8ced0e476d_5.action = .yes ∧ qualification check_5f8ced0e476d_5 e = .yes :=
  review_iff check_5f8ced0e476d_5 e
example : tests check_5f8ced0e476d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第四条（节选）　司法鉴定机构、司法鉴定人依法从事司法鉴定业务受法律保护，任何组织和个人不得干涉。
适用语境与禁止行为
-/
def check_9325cd749710_4 : Rule :=
  ⟨"司法鉴定机构、司法鉴定人依法从事司法鉴定业务受法律保护", "任何组织和个人", "", "干涉", .ban⟩
theorem rule_9325cd749710_4 (e : Evidence) :
    review check_9325cd749710_4 e = outcome check_9325cd749710_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9325cd749710_4.context = .yes ∧ e.party check_9325cd749710_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9325cd749710_4.action = .yes ∧ qualification check_9325cd749710_4 e = .yes :=
  review_iff check_9325cd749710_4 e
example : tests check_9325cd749710_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第五条（节选）　与司法鉴定有关的单位和个人应当支持、协助开展司法鉴定工作。
适用语境与履行义务
-/
def check_9325cd749710_5 : Rule :=
  ⟨"与司法鉴定有关的单位和个人", "与司法鉴定有关的单位和个人", "", "支持、协助开展司法鉴定工作", .duty⟩
theorem rule_9325cd749710_5 (e : Evidence) :
    review check_9325cd749710_5 e = outcome check_9325cd749710_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9325cd749710_5.context = .yes ∧ e.party check_9325cd749710_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9325cd749710_5.action = .yes ∧ qualification check_9325cd749710_5 e = .yes :=
  review_iff check_9325cd749710_5 e
example : tests check_9325cd749710_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第三十一条（节选）　司法鉴定意见书不得涉及鉴定的专门性问题以外的内容。
适用语境与禁止行为
-/
def check_9325cd749710_31 : Rule :=
  ⟨"司法鉴定意见书", "司法鉴定意见书", "", "涉及鉴定的专门性问题以外的内容", .ban⟩
theorem rule_9325cd749710_31 (e : Evidence) :
    review check_9325cd749710_31 e = outcome check_9325cd749710_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_9325cd749710_31.context = .yes ∧ e.party check_9325cd749710_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9325cd749710_31.action = .yes ∧ qualification check_9325cd749710_31 e = .yes :=
  review_iff check_9325cd749710_31 e
example : tests check_9325cd749710_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第三十三条（节选）　经人民法院依法通知，司法鉴定人应当出庭作证，回答与鉴定事项有关的问题。
适用语境与履行义务
-/
def check_9325cd749710_33 : Rule :=
  ⟨"经人民法院依法通知", "司法鉴定人", "", "出庭作证，回答与鉴定事项有关的问题", .duty⟩
theorem rule_9325cd749710_33 (e : Evidence) :
    review check_9325cd749710_33 e = outcome check_9325cd749710_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_9325cd749710_33.context = .yes ∧ e.party check_9325cd749710_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9325cd749710_33.action = .yes ∧ qualification check_9325cd749710_33 e = .yes :=
  review_iff check_9325cd749710_33 e
example : tests check_9325cd749710_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第二十三条（节选）　人大常委会发现规范性文件存在涉及其他备案审查机关工作职责范围的共性问题的，可以与其他备案审查机关开展联合调研或者联合审查，共同研究提出审查意见和建议。
适用语境与选择办理
-/
def check_3643bcdc3a72_23 : Rule :=
  ⟨"人大常委会发现规范性文件存在涉及其他备案审查机关工作职责范围的共性问题的", "人大常委会发现规范性文件存在涉及其他备案审查机关工作职责范围的共性问题的", "", "与其他备案审查机关开展联合调研或者联合审查，共同研究提出审查意见和建议", .choice⟩
theorem rule_3643bcdc3a72_23 (e : Evidence) :
    review check_3643bcdc3a72_23 e = outcome check_3643bcdc3a72_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3643bcdc3a72_23.context = .yes ∧ e.party check_3643bcdc3a72_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3643bcdc3a72_23.action = .yes ∧ qualification check_3643bcdc3a72_23 e = .yes :=
  review_iff check_3643bcdc3a72_23 e
example : tests check_3643bcdc3a72_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第三十五条（节选）　备案审查工作机构、有关专门委员会、工作委员会经审查，认为规范性文件存在本条例第三章第二节所列情形之一的，可以与制定机关沟通，要求制定机关及时修改或者废止规范性文件。
适用语境与选择办理
-/
def check_3643bcdc3a72_35 : Rule :=
  ⟨"备案审查工作机构、有关专门委员会、工作委员会经审查，认为规范性文件存在本条例第三章第二节所列情形之一的", "备案审查工作机构、有关专门委员会、工作委员会经审查，认为规范性文件存在本条例第三章第二节所列情形之一的", "", "与制定机关沟通，要求制定机关及时修改或者废止规范性文件", .choice⟩
theorem rule_3643bcdc3a72_35 (e : Evidence) :
    review check_3643bcdc3a72_35 e = outcome check_3643bcdc3a72_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_3643bcdc3a72_35.context = .yes ∧ e.party check_3643bcdc3a72_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3643bcdc3a72_35.action = .yes ∧ qualification check_3643bcdc3a72_35 e = .yes :=
  review_iff check_3643bcdc3a72_35 e
example : tests check_3643bcdc3a72_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第四条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位和个人应当采取措施，防止或者减少固体废物对环境的污染和对生态的破坏，对所造成的环境污染和生态损害依法承担责任。
适用语境与履行义务
-/
def check_81eb94a0b204_4 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置固体废物的单位和个人", "产生、收集、贮存、运输、利用、处置固体废物的单位和个人", "", "采取措施，防止或者减少固体废物对环境的污染和对生态的破坏，对所造成的环境污染和生态损害依法承担责任", .duty⟩
theorem rule_81eb94a0b204_4 (e : Evidence) :
    review check_81eb94a0b204_4 e = outcome check_81eb94a0b204_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_4.context = .yes ∧ e.party check_81eb94a0b204_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_4.action = .yes ∧ qualification check_81eb94a0b204_4 e = .yes :=
  review_iff check_81eb94a0b204_4 e
example : tests check_81eb94a0b204_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第二十六条（节选）　县级以上人民政府农业农村主管部门应当指导农业固体废物回收利用体系建设，促进农业投入品包装废弃物、废弃农用薄膜等农业固体废物的回收，鼓励和引导有关单位和其他生产经营者依法收集、贮存、运输、利用、处置农业固体废物，加强监督管理，防止污染环境。
适用语境与履行义务
-/
def check_81eb94a0b204_26 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "县级以上人民政府农业农村主管部门", "", "指导农业固体废物回收利用体系建设，促进农业投入品包装废弃物、废弃农用薄膜等农业固体废物的回收，鼓励和引导有关单位和其他生产经营者依法收集、贮存、运输、利用、处置农业固体废物，加强监督管理，防止污染环境", .duty⟩
theorem rule_81eb94a0b204_26 (e : Evidence) :
    review check_81eb94a0b204_26 e = outcome check_81eb94a0b204_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_26.context = .yes ∧ e.party check_81eb94a0b204_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_26.action = .yes ∧ qualification check_81eb94a0b204_26 e = .yes :=
  review_iff check_81eb94a0b204_26 e
example : tests check_81eb94a0b204_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第三十一条（节选）　设区的市级以上人民政府环境卫生主管部门应当制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范，发布生活垃圾分类指导目录，加强监督管理。
适用语境与履行义务
-/
def check_81eb94a0b204_31 : Rule :=
  ⟨"设区的市级以上人民政府环境卫生主管部门", "设区的市级以上人民政府环境卫生主管部门", "", "制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范，发布生活垃圾分类指导目录，加强监督管理", .duty⟩
theorem rule_81eb94a0b204_31 (e : Evidence) :
    review check_81eb94a0b204_31 e = outcome check_81eb94a0b204_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_31.context = .yes ∧ e.party check_81eb94a0b204_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_31.action = .yes ∧ qualification check_81eb94a0b204_31 e = .yes :=
  review_iff check_81eb94a0b204_31 e
example : tests check_81eb94a0b204_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第三十二条（节选）　城乡结合部、人口密集的农村地区和其他有条件的地方应当建立城乡一体的生活垃圾管理系统。
适用语境与履行义务
-/
def check_81eb94a0b204_32 : Rule :=
  ⟨"城乡结合部、人口密集的农村地区和其他有条件的地方", "城乡结合部、人口密集的农村地区和其他有条件的地方", "", "建立城乡一体的生活垃圾管理系统", .duty⟩
theorem rule_81eb94a0b204_32 (e : Evidence) :
    review check_81eb94a0b204_32 e = outcome check_81eb94a0b204_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_32.context = .yes ∧ e.party check_81eb94a0b204_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_32.action = .yes ∧ qualification check_81eb94a0b204_32 e = .yes :=
  review_iff check_81eb94a0b204_32 e
example : tests check_81eb94a0b204_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第三条（节选）　制定、修改和实施国土空间规划应当坚持以人民为中心，统筹发展和安全，把呵护好黄河和贺兰山、六盘山、罗山作为谋划改革发展的基准线，落实区域协调发展战略、区域重大战略、主体功能区战略、新型城镇化战略和乡村振兴战略，促进形成主体功能明显、优势互补、高质量发展的国土空间开发保护格局。
适用语境与履行义务
-/
def check_2621b1950e60_3 : Rule :=
  ⟨"制定、修改和实施国土空间规划", "制定、修改和实施国土空间规划", "", "坚持以人民为中心，统筹发展和安全，把呵护好黄河和贺兰山、六盘山、罗山作为谋划改革发展的基准线，落实区域协调发展战略、区域重大战略、主体功能区战略、新型城镇化战略和乡村振兴战略，促进形成主体功能明显、优势互补、高质量发展的国土空间开发保护格局", .duty⟩
theorem rule_2621b1950e60_3 (e : Evidence) :
    review check_2621b1950e60_3 e = outcome check_2621b1950e60_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2621b1950e60_3.context = .yes ∧ e.party check_2621b1950e60_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2621b1950e60_3.action = .yes ∧ qualification check_2621b1950e60_3 e = .yes :=
  review_iff check_2621b1950e60_3 e
example : tests check_2621b1950e60_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第五条（节选）　乡镇可以结合实际编制国土空间总体规划、国土空间详细规划。
适用语境与选择办理
-/
def check_2621b1950e60_5 : Rule :=
  ⟨"乡镇", "乡镇", "", "结合实际编制国土空间总体规划、国土空间详细规划", .choice⟩
theorem rule_2621b1950e60_5 (e : Evidence) :
    review check_2621b1950e60_5 e = outcome check_2621b1950e60_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2621b1950e60_5.context = .yes ∧ e.party check_2621b1950e60_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2621b1950e60_5.action = .yes ∧ qualification check_2621b1950e60_5 e = .yes :=
  review_iff check_2621b1950e60_5 e
example : tests check_2621b1950e60_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第九条（节选）　制定、修改、实施国土空间规划应当遵守国家和自治区有关技术标准、规范。
适用语境与履行义务
-/
def check_2621b1950e60_9 : Rule :=
  ⟨"制定、修改、实施国土空间规划", "制定、修改、实施国土空间规划", "", "遵守国家和自治区有关技术标准、规范", .duty⟩
theorem rule_2621b1950e60_9 (e : Evidence) :
    review check_2621b1950e60_9 e = outcome check_2621b1950e60_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2621b1950e60_9.context = .yes ∧ e.party check_2621b1950e60_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2621b1950e60_9.action = .yes ∧ qualification check_2621b1950e60_9 e = .yes :=
  review_iff check_2621b1950e60_9 e
example : tests check_2621b1950e60_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第十四条（节选）　编制国土空间规划可以运用城市设计、乡村营造等手段，对景观风貌、空间格局、建筑形态等进行规划设计和控制引导，提升空间品质、改善人居环境。
适用语境与选择办理
-/
def check_2621b1950e60_14 : Rule :=
  ⟨"编制国土空间规划", "编制国土空间规划", "", "运用城市设计、乡村营造等手段，对景观风貌、空间格局、建筑形态等进行规划设计和控制引导，提升空间品质、改善人居环境", .choice⟩
theorem rule_2621b1950e60_14 (e : Evidence) :
    review check_2621b1950e60_14 e = outcome check_2621b1950e60_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2621b1950e60_14.context = .yes ∧ e.party check_2621b1950e60_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2621b1950e60_14.action = .yes ∧ qualification check_2621b1950e60_14 e = .yes :=
  review_iff check_2621b1950e60_14 e
example : tests check_2621b1950e60_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第三十条（节选）　实施国土空间规划应当节约集约利用土地，严格控制新增建设用地规模，盘活存量土地和低效用地，综合利用地上地下空间。
适用语境与履行义务
-/
def check_2621b1950e60_30 : Rule :=
  ⟨"实施国土空间规划", "实施国土空间规划", "", "节约集约利用土地，严格控制新增建设用地规模，盘活存量土地和低效用地，综合利用地上地下空间", .duty⟩
theorem rule_2621b1950e60_30 (e : Evidence) :
    review check_2621b1950e60_30 e = outcome check_2621b1950e60_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_2621b1950e60_30.context = .yes ∧ e.party check_2621b1950e60_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2621b1950e60_30.action = .yes ∧ qualification check_2621b1950e60_30 e = .yes :=
  review_iff check_2621b1950e60_30 e
example : tests check_2621b1950e60_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第三十五条（节选）　开发建设活动不得破坏传统格局、整体风貌、历史文脉和各类历史文化资源。
适用语境与禁止行为
-/
def check_2621b1950e60_35 : Rule :=
  ⟨"开发建设活动", "开发建设活动", "", "破坏传统格局、整体风貌、历史文脉和各类历史文化资源", .ban⟩
theorem rule_2621b1950e60_35 (e : Evidence) :
    review check_2621b1950e60_35 e = outcome check_2621b1950e60_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_2621b1950e60_35.context = .yes ∧ e.party check_2621b1950e60_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2621b1950e60_35.action = .yes ∧ qualification check_2621b1950e60_35 e = .yes :=
  review_iff check_2621b1950e60_35 e
example : tests check_2621b1950e60_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第三十七条（节选）　各级人民政府应当加强对自然灾害风险重点防控区域的规划引导和空间管控，提高自然灾害防治能力。
适用语境与履行义务
-/
def check_2621b1950e60_37 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加强对自然灾害风险重点防控区域的规划引导和空间管控，提高自然灾害防治能力", .duty⟩
theorem rule_2621b1950e60_37 (e : Evidence) :
    review check_2621b1950e60_37 e = outcome check_2621b1950e60_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_2621b1950e60_37.context = .yes ∧ e.party check_2621b1950e60_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2621b1950e60_37.action = .yes ∧ qualification check_2621b1950e60_37 e = .yes :=
  review_iff check_2621b1950e60_37 e
example : tests check_2621b1950e60_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第四十二条（节选）　依法需要办理用地预审、选址意见书的建设项目，建设单位在报送有关部门批准、核准前或者建设项目备案前后，应当向自然资源主管部门申请核发建设项目用地预审与选址意见书。
适用语境与履行义务
-/
def check_2621b1950e60_42 : Rule :=
  ⟨"依法需要办理用地预审、选址意见书的建设项目，建设单位在报送有关部门批准、核准前或者建设项目备案前后", "依法需要办理用地预审、选址意见书的建设项目，建设单位在报送有关部门批准、核准前或者建设项目备案前后", "", "向自然资源主管部门申请核发建设项目用地预审与选址意见书", .duty⟩
theorem rule_2621b1950e60_42 (e : Evidence) :
    review check_2621b1950e60_42 e = outcome check_2621b1950e60_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_2621b1950e60_42.context = .yes ∧ e.party check_2621b1950e60_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2621b1950e60_42.action = .yes ∧ qualification check_2621b1950e60_42 e = .yes :=
  review_iff check_2621b1950e60_42 e
example : tests check_2621b1950e60_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第四十三条（节选）　在国土空间规划确定的城镇建设用地范围内以划拨方式或者出让方式提供国有土地使用权的建设项目，应当依法申请核发或者领取建设用地规划许可。
适用语境与履行义务
-/
def check_2621b1950e60_43 : Rule :=
  ⟨"在国土空间规划确定的城镇建设用地范围内以划拨方式或者出让方式提供国有土地使用权的建设项目", "在国土空间规划确定的城镇建设用地范围内以划拨方式或者出让方式提供国有土地使用权的建设项目", "", "依法申请核发或者领取建设用地规划许可", .duty⟩
theorem rule_2621b1950e60_43 (e : Evidence) :
    review check_2621b1950e60_43 e = outcome check_2621b1950e60_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_2621b1950e60_43.context = .yes ∧ e.party check_2621b1950e60_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2621b1950e60_43.action = .yes ∧ qualification check_2621b1950e60_43 e = .yes :=
  review_iff check_2621b1950e60_43 e
example : tests check_2621b1950e60_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第五十六条（节选）　自治区人民政府授权的机构对设区的市、县（市、区）人民政府国土空间规划制定、修改以及实施情况进行督察，对督察发现的问题及时通报有关人民政府，有关人民政府应当及时整改并反馈整改情况。
限定方式与履行义务
-/
def check_2621b1950e60_56 : Rule :=
  ⟨"自治区人民政府授权的机构对设区的市、县（市、区）人民政府国土空间规划制定、修改以及实施情况进行督察，对督察发现的问题及时通报有关人民政府", "有关人民政府", "及时", "整改并反馈整改情况", .duty⟩
theorem rule_2621b1950e60_56 (e : Evidence) :
    review check_2621b1950e60_56 e = outcome check_2621b1950e60_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_2621b1950e60_56.context = .yes ∧ e.party check_2621b1950e60_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2621b1950e60_56.action = .yes ∧ qualification check_2621b1950e60_56 e = .yes :=
  review_iff check_2621b1950e60_56 e
example : tests check_2621b1950e60_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第六十一条（节选）　审计评价结果及整改情况应当作为对相关地区绩效考核的重要依据和考核、任免、奖惩领导干部的重要参考。
适用语境与履行义务
-/
def check_2621b1950e60_61 : Rule :=
  ⟨"审计评价结果及整改情况", "审计评价结果及整改情况", "", "作为对相关地区绩效考核的重要依据和考核、任免、奖惩领导干部的重要参考", .duty⟩
theorem rule_2621b1950e60_61 (e : Evidence) :
    review check_2621b1950e60_61 e = outcome check_2621b1950e60_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_2621b1950e60_61.context = .yes ∧ e.party check_2621b1950e60_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2621b1950e60_61.action = .yes ∧ qualification check_2621b1950e60_61 e = .yes :=
  review_iff check_2621b1950e60_61 e
example : tests check_2621b1950e60_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第三条（节选）　土地管理应当贯彻执行十分珍惜、合理利用土地和切实保护耕地的基本国策，坚持土地节约集约利用，严格落实土地用途管制制度，加强生态保护和修复，推动绿色发展。
适用语境与履行义务
-/
def check_ff1f1d0a0ad6_3 : Rule :=
  ⟨"土地管理", "土地管理", "", "贯彻执行十分珍惜、合理利用土地和切实保护耕地的基本国策，坚持土地节约集约利用，严格落实土地用途管制制度，加强生态保护和修复，推动绿色发展", .duty⟩
theorem rule_ff1f1d0a0ad6_3 (e : Evidence) :
    review check_ff1f1d0a0ad6_3 e = outcome check_ff1f1d0a0ad6_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff1f1d0a0ad6_3.context = .yes ∧ e.party check_ff1f1d0a0ad6_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff1f1d0a0ad6_3.action = .yes ∧ qualification check_ff1f1d0a0ad6_3 e = .yes :=
  review_iff check_ff1f1d0a0ad6_3 e
example : tests check_ff1f1d0a0ad6_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第四十五条（节选）　征收土地应当对土地所有权人、使用权人给予公平、合理的补偿，保障被征地农民原有生活水平不降低、长远生计有保障。
适用语境与履行义务
-/
def check_ff1f1d0a0ad6_45 : Rule :=
  ⟨"征收土地", "征收土地", "", "对土地所有权人、使用权人给予公平、合理的补偿，保障被征地农民原有生活水平不降低、长远生计有保障", .duty⟩
theorem rule_ff1f1d0a0ad6_45 (e : Evidence) :
    review check_ff1f1d0a0ad6_45 e = outcome check_ff1f1d0a0ad6_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff1f1d0a0ad6_45.context = .yes ∧ e.party check_ff1f1d0a0ad6_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff1f1d0a0ad6_45.action = .yes ∧ qualification check_ff1f1d0a0ad6_45 e = .yes :=
  review_iff check_ff1f1d0a0ad6_45 e
example : tests check_ff1f1d0a0ad6_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第六十一条（节选）　自治区人民政府应当建立重大土地违法案件督办制度。
适用语境与履行义务
-/
def check_ff1f1d0a0ad6_61 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "建立重大土地违法案件督办制度", .duty⟩
theorem rule_ff1f1d0a0ad6_61 (e : Evidence) :
    review check_ff1f1d0a0ad6_61 e = outcome check_ff1f1d0a0ad6_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff1f1d0a0ad6_61.context = .yes ∧ e.party check_ff1f1d0a0ad6_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff1f1d0a0ad6_61.action = .yes ∧ qualification check_ff1f1d0a0ad6_61 e = .yes :=
  review_iff check_ff1f1d0a0ad6_61 e
example : tests check_ff1f1d0a0ad6_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第六条（节选）　考核结果应当定期向社会公开。
限定方式与履行义务
-/
def check_92d345c53998_6 : Rule :=
  ⟨"考核结果", "考核结果", "定期", "向社会公开", .duty⟩
theorem rule_92d345c53998_6 (e : Evidence) :
    review check_92d345c53998_6 e = outcome check_92d345c53998_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_92d345c53998_6.context = .yes ∧ e.party check_92d345c53998_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92d345c53998_6.action = .yes ∧ qualification check_92d345c53998_6 e = .yes :=
  review_iff check_92d345c53998_6 e
example : tests check_92d345c53998_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第九条（节选）　自治区人民政府生态环境主管部门可以建立土壤污染防治专家库，为土壤污染防治工作提供技术咨询、技术服务和评审论证等支持。
适用语境与选择办理
-/
def check_92d345c53998_9 : Rule :=
  ⟨"自治区人民政府生态环境主管部门", "自治区人民政府生态环境主管部门", "", "建立土壤污染防治专家库，为土壤污染防治工作提供技术咨询、技术服务和评审论证等支持", .choice⟩
theorem rule_92d345c53998_9 (e : Evidence) :
    review check_92d345c53998_9 e = outcome check_92d345c53998_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_92d345c53998_9.context = .yes ∧ e.party check_92d345c53998_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92d345c53998_9.action = .yes ∧ qualification check_92d345c53998_9 e = .yes :=
  review_iff check_92d345c53998_9 e
example : tests check_92d345c53998_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第十七条（节选）　土壤污染重点监管单位新建、改建、扩建项目应当按照国家规定开展土壤和地下水环境现状调查。
适用语境与履行义务
-/
def check_92d345c53998_17 : Rule :=
  ⟨"土壤污染重点监管单位新建、改建、扩建项目", "土壤污染重点监管单位新建、改建、扩建项目", "", "按照国家规定开展土壤和地下水环境现状调查", .duty⟩
theorem rule_92d345c53998_17 (e : Evidence) :
    review check_92d345c53998_17 e = outcome check_92d345c53998_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_92d345c53998_17.context = .yes ∧ e.party check_92d345c53998_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92d345c53998_17.action = .yes ∧ qualification check_92d345c53998_17 e = .yes :=
  review_iff check_92d345c53998_17 e
example : tests check_92d345c53998_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第二十一条（节选）　输油管、储油罐的设计、建设和使用应当符合国家防腐蚀、防渗漏、防挥发等要求。
适用语境与履行义务
-/
def check_92d345c53998_21 : Rule :=
  ⟨"输油管、储油罐的设计、建设和使用", "输油管、储油罐的设计、建设和使用", "", "符合国家防腐蚀、防渗漏、防挥发等要求", .duty⟩
theorem rule_92d345c53998_21 (e : Evidence) :
    review check_92d345c53998_21 e = outcome check_92d345c53998_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_92d345c53998_21.context = .yes ∧ e.party check_92d345c53998_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92d345c53998_21.action = .yes ∧ qualification check_92d345c53998_21 e = .yes :=
  review_iff check_92d345c53998_21 e
example : tests check_92d345c53998_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第二十四条（节选）　使用防风抑尘网的单位和个人应当加强防风抑尘网的回收和处置。
适用语境与履行义务
-/
def check_92d345c53998_24 : Rule :=
  ⟨"使用防风抑尘网的单位和个人", "使用防风抑尘网的单位和个人", "", "加强防风抑尘网的回收和处置", .duty⟩
theorem rule_92d345c53998_24 (e : Evidence) :
    review check_92d345c53998_24 e = outcome check_92d345c53998_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_92d345c53998_24.context = .yes ∧ e.party check_92d345c53998_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92d345c53998_24.action = .yes ∧ qualification check_92d345c53998_24 e = .yes :=
  review_iff check_92d345c53998_24 e
example : tests check_92d345c53998_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第三十一条（节选）　自治区人民政府自然资源主管部门应当会同农业农村、生态环境等主管部门制定利用固体废物填充复垦造地和生态修复的技术规范。
适用语境与履行义务
-/
def check_92d345c53998_31 : Rule :=
  ⟨"自治区人民政府自然资源主管部门", "自治区人民政府自然资源主管部门", "", "会同农业农村、生态环境等主管部门制定利用固体废物填充复垦造地和生态修复的技术规范", .duty⟩
theorem rule_92d345c53998_31 (e : Evidence) :
    review check_92d345c53998_31 e = outcome check_92d345c53998_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_92d345c53998_31.context = .yes ∧ e.party check_92d345c53998_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92d345c53998_31.action = .yes ∧ qualification check_92d345c53998_31 e = .yes :=
  review_iff check_92d345c53998_31 e
example : tests check_92d345c53998_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第三十五条（节选）　土壤污染风险管控和修复应当依法开展土壤污染状况调查、土壤污染风险评估、风险管控和修复、风险管控效果评估、修复效果评估，以及后期管理等活动，并按照规定编制相关报告。
适用语境与履行义务
-/
def check_92d345c53998_35 : Rule :=
  ⟨"土壤污染风险管控和修复", "土壤污染风险管控和修复", "", "依法开展土壤污染状况调查、土壤污染风险评估、风险管控和修复、风险管控效果评估、修复效果评估，以及后期管理等活动，并按照规定编制相关报告", .duty⟩
theorem rule_92d345c53998_35 (e : Evidence) :
    review check_92d345c53998_35 e = outcome check_92d345c53998_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_92d345c53998_35.context = .yes ∧ e.party check_92d345c53998_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92d345c53998_35.action = .yes ∧ qualification check_92d345c53998_35 e = .yes :=
  review_iff check_92d345c53998_35 e
example : tests check_92d345c53998_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第三十九条（节选）　对列入建设用地土壤污染风险管控和修复名录需要实施修复的地块，土壤污染责任人应当按照规定编制修复方案，报所在地生态环境主管部门备案并实施。
适用语境与履行义务
-/
def check_92d345c53998_39 : Rule :=
  ⟨"对列入建设用地土壤污染风险管控和修复名录需要实施修复的地块", "土壤污染责任人", "", "按照规定编制修复方案，报所在地生态环境主管部门备案并实施", .duty⟩
theorem rule_92d345c53998_39 (e : Evidence) :
    review check_92d345c53998_39 e = outcome check_92d345c53998_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_92d345c53998_39.context = .yes ∧ e.party check_92d345c53998_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92d345c53998_39.action = .yes ∧ qualification check_92d345c53998_39 e = .yes :=
  review_iff check_92d345c53998_39 e
example : tests check_92d345c53998_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第四条（节选）　储备粮的储存、管理和使用应当保证数量真实、结构合理、质量良好、储存安全、调用高效。
适用语境与履行义务
-/
def check_1fdda9137c3d_4 : Rule :=
  ⟨"储备粮的储存、管理和使用", "储备粮的储存、管理和使用", "", "保证数量真实、结构合理、质量良好、储存安全、调用高效", .duty⟩
theorem rule_1fdda9137c3d_4 (e : Evidence) :
    review check_1fdda9137c3d_4 e = outcome check_1fdda9137c3d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fdda9137c3d_4.context = .yes ∧ e.party check_1fdda9137c3d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fdda9137c3d_4.action = .yes ∧ qualification check_1fdda9137c3d_4 e = .yes :=
  review_iff check_1fdda9137c3d_4 e
example : tests check_1fdda9137c3d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第八条（节选）　设区的市和县级储备粮承储主体应当对储存的储备粮的数量、质量和储存安全负责。
适用语境与履行义务
-/
def check_1fdda9137c3d_8 : Rule :=
  ⟨"设区的市和县级储备粮承储主体", "设区的市和县级储备粮承储主体", "", "对储存的储备粮的数量、质量和储存安全负责", .duty⟩
theorem rule_1fdda9137c3d_8 (e : Evidence) :
    review check_1fdda9137c3d_8 e = outcome check_1fdda9137c3d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fdda9137c3d_8.context = .yes ∧ e.party check_1fdda9137c3d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fdda9137c3d_8.action = .yes ∧ qualification check_1fdda9137c3d_8 e = .yes :=
  review_iff check_1fdda9137c3d_8 e
example : tests check_1fdda9137c3d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第十四条（节选）　储备粮的储存结构应当科学、合理。
适用语境与履行义务
-/
def check_1fdda9137c3d_14 : Rule :=
  ⟨"储备粮的储存结构", "储备粮的储存结构", "", "科学、合理", .duty⟩
theorem rule_1fdda9137c3d_14 (e : Evidence) :
    review check_1fdda9137c3d_14 e = outcome check_1fdda9137c3d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fdda9137c3d_14.context = .yes ∧ e.party check_1fdda9137c3d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fdda9137c3d_14.action = .yes ∧ qualification check_1fdda9137c3d_14 e = .yes :=
  review_iff check_1fdda9137c3d_14 e
example : tests check_1fdda9137c3d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第十六条（节选）　入库成本一经核定，任何单位和个人不得擅自更改。
限定方式与禁止行为
-/
def check_1fdda9137c3d_16 : Rule :=
  ⟨"入库成本一经核定", "任何单位和个人", "擅自", "更改", .ban⟩
theorem rule_1fdda9137c3d_16 (e : Evidence) :
    review check_1fdda9137c3d_16 e = outcome check_1fdda9137c3d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fdda9137c3d_16.context = .yes ∧ e.party check_1fdda9137c3d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fdda9137c3d_16.action = .yes ∧ qualification check_1fdda9137c3d_16 e = .yes :=
  review_iff check_1fdda9137c3d_16 e
example : tests check_1fdda9137c3d_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第二十一条（节选）　储备粮承储主体应当严格落实国家粮食储存有关规定，科学储粮，降低损耗。
适用语境与履行义务
-/
def check_1fdda9137c3d_21 : Rule :=
  ⟨"储备粮承储主体", "储备粮承储主体", "", "严格落实国家粮食储存有关规定，科学储粮，降低损耗", .duty⟩
theorem rule_1fdda9137c3d_21 (e : Evidence) :
    review check_1fdda9137c3d_21 e = outcome check_1fdda9137c3d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fdda9137c3d_21.context = .yes ∧ e.party check_1fdda9137c3d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fdda9137c3d_21.action = .yes ∧ qualification check_1fdda9137c3d_21 e = .yes :=
  review_iff check_1fdda9137c3d_21 e
example : tests check_1fdda9137c3d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第二十三条（节选）　依法被撤销、解散、破产等法定原因终止或者丧失承储条件的承储主体储存的储备粮，县级以上人民政府粮食和储备行政管理部门应当及时调出另储。
限定方式与履行义务
-/
def check_1fdda9137c3d_23 : Rule :=
  ⟨"依法被撤销、解散、破产等法定原因终止或者丧失承储条件的承储主体储存的储备粮", "县级以上人民政府粮食和储备行政管理部门", "及时", "调出另储", .duty⟩
theorem rule_1fdda9137c3d_23 (e : Evidence) :
    review check_1fdda9137c3d_23 e = outcome check_1fdda9137c3d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fdda9137c3d_23.context = .yes ∧ e.party check_1fdda9137c3d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fdda9137c3d_23.action = .yes ∧ qualification check_1fdda9137c3d_23 e = .yes :=
  review_iff check_1fdda9137c3d_23 e
example : tests check_1fdda9137c3d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第二十六条（节选）　承储主体应当按照下达的计划，适时组织轮换。
适用语境与履行义务
-/
def check_1fdda9137c3d_26 : Rule :=
  ⟨"承储主体", "承储主体", "", "按照下达的计划，适时组织轮换", .duty⟩
theorem rule_1fdda9137c3d_26 (e : Evidence) :
    review check_1fdda9137c3d_26 e = outcome check_1fdda9137c3d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fdda9137c3d_26.context = .yes ∧ e.party check_1fdda9137c3d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fdda9137c3d_26.action = .yes ∧ qualification check_1fdda9137c3d_26 e = .yes :=
  review_iff check_1fdda9137c3d_26 e
example : tests check_1fdda9137c3d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第三十四条（节选）　动用方案应当包括动用储备粮的品种、数量、质量、价格、使用安排、运输保障、资金投入等内容。
适用语境与履行义务
-/
def check_1fdda9137c3d_34 : Rule :=
  ⟨"动用方案", "动用方案", "", "包括动用储备粮的品种、数量、质量、价格、使用安排、运输保障、资金投入等内容", .duty⟩
theorem rule_1fdda9137c3d_34 (e : Evidence) :
    review check_1fdda9137c3d_34 e = outcome check_1fdda9137c3d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fdda9137c3d_34.context = .yes ∧ e.party check_1fdda9137c3d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fdda9137c3d_34.action = .yes ∧ qualification check_1fdda9137c3d_34 e = .yes :=
  review_iff check_1fdda9137c3d_34 e
example : tests check_1fdda9137c3d_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第二条（节选）　凡在自治区城镇开发边界内国有土地上从事房地产开发经营活动，对房地产开发经营活动进行监督管理，应当遵守本条例。
适用语境与履行义务
-/
def check_e556c6cd0450_2 : Rule :=
  ⟨"凡在自治区城镇开发边界内国有土地上从事房地产开发经营活动，对房地产开发经营活动进行监督管理", "凡在自治区城镇开发边界内国有土地上从事房地产开发经营活动，对房地产开发经营活动进行监督管理", "", "遵守本条例", .duty⟩
theorem rule_e556c6cd0450_2 (e : Evidence) :
    review check_e556c6cd0450_2 e = outcome check_e556c6cd0450_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_e556c6cd0450_2.context = .yes ∧ e.party check_e556c6cd0450_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e556c6cd0450_2.action = .yes ∧ qualification check_e556c6cd0450_2 e = .yes :=
  review_iff check_e556c6cd0450_2 e
example : tests check_e556c6cd0450_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第七条（节选）　设立房地产开发企业，应当向市场监督管理部门申请登记注册。
适用语境与履行义务
-/
def check_e556c6cd0450_7 : Rule :=
  ⟨"设立房地产开发企业", "设立房地产开发企业", "", "向市场监督管理部门申请登记注册", .duty⟩
theorem rule_e556c6cd0450_7 (e : Evidence) :
    review check_e556c6cd0450_7 e = outcome check_e556c6cd0450_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e556c6cd0450_7.context = .yes ∧ e.party check_e556c6cd0450_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e556c6cd0450_7.action = .yes ∧ qualification check_e556c6cd0450_7 e = .yes :=
  review_iff check_e556c6cd0450_7 e
example : tests check_e556c6cd0450_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第十五条（节选）　确定房地产开发项目，应当符合国土空间规划、年度建设用地计划、房地产开发年度计划的要求。
适用语境与履行义务
-/
def check_e556c6cd0450_15 : Rule :=
  ⟨"确定房地产开发项目", "确定房地产开发项目", "", "符合国土空间规划、年度建设用地计划、房地产开发年度计划的要求", .duty⟩
theorem rule_e556c6cd0450_15 (e : Evidence) :
    review check_e556c6cd0450_15 e = outcome check_e556c6cd0450_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e556c6cd0450_15.context = .yes ∧ e.party check_e556c6cd0450_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e556c6cd0450_15.action = .yes ∧ qualification check_e556c6cd0450_15 e = .yes :=
  review_iff check_e556c6cd0450_15 e
example : tests check_e556c6cd0450_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第三十四条（节选）　销售商品房，房地产开发企业应当与购买人签订商品房销售合同，并将商品房销售合同、房地产开发项目手册及符合商品房销售条件的有关证明文件，报商品房所在地房地产开发主管部门备案。
适用语境与履行义务
-/
def check_e556c6cd0450_34 : Rule :=
  ⟨"销售商品房", "房地产开发企业", "", "与购买人签订商品房销售合同，并将商品房销售合同、房地产开发项目手册及符合商品房销售条件的有关证明文件，报商品房所在地房地产开发主管部门备案", .duty⟩
theorem rule_e556c6cd0450_34 (e : Evidence) :
    review check_e556c6cd0450_34 e = outcome check_e556c6cd0450_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e556c6cd0450_34.context = .yes ∧ e.party check_e556c6cd0450_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e556c6cd0450_34.action = .yes ∧ qualification check_e556c6cd0450_34 e = .yes :=
  review_iff check_e556c6cd0450_34 e
example : tests check_e556c6cd0450_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第十三条（节选）　工程建设项目的附属绿化工程设计方案，按照基本建设程序审批时，必须有城市绿化行政主管部门参加审查。
适用语境与履行义务
-/
def check_b31bf001f97b_13 : Rule :=
  ⟨"工程建设项目的附属绿化工程设计方案，按照基本建设程序审批时", "工程建设项目的附属绿化工程设计方案，按照基本建设程序审批时", "", "有城市绿化行政主管部门参加审查", .duty⟩
theorem rule_b31bf001f97b_13 (e : Evidence) :
    review check_b31bf001f97b_13 e = outcome check_b31bf001f97b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b31bf001f97b_13.context = .yes ∧ e.party check_b31bf001f97b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b31bf001f97b_13.action = .yes ∧ qualification check_b31bf001f97b_13 e = .yes :=
  review_iff check_b31bf001f97b_13 e
example : tests check_b31bf001f97b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第十八条（节选）　城市规划中确定的城市绿地和城市中已有的绿地，任何单位和个人不得擅自改变其用途或者破坏绿化规划用地的地形、地貌、水体和植物。
适用语境与禁止行为
-/
def check_b31bf001f97b_18 : Rule :=
  ⟨"城市规划中确定的城市绿地和城市中已有的绿地", "任何单位和个人", "", "擅自改变其用途或者破坏绿化规划用地的地形、地貌、水体和植物", .ban⟩
theorem rule_b31bf001f97b_18 (e : Evidence) :
    review check_b31bf001f97b_18 e = outcome check_b31bf001f97b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b31bf001f97b_18.context = .yes ∧ e.party check_b31bf001f97b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b31bf001f97b_18.action = .yes ∧ qualification check_b31bf001f97b_18 e = .yes :=
  review_iff check_b31bf001f97b_18 e
example : tests check_b31bf001f97b_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第四条（节选）　地下管线管理应当坚持规划引领、统筹建设、标准规范、安全运行的原则。
适用语境与履行义务
-/
def check_fbf0b50c0bdb_4 : Rule :=
  ⟨"地下管线管理", "地下管线管理", "", "坚持规划引领、统筹建设、标准规范、安全运行的原则", .duty⟩
theorem rule_fbf0b50c0bdb_4 (e : Evidence) :
    review check_fbf0b50c0bdb_4 e = outcome check_fbf0b50c0bdb_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbf0b50c0bdb_4.context = .yes ∧ e.party check_fbf0b50c0bdb_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbf0b50c0bdb_4.action = .yes ∧ qualification check_fbf0b50c0bdb_4 e = .yes :=
  review_iff check_fbf0b50c0bdb_4 e
example : tests check_fbf0b50c0bdb_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第九条（节选）　地下管线综合规划应当包括各类地下管线的敷设方式和规模、布局和建设用地、保护范围、安全保障措施，以及综合管廊建设区域和布局等内容。
适用语境与履行义务
-/
def check_fbf0b50c0bdb_9 : Rule :=
  ⟨"地下管线综合规划", "地下管线综合规划", "", "包括各类地下管线的敷设方式和规模、布局和建设用地、保护范围、安全保障措施，以及综合管廊建设区域和布局等内容", .duty⟩
theorem rule_fbf0b50c0bdb_9 (e : Evidence) :
    review check_fbf0b50c0bdb_9 e = outcome check_fbf0b50c0bdb_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbf0b50c0bdb_9.context = .yes ∧ e.party check_fbf0b50c0bdb_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbf0b50c0bdb_9.action = .yes ∧ qualification check_fbf0b50c0bdb_9 e = .yes :=
  review_iff check_fbf0b50c0bdb_9 e
example : tests check_fbf0b50c0bdb_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第十条（节选）　新建、改建、扩建地下管线，地下管线工程建设单位应当依法申请规划许可。
限定方式与履行义务
-/
def check_fbf0b50c0bdb_10 : Rule :=
  ⟨"新建、改建、扩建地下管线", "地下管线工程建设单位", "依法", "申请规划许可", .duty⟩
theorem rule_fbf0b50c0bdb_10 (e : Evidence) :
    review check_fbf0b50c0bdb_10 e = outcome check_fbf0b50c0bdb_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbf0b50c0bdb_10.context = .yes ∧ e.party check_fbf0b50c0bdb_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbf0b50c0bdb_10.action = .yes ∧ qualification check_fbf0b50c0bdb_10 e = .yes :=
  review_iff check_fbf0b50c0bdb_10 e
example : tests check_fbf0b50c0bdb_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第二十二条（节选）　旧城区应当结合道路整治、棚户区改造等，推进综合管廊建设。
适用语境与履行义务
-/
def check_fbf0b50c0bdb_22 : Rule :=
  ⟨"旧城区", "旧城区", "", "结合道路整治、棚户区改造等，推进综合管廊建设", .duty⟩
theorem rule_fbf0b50c0bdb_22 (e : Evidence) :
    review check_fbf0b50c0bdb_22 e = outcome check_fbf0b50c0bdb_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbf0b50c0bdb_22.context = .yes ∧ e.party check_fbf0b50c0bdb_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbf0b50c0bdb_22.action = .yes ∧ qualification check_fbf0b50c0bdb_22 e = .yes :=
  review_iff check_fbf0b50c0bdb_22 e
example : tests check_fbf0b50c0bdb_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第三十五条（节选）　地下管线信息和档案资料应当真实、准确、完整。
适用语境与履行义务
-/
def check_fbf0b50c0bdb_35 : Rule :=
  ⟨"地下管线信息和档案资料", "地下管线信息和档案资料", "", "真实、准确、完整", .duty⟩
theorem rule_fbf0b50c0bdb_35 (e : Evidence) :
    review check_fbf0b50c0bdb_35 e = outcome check_fbf0b50c0bdb_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbf0b50c0bdb_35.context = .yes ∧ e.party check_fbf0b50c0bdb_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbf0b50c0bdb_35.action = .yes ∧ qualification check_fbf0b50c0bdb_35 e = .yes :=
  review_iff check_fbf0b50c0bdb_35 e
example : tests check_fbf0b50c0bdb_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第九条（节选）　各级人民政府在编制土地利用总体规划时，应当将基本农田保护作为规划的一项重要内容，明确基本农田保护的布局安排、数量指标和质量要求。
适用语境与履行义务
-/
def check_8cc958491582_9 : Rule :=
  ⟨"各级人民政府在编制土地利用总体规划时", "各级人民政府在编制土地利用总体规划时", "", "将基本农田保护作为规划的一项重要内容，明确基本农田保护的布局安排、数量指标和质量要求", .duty⟩
theorem rule_8cc958491582_9 (e : Evidence) :
    review check_8cc958491582_9 e = outcome check_8cc958491582_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc958491582_9.context = .yes ∧ e.party check_8cc958491582_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc958491582_9.action = .yes ∧ qualification check_8cc958491582_9 e = .yes :=
  review_iff check_8cc958491582_9 e
example : tests check_8cc958491582_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第二十二条（节选）　经国务院批准占用基本农田兴建国家重点建设项目，必须遵守国家有关建设项目环境保护管理的规定。
适用语境与履行义务
-/
def check_8cc958491582_22 : Rule :=
  ⟨"经国务院批准占用基本农田兴建国家重点建设项目", "经国务院批准占用基本农田兴建国家重点建设项目", "", "遵守国家有关建设项目环境保护管理的规定", .duty⟩
theorem rule_8cc958491582_22 (e : Evidence) :
    review check_8cc958491582_22 e = outcome check_8cc958491582_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc958491582_22.context = .yes ∧ e.party check_8cc958491582_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc958491582_22.action = .yes ∧ qualification check_8cc958491582_22 e = .yes :=
  review_iff check_8cc958491582_22 e
example : tests check_8cc958491582_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第九条（节选）　自治区大气污染防治重点区域内新建、改建、扩建用煤项目的，应当实行煤炭等量或者减量替代。
适用语境与履行义务
-/
def check_693667c12bda_9 : Rule :=
  ⟨"自治区大气污染防治重点区域内新建、改建、扩建用煤项目的", "自治区大气污染防治重点区域内新建、改建、扩建用煤项目的", "", "实行煤炭等量或者减量替代", .duty⟩
theorem rule_693667c12bda_9 (e : Evidence) :
    review check_693667c12bda_9 e = outcome check_693667c12bda_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_693667c12bda_9.context = .yes ∧ e.party check_693667c12bda_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_693667c12bda_9.action = .yes ∧ qualification check_693667c12bda_9 e = .yes :=
  review_iff check_693667c12bda_9 e
example : tests check_693667c12bda_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第十五条（节选）　生产、进口、销售、使用含挥发性有机物的原辅材料和产品的，其挥发性有机物含量应当符合质量标准或者要求。
适用语境与履行义务
-/
def check_693667c12bda_15 : Rule :=
  ⟨"生产、进口、销售、使用含挥发性有机物的原辅材料和产品的", "其挥发性有机物含量", "", "符合质量标准或者要求", .duty⟩
theorem rule_693667c12bda_15 (e : Evidence) :
    review check_693667c12bda_15 e = outcome check_693667c12bda_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_693667c12bda_15.context = .yes ∧ e.party check_693667c12bda_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_693667c12bda_15.action = .yes ∧ qualification check_693667c12bda_15 e = .yes :=
  review_iff check_693667c12bda_15 e
example : tests check_693667c12bda_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第二十一条（节选）　从事房屋建筑、市政基础设施建设、水利工程、道路建设、建（构）筑物拆除等施工单位，应当向负责监督管理扬尘污染防治的主管部门备案。
适用语境与履行义务
-/
def check_693667c12bda_21 : Rule :=
  ⟨"从事房屋建筑、市政基础设施建设、水利工程、道路建设、建（构）筑物拆除等施工单位", "从事房屋建筑、市政基础设施建设、水利工程、道路建设、建（构）筑物拆除等施工单位", "", "向负责监督管理扬尘污染防治的主管部门备案", .duty⟩
theorem rule_693667c12bda_21 (e : Evidence) :
    review check_693667c12bda_21 e = outcome check_693667c12bda_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_693667c12bda_21.context = .yes ∧ e.party check_693667c12bda_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_693667c12bda_21.action = .yes ∧ qualification check_693667c12bda_21 e = .yes :=
  review_iff check_693667c12bda_21 e
example : tests check_693667c12bda_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第二十二条（节选）　垃圾转运站、中转站、填埋场和建筑垃圾消纳场应当采取围挡、覆盖、喷淋、道路硬化或者其他抑尘措施，设置车辆清洗设施。
适用语境与履行义务
-/
def check_693667c12bda_22 : Rule :=
  ⟨"垃圾转运站、中转站、填埋场和建筑垃圾消纳场", "垃圾转运站、中转站、填埋场和建筑垃圾消纳场", "", "采取围挡、覆盖、喷淋、道路硬化或者其他抑尘措施，设置车辆清洗设施", .duty⟩
theorem rule_693667c12bda_22 (e : Evidence) :
    review check_693667c12bda_22 e = outcome check_693667c12bda_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_693667c12bda_22.context = .yes ∧ e.party check_693667c12bda_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_693667c12bda_22.action = .yes ∧ qualification check_693667c12bda_22 e = .yes :=
  review_iff check_693667c12bda_22 e
example : tests check_693667c12bda_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第十二条（节选）　奶牛养殖场应当建立并保存奶牛养殖档案，记录奶牛繁育系谱。
适用语境与履行义务
-/
def check_ebafe9aca48f_12 : Rule :=
  ⟨"奶牛养殖场", "奶牛养殖场", "", "建立并保存奶牛养殖档案，记录奶牛繁育系谱", .duty⟩
theorem rule_ebafe9aca48f_12 (e : Evidence) :
    review check_ebafe9aca48f_12 e = outcome check_ebafe9aca48f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebafe9aca48f_12.context = .yes ∧ e.party check_ebafe9aca48f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebafe9aca48f_12.action = .yes ∧ qualification check_ebafe9aca48f_12 e = .yes :=
  review_iff check_ebafe9aca48f_12 e
example : tests check_ebafe9aca48f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第二十条（节选）　奶牛养殖者、生鲜乳收购者和乳制品生产者应当依法规范经营行为，密切养殖加工利益联结，构建良性合作机制，共同维护健康有序的生鲜乳交易市场秩序。
适用语境与履行义务
-/
def check_ebafe9aca48f_20 : Rule :=
  ⟨"奶牛养殖者、生鲜乳收购者和乳制品生产者", "奶牛养殖者、生鲜乳收购者和乳制品生产者", "", "依法规范经营行为，密切养殖加工利益联结，构建良性合作机制，共同维护健康有序的生鲜乳交易市场秩序", .duty⟩
theorem rule_ebafe9aca48f_20 (e : Evidence) :
    review check_ebafe9aca48f_20 e = outcome check_ebafe9aca48f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebafe9aca48f_20.context = .yes ∧ e.party check_ebafe9aca48f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebafe9aca48f_20.action = .yes ∧ qualification check_ebafe9aca48f_20 e = .yes :=
  review_iff check_ebafe9aca48f_20 e
example : tests check_ebafe9aca48f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第二十三条（节选）　自治区人民政府发展改革部门会同农业农村部门应当加强对生鲜乳价格的监测和通报，及时发布市场信息和价格信息。
适用语境与履行义务
-/
def check_ebafe9aca48f_23 : Rule :=
  ⟨"自治区人民政府发展改革部门会同农业农村部门", "自治区人民政府发展改革部门会同农业农村部门", "", "加强对生鲜乳价格的监测和通报，及时发布市场信息和价格信息", .duty⟩
theorem rule_ebafe9aca48f_23 (e : Evidence) :
    review check_ebafe9aca48f_23 e = outcome check_ebafe9aca48f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebafe9aca48f_23.context = .yes ∧ e.party check_ebafe9aca48f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebafe9aca48f_23.action = .yes ∧ qualification check_ebafe9aca48f_23 e = .yes :=
  review_iff check_ebafe9aca48f_23 e
example : tests check_ebafe9aca48f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第二十六条（节选）　同一抽检期内，对同一批次生鲜乳不得重复抽检。
适用语境与禁止行为
-/
def check_ebafe9aca48f_26 : Rule :=
  ⟨"同一抽检期内", "对同一批次生鲜乳", "", "重复抽检", .ban⟩
theorem rule_ebafe9aca48f_26 (e : Evidence) :
    review check_ebafe9aca48f_26 e = outcome check_ebafe9aca48f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebafe9aca48f_26.context = .yes ∧ e.party check_ebafe9aca48f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebafe9aca48f_26.action = .yes ∧ qualification check_ebafe9aca48f_26 e = .yes :=
  review_iff check_ebafe9aca48f_26 e
example : tests check_ebafe9aca48f_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第四十一条（节选）　县级以上人民政府应当引导金融机构加大对奶产业发展的信贷支持，鼓励创新、开发适合奶产业发展的金融产品，优化信贷产品和服务。
适用语境与履行义务
-/
def check_ebafe9aca48f_41 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "引导金融机构加大对奶产业发展的信贷支持，鼓励创新、开发适合奶产业发展的金融产品，优化信贷产品和服务", .duty⟩
theorem rule_ebafe9aca48f_41 (e : Evidence) :
    review check_ebafe9aca48f_41 e = outcome check_ebafe9aca48f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebafe9aca48f_41.context = .yes ∧ e.party check_ebafe9aca48f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebafe9aca48f_41.action = .yes ∧ qualification check_ebafe9aca48f_41 e = .yes :=
  review_iff check_ebafe9aca48f_41 e
example : tests check_ebafe9aca48f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第十二条（节选）　对侵害妇女合法权益的行为，任何单位、组织和个人有权劝阻、制止或者向有关部门投诉、检举、控告。
适用语境与行使权利
-/
def check_16696bd43dac_12 : Rule :=
  ⟨"对侵害妇女合法权益的行为", "任何单位、组织和个人", "", "劝阻、制止或者向有关部门投诉、检举、控告", .right⟩
theorem rule_16696bd43dac_12 (e : Evidence) :
    review check_16696bd43dac_12 e = outcome check_16696bd43dac_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_16696bd43dac_12.context = .yes ∧ e.party check_16696bd43dac_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16696bd43dac_12.action = .yes ∧ qualification check_16696bd43dac_12 e = .yes :=
  review_iff check_16696bd43dac_12 e
example : tests check_16696bd43dac_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第十三条（节选）　制定法规、规章、国民经济和社会发展计划、公共政策时，对涉及妇女权益的重大问题，应当听取妇女联合会和妇女代表的意见。
适用语境与履行义务
-/
def check_16696bd43dac_13 : Rule :=
  ⟨"制定法规、规章、国民经济和社会发展计划、公共政策时，对涉及妇女权益的重大问题", "制定法规、规章、国民经济和社会发展计划、公共政策时，对涉及妇女权益的重大问题", "", "听取妇女联合会和妇女代表的意见", .duty⟩
theorem rule_16696bd43dac_13 (e : Evidence) :
    review check_16696bd43dac_13 e = outcome check_16696bd43dac_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_16696bd43dac_13.context = .yes ∧ e.party check_16696bd43dac_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16696bd43dac_13.action = .yes ∧ qualification check_16696bd43dac_13 e = .yes :=
  review_iff check_16696bd43dac_13 e
example : tests check_16696bd43dac_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第二十七条（节选）　对怀孕七个月以上或者哺乳未满一周岁婴儿的女职工，用人单位不得延长劳动时间或者安排夜班劳动。
适用语境与禁止行为
-/
def check_16696bd43dac_27 : Rule :=
  ⟨"对怀孕七个月以上或者哺乳未满一周岁婴儿的女职工", "用人单位", "", "延长劳动时间或者安排夜班劳动", .ban⟩
theorem rule_16696bd43dac_27 (e : Evidence) :
    review check_16696bd43dac_27 e = outcome check_16696bd43dac_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_16696bd43dac_27.context = .yes ∧ e.party check_16696bd43dac_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16696bd43dac_27.action = .yes ∧ qualification check_16696bd43dac_27 e = .yes :=
  review_iff check_16696bd43dac_27 e
example : tests check_16696bd43dac_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第三十九条（节选）　村民自治章程、村规民约、村民会议和村民代表会议的决定不得限制、剥夺妇女合法权益。
适用语境与禁止行为
-/
def check_16696bd43dac_39 : Rule :=
  ⟨"村民自治章程、村规民约、村民会议和村民代表会议的决定", "村民自治章程、村规民约、村民会议和村民代表会议的决定", "", "限制、剥夺妇女合法权益", .ban⟩
theorem rule_16696bd43dac_39 (e : Evidence) :
    review check_16696bd43dac_39 e = outcome check_16696bd43dac_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_16696bd43dac_39.context = .yes ∧ e.party check_16696bd43dac_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16696bd43dac_39.action = .yes ∧ qualification check_16696bd43dac_39 e = .yes :=
  review_iff check_16696bd43dac_39 e
example : tests check_16696bd43dac_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第四十四条（节选）　全社会应当加强对女性未成年人的人身保护。
适用语境与履行义务
-/
def check_16696bd43dac_44 : Rule :=
  ⟨"全社会", "全社会", "", "加强对女性未成年人的人身保护", .duty⟩
theorem rule_16696bd43dac_44 (e : Evidence) :
    review check_16696bd43dac_44 e = outcome check_16696bd43dac_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_16696bd43dac_44.context = .yes ∧ e.party check_16696bd43dac_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16696bd43dac_44.action = .yes ∧ qualification check_16696bd43dac_44 e = .yes :=
  review_iff check_16696bd43dac_44 e
example : tests check_16696bd43dac_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第五十一条（节选）　夫妻在办理离婚期间或者离婚后，男方不得侵害女方及其近亲属的财产权益和人身权利。
适用语境与禁止行为
-/
def check_16696bd43dac_51 : Rule :=
  ⟨"夫妻在办理离婚期间或者离婚后", "男方", "", "侵害女方及其近亲属的财产权益和人身权利", .ban⟩
theorem rule_16696bd43dac_51 (e : Evidence) :
    review check_16696bd43dac_51 e = outcome check_16696bd43dac_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_16696bd43dac_51.context = .yes ∧ e.party check_16696bd43dac_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16696bd43dac_51.action = .yes ∧ qualification check_16696bd43dac_51 e = .yes :=
  review_iff check_16696bd43dac_51 e
example : tests check_16696bd43dac_51 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_8f7023be3ad0_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_8f7023be3ad0_3 (e : Evidence) :
    review check_8f7023be3ad0_3 e = outcome check_8f7023be3ad0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_3.context = .yes ∧ e.party check_8f7023be3ad0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_3.action = .yes ∧ qualification check_8f7023be3ad0_3 e = .yes :=
  review_iff check_8f7023be3ad0_3 e
example : tests check_8f7023be3ad0_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第四条（节选）　县级以上人民政府应当加强对安全生产工作的领导，根据本地区国民经济和社会发展规划制定安全生产规划，并组织实施。
适用语境与履行义务
-/
def check_8f7023be3ad0_4 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对安全生产工作的领导，根据本地区国民经济和社会发展规划制定安全生产规划，并组织实施", .duty⟩
theorem rule_8f7023be3ad0_4 (e : Evidence) :
    review check_8f7023be3ad0_4 e = outcome check_8f7023be3ad0_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_4.context = .yes ∧ e.party check_8f7023be3ad0_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_4.action = .yes ∧ qualification check_8f7023be3ad0_4 e = .yes :=
  review_iff check_8f7023be3ad0_4 e
example : tests check_8f7023be3ad0_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第七条（节选）　平台经济等新兴行业、领域的生产经营单位应当根据本行业、领域的特点，建立健全并落实全员安全生产责任制，加强从业人员安全生产教育和培训，履行法律、法规规定的安全生产义务。
适用语境与履行义务
-/
def check_8f7023be3ad0_7 : Rule :=
  ⟨"平台经济等新兴行业、领域的生产经营单位", "平台经济等新兴行业、领域的生产经营单位", "", "根据本行业、领域的特点，建立健全并落实全员安全生产责任制，加强从业人员安全生产教育和培训，履行法律、法规规定的安全生产义务", .duty⟩
theorem rule_8f7023be3ad0_7 (e : Evidence) :
    review check_8f7023be3ad0_7 e = outcome check_8f7023be3ad0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_7.context = .yes ∧ e.party check_8f7023be3ad0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_7.action = .yes ∧ qualification check_8f7023be3ad0_7 e = .yes :=
  review_iff check_8f7023be3ad0_7 e
example : tests check_8f7023be3ad0_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第九条（节选）　生产经营单位应当接受工会依法对安全生产工作进行监督，听取工会提出的意见和建议，及时处理并反馈。
适用语境与履行义务
-/
def check_8f7023be3ad0_9 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "接受工会依法对安全生产工作进行监督，听取工会提出的意见和建议，及时处理并反馈", .duty⟩
theorem rule_8f7023be3ad0_9 (e : Evidence) :
    review check_8f7023be3ad0_9 e = outcome check_8f7023be3ad0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_9.context = .yes ∧ e.party check_8f7023be3ad0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_9.action = .yes ∧ qualification check_8f7023be3ad0_9 e = .yes :=
  review_iff check_8f7023be3ad0_9 e
example : tests check_8f7023be3ad0_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第十条（节选）　中小学校、职业教育学校、职业培训机构、高等院校以及各级党校（行政学院）等应当按照规定将安全知识普及、安全生产教育纳入教学计划。
适用语境与履行义务
-/
def check_8f7023be3ad0_10 : Rule :=
  ⟨"中小学校、职业教育学校、职业培训机构、高等院校以及各级党校（行政学院）等", "中小学校、职业教育学校、职业培训机构、高等院校以及各级党校（行政学院）等", "", "按照规定将安全知识普及、安全生产教育纳入教学计划", .duty⟩
theorem rule_8f7023be3ad0_10 (e : Evidence) :
    review check_8f7023be3ad0_10 e = outcome check_8f7023be3ad0_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_10.context = .yes ∧ e.party check_8f7023be3ad0_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_10.action = .yes ∧ qualification check_8f7023be3ad0_10 e = .yes :=
  review_iff check_8f7023be3ad0_10 e
example : tests check_8f7023be3ad0_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第十一条（节选）　县级以上人民政府及其有关部门应当推进安全生产社会化服务体系建设，支持、指导、规范有关安全生产服务机构依法开展安全生产技术、管理服务活动。
适用语境与履行义务
-/
def check_8f7023be3ad0_11 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "推进安全生产社会化服务体系建设，支持、指导、规范有关安全生产服务机构依法开展安全生产技术、管理服务活动", .duty⟩
theorem rule_8f7023be3ad0_11 (e : Evidence) :
    review check_8f7023be3ad0_11 e = outcome check_8f7023be3ad0_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_11.context = .yes ∧ e.party check_8f7023be3ad0_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_11.action = .yes ∧ qualification check_8f7023be3ad0_11 e = .yes :=
  review_iff check_8f7023be3ad0_11 e
example : tests check_8f7023be3ad0_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第十六条（节选）　生产经营单位应当定期对本单位的安全生产规章制度的执行情况进行评估，并根据评估结果及时修改。
适用语境与履行义务
-/
def check_8f7023be3ad0_16 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "定期对本单位的安全生产规章制度的执行情况进行评估，并根据评估结果及时修改", .duty⟩
theorem rule_8f7023be3ad0_16 (e : Evidence) :
    review check_8f7023be3ad0_16 e = outcome check_8f7023be3ad0_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_16.context = .yes ∧ e.party check_8f7023be3ad0_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_16.action = .yes ∧ qualification check_8f7023be3ad0_16 e = .yes :=
  review_iff check_8f7023be3ad0_16 e
example : tests check_8f7023be3ad0_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第二十条（节选）　生产经营单位应当保障从业人员依法享有的安全生产权利。
适用语境与履行义务
-/
def check_8f7023be3ad0_20 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "保障从业人员依法享有的安全生产权利", .duty⟩
theorem rule_8f7023be3ad0_20 (e : Evidence) :
    review check_8f7023be3ad0_20 e = outcome check_8f7023be3ad0_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_20.context = .yes ∧ e.party check_8f7023be3ad0_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_20.action = .yes ∧ qualification check_8f7023be3ad0_20 e = .yes :=
  review_iff check_8f7023be3ad0_20 e
example : tests check_8f7023be3ad0_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第二十五条（节选）　有关主管部门应当加强对生产经营单位复工复产的风险提示和指导监督。
适用语境与履行义务
-/
def check_8f7023be3ad0_25 : Rule :=
  ⟨"有关主管部门", "有关主管部门", "", "加强对生产经营单位复工复产的风险提示和指导监督", .duty⟩
theorem rule_8f7023be3ad0_25 (e : Evidence) :
    review check_8f7023be3ad0_25 e = outcome check_8f7023be3ad0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_25.context = .yes ∧ e.party check_8f7023be3ad0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_25.action = .yes ∧ qualification check_8f7023be3ad0_25 e = .yes :=
  review_iff check_8f7023be3ad0_25 e
example : tests check_8f7023be3ad0_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门应当严格执行保障安全生产的国家标准或者行业标准，加强安全监管，淘汰落后产能、工艺、设备。
适用语境与履行义务
-/
def check_8f7023be3ad0_29 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "严格执行保障安全生产的国家标准或者行业标准，加强安全监管，淘汰落后产能、工艺、设备", .duty⟩
theorem rule_8f7023be3ad0_29 (e : Evidence) :
    review check_8f7023be3ad0_29 e = outcome check_8f7023be3ad0_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_29.context = .yes ∧ e.party check_8f7023be3ad0_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_29.action = .yes ∧ qualification check_8f7023be3ad0_29 e = .yes :=
  review_iff check_8f7023be3ad0_29 e
example : tests check_8f7023be3ad0_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第三十三条（节选）　生产经营单位应当加强安全生产信息化建设，利用信息技术提升安全生产能力。
适用语境与履行义务
-/
def check_8f7023be3ad0_33 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "加强安全生产信息化建设，利用信息技术提升安全生产能力", .duty⟩
theorem rule_8f7023be3ad0_33 (e : Evidence) :
    review check_8f7023be3ad0_33 e = outcome check_8f7023be3ad0_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_33.context = .yes ∧ e.party check_8f7023be3ad0_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_33.action = .yes ∧ qualification check_8f7023be3ad0_33 e = .yes :=
  review_iff check_8f7023be3ad0_33 e
example : tests check_8f7023be3ad0_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第三十五条（节选）　生产经营单位不得将生产经营项目、场所、设备发包或者出租给不具备安全生产条件或者相应资质的单位或者个人。
适用语境与禁止行为
-/
def check_8f7023be3ad0_35 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "将生产经营项目、场所、设备发包或者出租给不具备安全生产条件或者相应资质的单位或者个人", .ban⟩
theorem rule_8f7023be3ad0_35 (e : Evidence) :
    review check_8f7023be3ad0_35 e = outcome check_8f7023be3ad0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_35.context = .yes ∧ e.party check_8f7023be3ad0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_35.action = .yes ∧ qualification check_8f7023be3ad0_35 e = .yes :=
  review_iff check_8f7023be3ad0_35 e
example : tests check_8f7023be3ad0_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第四十四条（节选）　乡镇人民政府和街道办事处应当加强对农村安全生产状况的监督检查，协助上级人民政府有关主管部门依法履行安全生产监督管理职责。
适用语境与履行义务
-/
def check_8f7023be3ad0_44 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "乡镇人民政府和街道办事处", "", "加强对农村安全生产状况的监督检查，协助上级人民政府有关主管部门依法履行安全生产监督管理职责", .duty⟩
theorem rule_8f7023be3ad0_44 (e : Evidence) :
    review check_8f7023be3ad0_44 e = outcome check_8f7023be3ad0_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_44.context = .yes ∧ e.party check_8f7023be3ad0_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_44.action = .yes ∧ qualification check_8f7023be3ad0_44 e = .yes :=
  review_iff check_8f7023be3ad0_44 e
example : tests check_8f7023be3ad0_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第四十六条（节选）　县级以上人民政府及有关部门应当按照国家和自治区有关规定，推进生产经营单位开展安全生产标准化建设，落实资金保障、以奖代补、金融支持、评先选优、税收和保险费率优惠等激励支持措施。
适用语境与履行义务
-/
def check_8f7023be3ad0_46 : Rule :=
  ⟨"县级以上人民政府及有关部门", "县级以上人民政府及有关部门", "", "按照国家和自治区有关规定，推进生产经营单位开展安全生产标准化建设，落实资金保障、以奖代补、金融支持、评先选优、税收和保险费率优惠等激励支持措施", .duty⟩
theorem rule_8f7023be3ad0_46 (e : Evidence) :
    review check_8f7023be3ad0_46 e = outcome check_8f7023be3ad0_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_46.context = .yes ∧ e.party check_8f7023be3ad0_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_46.action = .yes ∧ qualification check_8f7023be3ad0_46 e = .yes :=
  review_iff check_8f7023be3ad0_46 e
example : tests check_8f7023be3ad0_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第五十条（节选）　开发区、工业园区等管理机构应当建立安全风险评估制度，每五年开展一次整体性安全风险评估，提出消除、降低或者控制安全风险的措施，并督促有关单位落实、整改。
适用语境与履行义务
-/
def check_8f7023be3ad0_50 : Rule :=
  ⟨"开发区、工业园区等管理机构", "开发区、工业园区等管理机构", "", "建立安全风险评估制度，每五年开展一次整体性安全风险评估，提出消除、降低或者控制安全风险的措施，并督促有关单位落实、整改", .duty⟩
theorem rule_8f7023be3ad0_50 (e : Evidence) :
    review check_8f7023be3ad0_50 e = outcome check_8f7023be3ad0_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_50.context = .yes ∧ e.party check_8f7023be3ad0_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_50.action = .yes ∧ qualification check_8f7023be3ad0_50 e = .yes :=
  review_iff check_8f7023be3ad0_50 e
example : tests check_8f7023be3ad0_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第二十二条（节选）　宗教活动场所内不得使用强化宗教派别属性、影响宗教健康和谐的标语。
适用语境与禁止行为
-/
def check_cb084507879e_22 : Rule :=
  ⟨"宗教活动场所内", "宗教活动场所内", "", "使用强化宗教派别属性、影响宗教健康和谐的标语", .ban⟩
theorem rule_cb084507879e_22 (e : Evidence) :
    review check_cb084507879e_22 e = outcome check_cb084507879e_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb084507879e_22.context = .yes ∧ e.party check_cb084507879e_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb084507879e_22.action = .yes ∧ qualification check_cb084507879e_22 e = .yes :=
  review_iff check_cb084507879e_22 e
example : tests check_cb084507879e_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第二十五条（节选）　宗教活动场所之间不得形成隶属关系。
适用语境与禁止行为
-/
def check_cb084507879e_25 : Rule :=
  ⟨"宗教活动场所之间", "宗教活动场所之间", "", "形成隶属关系", .ban⟩
theorem rule_cb084507879e_25 (e : Evidence) :
    review check_cb084507879e_25 e = outcome check_cb084507879e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb084507879e_25.context = .yes ∧ e.party check_cb084507879e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb084507879e_25.action = .yes ∧ qualification check_cb084507879e_25 e = .yes :=
  review_iff check_cb084507879e_25 e
example : tests check_cb084507879e_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第三十五条（节选）　宗教教职人员应当具备从事教务活动所需的宗教学识和文化、道德素养，研究教义教规中有利于社会和谐、时代进步和健康文明的内容，融入讲经布道。
适用语境与履行义务
-/
def check_cb084507879e_35 : Rule :=
  ⟨"宗教教职人员", "宗教教职人员", "", "具备从事教务活动所需的宗教学识和文化、道德素养，研究教义教规中有利于社会和谐、时代进步和健康文明的内容，融入讲经布道", .duty⟩
theorem rule_cb084507879e_35 (e : Evidence) :
    review check_cb084507879e_35 e = outcome check_cb084507879e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb084507879e_35.context = .yes ∧ e.party check_cb084507879e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb084507879e_35.action = .yes ∧ qualification check_cb084507879e_35 e = .yes :=
  review_iff check_cb084507879e_35 e
example : tests check_cb084507879e_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第四十二条（节选）　其他任何组织或者个人不得组织朝觐活动。
适用语境与禁止行为
-/
def check_cb084507879e_42 : Rule :=
  ⟨"其他任何组织或者个人", "其他任何组织或者个人", "", "组织朝觐活动", .ban⟩
theorem rule_cb084507879e_42 (e : Evidence) :
    review check_cb084507879e_42 e = outcome check_cb084507879e_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb084507879e_42.context = .yes ∧ e.party check_cb084507879e_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb084507879e_42.action = .yes ∧ qualification check_cb084507879e_42 e = .yes :=
  review_iff check_cb084507879e_42 e
example : tests check_cb084507879e_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第四十七条（节选）　从事互联网宗教信息服务，应当符合国家互联网宗教信息服务管理相关规定的条件，依法获得自治区人民政府宗教事务部门的互联网宗教信息服务行政许可。
适用语境与履行义务
-/
def check_cb084507879e_47 : Rule :=
  ⟨"从事互联网宗教信息服务", "从事互联网宗教信息服务", "", "符合国家互联网宗教信息服务管理相关规定的条件，依法获得自治区人民政府宗教事务部门的互联网宗教信息服务行政许可", .duty⟩
theorem rule_cb084507879e_47 (e : Evidence) :
    review check_cb084507879e_47 e = outcome check_cb084507879e_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb084507879e_47.context = .yes ∧ e.party check_cb084507879e_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb084507879e_47.action = .yes ∧ qualification check_cb084507879e_47 e = .yes :=
  review_iff check_cb084507879e_47 e
example : tests check_cb084507879e_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第五十六条（节选）　因公共利益需要征收宗教团体、宗教院校、宗教活动场所房屋及其他不动产的，征收部门应当与该宗教团体、宗教院校、宗教活动场所协商补偿事宜，并征求本级人民政府宗教事务部门的意见。
适用语境与履行义务
-/
def check_cb084507879e_56 : Rule :=
  ⟨"因公共利益需要征收宗教团体、宗教院校、宗教活动场所房屋及其他不动产的", "征收部门", "", "与该宗教团体、宗教院校、宗教活动场所协商补偿事宜，并征求本级人民政府宗教事务部门的意见", .duty⟩
theorem rule_cb084507879e_56 (e : Evidence) :
    review check_cb084507879e_56 e = outcome check_cb084507879e_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb084507879e_56.context = .yes ∧ e.party check_cb084507879e_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb084507879e_56.action = .yes ∧ qualification check_cb084507879e_56 e = .yes :=
  review_iff check_cb084507879e_56 e
example : tests check_cb084507879e_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第五十九条（节选）　宗教活动场所管理组织的主要负责人和财务负责人离任时，登记管理机关应当组织对其进行财务审计。
适用语境与履行义务
-/
def check_cb084507879e_59 : Rule :=
  ⟨"宗教活动场所管理组织的主要负责人和财务负责人离任时", "登记管理机关", "", "组织对其进行财务审计", .duty⟩
theorem rule_cb084507879e_59 (e : Evidence) :
    review check_cb084507879e_59 e = outcome check_cb084507879e_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb084507879e_59.context = .yes ∧ e.party check_cb084507879e_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb084507879e_59.action = .yes ∧ qualification check_cb084507879e_59 e = .yes :=
  review_iff check_cb084507879e_59 e
example : tests check_cb084507879e_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第十条（节选）　聚居的少数民族多或者人口居住分散的县、乡，经自治区人民代表大会常务委员会决定，代表名额可以另加百分之五。
适用语境与选择办理
-/
def check_da67b11b6fa3_10 : Rule :=
  ⟨"聚居的少数民族多或者人口居住分散的县、乡，经自治区人民代表大会常务委员会决定", "代表名额", "", "另加百分之五", .choice⟩
theorem rule_da67b11b6fa3_10 (e : Evidence) :
    review check_da67b11b6fa3_10 e = outcome check_da67b11b6fa3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_da67b11b6fa3_10.context = .yes ∧ e.party check_da67b11b6fa3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da67b11b6fa3_10.action = .yes ∧ qualification check_da67b11b6fa3_10 e = .yes :=
  review_iff check_da67b11b6fa3_10 e
example : tests check_da67b11b6fa3_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第二十条（节选）　选区可以按生产单位、事业单位、工作单位或者居住状况划分。
适用语境与选择办理
-/
def check_da67b11b6fa3_20 : Rule :=
  ⟨"选区", "选区", "", "按生产单位、事业单位、工作单位或者居住状况划分", .choice⟩
theorem rule_da67b11b6fa3_20 (e : Evidence) :
    review check_da67b11b6fa3_20 e = outcome check_da67b11b6fa3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_da67b11b6fa3_20.context = .yes ∧ e.party check_da67b11b6fa3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da67b11b6fa3_20.action = .yes ∧ qualification check_da67b11b6fa3_20 e = .yes :=
  review_iff check_da67b11b6fa3_20 e
example : tests check_da67b11b6fa3_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第三十四条（节选）　县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，提名、酝酿代表候选人的时间不得少于两天。
适用语境与禁止行为
-/
def check_da67b11b6fa3_34 : Rule :=
  ⟨"县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时", "提名、酝酿代表候选人的时间", "", "少于两天", .ban⟩
theorem rule_da67b11b6fa3_34 (e : Evidence) :
    review check_da67b11b6fa3_34 e = outcome check_da67b11b6fa3_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_da67b11b6fa3_34.context = .yes ∧ e.party check_da67b11b6fa3_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da67b11b6fa3_34.action = .yes ∧ qualification check_da67b11b6fa3_34 e = .yes :=
  review_iff check_da67b11b6fa3_34 e
example : tests check_da67b11b6fa3_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第四十一条（节选）　县级以上的人民代表大会在选举上一级人民代表大会代表时，不得搞委托投票。
适用语境与禁止行为
-/
def check_da67b11b6fa3_41 : Rule :=
  ⟨"县级以上的人民代表大会在选举上一级人民代表大会代表时", "县级以上的人民代表大会在选举上一级人民代表大会代表时", "", "搞委托投票", .ban⟩
theorem rule_da67b11b6fa3_41 (e : Evidence) :
    review check_da67b11b6fa3_41 e = outcome check_da67b11b6fa3_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_da67b11b6fa3_41.context = .yes ∧ e.party check_da67b11b6fa3_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da67b11b6fa3_41.action = .yes ∧ qualification check_da67b11b6fa3_41 e = .yes :=
  review_iff check_da67b11b6fa3_41 e
example : tests check_da67b11b6fa3_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第四十四条（节选）　代表候选人及其近亲属不得担任监票、计票人员。
适用语境与禁止行为
-/
def check_da67b11b6fa3_44 : Rule :=
  ⟨"代表候选人及其近亲属", "代表候选人及其近亲属", "", "担任监票、计票人员", .ban⟩
theorem rule_da67b11b6fa3_44 (e : Evidence) :
    review check_da67b11b6fa3_44 e = outcome check_da67b11b6fa3_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_da67b11b6fa3_44.context = .yes ∧ e.party check_da67b11b6fa3_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da67b11b6fa3_44.action = .yes ∧ qualification check_da67b11b6fa3_44 e = .yes :=
  review_iff check_da67b11b6fa3_44 e
example : tests check_da67b11b6fa3_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第五十一条（节选）　选举单位或者选民都有权罢免自己选出的代表。
适用语境与行使权利
-/
def check_da67b11b6fa3_51 : Rule :=
  ⟨"选举单位或者选民都", "选举单位或者选民都", "", "罢免自己选出的代表", .right⟩
theorem rule_da67b11b6fa3_51 (e : Evidence) :
    review check_da67b11b6fa3_51 e = outcome check_da67b11b6fa3_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_da67b11b6fa3_51.context = .yes ∧ e.party check_da67b11b6fa3_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da67b11b6fa3_51.action = .yes ∧ qualification check_da67b11b6fa3_51 e = .yes :=
  review_iff check_da67b11b6fa3_51 e
example : tests check_da67b11b6fa3_51 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第十一条（节选）　在农村推广农业技术，应当选择有条件的农户进行应用示范。
适用语境与履行义务
-/
def check_70da0b228b39_11 : Rule :=
  ⟨"在农村推广农业技术", "在农村推广农业技术", "", "选择有条件的农户进行应用示范", .duty⟩
theorem rule_70da0b228b39_11 (e : Evidence) :
    review check_70da0b228b39_11 e = outcome check_70da0b228b39_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_70da0b228b39_11.context = .yes ∧ e.party check_70da0b228b39_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70da0b228b39_11.action = .yes ∧ qualification check_70da0b228b39_11 e = .yes :=
  review_iff check_70da0b228b39_11 e
example : tests check_70da0b228b39_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第七条（节选）　县级以上人民政府农业农村主管部门应当会同同级生态环境、自然资源等部门制定农产品产地监测计划，加强农产品产地安全调查、监测和评价工作。
适用语境与履行义务
-/
def check_06422e514f3a_7 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "县级以上人民政府农业农村主管部门", "", "会同同级生态环境、自然资源等部门制定农产品产地监测计划，加强农产品产地安全调查、监测和评价工作", .duty⟩
theorem rule_06422e514f3a_7 (e : Evidence) :
    review check_06422e514f3a_7 e = outcome check_06422e514f3a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_06422e514f3a_7.context = .yes ∧ e.party check_06422e514f3a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06422e514f3a_7.action = .yes ∧ qualification check_06422e514f3a_7 e = .yes :=
  review_iff check_06422e514f3a_7 e
example : tests check_06422e514f3a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
