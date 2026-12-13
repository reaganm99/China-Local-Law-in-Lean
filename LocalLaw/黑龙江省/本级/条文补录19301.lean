import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第三十三条（节选）　有违法所得的，并处没收违法所得。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_d5e72f3df432_33 : Rule :=
  ⟨"有违法所得的", "并处没收违法所得", .impose⟩
theorem rule_d5e72f3df432_33 (e : Evidence) :
    inspectCase check_d5e72f3df432_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e72f3df432_33.situation = .yes ∧ e.responseScope check_d5e72f3df432_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e72f3df432_33.branch e = .yes ∧
    e.record check_d5e72f3df432_33.branch check_d5e72f3df432_33.response = .yes :=
  documented_iff check_d5e72f3df432_33 e
example : tests check_d5e72f3df432_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第三十五条（节选）　除本条例第二十一条规定外，建设单位现场搅拌混凝土、砂浆或者使用袋装水泥的，由散装水泥行政主管部门委托其所属的散装水泥管理机构责令改正，并按照现场搅拌混凝土、砂浆的数量，处以混凝土、湿砂浆每立方米一百元罚款，干砂浆每吨一百元罚款，使用袋装水泥每吨三百元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_7511d632e827_35 : Rule :=
  ⟨"除本条例第二十一条规定外，建设单位现场搅拌混凝土、砂浆或者使用袋装水泥的", "由散装水泥行政主管部门委托其所属的散装水泥管理机构责令改正，并按照现场搅拌混凝土、砂浆的数量，处以混凝土、湿砂浆每立方米一百元罚款，干砂浆每吨一百元罚款，使用袋装水泥每吨三百元罚款", .impose⟩
theorem rule_7511d632e827_35 (e : Evidence) :
    inspectCase check_7511d632e827_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7511d632e827_35.situation = .yes ∧ e.responseScope check_7511d632e827_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7511d632e827_35.branch e = .yes ∧
    e.record check_7511d632e827_35.branch check_7511d632e827_35.response = .yes :=
  documented_iff check_7511d632e827_35 e
example : tests check_7511d632e827_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第三十四条（节选）　娱乐场所法定代表人、负责人或者从业人员发现违法或者涉嫌犯罪行为未按照规定向公安机关报告的，给予警告；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_864f6caba34a_34 : Rule :=
  ⟨"娱乐场所法定代表人、负责人或者从业人员发现违法或者涉嫌犯罪行为未按照规定向公安机关报告的", "给予警告", .impose⟩
theorem rule_864f6caba34a_34 (e : Evidence) :
    inspectCase check_864f6caba34a_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_864f6caba34a_34.situation = .yes ∧ e.responseScope check_864f6caba34a_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_864f6caba34a_34.branch e = .yes ∧
    e.record check_864f6caba34a_34.branch check_864f6caba34a_34.response = .yes :=
  documented_iff check_864f6caba34a_34 e
example : tests check_864f6caba34a_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第三十条（节选）　违法所得不足一万元的，处五千元以上二万元以下的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_65200513a5f1_30 : Rule :=
  ⟨"违法所得不足一万元的", "处五千元以上二万元以下的罚款", .impose⟩
theorem rule_65200513a5f1_30 (e : Evidence) :
    inspectCase check_65200513a5f1_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65200513a5f1_30.situation = .yes ∧ e.responseScope check_65200513a5f1_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65200513a5f1_30.branch e = .yes ∧
    e.record check_65200513a5f1_30.branch check_65200513a5f1_30.response = .yes :=
  documented_iff check_65200513a5f1_30 e
example : tests check_65200513a5f1_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第二十五条（节选）　科学技术行政部门、其他行政管理部门、技术市场管理机构及其工作人员在技术市场管理工作中玩忽职守、徇私舞弊、滥用职权，有下列情形之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_67b1e7f64844_25 : Rule :=
  ⟨"科学技术行政部门、其他行政管理部门、技术市场管理机构及其工作人员在技术市场管理工作中玩忽职守、徇私舞弊、滥用职权，有下列情形之一的", "由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予行政处分", .discipline⟩
theorem rule_67b1e7f64844_25 (e : Evidence) :
    inspectCase check_67b1e7f64844_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67b1e7f64844_25.situation = .yes ∧ e.responseScope check_67b1e7f64844_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67b1e7f64844_25.branch e = .yes ∧
    e.record check_67b1e7f64844_25.branch check_67b1e7f64844_25.response = .yes :=
  documented_iff check_67b1e7f64844_25 e
example : tests check_67b1e7f64844_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文节选
第二十四条（节选）　涉嫌犯罪的，依法追究刑事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_99e94f673fd2_24 : Rule :=
  ⟨"涉嫌犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_99e94f673fd2_24 (e : Evidence) :
    inspectCase check_99e94f673fd2_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99e94f673fd2_24.situation = .yes ∧ e.responseScope check_99e94f673fd2_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99e94f673fd2_24.branch e = .yes ∧
    e.record check_99e94f673fd2_24.branch check_99e94f673fd2_24.response = .yes :=
  documented_iff check_99e94f673fd2_24 e
example : tests check_99e94f673fd2_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第五十一条（节选）　情节严重的，吊销勘查许可证。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_0ec45ceee83f_51 : Rule :=
  ⟨"情节严重的", "吊销勘查许可证", .impose⟩
theorem rule_0ec45ceee83f_51 (e : Evidence) :
    inspectCase check_0ec45ceee83f_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ec45ceee83f_51.situation = .yes ∧ e.responseScope check_0ec45ceee83f_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ec45ceee83f_51.branch e = .yes ∧
    e.record check_0ec45ceee83f_51.branch check_0ec45ceee83f_51.response = .yes :=
  documented_iff check_0ec45ceee83f_51 e
example : tests check_0ec45ceee83f_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第五十一条（节选）　有下列行为之一的，县级以上人民代表大会常务委员会、乡级人民代表大会主席团给予通报，并责令限期改正；
本项后果与明列前提下的责令事项及前提核对
-/
def check_8cc466d56f62_51 : Rule :=
  ⟨"有下列行为之一的", "县级以上人民代表大会常务委员会、乡级人民代表大会主席团给予通报，并责令限期改正", .rectify⟩
theorem rule_8cc466d56f62_51 (e : Evidence) :
    inspectCase check_8cc466d56f62_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cc466d56f62_51.situation = .yes ∧ e.responseScope check_8cc466d56f62_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cc466d56f62_51.branch e = .yes ∧
    e.record check_8cc466d56f62_51.branch check_8cc466d56f62_51.response = .yes :=
  documented_iff check_8cc466d56f62_51 e
example : tests check_8cc466d56f62_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
