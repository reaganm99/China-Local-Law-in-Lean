import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第二十九条（节选）　乡镇人民代表大会副主席，副乡长、副镇长的候选人人数应比应选人数多一人至三人，由乡镇人民代表大会根据应选人数在选举办法中规定具体差额数，进行差额选举。
办理事项与权限核对
-/
def check_1c91a4cc3275_29 : Rule :=
  ⟨"乡镇人民代表大会副主席，副乡长、副镇长的候选人人数应比应选人数多一人至三人，", "乡镇人民代表大会", none, "根据应选人数在选举办法中规定具体差额数，进行差额选举", false⟩
theorem rule_1c91a4cc3275_29 (e : Evidence) :
    review check_1c91a4cc3275_29 e = seen check_1c91a4cc3275_29 ↔
    e.scope check_1c91a4cc3275_29.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1c91a4cc3275_29.principal = .yes ∧ e.competent check_1c91a4cc3275_29.principal check_1c91a4cc3275_29.act = .yes ∧
    partnerStatus check_1c91a4cc3275_29 e = .yes ∧ e.recorded check_1c91a4cc3275_29.act = .yes :=
  seen_iff check_1c91a4cc3275_29 e
example : tests check_1c91a4cc3275_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第二十五条（节选）　常务委员会全体会议听取议案说明后，由分组会议、联组会议进行审议。
办理事项与权限核对
-/
def check_98e040e8498d_25 : Rule :=
  ⟨"常务委员会全体会议听取议案说明后，", "分组会议、联组会议", none, "进行审议", false⟩
theorem rule_98e040e8498d_25 (e : Evidence) :
    review check_98e040e8498d_25 e = seen check_98e040e8498d_25 ↔
    e.scope check_98e040e8498d_25.context = .yes ∧ e.linked = .yes ∧
    e.actor check_98e040e8498d_25.principal = .yes ∧ e.competent check_98e040e8498d_25.principal check_98e040e8498d_25.act = .yes ∧
    partnerStatus check_98e040e8498d_25 e = .yes ∧ e.recorded check_98e040e8498d_25.act = .yes :=
  seen_iff check_98e040e8498d_25 e
example : tests check_98e040e8498d_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第十七条（节选）　服务价格由县级以上人民政府价格主管部门及有关部门依照国家法律、法规进行管理。
办理事项与权限核对
-/
def check_1773282985a8_17 : Rule :=
  ⟨"服务价格", "县级以上人民政府价格主管部门及有关部门", none, "依照国家法律、法规进行管理", false⟩
theorem rule_1773282985a8_17 (e : Evidence) :
    review check_1773282985a8_17 e = seen check_1773282985a8_17 ↔
    e.scope check_1773282985a8_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1773282985a8_17.principal = .yes ∧ e.competent check_1773282985a8_17.principal check_1773282985a8_17.act = .yes ∧
    partnerStatus check_1773282985a8_17 e = .yes ∧ e.recorded check_1773282985a8_17.act = .yes :=
  seen_iff check_1773282985a8_17 e
example : tests check_1773282985a8_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第十条（节选）　儿童免学、缓学的具体条件和办法，由省人民政府教育行政主管部门制定。
办理事项与权限核对
-/
def check_8ea3a0226edc_10 : Rule :=
  ⟨"儿童免学、缓学的具体条件和办法，", "省人民政府教育行政主管部门", none, "制定", false⟩
theorem rule_8ea3a0226edc_10 (e : Evidence) :
    review check_8ea3a0226edc_10 e = seen check_8ea3a0226edc_10 ↔
    e.scope check_8ea3a0226edc_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8ea3a0226edc_10.principal = .yes ∧ e.competent check_8ea3a0226edc_10.principal check_8ea3a0226edc_10.act = .yes ∧
    partnerStatus check_8ea3a0226edc_10 e = .yes ∧ e.recorded check_8ea3a0226edc_10.act = .yes :=
  seen_iff check_8ea3a0226edc_10 e
example : tests check_8ea3a0226edc_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第三条（节选）　甘肃省应选的全国人民代表大会的代表，由省人民代表大会选举。
办理事项与权限核对
-/
def check_c41837ddbaee_3 : Rule :=
  ⟨"甘肃省应选的全国人民代表大会的代表，", "省人民代表大会", none, "选举", false⟩
theorem rule_c41837ddbaee_3 (e : Evidence) :
    review check_c41837ddbaee_3 e = seen check_c41837ddbaee_3 ↔
    e.scope check_c41837ddbaee_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c41837ddbaee_3.principal = .yes ∧ e.competent check_c41837ddbaee_3.principal check_c41837ddbaee_3.act = .yes ∧
    partnerStatus check_c41837ddbaee_3 e = .yes ∧ e.recorded check_c41837ddbaee_3.act = .yes :=
  seen_iff check_c41837ddbaee_3 e
example : tests check_c41837ddbaee_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第四条（节选）　省、设区的市、自治州的人民代表大会的代表，由下一级人民代表大会选举。
办理事项与权限核对
-/
def check_c41837ddbaee_4 : Rule :=
  ⟨"省、设区的市、自治州的人民代表大会的代表，", "下一级人民代表大会", none, "选举", false⟩
theorem rule_c41837ddbaee_4 (e : Evidence) :
    review check_c41837ddbaee_4 e = seen check_c41837ddbaee_4 ↔
    e.scope check_c41837ddbaee_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c41837ddbaee_4.principal = .yes ∧ e.competent check_c41837ddbaee_4.principal check_c41837ddbaee_4.act = .yes ∧
    partnerStatus check_c41837ddbaee_4 e = .yes ∧ e.recorded check_c41837ddbaee_4.act = .yes :=
  seen_iff check_c41837ddbaee_4 e
example : tests check_c41837ddbaee_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第四十条（节选）　建设工程保修期满后，在使用过程中因未进行正常维护、检修及使用不当影响建设工程质量的，由责任人承担维修费用。
办理事项与权限核对
-/
def check_40eb5e28222a_40 : Rule :=
  ⟨"建设工程保修期满后，在使用过程中因未进行正常维护、检修及使用不当影响建设工程质量的，", "责任人", none, "承担维修费用", false⟩
theorem rule_40eb5e28222a_40 (e : Evidence) :
    review check_40eb5e28222a_40 e = seen check_40eb5e28222a_40 ↔
    e.scope check_40eb5e28222a_40.context = .yes ∧ e.linked = .yes ∧
    e.actor check_40eb5e28222a_40.principal = .yes ∧ e.competent check_40eb5e28222a_40.principal check_40eb5e28222a_40.act = .yes ∧
    partnerStatus check_40eb5e28222a_40 e = .yes ∧ e.recorded check_40eb5e28222a_40.act = .yes :=
  seen_iff check_40eb5e28222a_40 e
example : tests check_40eb5e28222a_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第十九条（节选）　县级以上林业主管部门建立的林木种苗生产基地生产的良种，由同级林木种苗管理机构统一调剂使用。
办理事项与权限核对
-/
def check_72699bfb0296_19 : Rule :=
  ⟨"县级以上林业主管部门建立的林木种苗生产基地生产的良种，", "同级林木种苗管理机构", none, "统一调剂使用", false⟩
theorem rule_72699bfb0296_19 (e : Evidence) :
    review check_72699bfb0296_19 e = seen check_72699bfb0296_19 ↔
    e.scope check_72699bfb0296_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_72699bfb0296_19.principal = .yes ∧ e.competent check_72699bfb0296_19.principal check_72699bfb0296_19.act = .yes ∧
    partnerStatus check_72699bfb0296_19 e = .yes ∧ e.recorded check_72699bfb0296_19.act = .yes :=
  seen_iff check_72699bfb0296_19 e
example : tests check_72699bfb0296_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第二十七条（节选）　在流域河道管理范围内采砂或者兴建工程的，由县级以上人民政府水行政主管部门依照权限和相关规定审批。
办理事项与权限核对
-/
def check_ae6cbba6408a_27 : Rule :=
  ⟨"在流域河道管理范围内采砂或者兴建工程的，", "县级以上人民政府水行政主管部门", none, "依照权限和相关规定审批", false⟩
theorem rule_ae6cbba6408a_27 (e : Evidence) :
    review check_ae6cbba6408a_27 e = seen check_ae6cbba6408a_27 ↔
    e.scope check_ae6cbba6408a_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ae6cbba6408a_27.principal = .yes ∧ e.competent check_ae6cbba6408a_27.principal check_ae6cbba6408a_27.act = .yes ∧
    partnerStatus check_ae6cbba6408a_27 e = .yes ∧ e.recorded check_ae6cbba6408a_27.act = .yes :=
  seen_iff check_ae6cbba6408a_27 e
example : tests check_ae6cbba6408a_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第三十四条（节选）　教育救助标准，由省人民政府根据经济社会发展水平和教育救助对象的基本学习、生活需求确定、公布。
办理事项与权限核对
-/
def check_341d47226214_34 : Rule :=
  ⟨"教育救助标准，", "省人民政府", none, "根据经济社会发展水平和教育救助对象的基本学习、生活需求确定、公布", false⟩
theorem rule_341d47226214_34 (e : Evidence) :
    review check_341d47226214_34 e = seen check_341d47226214_34 ↔
    e.scope check_341d47226214_34.context = .yes ∧ e.linked = .yes ∧
    e.actor check_341d47226214_34.principal = .yes ∧ e.competent check_341d47226214_34.principal check_341d47226214_34.act = .yes ∧
    partnerStatus check_341d47226214_34 e = .yes ∧ e.recorded check_341d47226214_34.act = .yes :=
  seen_iff check_341d47226214_34 e
example : tests check_341d47226214_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第三十八条（节选）　住房困难标准和救助标准，由县级以上人民政府根据当地经济社会发展、住房价格水平等因素确定、公布。
办理事项与权限核对
-/
def check_341d47226214_38 : Rule :=
  ⟨"住房困难标准和救助标准，", "县级以上人民政府", none, "根据当地经济社会发展、住房价格水平等因素确定、公布", false⟩
theorem rule_341d47226214_38 (e : Evidence) :
    review check_341d47226214_38 e = seen check_341d47226214_38 ↔
    e.scope check_341d47226214_38.context = .yes ∧ e.linked = .yes ∧
    e.actor check_341d47226214_38.principal = .yes ∧ e.competent check_341d47226214_38.principal check_341d47226214_38.act = .yes ∧
    partnerStatus check_341d47226214_38 e = .yes ∧ e.recorded check_341d47226214_38.act = .yes :=
  seen_iff check_341d47226214_38 e
example : tests check_341d47226214_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《甘肃省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cab20177b14
原文节选
第七条（节选）　宣誓仪式由省高级人民法院、省人民检察院分别组织。
办理事项与权限核对
-/
def check_0ef96a9ef18e_7 : Rule :=
  ⟨"宣誓仪式", "省高级人民法院、省人民检察院", none, "分别组织", false⟩
theorem rule_0ef96a9ef18e_7 (e : Evidence) :
    review check_0ef96a9ef18e_7 e = seen check_0ef96a9ef18e_7 ↔
    e.scope check_0ef96a9ef18e_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0ef96a9ef18e_7.principal = .yes ∧ e.competent check_0ef96a9ef18e_7.principal check_0ef96a9ef18e_7.act = .yes ∧
    partnerStatus check_0ef96a9ef18e_7 e = .yes ∧ e.recorded check_0ef96a9ef18e_7.act = .yes :=
  seen_iff check_0ef96a9ef18e_7 e
example : tests check_0ef96a9ef18e_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第十三条（节选）　核心区内原有居民确有必要迁出的，由自然保护区所在地人民政府与其管理者协商予以妥善安置。
办理事项与权限核对
-/
def check_a20a495ffee9_13 : Rule :=
  ⟨"核心区内原有居民确有必要迁出的，", "自然保护区所在地人民政府与其管理者", none, "协商予以妥善安置", false⟩
theorem rule_a20a495ffee9_13 (e : Evidence) :
    review check_a20a495ffee9_13 e = seen check_a20a495ffee9_13 ↔
    e.scope check_a20a495ffee9_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a20a495ffee9_13.principal = .yes ∧ e.competent check_a20a495ffee9_13.principal check_a20a495ffee9_13.act = .yes ∧
    partnerStatus check_a20a495ffee9_13 e = .yes ∧ e.recorded check_a20a495ffee9_13.act = .yes :=
  seen_iff check_a20a495ffee9_13 e
example : tests check_a20a495ffee9_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
