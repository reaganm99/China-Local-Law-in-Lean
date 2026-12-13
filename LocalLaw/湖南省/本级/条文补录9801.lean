import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第十九条（节选）　乡镇人民代表大会副主席，人民政府副职领导人员的候选人人数应比应选人数多一人至三人，由本级人民代表大会根据应选人数在选举办法中规定具体差额数，进行差额选举。
办理事项与权限核对
-/
def check_42ec4a660a56_19 : Rule :=
  ⟨"乡镇人民代表大会副主席，人民政府副职领导人员的候选人人数应比应选人数多一人至三人，", "本级人民代表大会", none, "根据应选人数在选举办法中规定具体差额数，进行差额选举", false⟩
theorem rule_42ec4a660a56_19 (e : Evidence) :
    review check_42ec4a660a56_19 e = seen check_42ec4a660a56_19 ↔
    e.scope check_42ec4a660a56_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_42ec4a660a56_19.principal = .yes ∧ e.competent check_42ec4a660a56_19.principal check_42ec4a660a56_19.act = .yes ∧
    partnerStatus check_42ec4a660a56_19 e = .yes ∧ e.recorded check_42ec4a660a56_19.act = .yes :=
  seen_iff check_42ec4a660a56_19 e
example : tests check_42ec4a660a56_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第十条（节选）　省人民代表大会常务委员会根据省人民检察院检察长的提请，批准由设区的市、自治州人民代表大会选举或罢免的设区的市、自治州人民检察院检察长。
办理事项与权限核对
-/
def check_6b30b4b9e108_10 : Rule :=
  ⟨"省人民代表大会常务委员会根据省人民检察院检察长的提请，批准", "设区的市、自治州人民代表大会", none, "选举或罢免的设区的市、自治州人民检察院检察长", false⟩
theorem rule_6b30b4b9e108_10 (e : Evidence) :
    review check_6b30b4b9e108_10 e = seen check_6b30b4b9e108_10 ↔
    e.scope check_6b30b4b9e108_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6b30b4b9e108_10.principal = .yes ∧ e.competent check_6b30b4b9e108_10.principal check_6b30b4b9e108_10.act = .yes ∧
    partnerStatus check_6b30b4b9e108_10 e = .yes ∧ e.recorded check_6b30b4b9e108_10.act = .yes :=
  seen_iff check_6b30b4b9e108_10 e
example : tests check_6b30b4b9e108_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第二条（节选）　风景名胜区内的景观单元按照保护等级分为特级、一级、二级、三级保护景观单元，景观单元的具体名录由南岳区人民政府公布。
办理事项与权限核对
-/
def check_2190882a59d1_2 : Rule :=
  ⟨"风景名胜区内的景观单元按照保护等级分为特级、一级、二级、三级保护景观单元，景观单元的具体名录", "南岳区人民政府", none, "公布", false⟩
theorem rule_2190882a59d1_2 (e : Evidence) :
    review check_2190882a59d1_2 e = seen check_2190882a59d1_2 ↔
    e.scope check_2190882a59d1_2.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2190882a59d1_2.principal = .yes ∧ e.competent check_2190882a59d1_2.principal check_2190882a59d1_2.act = .yes ∧
    partnerStatus check_2190882a59d1_2 e = .yes ∧ e.recorded check_2190882a59d1_2.act = .yes :=
  seen_iff check_2190882a59d1_2 e
example : tests check_2190882a59d1_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第四条（节选）　编制、实施土地利用总体规划工作中做出显著成绩的单位和个人，由人民政府给予表彰和奖励。
办理事项与权限核对
-/
def check_7d17c1adf523_4 : Rule :=
  ⟨"编制、实施土地利用总体规划工作中做出显著成绩的单位和个人，", "人民政府", none, "给予表彰和奖励", false⟩
theorem rule_7d17c1adf523_4 (e : Evidence) :
    review check_7d17c1adf523_4 e = seen check_7d17c1adf523_4 ↔
    e.scope check_7d17c1adf523_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7d17c1adf523_4.principal = .yes ∧ e.competent check_7d17c1adf523_4.principal check_7d17c1adf523_4.act = .yes ∧
    partnerStatus check_7d17c1adf523_4 e = .yes ∧ e.recorded check_7d17c1adf523_4.act = .yes :=
  seen_iff check_7d17c1adf523_4 e
example : tests check_7d17c1adf523_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第三十一条（节选）　对在土地监察工作中做出显著成绩或者举报土地违法行为、协助查处土地违法案件有功的单位和个人，由人民政府及其土地管理部门给予表彰、奖励。
办理事项与权限核对
-/
def check_5139f0d95453_31 : Rule :=
  ⟨"对在土地监察工作中做出显著成绩或者举报土地违法行为、协助查处土地违法案件有功的单位和个人，", "人民政府及其土地管理部门", none, "给予表彰、奖励", false⟩
theorem rule_5139f0d95453_31 (e : Evidence) :
    review check_5139f0d95453_31 e = seen check_5139f0d95453_31 ↔
    e.scope check_5139f0d95453_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5139f0d95453_31.principal = .yes ∧ e.competent check_5139f0d95453_31.principal check_5139f0d95453_31.act = .yes ∧
    partnerStatus check_5139f0d95453_31 e = .yes ∧ e.recorded check_5139f0d95453_31.act = .yes :=
  seen_iff check_5139f0d95453_31 e
example : tests check_5139f0d95453_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第十五条（节选）　农村移民安置由当地人民政府按照移民安置规划和年度实施计划组织实施。
办理事项与权限核对
-/
def check_154248f7cd84_15 : Rule :=
  ⟨"农村移民安置", "当地人民政府", none, "按照移民安置规划和年度实施计划组织实施", false⟩
theorem rule_154248f7cd84_15 (e : Evidence) :
    review check_154248f7cd84_15 e = seen check_154248f7cd84_15 ↔
    e.scope check_154248f7cd84_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_154248f7cd84_15.principal = .yes ∧ e.competent check_154248f7cd84_15.principal check_154248f7cd84_15.act = .yes ∧
    partnerStatus check_154248f7cd84_15 e = .yes ∧ e.recorded check_154248f7cd84_15.act = .yes :=
  seen_iff check_154248f7cd84_15 e
example : tests check_154248f7cd84_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第三十条（节选）　招聘工作由县级以上人民政府教育行政部门会同人力资源和社会保障行政部门实施。
会同办理事项与权限核对
-/
def check_86fa7b368847_30 : Rule :=
  ⟨"招聘工作", "县级以上人民政府教育行政部门", some "人力资源和社会保障行政部门", "实施", false⟩
theorem rule_86fa7b368847_30 (e : Evidence) :
    review check_86fa7b368847_30 e = seen check_86fa7b368847_30 ↔
    e.scope check_86fa7b368847_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_86fa7b368847_30.principal = .yes ∧ e.competent check_86fa7b368847_30.principal check_86fa7b368847_30.act = .yes ∧
    partnerStatus check_86fa7b368847_30 e = .yes ∧ e.recorded check_86fa7b368847_30.act = .yes :=
  seen_iff check_86fa7b368847_30 e
example : tests check_86fa7b368847_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第四十九条（节选）　农村义务教育所需经费，由县级以上人民政府根据国务院和省人民政府的规定分项目、按比例分担。
办理事项与权限核对
-/
def check_86fa7b368847_49 : Rule :=
  ⟨"农村义务教育所需经费，", "县级以上人民政府", none, "根据国务院和省人民政府的规定分项目、按比例分担", false⟩
theorem rule_86fa7b368847_49 (e : Evidence) :
    review check_86fa7b368847_49 e = seen check_86fa7b368847_49 ↔
    e.scope check_86fa7b368847_49.context = .yes ∧ e.linked = .yes ∧
    e.actor check_86fa7b368847_49.principal = .yes ∧ e.competent check_86fa7b368847_49.principal check_86fa7b368847_49.act = .yes ∧
    partnerStatus check_86fa7b368847_49 e = .yes ∧ e.recorded check_86fa7b368847_49.act = .yes :=
  seen_iff check_86fa7b368847_49 e
example : tests check_86fa7b368847_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第十条（节选）　专项规划的分类、内容和深度要求等技术规范，由省人民政府城乡规划主管部门会同有关部门制定。
会同办理事项与权限核对
-/
def check_b1c5fb2e22f5_10 : Rule :=
  ⟨"专项规划的分类、内容和深度要求等技术规范，", "省人民政府城乡规划主管部门", some "有关部门", "制定", false⟩
theorem rule_b1c5fb2e22f5_10 (e : Evidence) :
    review check_b1c5fb2e22f5_10 e = seen check_b1c5fb2e22f5_10 ↔
    e.scope check_b1c5fb2e22f5_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b1c5fb2e22f5_10.principal = .yes ∧ e.competent check_b1c5fb2e22f5_10.principal check_b1c5fb2e22f5_10.act = .yes ∧
    partnerStatus check_b1c5fb2e22f5_10 e = .yes ∧ e.recorded check_b1c5fb2e22f5_10.act = .yes :=
  seen_iff check_b1c5fb2e22f5_10 e
example : tests check_b1c5fb2e22f5_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第十九条（节选）　居民小组设小组长一人，由居民小组推选。
办理事项与权限核对
-/
def check_6751b24836d2_19 : Rule :=
  ⟨"居民小组设小组长一人，", "居民小组", none, "推选", false⟩
theorem rule_6751b24836d2_19 (e : Evidence) :
    review check_6751b24836d2_19 e = seen check_6751b24836d2_19 ↔
    e.scope check_6751b24836d2_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6751b24836d2_19.principal = .yes ∧ e.competent check_6751b24836d2_19.principal check_6751b24836d2_19.act = .yes ∧
    partnerStatus check_6751b24836d2_19 e = .yes ∧ e.recorded check_6751b24836d2_19.act = .yes :=
  seen_iff check_6751b24836d2_19 e
example : tests check_6751b24836d2_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第二十六条（节选）　家属委员会的工作经费和家属委员会成员的生活补贴费、办公用房，由所属单位解决。
办理事项与权限核对
-/
def check_6751b24836d2_26 : Rule :=
  ⟨"家属委员会的工作经费和家属委员会成员的生活补贴费、办公用房，", "所属单位", none, "解决", false⟩
theorem rule_6751b24836d2_26 (e : Evidence) :
    review check_6751b24836d2_26 e = seen check_6751b24836d2_26 ↔
    e.scope check_6751b24836d2_26.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6751b24836d2_26.principal = .yes ∧ e.competent check_6751b24836d2_26.principal check_6751b24836d2_26.act = .yes ∧
    partnerStatus check_6751b24836d2_26 e = .yes ∧ e.recorded check_6751b24836d2_26.act = .yes :=
  seen_iff check_6751b24836d2_26 e
example : tests check_6751b24836d2_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第十六条（节选）　进行地震安全性评价的建设工程的具体范围，由省人民政府规定。
办理事项与权限核对
-/
def check_119536dbe657_16 : Rule :=
  ⟨"进行地震安全性评价的建设工程的具体范围，", "省人民政府", none, "规定", false⟩
theorem rule_119536dbe657_16 (e : Evidence) :
    review check_119536dbe657_16 e = seen check_119536dbe657_16 ↔
    e.scope check_119536dbe657_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_119536dbe657_16.principal = .yes ∧ e.competent check_119536dbe657_16.principal check_119536dbe657_16.act = .yes ∧
    partnerStatus check_119536dbe657_16 e = .yes ∧ e.recorded check_119536dbe657_16.act = .yes :=
  seen_iff check_119536dbe657_16 e
example : tests check_119536dbe657_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第五条（节选）　审计机关履行职责所必需的经费，列入财政预算，由本级人民政府予以保证。
办理事项与权限核对
-/
def check_eea4adf1c38c_5 : Rule :=
  ⟨"审计机关履行职责所必需的经费，列入财政预算，", "本级人民政府", none, "予以保证", false⟩
theorem rule_eea4adf1c38c_5 (e : Evidence) :
    review check_eea4adf1c38c_5 e = seen check_eea4adf1c38c_5 ↔
    e.scope check_eea4adf1c38c_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_eea4adf1c38c_5.principal = .yes ∧ e.competent check_eea4adf1c38c_5.principal check_eea4adf1c38c_5.act = .yes ∧
    partnerStatus check_eea4adf1c38c_5 e = .yes ∧ e.recorded check_eea4adf1c38c_5.act = .yes :=
  seen_iff check_eea4adf1c38c_5 e
example : tests check_eea4adf1c38c_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第十五条（节选）　改变全国重点文物保护单位的管理体制，由省人民政府报国务院批准。
办理事项与权限核对
-/
def check_62f449e0197c_15 : Rule :=
  ⟨"改变全国重点文物保护单位的管理体制，", "省人民政府", none, "报国务院批准", false⟩
theorem rule_62f449e0197c_15 (e : Evidence) :
    review check_62f449e0197c_15 e = seen check_62f449e0197c_15 ↔
    e.scope check_62f449e0197c_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_62f449e0197c_15.principal = .yes ∧ e.competent check_62f449e0197c_15.principal check_62f449e0197c_15.act = .yes ∧
    partnerStatus check_62f449e0197c_15 e = .yes ∧ e.recorded check_62f449e0197c_15.act = .yes :=
  seen_iff check_62f449e0197c_15 e
example : tests check_62f449e0197c_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第三十三条（节选）　保护区内的建设项目，其建设工程选址意见书、建设用地规划许可证和建设工程规划许可证，经市人民政府审核同意后，由省人民政府自然资源主管部门按照规划要求核发。
办理事项与权限核对
-/
def check_74947b0dd3d5_33 : Rule :=
  ⟨"保护区内的建设项目，其建设工程选址意见书、建设用地规划许可证和建设工程规划许可证，经市人民政府审核同意后，", "省人民政府自然资源主管部门", none, "按照规划要求核发", false⟩
theorem rule_74947b0dd3d5_33 (e : Evidence) :
    review check_74947b0dd3d5_33 e = seen check_74947b0dd3d5_33 ↔
    e.scope check_74947b0dd3d5_33.context = .yes ∧ e.linked = .yes ∧
    e.actor check_74947b0dd3d5_33.principal = .yes ∧ e.competent check_74947b0dd3d5_33.principal check_74947b0dd3d5_33.act = .yes ∧
    partnerStatus check_74947b0dd3d5_33 e = .yes ∧ e.recorded check_74947b0dd3d5_33.act = .yes :=
  seen_iff check_74947b0dd3d5_33 e
example : tests check_74947b0dd3d5_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第二十一条（节选）　本省划定的蓄滞洪区运用补偿办法由省人民政府制定。
办理事项与权限核对
-/
def check_d5d34d1941fb_21 : Rule :=
  ⟨"本省划定的蓄滞洪区运用补偿办法", "省人民政府", none, "制定", false⟩
theorem rule_d5d34d1941fb_21 (e : Evidence) :
    review check_d5d34d1941fb_21 e = seen check_d5d34d1941fb_21 ↔
    e.scope check_d5d34d1941fb_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d5d34d1941fb_21.principal = .yes ∧ e.competent check_d5d34d1941fb_21.principal check_d5d34d1941fb_21.act = .yes ∧
    partnerStatus check_d5d34d1941fb_21 e = .yes ∧ e.recorded check_d5d34d1941fb_21.act = .yes :=
  seen_iff check_d5d34d1941fb_21 e
example : tests check_d5d34d1941fb_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第十六条（节选）　公共信用信息通过公示公开、政务共享和授权查询等方式披露，具体披露方式由公共信用信息提供单位予以明确。
办理事项与权限核对
-/
def check_891491d45673_16 : Rule :=
  ⟨"公共信用信息通过公示公开、政务共享和授权查询等方式披露，具体披露方式", "公共信用信息提供单位", none, "予以明确", false⟩
theorem rule_891491d45673_16 (e : Evidence) :
    review check_891491d45673_16 e = seen check_891491d45673_16 ↔
    e.scope check_891491d45673_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_891491d45673_16.principal = .yes ∧ e.competent check_891491d45673_16.principal check_891491d45673_16.act = .yes ∧
    partnerStatus check_891491d45673_16 e = .yes ∧ e.recorded check_891491d45673_16.act = .yes :=
  seen_iff check_891491d45673_16 e
example : tests check_891491d45673_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第十条（节选）　事迹比较突出的，由县级人民政府给予二千元以上的奖金。
办理事项与权限核对
-/
def check_8e02ce192b2c_10 : Rule :=
  ⟨"事迹比较突出的，", "县级人民政府", none, "给予二千元以上的奖金", false⟩
theorem rule_8e02ce192b2c_10 (e : Evidence) :
    review check_8e02ce192b2c_10 e = seen check_8e02ce192b2c_10 ↔
    e.scope check_8e02ce192b2c_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8e02ce192b2c_10.principal = .yes ∧ e.competent check_8e02ce192b2c_10.principal check_8e02ce192b2c_10.act = .yes ∧
    partnerStatus check_8e02ce192b2c_10 e = .yes ∧ e.recorded check_8e02ce192b2c_10.act = .yes :=
  seen_iff check_8e02ce192b2c_10 e
example : tests check_8e02ce192b2c_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第四条（节选）　自创区协调机构日常工作由省人民政府确定的机构负责。
办理事项与权限核对
-/
def check_92f6502760a3_4 : Rule :=
  ⟨"自创区协调机构日常工作", "省人民政府", none, "确定的机构负责", false⟩
theorem rule_92f6502760a3_4 (e : Evidence) :
    review check_92f6502760a3_4 e = seen check_92f6502760a3_4 ↔
    e.scope check_92f6502760a3_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_92f6502760a3_4.principal = .yes ∧ e.competent check_92f6502760a3_4.principal check_92f6502760a3_4.act = .yes ∧
    partnerStatus check_92f6502760a3_4 e = .yes ∧ e.recorded check_92f6502760a3_4.act = .yes :=
  seen_iff check_92f6502760a3_4 e
example : tests check_92f6502760a3_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
