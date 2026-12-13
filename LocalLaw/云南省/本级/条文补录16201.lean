import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第十四条（节选）　省技术监督管理部门依法考核和管理全省产品质量检验机构。
分句明示机构与承办事项
-/
def check_a038fca6cae9_14 : Rule :=
  ⟨"省技术监督管理部门", "依法考核和管理全省产品质量检验机构", .responsible⟩
theorem rule_a038fca6cae9_14 (e : Evidence) :
    review check_a038fca6cae9_14 e = finding check_a038fca6cae9_14.role true ↔ e.sameCase = true ∧
    e.identity check_a038fca6cae9_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a038fca6cae9_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a038fca6cae9_14.office check_a038fca6cae9_14.remit = .yes :=
  seen_iff check_a038fca6cae9_14 e
example : tests check_a038fca6cae9_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第二十三条（节选）　企业工会依法对企业新建、扩建和技术改造工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投入生产和使用进行监督，出具书面意见。
分句明示机构与承办事项
-/
def check_7f8c9d6542a0_23 : Rule :=
  ⟨"企业工会", "依法对企业新建、扩建和技术改造工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投入生产和使用进行监督，出具书面意见", .responsible⟩
theorem rule_7f8c9d6542a0_23 (e : Evidence) :
    review check_7f8c9d6542a0_23 e = finding check_7f8c9d6542a0_23.role true ↔ e.sameCase = true ∧
    e.identity check_7f8c9d6542a0_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f8c9d6542a0_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f8c9d6542a0_23.office check_7f8c9d6542a0_23.remit = .yes :=
  seen_iff check_7f8c9d6542a0_23 e
example : tests check_7f8c9d6542a0_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第二十九条（节选）　国有企业、事业单位依照本条例规定对完成、转化职务科技成果作出重要贡献的人员给予奖励和报酬的支出计入当年本单位工资总额，但不受当年本单位工资总额限制、不纳入本单位工资总额基数。
分句明示机构与承办事项
-/
def check_063ba18f75c9_29 : Rule :=
  ⟨"国有企业、事业单位", "依照本条例规定对完成、转化职务科技成果作出重要贡献的人员给予奖励和报酬的支出计入当年本单位工资总额，但不受当年本单位工资总额限制、不纳入本单位工资总额基数", .responsible⟩
theorem rule_063ba18f75c9_29 (e : Evidence) :
    review check_063ba18f75c9_29 e = finding check_063ba18f75c9_29.role true ↔ e.sameCase = true ∧
    e.identity check_063ba18f75c9_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_063ba18f75c9_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_063ba18f75c9_29.office check_063ba18f75c9_29.remit = .yes :=
  seen_iff check_063ba18f75c9_29 e
example : tests check_063ba18f75c9_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第三条（节选）　农村医疗卫生工作遵循政府领导、部门负责、全社会共同参与的原则。
分句明示机构与承办事项
-/
def check_60583ffdd8c4_3 : Rule :=
  ⟨"农村医疗卫生工作遵循政府", "领导、部门负责、全社会共同参与的原则", .responsible⟩
theorem rule_60583ffdd8c4_3 (e : Evidence) :
    review check_60583ffdd8c4_3 e = finding check_60583ffdd8c4_3.role true ↔ e.sameCase = true ∧
    e.identity check_60583ffdd8c4_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60583ffdd8c4_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60583ffdd8c4_3.office check_60583ffdd8c4_3.remit = .yes :=
  seen_iff check_60583ffdd8c4_3 e
example : tests check_60583ffdd8c4_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第十条（节选）　县级医疗卫生机构负责农村预防保健、基本医疗服务及危重急症病人的抢救，承担对乡镇卫生院、村卫生室的技术指导和人员培训。
分句明示机构与承办事项
-/
def check_60583ffdd8c4_10 : Rule :=
  ⟨"县级医疗卫生机构", "负责农村预防保健、基本医疗服务及危重急症病人的抢救，承担对乡镇卫生院、村卫生室的技术指导和人员培训", .responsible⟩
theorem rule_60583ffdd8c4_10 (e : Evidence) :
    review check_60583ffdd8c4_10 e = finding check_60583ffdd8c4_10.role true ↔ e.sameCase = true ∧
    e.identity check_60583ffdd8c4_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60583ffdd8c4_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60583ffdd8c4_10.office check_60583ffdd8c4_10.remit = .yes :=
  seen_iff check_60583ffdd8c4_10 e
example : tests check_60583ffdd8c4_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第五条（节选）　各级工会组织依法维护劳动者的合法权益，对用人单位遵守劳动和社会保障法律、法规的情况进行监督。
分句明示机构与承办事项
-/
def check_3721f41a2614_5 : Rule :=
  ⟨"各级工会组织", "依法维护劳动者的合法权益，对用人单位遵守劳动和社会保障法律、法规的情况进行监督", .responsible⟩
theorem rule_3721f41a2614_5 (e : Evidence) :
    review check_3721f41a2614_5 e = finding check_3721f41a2614_5.role true ↔ e.sameCase = true ∧
    e.identity check_3721f41a2614_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3721f41a2614_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3721f41a2614_5.office check_3721f41a2614_5.remit = .yes :=
  seen_iff check_3721f41a2614_5 e
example : tests check_3721f41a2614_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第八条（节选）　县乡两级人民代表大会分别设立选举委员会。
分句明示机构与承办事项
-/
def check_dbd3652ddcc7_8 : Rule :=
  ⟨"县乡两级人民代表大会", "分别设立选举委员会", .responsible⟩
theorem rule_dbd3652ddcc7_8 (e : Evidence) :
    review check_dbd3652ddcc7_8 e = finding check_dbd3652ddcc7_8.role true ↔ e.sameCase = true ∧
    e.identity check_dbd3652ddcc7_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbd3652ddcc7_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbd3652ddcc7_8.office check_dbd3652ddcc7_8.remit = .yes :=
  seen_iff check_dbd3652ddcc7_8 e
example : tests check_dbd3652ddcc7_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第六条（节选）　防汛抗旱指挥机构的成员单位按照职能分工，相互配合，做好有关工作。
分句明示机构与承办事项
-/
def check_a6530fa5b52f_6 : Rule :=
  ⟨"防汛抗旱指挥机构的成员单位", "按照职能分工，相互配合，做好有关工作", .responsible⟩
theorem rule_a6530fa5b52f_6 (e : Evidence) :
    review check_a6530fa5b52f_6 e = finding check_a6530fa5b52f_6.role true ↔ e.sameCase = true ∧
    e.identity check_a6530fa5b52f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a6530fa5b52f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a6530fa5b52f_6.office check_a6530fa5b52f_6.remit = .yes :=
  seen_iff check_a6530fa5b52f_6 e
example : tests check_a6530fa5b52f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第五条（节选）　省无线电管理机构负责全省无线电管理工作；
分句明示机构与承办事项
-/
def check_aeea00442006_5 : Rule :=
  ⟨"省无线电管理机构", "负责全省无线电管理工作", .responsible⟩
theorem rule_aeea00442006_5 (e : Evidence) :
    review check_aeea00442006_5 e = finding check_aeea00442006_5.role true ↔ e.sameCase = true ∧
    e.identity check_aeea00442006_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aeea00442006_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aeea00442006_5.office check_aeea00442006_5.remit = .yes :=
  seen_iff check_aeea00442006_5 e
example : tests check_aeea00442006_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第二十六条（节选）　机构编制管理机关依据国家和省的编制标准，结合实际情况核定事业单位的人员编制；
分句明示机构与承办事项
-/
def check_9e3bf129cc3b_26 : Rule :=
  ⟨"机构编制管理机关", "依据国家和省的编制标准，结合实际情况核定事业单位的人员编制", .responsible⟩
theorem rule_9e3bf129cc3b_26 (e : Evidence) :
    review check_9e3bf129cc3b_26 e = finding check_9e3bf129cc3b_26.role true ↔ e.sameCase = true ∧
    e.identity check_9e3bf129cc3b_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e3bf129cc3b_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e3bf129cc3b_26.office check_9e3bf129cc3b_26.remit = .yes :=
  seen_iff check_9e3bf129cc3b_26 e
example : tests check_9e3bf129cc3b_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第四条（节选）　县级以上人民政府林业主管部门主管本行政区域内的林木种子工作，具体工作由林业主管部门承担林木种子管理职责的机构（以下简称林木种子管理机构）负责。
分句明示机构与承办事项
-/
def check_b940776861cd_4 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "主管本行政区域内的林木种子工作，具体工作由林业主管部门承担林木种子管理职责的机构（以下简称林木种子管理机构）负责", .responsible⟩
theorem rule_b940776861cd_4 (e : Evidence) :
    review check_b940776861cd_4 e = finding check_b940776861cd_4.role true ↔ e.sameCase = true ∧
    e.identity check_b940776861cd_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b940776861cd_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b940776861cd_4.office check_b940776861cd_4.remit = .yes :=
  seen_iff check_b940776861cd_4 e
example : tests check_b940776861cd_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文节选
第二条（节选）　公安、工商、质量技术监督等部门按照各自的职责，配合电力行政管理部门依法维护供用电秩序，查处、制止窃电行为。
分句明示机构与承办事项
-/
def check_14a00067ac08_2 : Rule :=
  ⟨"公安、工商、质量技术监督等部门", "按照各自的职责，配合电力行政管理部门依法维护供用电秩序，查处、制止窃电行为", .responsible⟩
theorem rule_14a00067ac08_2 (e : Evidence) :
    review check_14a00067ac08_2 e = finding check_14a00067ac08_2.role true ↔ e.sameCase = true ∧
    e.identity check_14a00067ac08_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14a00067ac08_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14a00067ac08_2.office check_14a00067ac08_2.remit = .yes :=
  seen_iff check_14a00067ac08_2 e
example : tests check_14a00067ac08_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第七条（节选）　县级以上人民政府林业行政主管部门负责本行政区域内森林防火的监督和管理工作。
分句明示机构与承办事项
-/
def check_329dec0875f5_7 : Rule :=
  ⟨"县级以上人民政府林业行政主管部门", "负责本行政区域内森林防火的监督和管理工作", .responsible⟩
theorem rule_329dec0875f5_7 (e : Evidence) :
    review check_329dec0875f5_7 e = finding check_329dec0875f5_7.role true ↔ e.sameCase = true ∧
    e.identity check_329dec0875f5_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_329dec0875f5_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_329dec0875f5_7.office check_329dec0875f5_7.remit = .yes :=
  seen_iff check_329dec0875f5_7 e
example : tests check_329dec0875f5_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第二十条（节选）　县级以上人民政府测绘地理信息主管部门按照国家有关规定向社会提供公开便捷的测绘成果服务，保障社会公益事业和公共利益的需要。
分句明示机构与承办事项
-/
def check_b472300564e1_20 : Rule :=
  ⟨"县级以上人民政府测绘地理信息主管部门", "按照国家有关规定向社会提供公开便捷的测绘成果服务，保障社会公益事业和公共利益的需要", .responsible⟩
theorem rule_b472300564e1_20 (e : Evidence) :
    review check_b472300564e1_20 e = finding check_b472300564e1_20.role true ↔ e.sameCase = true ∧
    e.identity check_b472300564e1_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b472300564e1_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b472300564e1_20.office check_b472300564e1_20.remit = .yes :=
  seen_iff check_b472300564e1_20 e
example : tests check_b472300564e1_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第五条（节选）　县级以上应急管理部门对本行政区域内的消防工作实施监督管理，消防救援机构负责实施。
分句明示机构与承办事项
-/
def check_0495550ab552_5 : Rule :=
  ⟨"县级以上应急管理部门", "对本行政区域内的消防工作实施监督管理，消防救援机构负责实施", .responsible⟩
theorem rule_0495550ab552_5 (e : Evidence) :
    review check_0495550ab552_5 e = finding check_0495550ab552_5.role true ↔ e.sameCase = true ∧
    e.identity check_0495550ab552_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0495550ab552_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0495550ab552_5.office check_0495550ab552_5.remit = .yes :=
  seen_iff check_0495550ab552_5 e
example : tests check_0495550ab552_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第七十五条（节选）　滇池管理、工业和信息化、公安、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等部门建立滇池保护联合执法协作机制，根据需要开展联合执法。
分句明示机构与承办事项
-/
def check_d6c95ee6fdca_75 : Rule :=
  ⟨"滇池管理、工业和信息化、公安、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等部门", "建立滇池保护联合执法协作机制，根据需要开展联合执法", .responsible⟩
theorem rule_d6c95ee6fdca_75 (e : Evidence) :
    review check_d6c95ee6fdca_75 e = finding check_d6c95ee6fdca_75.role true ↔ e.sameCase = true ∧
    e.identity check_d6c95ee6fdca_75.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d6c95ee6fdca_75.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d6c95ee6fdca_75.office check_d6c95ee6fdca_75.remit = .yes :=
  seen_iff check_d6c95ee6fdca_75 e
example : tests check_d6c95ee6fdca_75 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第五条（节选）　县级以上人民政府发展改革、能源、应急管理、市场监督管理、公安、自然资源、交通运输、工业和信息化等部门以及消防救援机构按照各自职责，依法负责有关燃气管理工作。
分句明示机构与承办事项
-/
def check_945afbc0a546_5 : Rule :=
  ⟨"县级以上人民政府发展改革、能源、应急管理、市场监督管理、公安、自然资源、交通运输、工业和信息化等部门以及消防救援机构", "按照各自职责，依法负责有关燃气管理工作", .responsible⟩
theorem rule_945afbc0a546_5 (e : Evidence) :
    review check_945afbc0a546_5 e = finding check_945afbc0a546_5.role true ↔ e.sameCase = true ∧
    e.identity check_945afbc0a546_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_945afbc0a546_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_945afbc0a546_5.office check_945afbc0a546_5.remit = .yes :=
  seen_iff check_945afbc0a546_5 e
example : tests check_945afbc0a546_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第四条（节选）　县级以上林业行政主管部门负责本行政区域内珍贵树种的保护管理工作。
分句明示机构与承办事项
-/
def check_6f346e22ed29_4 : Rule :=
  ⟨"县级以上林业行政主管部门", "负责本行政区域内珍贵树种的保护管理工作", .responsible⟩
theorem rule_6f346e22ed29_4 (e : Evidence) :
    review check_6f346e22ed29_4 e = finding check_6f346e22ed29_4.role true ↔ e.sameCase = true ∧
    e.identity check_6f346e22ed29_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6f346e22ed29_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6f346e22ed29_4.office check_6f346e22ed29_4.remit = .yes :=
  seen_iff check_6f346e22ed29_4 e
example : tests check_6f346e22ed29_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第八条（节选）　县级以上人民政府林业、农业、水利、住房城乡建设、国土资源、卫生等行政主管部门依照有关法律法规的规定，对生物多样性保护工作实施监督管理。
分句明示机构与承办事项
-/
def check_79a220f59bf1_8 : Rule :=
  ⟨"县级以上人民政府林业、农业、水利、住房城乡建设、国土资源、卫生等行政主管部门", "依照有关法律法规的规定，对生物多样性保护工作实施监督管理", .responsible⟩
theorem rule_79a220f59bf1_8 (e : Evidence) :
    review check_79a220f59bf1_8 e = finding check_79a220f59bf1_8.role true ↔ e.sameCase = true ∧
    e.identity check_79a220f59bf1_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79a220f59bf1_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79a220f59bf1_8.office check_79a220f59bf1_8.remit = .yes :=
  seen_iff check_79a220f59bf1_8 e
example : tests check_79a220f59bf1_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第八条（节选）　地方税务机关按照征收计划和清欠计划征收社会保险费；
分句明示机构与承办事项
-/
def check_86cf78450574_8 : Rule :=
  ⟨"地方税务机关", "按照征收计划和清欠计划征收社会保险费", .responsible⟩
theorem rule_86cf78450574_8 (e : Evidence) :
    review check_86cf78450574_8 e = finding check_86cf78450574_8.role true ↔ e.sameCase = true ∧
    e.identity check_86cf78450574_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_86cf78450574_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_86cf78450574_8.office check_86cf78450574_8.remit = .yes :=
  seen_iff check_86cf78450574_8 e
example : tests check_86cf78450574_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第二十八条（节选）　组织处置突发事件的人民政府根据需要设立现场指挥部，指定现场指挥长。
分句明示机构与承办事项
-/
def check_52075afc5d6d_28 : Rule :=
  ⟨"组织处置突发事件的人民政府", "根据需要设立现场指挥部，指定现场指挥长", .responsible⟩
theorem rule_52075afc5d6d_28 (e : Evidence) :
    review check_52075afc5d6d_28 e = finding check_52075afc5d6d_28.role true ↔ e.sameCase = true ∧
    e.identity check_52075afc5d6d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52075afc5d6d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52075afc5d6d_28.office check_52075afc5d6d_28.remit = .yes :=
  seen_iff check_52075afc5d6d_28 e
example : tests check_52075afc5d6d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第六条（节选）　乡镇（街道）、村（社区）和学校、医疗卫生机构、企业等单位以及其他组织根据实际需要，依照中国红十字会章程建立红十字会基层组织。
分句明示机构与承办事项
-/
def check_73c3d006b287_6 : Rule :=
  ⟨"乡镇（街道）、村（社区）和学校、医疗卫生机构、企业等单位以及其他组织", "根据实际需要，依照中国红十字会章程建立红十字会基层组织", .responsible⟩
theorem rule_73c3d006b287_6 (e : Evidence) :
    review check_73c3d006b287_6 e = finding check_73c3d006b287_6.role true ↔ e.sameCase = true ∧
    e.identity check_73c3d006b287_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_73c3d006b287_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_73c3d006b287_6.office check_73c3d006b287_6.remit = .yes :=
  seen_iff check_73c3d006b287_6 e
example : tests check_73c3d006b287_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第六条（节选）　各级工会组织依法维护职工的合法权益，对用人单位遵守劳动权益保障法律、法规和本条例的情况进行监督；
分句明示机构与承办事项
-/
def check_64f566872831_6 : Rule :=
  ⟨"各级工会组织", "依法维护职工的合法权益，对用人单位遵守劳动权益保障法律、法规和本条例的情况进行监督", .responsible⟩
theorem rule_64f566872831_6 (e : Evidence) :
    review check_64f566872831_6 e = finding check_64f566872831_6.role true ↔ e.sameCase = true ∧
    e.identity check_64f566872831_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64f566872831_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64f566872831_6.office check_64f566872831_6.remit = .yes :=
  seen_iff check_64f566872831_6 e
example : tests check_64f566872831_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第四条（节选）　县级以上市场监督管理、公安、卫生健康、商务、人力资源社会保障等有关部门按照各自的职责，做好与药品有关的监督管理工作。
分句明示机构与承办事项
-/
def check_517a249f2352_4 : Rule :=
  ⟨"县级以上市场监督管理、公安、卫生健康、商务、人力资源社会保障等有关部门", "按照各自的职责，做好与药品有关的监督管理工作", .responsible⟩
theorem rule_517a249f2352_4 (e : Evidence) :
    review check_517a249f2352_4 e = finding check_517a249f2352_4.role true ↔ e.sameCase = true ∧
    e.identity check_517a249f2352_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_517a249f2352_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_517a249f2352_4.office check_517a249f2352_4.remit = .yes :=
  seen_iff check_517a249f2352_4 e
example : tests check_517a249f2352_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第九条（节选）　省药品监督管理部门按照国家规定对药品生产企业是否符合《药品生产质量管理规范》的要求进行认证。
分句明示机构与承办事项
-/
def check_517a249f2352_9 : Rule :=
  ⟨"省药品监督管理部门", "按照国家规定对药品生产企业是否符合《药品生产质量管理规范》的要求进行认证", .responsible⟩
theorem rule_517a249f2352_9 (e : Evidence) :
    review check_517a249f2352_9 e = finding check_517a249f2352_9.role true ↔ e.sameCase = true ∧
    e.identity check_517a249f2352_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_517a249f2352_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_517a249f2352_9.office check_517a249f2352_9.remit = .yes :=
  seen_iff check_517a249f2352_9 e
example : tests check_517a249f2352_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第十五条（节选）　省药品监督管理部门按照国家规定对药品经营企业是否符合《药品经营质量管理规范》的要求进行认证。
分句明示机构与承办事项
-/
def check_517a249f2352_15 : Rule :=
  ⟨"省药品监督管理部门", "按照国家规定对药品经营企业是否符合《药品经营质量管理规范》的要求进行认证", .responsible⟩
theorem rule_517a249f2352_15 (e : Evidence) :
    review check_517a249f2352_15 e = finding check_517a249f2352_15.role true ↔ e.sameCase = true ∧
    e.identity check_517a249f2352_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_517a249f2352_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_517a249f2352_15.office check_517a249f2352_15.remit = .yes :=
  seen_iff check_517a249f2352_15 e
example : tests check_517a249f2352_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第二十五条（节选）　执收单位按照非税收入预算级次或者财务隶属关系，向本级财政部门申请领购非税收入票据。
分句明示机构与承办事项
-/
def check_177328e32259_25 : Rule :=
  ⟨"执收单位", "按照非税收入预算级次或者财务隶属关系，向本级财政部门申请领购非税收入票据", .responsible⟩
theorem rule_177328e32259_25 (e : Evidence) :
    review check_177328e32259_25 e = finding check_177328e32259_25.role true ↔ e.sameCase = true ∧
    e.identity check_177328e32259_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_177328e32259_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_177328e32259_25.office check_177328e32259_25.remit = .yes :=
  seen_iff check_177328e32259_25 e
example : tests check_177328e32259_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
