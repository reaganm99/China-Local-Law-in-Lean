import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第七条（节选）　乡镇人民代表大会行使《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》规定的职权和其他法律、法规规定由其行使的职权。
明示公共机构与工作事项核对
-/
def check_9b4fa6d2f573_7 : Rule :=
  ⟨"乡镇人民代表大会", "行使《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》规定的职权和其他法律、法规规定由其行使的职权", .responsible⟩
theorem rule_9b4fa6d2f573_7 (e : Evidence) :
    review check_9b4fa6d2f573_7 e = finding check_9b4fa6d2f573_7.role true ↔ e.sameCase = true ∧
    e.identity check_9b4fa6d2f573_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9b4fa6d2f573_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9b4fa6d2f573_7.office check_9b4fa6d2f573_7.remit = .yes :=
  seen_iff check_9b4fa6d2f573_7 e
example : tests check_9b4fa6d2f573_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第十三条（节选）　代表资格审查委员会行使职权至本届人民代表大会任期届满为止。
明示公共机构与工作事项核对
-/
def check_9b4fa6d2f573_13 : Rule :=
  ⟨"代表资格审查委员会", "行使职权至本届人民代表大会任期届满为止", .responsible⟩
theorem rule_9b4fa6d2f573_13 (e : Evidence) :
    review check_9b4fa6d2f573_13 e = finding check_9b4fa6d2f573_13.role true ↔ e.sameCase = true ∧
    e.identity check_9b4fa6d2f573_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9b4fa6d2f573_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9b4fa6d2f573_13.office check_9b4fa6d2f573_13.remit = .yes :=
  seen_iff check_9b4fa6d2f573_13 e
example : tests check_9b4fa6d2f573_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第六条（节选）　县级以上人民政府及其人力资源和社会保障、国资、经信、监察等有关部门依法指导、检查和监督企业开展民主管理活动。
明示公共机构与工作事项核对
-/
def check_4bce3ffa604a_6 : Rule :=
  ⟨"县级以上人民政府及其人力资源和社会保障、国资、经信、监察等有关部门", "依法指导、检查和监督企业开展民主管理活动", .responsible⟩
theorem rule_4bce3ffa604a_6 (e : Evidence) :
    review check_4bce3ffa604a_6 e = finding check_4bce3ffa604a_6.role true ↔ e.sameCase = true ∧
    e.identity check_4bce3ffa604a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4bce3ffa604a_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4bce3ffa604a_6.office check_4bce3ffa604a_6.remit = .yes :=
  seen_iff check_4bce3ffa604a_6 e
example : tests check_4bce3ffa604a_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第三十六条（节选）　执委会会同上海市、江苏省、本省有关部门制定示范区产业发展专项规划，加强区域内招商平台的沟通联系，完善重点产业链，引导产业合理布局和集聚发展，推动形成合作共赢的区域产业集群。
明示公共机构与工作事项核对
-/
def check_e6b96dfa6709_36 : Rule :=
  ⟨"执委会会同上海市、江苏省、本省有关部门", "制定示范区产业发展专项规划，加强区域内招商平台的沟通联系，完善重点产业链，引导产业合理布局和集聚发展，推动形成合作共赢的区域产业集群", .responsible⟩
theorem rule_e6b96dfa6709_36 (e : Evidence) :
    review check_e6b96dfa6709_36 e = finding check_e6b96dfa6709_36.role true ↔ e.sameCase = true ∧
    e.identity check_e6b96dfa6709_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e6b96dfa6709_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e6b96dfa6709_36.office check_e6b96dfa6709_36.remit = .yes :=
  seen_iff check_e6b96dfa6709_36 e
example : tests check_e6b96dfa6709_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第十八条（节选）　税务机关依法征收基本医疗保险费，及时将征缴、欠缴相关信息通报同级医疗保障主管部门和财政部门。
明示公共机构与工作事项核对
-/
def check_52971fd3a364_18 : Rule :=
  ⟨"税务机关", "依法征收基本医疗保险费，及时将征缴、欠缴相关信息通报同级医疗保障主管部门和财政部门", .responsible⟩
theorem rule_52971fd3a364_18 (e : Evidence) :
    review check_52971fd3a364_18 e = finding check_52971fd3a364_18.role true ↔ e.sameCase = true ∧
    e.identity check_52971fd3a364_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52971fd3a364_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52971fd3a364_18.office check_52971fd3a364_18.remit = .yes :=
  seen_iff check_52971fd3a364_18 e
example : tests check_52971fd3a364_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第五十二条（节选）　县级的人民代表大会常务委员会或者乡级的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_9ec180083ac7_52 : Rule :=
  ⟨"县级的人民代表大会常务委员会或者乡级的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_9ec180083ac7_52 (e : Evidence) :
    review check_9ec180083ac7_52 e = finding check_9ec180083ac7_52.role true ↔ e.sameCase = true ∧
    e.identity check_9ec180083ac7_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ec180083ac7_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ec180083ac7_52.office check_9ec180083ac7_52.remit = .yes :=
  seen_iff check_9ec180083ac7_52 e
example : tests check_9ec180083ac7_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第十三条（节选）　县级以上人民政府水行政主管部门依法履行水能资源开发利用的指导和监督管理职责。
明示公共机构与工作事项核对
-/
def check_b1a3141355f3_13 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "依法履行水能资源开发利用的指导和监督管理职责", .responsible⟩
theorem rule_b1a3141355f3_13 (e : Evidence) :
    review check_b1a3141355f3_13 e = finding check_b1a3141355f3_13.role true ↔ e.sameCase = true ∧
    e.identity check_b1a3141355f3_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b1a3141355f3_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b1a3141355f3_13.office check_b1a3141355f3_13.remit = .yes :=
  seen_iff check_b1a3141355f3_13 e
example : tests check_b1a3141355f3_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第十五条（节选）　县级以上人民政府自然资源主管部门依法履行地热能开发利用的指导和监督管理职责。
明示公共机构与工作事项核对
-/
def check_b1a3141355f3_15 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "依法履行地热能开发利用的指导和监督管理职责", .responsible⟩
theorem rule_b1a3141355f3_15 (e : Evidence) :
    review check_b1a3141355f3_15 e = finding check_b1a3141355f3_15.role true ↔ e.sameCase = true ∧
    e.identity check_b1a3141355f3_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b1a3141355f3_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b1a3141355f3_15.office check_b1a3141355f3_15.remit = .yes :=
  seen_iff check_b1a3141355f3_15 e
example : tests check_b1a3141355f3_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第十六条（节选）　县级以上人民政府农村能源主管部门依法履行沼气利用的指导和监督管理职责。
明示公共机构与工作事项核对
-/
def check_b1a3141355f3_16 : Rule :=
  ⟨"县级以上人民政府农村能源主管部门", "依法履行沼气利用的指导和监督管理职责", .responsible⟩
theorem rule_b1a3141355f3_16 (e : Evidence) :
    review check_b1a3141355f3_16 e = finding check_b1a3141355f3_16.role true ↔ e.sameCase = true ∧
    e.identity check_b1a3141355f3_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b1a3141355f3_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b1a3141355f3_16.office check_b1a3141355f3_16.remit = .yes :=
  seen_iff check_b1a3141355f3_16 e
example : tests check_b1a3141355f3_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第三十六条（节选）　县级以上审计部门依法对失业保险基金的筹集、管理和使用情况进行审计监督。
明示公共机构与工作事项核对
-/
def check_42b2993ab379_36 : Rule :=
  ⟨"县级以上审计部门", "依法对失业保险基金的筹集、管理和使用情况进行审计监督", .responsible⟩
theorem rule_42b2993ab379_36 (e : Evidence) :
    review check_42b2993ab379_36 e = finding check_42b2993ab379_36.role true ↔ e.sameCase = true ∧
    e.identity check_42b2993ab379_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42b2993ab379_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42b2993ab379_36.office check_42b2993ab379_36.remit = .yes :=
  seen_iff check_42b2993ab379_36 e
example : tests check_42b2993ab379_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第三十一条（节选）　负有安全生产监督管理职责的部门依法对生产经营单位进行监督检查时所行使的职权，依照《中华人民共和国安全生产法》和其他法律、法规的规定执行。
明示公共机构与工作事项核对
-/
def check_b5167ffa0dff_31 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", "依法对生产经营单位进行监督检查时所行使的职权，依照《中华人民共和国安全生产法》和其他法律、法规的规定执行", .responsible⟩
theorem rule_b5167ffa0dff_31 (e : Evidence) :
    review check_b5167ffa0dff_31 e = finding check_b5167ffa0dff_31.role true ↔ e.sameCase = true ∧
    e.identity check_b5167ffa0dff_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b5167ffa0dff_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b5167ffa0dff_31.office check_b5167ffa0dff_31.remit = .yes :=
  seen_iff check_b5167ffa0dff_31 e
example : tests check_b5167ffa0dff_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第三条（节选）　县级以上人民政府教育主管部门按照管理权限主管本行政区域内的教师工作。
明示公共机构与工作事项核对
-/
def check_8862429a8bcc_3 : Rule :=
  ⟨"县级以上人民政府教育主管部门", "按照管理权限主管本行政区域内的教师工作", .responsible⟩
theorem rule_8862429a8bcc_3 (e : Evidence) :
    review check_8862429a8bcc_3 e = finding check_8862429a8bcc_3.role true ↔ e.sameCase = true ∧
    e.identity check_8862429a8bcc_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8862429a8bcc_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8862429a8bcc_3.office check_8862429a8bcc_3.remit = .yes :=
  seen_iff check_8862429a8bcc_3 e
example : tests check_8862429a8bcc_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第三十五条（节选）　县级以上人民政府矿山企业主管部门根据需要设置安全管理机构，配备矿山安全管理人员，对矿山企业安全生产履行管理职责。
明示公共机构与工作事项核对
-/
def check_faaa796157c7_35 : Rule :=
  ⟨"县级以上人民政府矿山企业主管部门", "根据需要设置安全管理机构，配备矿山安全管理人员，对矿山企业安全生产履行管理职责", .responsible⟩
theorem rule_faaa796157c7_35 (e : Evidence) :
    review check_faaa796157c7_35 e = finding check_faaa796157c7_35.role true ↔ e.sameCase = true ∧
    e.identity check_faaa796157c7_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_faaa796157c7_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_faaa796157c7_35.office check_faaa796157c7_35.remit = .yes :=
  seen_iff check_faaa796157c7_35 e
example : tests check_faaa796157c7_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第二十二条（节选）　公安机关交通管理部门对自行车不实行登记制度。
明示公共机构与工作事项核对
-/
def check_8466f6c8c5a3_22 : Rule :=
  ⟨"公安机关交通管理部门", "对自行车不实行登记制度", .responsible⟩
theorem rule_8466f6c8c5a3_22 (e : Evidence) :
    review check_8466f6c8c5a3_22 e = finding check_8466f6c8c5a3_22.role true ↔ e.sameCase = true ∧
    e.identity check_8466f6c8c5a3_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8466f6c8c5a3_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8466f6c8c5a3_22.office check_8466f6c8c5a3_22.remit = .yes :=
  seen_iff check_8466f6c8c5a3_22 e
example : tests check_8466f6c8c5a3_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第十五条（节选）　工会劳动法律监督委员会实施工会劳动法律监督职责所需经费依法纳入本级工会预算。
明示公共机构与工作事项核对
-/
def check_27b8b8410cb3_15 : Rule :=
  ⟨"工会劳动法律监督委员会", "实施工会劳动法律监督职责所需经费依法纳入本级工会预算", .responsible⟩
theorem rule_27b8b8410cb3_15 (e : Evidence) :
    review check_27b8b8410cb3_15 e = finding check_27b8b8410cb3_15.role true ↔ e.sameCase = true ∧
    e.identity check_27b8b8410cb3_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27b8b8410cb3_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27b8b8410cb3_15.office check_27b8b8410cb3_15.remit = .yes :=
  seen_iff check_27b8b8410cb3_15 e
example : tests check_27b8b8410cb3_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第六十条（节选）　司法行政部门会同公安机关、人民检察院、人民法院等部门建立健全社会化帮教体系，对接受社区矫正、刑满释放、附条件不起诉的未成年人制定个性化帮教方案，进行法治教育，引导、帮助其回归社会。
明示公共机构与工作事项核对
-/
def check_ccccba7c81f0_60 : Rule :=
  ⟨"司法行政部门", "会同公安机关、人民检察院、人民法院等部门建立健全社会化帮教体系，对接受社区矫正、刑满释放、附条件不起诉的未成年人制定个性化帮教方案，进行法治教育，引导、帮助其回归社会", .responsible⟩
theorem rule_ccccba7c81f0_60 (e : Evidence) :
    review check_ccccba7c81f0_60 e = finding check_ccccba7c81f0_60.role true ↔ e.sameCase = true ∧
    e.identity check_ccccba7c81f0_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ccccba7c81f0_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ccccba7c81f0_60.office check_ccccba7c81f0_60.remit = .yes :=
  seen_iff check_ccccba7c81f0_60 e
example : tests check_ccccba7c81f0_60 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第三十八条（节选）　县级以上人民政府农业农村主管部门和乡镇人民政府依法对村经济合作社财务进行审计监督。
明示公共机构与工作事项核对
-/
def check_edb23f184acc_38 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门和乡镇人民政府", "依法对村经济合作社财务进行审计监督", .responsible⟩
theorem rule_edb23f184acc_38 (e : Evidence) :
    review check_edb23f184acc_38 e = finding check_edb23f184acc_38.role true ↔ e.sameCase = true ∧
    e.identity check_edb23f184acc_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_edb23f184acc_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_edb23f184acc_38.office check_edb23f184acc_38.remit = .yes :=
  seen_iff check_edb23f184acc_38 e
example : tests check_edb23f184acc_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第四十二条（节选）　林业、财政等部门依法对由县级以上人民政府组织实施的湿地修复工程，实施绩效评价。
明示公共机构与工作事项核对
-/
def check_bb778b941e24_42 : Rule :=
  ⟨"林业、财政等部门", "依法对由县级以上人民政府组织实施的湿地修复工程，实施绩效评价", .responsible⟩
theorem rule_bb778b941e24_42 (e : Evidence) :
    review check_bb778b941e24_42 e = finding check_bb778b941e24_42.role true ↔ e.sameCase = true ∧
    e.identity check_bb778b941e24_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb778b941e24_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb778b941e24_42.office check_bb778b941e24_42.remit = .yes :=
  seen_iff check_bb778b941e24_42 e
example : tests check_bb778b941e24_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
