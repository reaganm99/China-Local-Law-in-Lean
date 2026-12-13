import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第三十二条（节选）　设区的市和县（市、区）人民政府交通运输主管部门、交通运输综合执法机构、公安机关交通管理部门应当对道路运输货物集散地以及货运站等场所比较集中的区域，加强货运车辆检查，减少超限超载违法运输行为的发生。
明示主体的整句履行义务
-/
def check_831da815302e_32 : Rule :=
  ⟨"设区的市和县（市、区）人民政府交通运输主管部门、交通运输综合执法机构、公安机关交通管理部门", "设区的市和县（市、区）人民政府交通运输主管部门、交通运输综合执法机构、公安机关交通管理部门", "", "对道路运输货物集散地以及货运站等场所比较集中的区域，加强货运车辆检查，减少超限超载违法运输行为的发生", .duty⟩
theorem rule_831da815302e_32 (e : Evidence) :
    review check_831da815302e_32 e = outcome check_831da815302e_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_831da815302e_32.context = .yes ∧ e.party check_831da815302e_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_831da815302e_32.action = .yes ∧ qualification check_831da815302e_32 e = .yes :=
  review_iff check_831da815302e_32 e
example : tests check_831da815302e_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第八条（节选）　代表应当坚持以人民为中心的发展思想，忠实代表人民的利益和意志，通过专题调研、视察、代表小组和代表联络工作站活动等多种形式，了解本行政区域内的重要情况和问题，听取原选区选民或者原选举单位和人民群众的意见和要求，在此基础上认真提出建议、批评和意见，充分发挥代表作为党和国家联系人民群众的桥梁纽带作用。
明示主体的整句履行义务
-/
def check_69e05ddb7c53_8 : Rule :=
  ⟨"代表", "代表", "", "坚持以人民为中心的发展思想，忠实代表人民的利益和意志，通过专题调研、视察、代表小组和代表联络工作站活动等多种形式，了解本行政区域内的重要情况和问题，听取原选区选民或者原选举单位和人民群众的意见和要求，在此基础上认真提出建议、批评和意见，充分发挥代表作为党和国家联系人民群众的桥梁纽带作用", .duty⟩
theorem rule_69e05ddb7c53_8 (e : Evidence) :
    review check_69e05ddb7c53_8 e = outcome check_69e05ddb7c53_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_69e05ddb7c53_8.context = .yes ∧ e.party check_69e05ddb7c53_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69e05ddb7c53_8.action = .yes ∧ qualification check_69e05ddb7c53_8 e = .yes :=
  review_iff check_69e05ddb7c53_8 e
example : tests check_69e05ddb7c53_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第二十一条（节选）　住宿经营者、互联网上网服务经营场所和娱乐场所经营者应当加强妇女的安全保障措施，发现卖淫嫖娼或者其他可能侵害妇女权益的违法犯罪行为，及时向公安机关报告。
明示主体的整句履行义务
-/
def check_59500a935225_21 : Rule :=
  ⟨"住宿经营者、互联网上网服务经营场所和娱乐场所经营者", "住宿经营者、互联网上网服务经营场所和娱乐场所经营者", "", "加强妇女的安全保障措施，发现卖淫嫖娼或者其他可能侵害妇女权益的违法犯罪行为，及时向公安机关报告", .duty⟩
theorem rule_59500a935225_21 (e : Evidence) :
    review check_59500a935225_21 e = outcome check_59500a935225_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_59500a935225_21.context = .yes ∧ e.party check_59500a935225_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59500a935225_21.action = .yes ∧ qualification check_59500a935225_21 e = .yes :=
  review_iff check_59500a935225_21 e
example : tests check_59500a935225_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第二十三条（节选）　公安机关交通管理部门应当为单位和个人免费查询驾驶安全信息提供便利。
明示主体的整句履行义务
-/
def check_618dfc6ecd17_23 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "为单位和个人免费查询驾驶安全信息提供便利", .duty⟩
theorem rule_618dfc6ecd17_23 (e : Evidence) :
    review check_618dfc6ecd17_23 e = outcome check_618dfc6ecd17_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_618dfc6ecd17_23.context = .yes ∧ e.party check_618dfc6ecd17_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_618dfc6ecd17_23.action = .yes ∧ qualification check_618dfc6ecd17_23 e = .yes :=
  review_iff check_618dfc6ecd17_23 e
example : tests check_618dfc6ecd17_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第五十二条（节选）　业主委员会、物业服务企业应当与居民委员会共同推进平安小区建设，化解邻里矛盾纠纷，维护本居民区的社会治安秩序和业主合法权益。
明示主体的整句履行义务
-/
def check_27be0a16f300_52 : Rule :=
  ⟨"业主委员会、物业服务企业", "业主委员会、物业服务企业", "", "与居民委员会共同推进平安小区建设，化解邻里矛盾纠纷，维护本居民区的社会治安秩序和业主合法权益", .duty⟩
theorem rule_27be0a16f300_52 (e : Evidence) :
    review check_27be0a16f300_52 e = outcome check_27be0a16f300_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_27be0a16f300_52.context = .yes ∧ e.party check_27be0a16f300_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27be0a16f300_52.action = .yes ∧ qualification check_27be0a16f300_52 e = .yes :=
  review_iff check_27be0a16f300_52 e
example : tests check_27be0a16f300_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第六十四条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当按照国家有关规定，对未成年人犯罪记录依法予以封存。
明示主体的整句履行义务
-/
def check_83579ad42747_64 : Rule :=
  ⟨"公安机关、人民检察院、人民法院和司法行政部门", "公安机关、人民检察院、人民法院和司法行政部门", "", "按照国家有关规定，对未成年人犯罪记录依法予以封存", .duty⟩
theorem rule_83579ad42747_64 (e : Evidence) :
    review check_83579ad42747_64 e = outcome check_83579ad42747_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_83579ad42747_64.context = .yes ∧ e.party check_83579ad42747_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83579ad42747_64.action = .yes ∧ qualification check_83579ad42747_64 e = .yes :=
  review_iff check_83579ad42747_64 e
example : tests check_83579ad42747_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第二十六条（节选）　县级以上人民政府公安、交通运输、水利、农业农村、生态环境、林业等部门应当建立健全案件线索移交、案件移送、联合调查等水域执法协作工作机制。
明示主体的整句履行义务
-/
def check_a45a8e9afb35_26 : Rule :=
  ⟨"县级以上人民政府公安、交通运输、水利、农业农村、生态环境、林业等部门", "县级以上人民政府公安、交通运输、水利、农业农村、生态环境、林业等部门", "", "建立健全案件线索移交、案件移送、联合调查等水域执法协作工作机制", .duty⟩
theorem rule_a45a8e9afb35_26 (e : Evidence) :
    review check_a45a8e9afb35_26 e = outcome check_a45a8e9afb35_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a45a8e9afb35_26.context = .yes ∧ e.party check_a45a8e9afb35_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a45a8e9afb35_26.action = .yes ∧ qualification check_a45a8e9afb35_26 e = .yes :=
  review_iff check_a45a8e9afb35_26 e
example : tests check_a45a8e9afb35_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第五十一条（节选）　设区的市、县（市、区）人民政府生活垃圾管理部门应当会同公安机关和市场监督管理、农业农村、生态环境等部门建立健全厨余垃圾全程监管和执法联动机制。
明示主体的整句履行义务
-/
def check_65e1f07e5d9b_51 : Rule :=
  ⟨"设区的市、县（市、区）人民政府生活垃圾管理部门", "设区的市、县（市、区）人民政府生活垃圾管理部门", "", "会同公安机关和市场监督管理、农业农村、生态环境等部门建立健全厨余垃圾全程监管和执法联动机制", .duty⟩
theorem rule_65e1f07e5d9b_51 (e : Evidence) :
    review check_65e1f07e5d9b_51 e = outcome check_65e1f07e5d9b_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_65e1f07e5d9b_51.context = .yes ∧ e.party check_65e1f07e5d9b_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65e1f07e5d9b_51.action = .yes ∧ qualification check_65e1f07e5d9b_51 e = .yes :=
  review_iff check_65e1f07e5d9b_51 e
example : tests check_65e1f07e5d9b_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第十五条（节选）　县级以上人民政府应当根据区域安全风险情况和应急避难需求科学规划应急避难场所，依托学校、人防工程、广场、绿地、公园、体育场馆、大型停车场、会展场馆等场所建设或者确定相适应的应急避难场所，完善应急避难场所相配套的交通、消防、通信、供水、供电、排污等基础设施、设备，在应急避难场所设置统一、规范的明显标志，提供必要的医疗条件，储备并定期更换必要的生活物资，建立健全相关管理制度。
明示主体的整句履行义务
-/
def check_1732def05704_15 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据区域安全风险情况和应急避难需求科学规划应急避难场所，依托学校、人防工程、广场、绿地、公园、体育场馆、大型停车场、会展场馆等场所建设或者确定相适应的应急避难场所，完善应急避难场所相配套的交通、消防、通信、供水、供电、排污等基础设施、设备，在应急避难场所设置统一、规范的明显标志，提供必要的医疗条件，储备并定期更换必要的生活物资，建立健全相关管理制度", .duty⟩
theorem rule_1732def05704_15 (e : Evidence) :
    review check_1732def05704_15 e = outcome check_1732def05704_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1732def05704_15.context = .yes ∧ e.party check_1732def05704_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1732def05704_15.action = .yes ∧ qualification check_1732def05704_15 e = .yes :=
  review_iff check_1732def05704_15 e
example : tests check_1732def05704_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第三十五条（节选）　市、县人民政府应当根据实际采取措施，对喷印交通运输和公安部门规定标识的专用物流配送车辆，在城市通行、停靠、装卸作业等方面提供便利。
明示主体的整句履行义务
-/
def check_27675f8628bd_35 : Rule :=
  ⟨"市、县人民政府", "市、县人民政府", "", "根据实际采取措施，对喷印交通运输和公安部门规定标识的专用物流配送车辆，在城市通行、停靠、装卸作业等方面提供便利", .duty⟩
theorem rule_27675f8628bd_35 (e : Evidence) :
    review check_27675f8628bd_35 e = outcome check_27675f8628bd_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_27675f8628bd_35.context = .yes ∧ e.party check_27675f8628bd_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27675f8628bd_35.action = .yes ∧ qualification check_27675f8628bd_35 e = .yes :=
  review_iff check_27675f8628bd_35 e
example : tests check_27675f8628bd_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
