import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第二十八条（节选）　询问未成年受害人时，应当通知其监护人到场。
适用语境与履行义务
-/
def check_88c8522c2377_28 : Rule :=
  ⟨"询问未成年受害人时", "询问未成年受害人时", "", "通知其监护人到场", .duty⟩
theorem rule_88c8522c2377_28 (e : Evidence) :
    review check_88c8522c2377_28 e = outcome check_88c8522c2377_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_88c8522c2377_28.context = .yes ∧ e.party check_88c8522c2377_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88c8522c2377_28.action = .yes ∧ qualification check_88c8522c2377_28 e = .yes :=
  review_iff check_88c8522c2377_28 e
example : tests check_88c8522c2377_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第十条（节选）　县级以上人民政府及有关部门应当鼓励安全生产科学技术研究，支持安全生产先进技术的推广应用和管理数字化转型，扶持技术含量高、社会效益好的安全生产科技项目。
适用语境与履行义务
-/
def check_7112b0c8b543_10 : Rule :=
  ⟨"县级以上人民政府及有关部门", "县级以上人民政府及有关部门", "", "鼓励安全生产科学技术研究，支持安全生产先进技术的推广应用和管理数字化转型，扶持技术含量高、社会效益好的安全生产科技项目", .duty⟩
theorem rule_7112b0c8b543_10 (e : Evidence) :
    review check_7112b0c8b543_10 e = outcome check_7112b0c8b543_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_10.context = .yes ∧ e.party check_7112b0c8b543_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_10.action = .yes ∧ qualification check_7112b0c8b543_10 e = .yes :=
  review_iff check_7112b0c8b543_10 e
example : tests check_7112b0c8b543_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第四十条（节选）　生产经营单位不得将安全生产保障责任转移给劳务派遣单位。
适用语境与禁止行为
-/
def check_7112b0c8b543_40 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "将安全生产保障责任转移给劳务派遣单位", .ban⟩
theorem rule_7112b0c8b543_40 (e : Evidence) :
    review check_7112b0c8b543_40 e = outcome check_7112b0c8b543_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_40.context = .yes ∧ e.party check_7112b0c8b543_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_40.action = .yes ∧ qualification check_7112b0c8b543_40 e = .yes :=
  review_iff check_7112b0c8b543_40 e
example : tests check_7112b0c8b543_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第二十六条（节选）　文物保护单位发生或者可能发生重大险情时，文物保护单位的所有人、管理人或者使用人应当及时采取保护措施，并立即向所在地文物行政部门报告。
适用语境与履行义务
-/
def check_25ba3f7da0ea_26 : Rule :=
  ⟨"文物保护单位发生或者可能发生重大险情时", "文物保护单位的所有人、管理人或者使用人", "", "及时采取保护措施，并立即向所在地文物行政部门报告", .duty⟩
theorem rule_25ba3f7da0ea_26 (e : Evidence) :
    review check_25ba3f7da0ea_26 e = outcome check_25ba3f7da0ea_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_25ba3f7da0ea_26.context = .yes ∧ e.party check_25ba3f7da0ea_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25ba3f7da0ea_26.action = .yes ∧ qualification check_25ba3f7da0ea_26 e = .yes :=
  review_iff check_25ba3f7da0ea_26 e
example : tests check_25ba3f7da0ea_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第五十一条（节选）　国有不可移动文物不得转让、抵押。
适用语境与禁止行为
-/
def check_25ba3f7da0ea_51 : Rule :=
  ⟨"国有不可移动文物", "国有不可移动文物", "", "转让、抵押", .ban⟩
theorem rule_25ba3f7da0ea_51 (e : Evidence) :
    review check_25ba3f7da0ea_51 e = outcome check_25ba3f7da0ea_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_25ba3f7da0ea_51.context = .yes ∧ e.party check_25ba3f7da0ea_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25ba3f7da0ea_51.action = .yes ∧ qualification check_25ba3f7da0ea_51 e = .yes :=
  review_iff check_25ba3f7da0ea_51 e
example : tests check_25ba3f7da0ea_51 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第十六条（节选）　水土保持设施的所有权人或者使用权人应当加强水土保持设施的管理与维护，落实管护责任，保障水土保持设施功能的正常发挥。
适用语境与履行义务
-/
def check_2b68b592b27e_16 : Rule :=
  ⟨"水土保持设施的所有权人或者使用权人", "水土保持设施的所有权人或者使用权人", "", "加强水土保持设施的管理与维护，落实管护责任，保障水土保持设施功能的正常发挥", .duty⟩
theorem rule_2b68b592b27e_16 (e : Evidence) :
    review check_2b68b592b27e_16 e = outcome check_2b68b592b27e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b68b592b27e_16.context = .yes ∧ e.party check_2b68b592b27e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b68b592b27e_16.action = .yes ∧ qualification check_2b68b592b27e_16 e = .yes :=
  review_iff check_2b68b592b27e_16 e
example : tests check_2b68b592b27e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第三十六条（节选）　对特定区域、对象的监测情况，应当适时发布。
限定方式与履行义务
-/
def check_2b68b592b27e_36 : Rule :=
  ⟨"对特定区域、对象的监测情况", "对特定区域、对象的监测情况", "适时", "发布", .duty⟩
theorem rule_2b68b592b27e_36 (e : Evidence) :
    review check_2b68b592b27e_36 e = outcome check_2b68b592b27e_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b68b592b27e_36.context = .yes ∧ e.party check_2b68b592b27e_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b68b592b27e_36.action = .yes ∧ qualification check_2b68b592b27e_36 e = .yes :=
  review_iff check_2b68b592b27e_36 e
example : tests check_2b68b592b27e_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第三十七条（节选）　对生产建设活动造成的水土流失危害和水土保持功能恢复状况的监测，由具备水土保持监测能力的机构承担的，应当对监测结论的真实性负责。
适用语境与履行义务
-/
def check_2b68b592b27e_37 : Rule :=
  ⟨"对生产建设活动造成的水土流失危害和水土保持功能恢复状况的监测，由具备水土保持监测能力的机构承担的", "对生产建设活动造成的水土流失危害和水土保持功能恢复状况的监测，由具备水土保持监测能力的机构承担的", "", "对监测结论的真实性负责", .duty⟩
theorem rule_2b68b592b27e_37 (e : Evidence) :
    review check_2b68b592b27e_37 e = outcome check_2b68b592b27e_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b68b592b27e_37.context = .yes ∧ e.party check_2b68b592b27e_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b68b592b27e_37.action = .yes ∧ qualification check_2b68b592b27e_37 e = .yes :=
  review_iff check_2b68b592b27e_37 e
example : tests check_2b68b592b27e_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第十八条（节选）　实施教育督导可以采取经常性督导、专项督导和综合督导等方式。
适用语境与选择办理
-/
def check_7fe741706a5f_18 : Rule :=
  ⟨"实施教育督导", "实施教育督导", "", "采取经常性督导、专项督导和综合督导等方式", .choice⟩
theorem rule_7fe741706a5f_18 (e : Evidence) :
    review check_7fe741706a5f_18 e = outcome check_7fe741706a5f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fe741706a5f_18.context = .yes ∧ e.party check_7fe741706a5f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fe741706a5f_18.action = .yes ∧ qualification check_7fe741706a5f_18 e = .yes :=
  review_iff check_7fe741706a5f_18 e
example : tests check_7fe741706a5f_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第五十二条（节选）　从事乡村旅游经营应当依法取得营业执照和相关许可。
适用语境与履行义务
-/
def check_3a12a0ee0679_52 : Rule :=
  ⟨"从事乡村旅游经营", "从事乡村旅游经营", "", "依法取得营业执照和相关许可", .duty⟩
theorem rule_3a12a0ee0679_52 (e : Evidence) :
    review check_3a12a0ee0679_52 e = outcome check_3a12a0ee0679_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a12a0ee0679_52.context = .yes ∧ e.party check_3a12a0ee0679_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a12a0ee0679_52.action = .yes ∧ qualification check_3a12a0ee0679_52 e = .yes :=
  review_iff check_3a12a0ee0679_52 e
example : tests check_3a12a0ee0679_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第八十五条（节选）　未取得旅行社业务经营许可的，不得以户外俱乐部、微信公众号、QQ群、户外论坛、协会组织、保健品销售企业、物业公司等名义从事经营性旅游业务。
适用语境与禁止行为
-/
def check_3a12a0ee0679_85 : Rule :=
  ⟨"未取得旅行社业务经营许可的", "未取得旅行社业务经营许可的", "", "以户外俱乐部、微信公众号、QQ群、户外论坛、协会组织、保健品销售企业、物业公司等名义从事经营性旅游业务", .ban⟩
theorem rule_3a12a0ee0679_85 (e : Evidence) :
    review check_3a12a0ee0679_85 e = outcome check_3a12a0ee0679_85.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a12a0ee0679_85.context = .yes ∧ e.party check_3a12a0ee0679_85.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a12a0ee0679_85.action = .yes ∧ qualification check_3a12a0ee0679_85 e = .yes :=
  review_iff check_3a12a0ee0679_85 e
example : tests check_3a12a0ee0679_85 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第六条（节选）　涉及多个部门职责的，由人民政府负责妇女儿童工作的机构指定牵头单位会同其他部门共同处置，处置结果应当以适当方式告知相关单位和人员。
适用语境与履行义务
-/
def check_fdb00678f43a_6 : Rule :=
  ⟨"涉及多个部门职责的，由人民政府负责妇女儿童工作的机构指定牵头单位会同其他部门共同处置", "处置结果", "", "以适当方式告知相关单位和人员", .duty⟩
theorem rule_fdb00678f43a_6 (e : Evidence) :
    review check_fdb00678f43a_6 e = outcome check_fdb00678f43a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb00678f43a_6.context = .yes ∧ e.party check_fdb00678f43a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb00678f43a_6.action = .yes ∧ qualification check_fdb00678f43a_6 e = .yes :=
  review_iff check_fdb00678f43a_6 e
example : tests check_fdb00678f43a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第八条（节选）　共同生活的其他成年家庭成员应当协助未成年人的父母或者其他监护人抚养、教育和保护未成年人。
适用语境与履行义务
-/
def check_fdb00678f43a_8 : Rule :=
  ⟨"共同生活的其他成年家庭成员", "共同生活的其他成年家庭成员", "", "协助未成年人的父母或者其他监护人抚养、教育和保护未成年人", .duty⟩
theorem rule_fdb00678f43a_8 (e : Evidence) :
    review check_fdb00678f43a_8 e = outcome check_fdb00678f43a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb00678f43a_8.context = .yes ∧ e.party check_fdb00678f43a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb00678f43a_8.action = .yes ∧ qualification check_fdb00678f43a_8 e = .yes :=
  review_iff check_fdb00678f43a_8 e
example : tests check_fdb00678f43a_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第五十二条（节选）　对刑满释放和接受社区矫正的未成年人，在复学、升学、就业等方面不得歧视。
适用语境与禁止行为
-/
def check_fdb00678f43a_52 : Rule :=
  ⟨"对刑满释放和接受社区矫正的未成年人", "在复学、升学、就业等方面", "", "歧视", .ban⟩
theorem rule_fdb00678f43a_52 (e : Evidence) :
    review check_fdb00678f43a_52 e = outcome check_fdb00678f43a_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb00678f43a_52.context = .yes ∧ e.party check_fdb00678f43a_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb00678f43a_52.action = .yes ∧ qualification check_fdb00678f43a_52 e = .yes :=
  review_iff check_fdb00678f43a_52 e
example : tests check_fdb00678f43a_52 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第二条（节选）　在本省行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究等活动，应当遵守气象法律、行政法规和本条例。
适用语境与履行义务
-/
def check_62eec632d8a4_2 : Rule :=
  ⟨"在本省行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究等活动", "在本省行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究等活动", "", "遵守气象法律、行政法规和本条例", .duty⟩
theorem rule_62eec632d8a4_2 (e : Evidence) :
    review check_62eec632d8a4_2 e = outcome check_62eec632d8a4_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_62eec632d8a4_2.context = .yes ∧ e.party check_62eec632d8a4_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62eec632d8a4_2.action = .yes ∧ qualification check_62eec632d8a4_2 e = .yes :=
  review_iff check_62eec632d8a4_2 e
example : tests check_62eec632d8a4_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第十四条（节选）　各级气象主管机构所属的气象台站应当根据需要，加强农业、城市环境、火险等级等专业气象的探测和预报，做好特殊需求的气象预报工作。
适用语境与履行义务
-/
def check_62eec632d8a4_14 : Rule :=
  ⟨"各级气象主管机构所属的气象台站", "各级气象主管机构所属的气象台站", "", "根据需要，加强农业、城市环境、火险等级等专业气象的探测和预报，做好特殊需求的气象预报工作", .duty⟩
theorem rule_62eec632d8a4_14 (e : Evidence) :
    review check_62eec632d8a4_14 e = outcome check_62eec632d8a4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_62eec632d8a4_14.context = .yes ∧ e.party check_62eec632d8a4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62eec632d8a4_14.action = .yes ∧ qualification check_62eec632d8a4_14 e = .yes :=
  review_iff check_62eec632d8a4_14 e
example : tests check_62eec632d8a4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第二十七条（节选）　凡在本行政区域内进行的气象业务服务活动，应当执行气象技术标准、技术规范和技术规程。
适用语境与履行义务
-/
def check_62eec632d8a4_27 : Rule :=
  ⟨"凡在本行政区域内进行的气象业务服务活动", "凡在本行政区域内进行的气象业务服务活动", "", "执行气象技术标准、技术规范和技术规程", .duty⟩
theorem rule_62eec632d8a4_27 (e : Evidence) :
    review check_62eec632d8a4_27 e = outcome check_62eec632d8a4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_62eec632d8a4_27.context = .yes ∧ e.party check_62eec632d8a4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62eec632d8a4_27.action = .yes ∧ qualification check_62eec632d8a4_27 e = .yes :=
  review_iff check_62eec632d8a4_27 e
example : tests check_62eec632d8a4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第二十八条（节选）　气象计量器具必须经法定气象计量检定机构依法检定。
适用语境与履行义务
-/
def check_62eec632d8a4_28 : Rule :=
  ⟨"气象计量器具", "气象计量器具", "", "经法定气象计量检定机构依法检定", .duty⟩
theorem rule_62eec632d8a4_28 (e : Evidence) :
    review check_62eec632d8a4_28 e = outcome check_62eec632d8a4_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_62eec632d8a4_28.context = .yes ∧ e.party check_62eec632d8a4_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62eec632d8a4_28.action = .yes ∧ qualification check_62eec632d8a4_28 e = .yes :=
  review_iff check_62eec632d8a4_28 e
example : tests check_62eec632d8a4_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第二十九条（节选）　与气候条件密切相关的城乡规划、重点领域或者区域发展建设规划，重大基础设施、公共工程和大型工程建设项目，重大区域性经济开发、区域农（牧）业结构调整建设项目，大型太阳能、风能等气候资源开发利用建设项目应当进行气候可行性论证。
适用语境与履行义务
-/
def check_62eec632d8a4_29 : Rule :=
  ⟨"与气候条件密切相关的城乡规划、重点领域或者区域发展建设规划，重大基础设施、公共工程和大型工程建设项目，重大区域性经济开发、区域农（牧）业结构调整建设项目", "大型太阳能、风能等气候资源开发利用建设项目", "", "进行气候可行性论证", .duty⟩
theorem rule_62eec632d8a4_29 (e : Evidence) :
    review check_62eec632d8a4_29 e = outcome check_62eec632d8a4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_62eec632d8a4_29.context = .yes ∧ e.party check_62eec632d8a4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62eec632d8a4_29.action = .yes ∧ qualification check_62eec632d8a4_29 e = .yes :=
  review_iff check_62eec632d8a4_29 e
example : tests check_62eec632d8a4_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第三十条（节选）　从事升放无人驾驶自由气球、系留气球的单位，应当经省或省辖市气象主管机构进行资质认定。
适用语境与履行义务
-/
def check_62eec632d8a4_30 : Rule :=
  ⟨"从事升放无人驾驶自由气球、系留气球的单位", "从事升放无人驾驶自由气球、系留气球的单位", "", "经省或省辖市气象主管机构进行资质认定", .duty⟩
theorem rule_62eec632d8a4_30 (e : Evidence) :
    review check_62eec632d8a4_30 e = outcome check_62eec632d8a4_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_62eec632d8a4_30.context = .yes ∧ e.party check_62eec632d8a4_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62eec632d8a4_30.action = .yes ∧ qualification check_62eec632d8a4_30 e = .yes :=
  review_iff check_62eec632d8a4_30 e
example : tests check_62eec632d8a4_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第六条（节选）　社会科学普及活动应当依法进行。
限定方式与履行义务
-/
def check_6dc7fcfb8e83_6 : Rule :=
  ⟨"社会科学普及活动", "社会科学普及活动", "依法", "进行", .duty⟩
theorem rule_6dc7fcfb8e83_6 (e : Evidence) :
    review check_6dc7fcfb8e83_6 e = outcome check_6dc7fcfb8e83_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dc7fcfb8e83_6.context = .yes ∧ e.party check_6dc7fcfb8e83_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dc7fcfb8e83_6.action = .yes ∧ qualification check_6dc7fcfb8e83_6 e = .yes :=
  review_iff check_6dc7fcfb8e83_6 e
example : tests check_6dc7fcfb8e83_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第二十九条（节选）　科学技术协会的经费、资产和政府拨付的不动产等受法律保护，任何组织或者个人不得非法侵占、挪用和任意调拨。
适用语境与禁止行为
-/
def check_4fce27b38f0f_29 : Rule :=
  ⟨"科学技术协会的经费、资产和政府拨付的不动产等受法律保护", "任何组织或者个人", "", "非法侵占、挪用和任意调拨", .ban⟩
theorem rule_4fce27b38f0f_29 (e : Evidence) :
    review check_4fce27b38f0f_29 e = outcome check_4fce27b38f0f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fce27b38f0f_29.context = .yes ∧ e.party check_4fce27b38f0f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fce27b38f0f_29.action = .yes ∧ qualification check_4fce27b38f0f_29 e = .yes :=
  review_iff check_4fce27b38f0f_29 e
example : tests check_4fce27b38f0f_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第十五条（节选）　劳动合同规定的劳动条件和劳动报酬等标准不得低于集体合同的规定。
适用语境与禁止行为
-/
def check_22cf6d0080c0_15 : Rule :=
  ⟨"劳动合同规定的劳动条件和劳动报酬等标准", "劳动合同规定的劳动条件和劳动报酬等标准", "", "低于集体合同的规定", .ban⟩
theorem rule_22cf6d0080c0_15 (e : Evidence) :
    review check_22cf6d0080c0_15 e = outcome check_22cf6d0080c0_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_22cf6d0080c0_15.context = .yes ∧ e.party check_22cf6d0080c0_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22cf6d0080c0_15.action = .yes ∧ qualification check_22cf6d0080c0_15 e = .yes :=
  review_iff check_22cf6d0080c0_15 e
example : tests check_22cf6d0080c0_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
