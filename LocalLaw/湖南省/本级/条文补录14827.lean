import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第三十五条（节选）　乡镇人民政府及其负责人不得授意、指使、强令乡镇财政机构及其人员违法办理财政财务事项。
机构身份与禁止事项记录
-/
def check_a3165bd450e6_35 : Rule :=
  ⟨"乡镇人民政府及其负责人", "授意、指使、强令乡镇财政机构及其人员违法办理财政财务事项", .prohibition⟩
theorem rule_a3165bd450e6_35 (e : Evidence) :
    review check_a3165bd450e6_35 e = finding check_a3165bd450e6_35.role true ↔ e.sameCase = true ∧
    e.identity check_a3165bd450e6_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a3165bd450e6_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a3165bd450e6_35.office check_a3165bd450e6_35.remit = .yes :=
  seen_iff check_a3165bd450e6_35 e
example : tests check_a3165bd450e6_35 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第二十九条（节选）　工资集体协商会议应当由协商双方共同确定一名非协商代表担任记录员，做好会议记录。
机构身份与应办事项记录
-/
def check_89b834292f78_29 : Rule :=
  ⟨"工资集体协商会议", "由协商双方共同确定一名非协商代表担任记录员，做好会议记录", .duty⟩
theorem rule_89b834292f78_29 (e : Evidence) :
    review check_89b834292f78_29 e = finding check_89b834292f78_29.role true ↔ e.sameCase = true ∧
    e.identity check_89b834292f78_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89b834292f78_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89b834292f78_29.office check_89b834292f78_29.remit = .yes :=
  seen_iff check_89b834292f78_29 e
example : tests check_89b834292f78_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第五条（节选）　县级以上人民政府体育主管部门负责本行政区域内的全民健身工作，其他有关部门在各自职责范围内做好全民健身工作。
机构身份与职责记录
-/
def check_b53a8b4113ec_5 : Rule :=
  ⟨"县级以上人民政府体育主管部门", "本行政区域内的全民健身工作，其他有关部门在各自职责范围内做好全民健身工作", .responsible⟩
theorem rule_b53a8b4113ec_5 (e : Evidence) :
    review check_b53a8b4113ec_5 e = finding check_b53a8b4113ec_5.role true ↔ e.sameCase = true ∧
    e.identity check_b53a8b4113ec_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b53a8b4113ec_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b53a8b4113ec_5.office check_b53a8b4113ec_5.remit = .yes :=
  seen_iff check_b53a8b4113ec_5 e
example : tests check_b53a8b4113ec_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第三条（节选）　县级以上人民政府技术监督行政管理部门负责本行政区域内的因质量问题引起的商品修理、更换、退货的监督管理工作，工商行政管理部门和其他有关行政管理部门，依照法律、法规，按照各自的职责范围，做好商品修理、更换、退货的有关监督管理工作。
机构身份与职责记录
-/
def check_4ca434741c2d_3 : Rule :=
  ⟨"县级以上人民政府技术监督行政管理部门", "本行政区域内的因质量问题引起的商品修理、更换、退货的监督管理工作，工商行政管理部门和其他有关行政管理部门，依照法律、法规，按照各自的职责范围，做好商品修理、更换、退货的有关监督管理工作", .responsible⟩
theorem rule_4ca434741c2d_3 (e : Evidence) :
    review check_4ca434741c2d_3 e = finding check_4ca434741c2d_3.role true ↔ e.sameCase = true ∧
    e.identity check_4ca434741c2d_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ca434741c2d_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ca434741c2d_3.office check_4ca434741c2d_3.remit = .yes :=
  seen_iff check_4ca434741c2d_3 e
example : tests check_4ca434741c2d_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第五条（节选）　县级以上人民政府人力资源和社会保障行政部门应当加强促进就业工作情况的监督检查，及时处理违反就业法律法规的行为。
机构身份与应办事项记录
-/
def check_af64e3cfc67c_5 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障行政部门", "加强促进就业工作情况的监督检查，及时处理违反就业法律法规的行为", .duty⟩
theorem rule_af64e3cfc67c_5 (e : Evidence) :
    review check_af64e3cfc67c_5 e = finding check_af64e3cfc67c_5.role true ↔ e.sameCase = true ∧
    e.identity check_af64e3cfc67c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_af64e3cfc67c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_af64e3cfc67c_5.office check_af64e3cfc67c_5.remit = .yes :=
  seen_iff check_af64e3cfc67c_5 e
example : tests check_af64e3cfc67c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第三十六条（节选）　设区的市、自治州和有条件的县人民政府可以依托本地具备条件的职业院校、工厂建立公共实训基地，供各类职业院校和职业技能培训机构组织开展职业技能实习实训。
机构身份与可选事项记录
-/
def check_af64e3cfc67c_36 : Rule :=
  ⟨"设区的市、自治州和有条件的县人民政府", "依托本地具备条件的职业院校、工厂建立公共实训基地，供各类职业院校和职业技能培训机构组织开展职业技能实习实训", .permission⟩
theorem rule_af64e3cfc67c_36 (e : Evidence) :
    review check_af64e3cfc67c_36 e = finding check_af64e3cfc67c_36.role true ↔ e.sameCase = true ∧
    e.identity check_af64e3cfc67c_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_af64e3cfc67c_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_af64e3cfc67c_36.office check_af64e3cfc67c_36.remit = .yes :=
  seen_iff check_af64e3cfc67c_36 e
example : tests check_af64e3cfc67c_36 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第二十九条（节选）　民族宗教事务、自然资源、住房和城乡建设、水利、农业农村、林业、体育、文物等部门负责核定所主管的景区最大承载量，加强对景区开放条件的监督检查。
机构身份与职责记录
-/
def check_bfc04408d493_29 : Rule :=
  ⟨"民族宗教事务、自然资源、住房和城乡建设、水利、农业农村、林业、体育、文物等部门", "核定所主管的景区最大承载量，加强对景区开放条件的监督检查", .responsible⟩
theorem rule_bfc04408d493_29 (e : Evidence) :
    review check_bfc04408d493_29 e = finding check_bfc04408d493_29.role true ↔ e.sameCase = true ∧
    e.identity check_bfc04408d493_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bfc04408d493_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bfc04408d493_29.office check_bfc04408d493_29.remit = .yes :=
  seen_iff check_bfc04408d493_29 e
example : tests check_bfc04408d493_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第三十三条（节选）　乡镇人民政府、街道办事处应当加强对乡村旅游经营者的旅游安全教育和监督检查。
机构身份与应办事项记录
-/
def check_bfc04408d493_33 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "加强对乡村旅游经营者的旅游安全教育和监督检查", .duty⟩
theorem rule_bfc04408d493_33 (e : Evidence) :
    review check_bfc04408d493_33 e = finding check_bfc04408d493_33.role true ↔ e.sameCase = true ∧
    e.identity check_bfc04408d493_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bfc04408d493_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bfc04408d493_33.office check_bfc04408d493_33.remit = .yes :=
  seen_iff check_bfc04408d493_33 e
example : tests check_bfc04408d493_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第十九条（节选）　县级以上人民政府民政部门负责组织、指导村民委员会成员的培训工作，制定培训计划并督促实施。
机构身份与职责记录
-/
def check_6e5d76538edc_19 : Rule :=
  ⟨"县级以上人民政府民政部门", "组织、指导村民委员会成员的培训工作，制定培训计划并督促实施", .responsible⟩
theorem rule_6e5d76538edc_19 (e : Evidence) :
    review check_6e5d76538edc_19 e = finding check_6e5d76538edc_19.role true ↔ e.sameCase = true ∧
    e.identity check_6e5d76538edc_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6e5d76538edc_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6e5d76538edc_19.office check_6e5d76538edc_19.remit = .yes :=
  seen_iff check_6e5d76538edc_19 e
example : tests check_6e5d76538edc_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第二十条（节选）　国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织可以委托志愿服务组织和慈善、救助等社会组织开展志愿服务活动。
机构身份与可选事项记录
-/
def check_5f2c037b88ce_20 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织", "委托志愿服务组织和慈善、救助等社会组织开展志愿服务活动", .permission⟩
theorem rule_5f2c037b88ce_20 (e : Evidence) :
    review check_5f2c037b88ce_20 e = finding check_5f2c037b88ce_20.role true ↔ e.sameCase = true ∧
    e.identity check_5f2c037b88ce_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f2c037b88ce_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f2c037b88ce_20.office check_5f2c037b88ce_20.remit = .yes :=
  seen_iff check_5f2c037b88ce_20 e
example : tests check_5f2c037b88ce_20 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第三条（节选）　县级以上人民政府司法行政部门负责组织和监督管理本行政区域内的法律援助工作。
机构身份与职责记录
-/
def check_750fb3fb3356_3 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "组织和监督管理本行政区域内的法律援助工作", .responsible⟩
theorem rule_750fb3fb3356_3 (e : Evidence) :
    review check_750fb3fb3356_3 e = finding check_750fb3fb3356_3.role true ↔ e.sameCase = true ∧
    e.identity check_750fb3fb3356_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_750fb3fb3356_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_750fb3fb3356_3.office check_750fb3fb3356_3.remit = .yes :=
  seen_iff check_750fb3fb3356_3 e
example : tests check_750fb3fb3356_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第二十三条（节选）　园区管理机构应当加强对园区生产经营单位环境保护的监督检查，协助当地人民政府有关部门依法履行环境保护监督管理职责。
机构身份与应办事项记录
-/
def check_42e9a6b7bb1e_23 : Rule :=
  ⟨"园区管理机构", "加强对园区生产经营单位环境保护的监督检查，协助当地人民政府有关部门依法履行环境保护监督管理职责", .duty⟩
theorem rule_42e9a6b7bb1e_23 (e : Evidence) :
    review check_42e9a6b7bb1e_23 e = finding check_42e9a6b7bb1e_23.role true ↔ e.sameCase = true ∧
    e.identity check_42e9a6b7bb1e_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42e9a6b7bb1e_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42e9a6b7bb1e_23.office check_42e9a6b7bb1e_23.remit = .yes :=
  seen_iff check_42e9a6b7bb1e_23 e
example : tests check_42e9a6b7bb1e_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第五条（节选）　设区的市（自治州）、县（市、区）人民政府确定的社会信用工作主管部门负责本行政区域内社会信用体系建设的指导、协调和相关监督管理工作，监督指导社会信用信息的征集、开放和应用。
机构身份与职责记录
-/
def check_891491d45673_5 : Rule :=
  ⟨"设区的市（自治州）、县（市、区）人民政府确定的社会信用工作主管部门", "本行政区域内社会信用体系建设的指导、协调和相关监督管理工作，监督指导社会信用信息的征集、开放和应用", .responsible⟩
theorem rule_891491d45673_5 (e : Evidence) :
    review check_891491d45673_5 e = finding check_891491d45673_5.role true ↔ e.sameCase = true ∧
    e.identity check_891491d45673_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_891491d45673_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_891491d45673_5.office check_891491d45673_5.remit = .yes :=
  seen_iff check_891491d45673_5 e
example : tests check_891491d45673_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第二十四条（节选）　受理机关应当及时查处。
机构身份与应办事项记录
-/
def check_0e36a742b807_24 : Rule :=
  ⟨"受理机关", "及时查处", .duty⟩
theorem rule_0e36a742b807_24 (e : Evidence) :
    review check_0e36a742b807_24 e = finding check_0e36a742b807_24.role true ↔ e.sameCase = true ∧
    e.identity check_0e36a742b807_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0e36a742b807_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0e36a742b807_24.office check_0e36a742b807_24.remit = .yes :=
  seen_iff check_0e36a742b807_24 e
example : tests check_0e36a742b807_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第七条（节选）　邮政企业、快递企业应当为用户提供迅速、准确、安全、方便的服务，保障用户的合法权益。
机构身份与应办事项记录
-/
def check_02f218506635_7 : Rule :=
  ⟨"邮政企业、快递企业", "为用户提供迅速、准确、安全、方便的服务，保障用户的合法权益", .duty⟩
theorem rule_02f218506635_7 (e : Evidence) :
    review check_02f218506635_7 e = finding check_02f218506635_7.role true ↔ e.sameCase = true ∧
    e.identity check_02f218506635_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_02f218506635_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_02f218506635_7.office check_02f218506635_7.remit = .yes :=
  seen_iff check_02f218506635_7 e
example : tests check_02f218506635_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第三十五条（节选）　省人民政府科学技术、财政等有关行政部门应当支持高新区投资、融资、信息、咨询等服务体系建设。
机构身份与应办事项记录
-/
def check_416b856e0530_35 : Rule :=
  ⟨"省人民政府科学技术、财政等有关行政部门", "支持高新区投资、融资、信息、咨询等服务体系建设", .duty⟩
theorem rule_416b856e0530_35 (e : Evidence) :
    review check_416b856e0530_35 e = finding check_416b856e0530_35.role true ↔ e.sameCase = true ∧
    e.identity check_416b856e0530_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_416b856e0530_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_416b856e0530_35.office check_416b856e0530_35.remit = .yes :=
  seen_iff check_416b856e0530_35 e
example : tests check_416b856e0530_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第五条（节选）　省人民政府交通运输主管部门主管全省高速公路工作，负责高速公路投资、建设、养护、运营等工作的指导、管理和监督，其所属的行业发展机构协助做好相关工作。
机构身份与职责记录
-/
def check_d85874de50f2_5 : Rule :=
  ⟨"省人民政府交通运输主管部门", "全省高速公路工作，负责高速公路投资、建设、养护、运营等工作的指导、管理和监督，其所属的行业发展机构协助做好相关工作", .responsible⟩
theorem rule_d85874de50f2_5 (e : Evidence) :
    review check_d85874de50f2_5 e = finding check_d85874de50f2_5.role true ↔ e.sameCase = true ∧
    e.identity check_d85874de50f2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d85874de50f2_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d85874de50f2_5.office check_d85874de50f2_5.remit = .yes :=
  seen_iff check_d85874de50f2_5 e
example : tests check_d85874de50f2_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
