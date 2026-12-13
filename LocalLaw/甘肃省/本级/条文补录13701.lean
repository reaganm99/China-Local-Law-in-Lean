import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第六十四条（节选）　适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本条例规定送适龄儿童、少年入学接受义务教育的，由当地乡（镇）人民政府或者县（市、区）人民政府教育行政部门给予批评教育，责令限期改正；必要时督促其接受家庭教育指导。
责令事项及前提核对
-/
def check_94d3dd12bdde_64 : Rule :=
  ⟨"适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本条例规定送适龄儿童、少年入学接受义务教育的", "由当地乡（镇）人民政府或者县（市、区）人民政府教育行政部门给予批评教育，责令限期改正", .rectify⟩
theorem rule_94d3dd12bdde_64 (e : Evidence) :
    inspectCase check_94d3dd12bdde_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94d3dd12bdde_64.situation = .yes ∧ e.responseScope check_94d3dd12bdde_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94d3dd12bdde_64.branch e = .yes ∧
    e.record check_94d3dd12bdde_64.branch check_94d3dd12bdde_64.response = .yes :=
  documented_iff check_94d3dd12bdde_64 e
example : tests check_94d3dd12bdde_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第三十七条（节选）　经营者违反本条例第十条规定的，依照《中华人民共和国价格法》和国务院《价格违法行为行政处罚规定》的规定予以处罚。
处理依据转引核对
-/
def check_1773282985a8_37 : Rule :=
  ⟨"经营者违反本条例第十条规定的", "依照《中华人民共和国价格法》和国务院《价格违法行为行政处罚规定》的规定予以处罚", .refer⟩
theorem rule_1773282985a8_37 (e : Evidence) :
    inspectCase check_1773282985a8_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1773282985a8_37.situation = .yes ∧ e.responseScope check_1773282985a8_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1773282985a8_37.branch e = .yes ∧
    e.record check_1773282985a8_37.branch check_1773282985a8_37.response = .yes :=
  documented_iff check_1773282985a8_37 e
example : tests check_1773282985a8_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第三十九条（节选）　经营者因价格违法行为致使消费者或者其他经营者多付价款的，责令限期退还；难以查找多付价款的消费者或者其他经营者的，责令公告查找；拒不退还或者期限界满没有退还的，由市场监督管理部门予以没收，消费者或者其他经营者要求退还的，由经营者依法承担民事责任。
责令事项及前提核对
-/
def check_1773282985a8_39 : Rule :=
  ⟨"经营者因价格违法行为致使消费者或者其他经营者多付价款的", "责令限期退还", .rectify⟩
theorem rule_1773282985a8_39 (e : Evidence) :
    inspectCase check_1773282985a8_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1773282985a8_39.situation = .yes ∧ e.responseScope check_1773282985a8_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1773282985a8_39.branch e = .yes ∧
    e.record check_1773282985a8_39.branch check_1773282985a8_39.response = .yes :=
  documented_iff check_1773282985a8_39 e
example : tests check_1773282985a8_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第四十一条（节选）　行政事业性收费单位违反本条例第二十二条、第二十五条规定的，依照国家有关规定予以处罚。
处理依据转引核对
-/
def check_1773282985a8_41 : Rule :=
  ⟨"行政事业性收费单位违反本条例第二十二条、第二十五条规定的", "依照国家有关规定予以处罚", .refer⟩
theorem rule_1773282985a8_41 (e : Evidence) :
    inspectCase check_1773282985a8_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1773282985a8_41.situation = .yes ∧ e.responseScope check_1773282985a8_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1773282985a8_41.branch e = .yes ∧
    e.record check_1773282985a8_41.branch check_1773282985a8_41.response = .yes :=
  documented_iff check_1773282985a8_41 e
example : tests check_1773282985a8_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第五十五条（节选）　违反本条例的行为，依照法律、行政法规的规定予以处罚。
处理依据转引核对
-/
def check_b04f1925291a_55 : Rule :=
  ⟨"违反本条例的行为", "依照法律、行政法规的规定予以处罚", .refer⟩
theorem rule_b04f1925291a_55 (e : Evidence) :
    inspectCase check_b04f1925291a_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b04f1925291a_55.situation = .yes ∧ e.responseScope check_b04f1925291a_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b04f1925291a_55.branch e = .yes ∧
    e.record check_b04f1925291a_55.branch check_b04f1925291a_55.response = .yes :=
  documented_iff check_b04f1925291a_55 e
example : tests check_b04f1925291a_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第三十四条（节选）　违反本条例规定，在公路路面、公路用地范围内、桥梁和涵洞两侧，铁路线路安全保护区倾倒、抛撒、堆放垃圾，造成损坏、污染，影响公路畅通和线路安全的，依照《中华人民共和国公路法》和国务院《铁路安全管理条例》等法律、行政法规的规定予以处罚。
处理依据转引核对
-/
def check_fb350007d8fa_34 : Rule :=
  ⟨"违反本条例规定，在公路路面、公路用地范围内、桥梁和涵洞两侧，铁路线路安全保护区倾倒、抛撒、堆放垃圾，造成损坏、污染，影响公路畅通和线路安全的", "依照《中华人民共和国公路法》和国务院《铁路安全管理条例》等法律、行政法规的规定予以处罚", .refer⟩
theorem rule_fb350007d8fa_34 (e : Evidence) :
    inspectCase check_fb350007d8fa_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fb350007d8fa_34.situation = .yes ∧ e.responseScope check_fb350007d8fa_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fb350007d8fa_34.branch e = .yes ∧
    e.record check_fb350007d8fa_34.branch check_fb350007d8fa_34.response = .yes :=
  documented_iff check_fb350007d8fa_34 e
example : tests check_fb350007d8fa_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第三十五条（节选）　违反本条例规定的行为，依照法律、法规的规定，予以处罚。
处理依据转引核对
-/
def check_2af2d57af4c8_35 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定，予以处罚", .refer⟩
theorem rule_2af2d57af4c8_35 (e : Evidence) :
    inspectCase check_2af2d57af4c8_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2af2d57af4c8_35.situation = .yes ∧ e.responseScope check_2af2d57af4c8_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2af2d57af4c8_35.branch e = .yes ∧
    e.record check_2af2d57af4c8_35.branch check_2af2d57af4c8_35.response = .yes :=
  documented_iff check_2af2d57af4c8_35 e
example : tests check_2af2d57af4c8_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第二十六条（节选）　违反本条例规定，单位和个人在公务接待、会议、培训、出差活动中造成餐饮浪费的，由有关部门按照国家有关规定追究直接负责的主管人员和其他直接责任人员的责任。
追责前提及认定核对
-/
def check_6576b4bf35c6_26 : Rule :=
  ⟨"违反本条例规定，单位和个人在公务接待、会议、培训、出差活动中造成餐饮浪费的", "由有关部门按照国家有关规定追究直接负责的主管人员和其他直接责任人员的责任", .liability⟩
theorem rule_6576b4bf35c6_26 (e : Evidence) :
    inspectCase check_6576b4bf35c6_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6576b4bf35c6_26.situation = .yes ∧ e.responseScope check_6576b4bf35c6_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6576b4bf35c6_26.branch e = .yes ∧
    e.record check_6576b4bf35c6_26.branch check_6576b4bf35c6_26.response = .yes :=
  documented_iff check_6576b4bf35c6_26 e
example : tests check_6576b4bf35c6_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第二十七条（节选）　违反本条例第十五条第（四）项、第（五）项规定的，由工商行政管理部门没收违法所得、没收物资，处以物资等值百分之二十以下罚款。
处罚条件及认定核对
-/
def check_997b5354c23e_27 : Rule :=
  ⟨"违反本条例第十五条第（四）项、第（五）项规定的", "由工商行政管理部门没收违法所得、没收物资，处以物资等值百分之二十以下罚款", .impose⟩
theorem rule_997b5354c23e_27 (e : Evidence) :
    inspectCase check_997b5354c23e_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_997b5354c23e_27.situation = .yes ∧ e.responseScope check_997b5354c23e_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_997b5354c23e_27.branch e = .yes ∧
    e.record check_997b5354c23e_27.branch check_997b5354c23e_27.response = .yes :=
  documented_iff check_997b5354c23e_27 e
example : tests check_997b5354c23e_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第二十三条（节选）　违反本规定的行为，依照法律、行政法规的规定予以处罚。
处理依据转引核对
-/
def check_cf53ef22d39b_23 : Rule :=
  ⟨"违反本规定的行为", "依照法律、行政法规的规定予以处罚", .refer⟩
theorem rule_cf53ef22d39b_23 (e : Evidence) :
    inspectCase check_cf53ef22d39b_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf53ef22d39b_23.situation = .yes ∧ e.responseScope check_cf53ef22d39b_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf53ef22d39b_23.branch e = .yes ∧
    e.record check_cf53ef22d39b_23.branch check_cf53ef22d39b_23.response = .yes :=
  documented_iff check_cf53ef22d39b_23 e
example : tests check_cf53ef22d39b_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第十六条（节选）　违反本条例规定，未使用或者未规范使用国家通用语言文字的，由其所在单位或者语言文字工作部门对直接责任人员给予批评教育，责令限期改正。
责令事项及前提核对
-/
def check_539e7d7ce588_16 : Rule :=
  ⟨"违反本条例规定，未使用或者未规范使用国家通用语言文字的", "由其所在单位或者语言文字工作部门对直接责任人员给予批评教育，责令限期改正", .rectify⟩
theorem rule_539e7d7ce588_16 (e : Evidence) :
    inspectCase check_539e7d7ce588_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_539e7d7ce588_16.situation = .yes ∧ e.responseScope check_539e7d7ce588_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_539e7d7ce588_16.branch e = .yes ∧
    e.record check_539e7d7ce588_16.branch check_539e7d7ce588_16.response = .yes :=
  documented_iff check_539e7d7ce588_16 e
example : tests check_539e7d7ce588_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第三十九条（节选）　违反本条例规定的行为，依照法律、行政法规的规定予以处罚。
处理依据转引核对
-/
def check_572ccde5d809_39 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、行政法规的规定予以处罚", .refer⟩
theorem rule_572ccde5d809_39 (e : Evidence) :
    inspectCase check_572ccde5d809_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_572ccde5d809_39.situation = .yes ∧ e.responseScope check_572ccde5d809_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_572ccde5d809_39.branch e = .yes ∧
    e.record check_572ccde5d809_39.branch check_572ccde5d809_39.response = .yes :=
  documented_iff check_572ccde5d809_39 e
example : tests check_572ccde5d809_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第三十九条（节选）　适龄儿童、少年未经批准，不入学接受当地规定年限的义务教育的，由当地街道办事处或者乡（镇）人民政府对其父母或者其他监护人进行批评教育，并采取有效措施责令其在限期内送子女或者被监护人入学。
责令事项及前提核对
-/
def check_8ea3a0226edc_39 : Rule :=
  ⟨"适龄儿童、少年未经批准，不入学接受当地规定年限的义务教育的", "由当地街道办事处或者乡（镇）人民政府对其父母或者其他监护人进行批评教育，并采取有效措施责令其在限期内送子女或者被监护人入学", .rectify⟩
theorem rule_8ea3a0226edc_39 (e : Evidence) :
    inspectCase check_8ea3a0226edc_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8ea3a0226edc_39.situation = .yes ∧ e.responseScope check_8ea3a0226edc_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8ea3a0226edc_39.branch e = .yes ∧
    e.record check_8ea3a0226edc_39.branch check_8ea3a0226edc_39.response = .yes :=
  documented_iff check_8ea3a0226edc_39 e
example : tests check_8ea3a0226edc_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第四十三条（节选）　对侵占、克扣、挪用义务教育经费的直接责任者，由其所在单位或主管部门给予行政处分，并追回全部款项；情节严重构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_8ea3a0226edc_43 : Rule :=
  ⟨"对侵占、克扣、挪用义务教育经费的直接责任者", "由其所在单位或主管部门给予行政处分，并追回全部款项", .discipline⟩
theorem rule_8ea3a0226edc_43 (e : Evidence) :
    inspectCase check_8ea3a0226edc_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8ea3a0226edc_43.situation = .yes ∧ e.responseScope check_8ea3a0226edc_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8ea3a0226edc_43.branch e = .yes ∧
    e.record check_8ea3a0226edc_43.branch check_8ea3a0226edc_43.response = .yes :=
  documented_iff check_8ea3a0226edc_43 e
example : tests check_8ea3a0226edc_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第二十七条（节选）　国家机关工作人员损害归侨、侨眷权益的，由其所在工作单位或者上级主管机关责令改正或者给予行政处分；情节严重构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_0bada2df6129_27 : Rule :=
  ⟨"国家机关工作人员损害归侨、侨眷权益的", "由其所在工作单位或者上级主管机关责令改正或者给予行政处分", .rectify⟩
theorem rule_0bada2df6129_27 (e : Evidence) :
    inspectCase check_0bada2df6129_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0bada2df6129_27.situation = .yes ∧ e.responseScope check_0bada2df6129_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0bada2df6129_27.branch e = .yes ∧
    e.record check_0bada2df6129_27.branch check_0bada2df6129_27.response = .yes :=
  documented_iff check_0bada2df6129_27 e
example : tests check_0bada2df6129_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘肃省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd
原文节选
第二十三条（节选）　违反本办法规定的行为，依照法律、法规的规定，予以处罚。
处理依据转引核对
-/
def check_81029a0064d7_23 : Rule :=
  ⟨"违反本办法规定的行为", "依照法律、法规的规定，予以处罚", .refer⟩
theorem rule_81029a0064d7_23 (e : Evidence) :
    inspectCase check_81029a0064d7_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81029a0064d7_23.situation = .yes ∧ e.responseScope check_81029a0064d7_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81029a0064d7_23.branch e = .yes ∧
    e.record check_81029a0064d7_23.branch check_81029a0064d7_23.response = .yes :=
  documented_iff check_81029a0064d7_23 e
example : tests check_81029a0064d7_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第五十八条（节选）　违反本办法规定，拒不安装生活用水分户计量水表的，由供水行政主管部门责令其限期安装；逾期仍不安装的，按每户一百元计算处以罚款。
责令事项及前提核对
-/
def check_0c3c655e3f95_58 : Rule :=
  ⟨"违反本办法规定，拒不安装生活用水分户计量水表的", "由供水行政主管部门责令其限期安装", .rectify⟩
theorem rule_0c3c655e3f95_58 (e : Evidence) :
    inspectCase check_0c3c655e3f95_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0c3c655e3f95_58.situation = .yes ∧ e.responseScope check_0c3c655e3f95_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0c3c655e3f95_58.branch e = .yes ∧
    e.record check_0c3c655e3f95_58.branch check_0c3c655e3f95_58.response = .yes :=
  documented_iff check_0c3c655e3f95_58 e
example : tests check_0c3c655e3f95_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第二十二条（节选）　违反集会游行示威法和本办法规定的，依照集会游行示威法相应条款追究法律责任。
处理依据转引核对
-/
def check_2076942d25df_22 : Rule :=
  ⟨"违反集会游行示威法和本办法规定的", "依照集会游行示威法相应条款追究法律责任", .refer⟩
theorem rule_2076942d25df_22 (e : Evidence) :
    inspectCase check_2076942d25df_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2076942d25df_22.situation = .yes ∧ e.responseScope check_2076942d25df_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2076942d25df_22.branch e = .yes ∧
    e.record check_2076942d25df_22.branch check_2076942d25df_22.response = .yes :=
  documented_iff check_2076942d25df_22 e
example : tests check_2076942d25df_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第四十七条（节选）　违反本办法规定的行为，依照法律、法规的规定，予以处罚。
处理依据转引核对
-/
def check_844369fb9bf6_47 : Rule :=
  ⟨"违反本办法规定的行为", "依照法律、法规的规定，予以处罚", .refer⟩
theorem rule_844369fb9bf6_47 (e : Evidence) :
    inspectCase check_844369fb9bf6_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_844369fb9bf6_47.situation = .yes ∧ e.responseScope check_844369fb9bf6_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_844369fb9bf6_47.branch e = .yes ∧
    e.record check_844369fb9bf6_47.branch check_844369fb9bf6_47.response = .yes :=
  documented_iff check_844369fb9bf6_47 e
example : tests check_844369fb9bf6_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第三十九条（节选）　市场监督管理部门对在履行广告监测职责中发现的违法广告行为或者对经投诉、举报的违法广告行为，不依法予以查处的，对负有责任的主管人员和直接责任人员，依法给予处分。
处分对象及认定核对
-/
def check_78669e779933_39 : Rule :=
  ⟨"市场监督管理部门对在履行广告监测职责中发现的违法广告行为或者对经投诉、举报的违法广告行为，不依法予以查处的", "对负有责任的主管人员和直接责任人员，依法给予处分", .discipline⟩
theorem rule_78669e779933_39 (e : Evidence) :
    inspectCase check_78669e779933_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_78669e779933_39.situation = .yes ∧ e.responseScope check_78669e779933_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_78669e779933_39.branch e = .yes ∧
    e.record check_78669e779933_39.branch check_78669e779933_39.response = .yes :=
  documented_iff check_78669e779933_39 e
example : tests check_78669e779933_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第三十六条（节选）　违反本条例规定的行为，依照法律、法规的规定，予以处罚。
处理依据转引核对
-/
def check_a2f21c192f35_36 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定，予以处罚", .refer⟩
theorem rule_a2f21c192f35_36 (e : Evidence) :
    inspectCase check_a2f21c192f35_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2f21c192f35_36.situation = .yes ∧ e.responseScope check_a2f21c192f35_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2f21c192f35_36.branch e = .yes ∧
    e.record check_a2f21c192f35_36.branch check_a2f21c192f35_36.response = .yes :=
  documented_iff check_a2f21c192f35_36 e
example : tests check_a2f21c192f35_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第六十一条（节选）　违反本条例规定的行为，依照法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_178da1c14f8d_61 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定予以处罚", .refer⟩
theorem rule_178da1c14f8d_61 (e : Evidence) :
    inspectCase check_178da1c14f8d_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_178da1c14f8d_61.situation = .yes ∧ e.responseScope check_178da1c14f8d_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_178da1c14f8d_61.branch e = .yes ∧
    e.record check_178da1c14f8d_61.branch check_178da1c14f8d_61.response = .yes :=
  documented_iff check_178da1c14f8d_61 e
example : tests check_178da1c14f8d_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第三十五条（节选）　违反本条例规定的行为，依照法律、行政法规的规定，予以处罚。
处理依据转引核对
-/
def check_a7cee6142817_35 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、行政法规的规定，予以处罚", .refer⟩
theorem rule_a7cee6142817_35 (e : Evidence) :
    inspectCase check_a7cee6142817_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a7cee6142817_35.situation = .yes ∧ e.responseScope check_a7cee6142817_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a7cee6142817_35.branch e = .yes ∧
    e.record check_a7cee6142817_35.branch check_a7cee6142817_35.response = .yes :=
  documented_iff check_a7cee6142817_35 e
example : tests check_a7cee6142817_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第六十七条（节选）　违反本条例第三十九条规定的行为，依照《中华人民共和国旅游法》的处罚规定执行。
处理依据转引核对
-/
def check_00a1e21648f1_67 : Rule :=
  ⟨"违反本条例第三十九条规定的行为", "依照《中华人民共和国旅游法》的处罚规定执行", .refer⟩
theorem rule_00a1e21648f1_67 (e : Evidence) :
    inspectCase check_00a1e21648f1_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00a1e21648f1_67.situation = .yes ∧ e.responseScope check_00a1e21648f1_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00a1e21648f1_67.branch e = .yes ∧
    e.record check_00a1e21648f1_67.branch check_00a1e21648f1_67.response = .yes :=
  documented_iff check_00a1e21648f1_67 e
example : tests check_00a1e21648f1_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第四十七条（节选）　违反本办法规定的行为，依照法律、法规的规定，予以处罚。
处理依据转引核对
-/
def check_6171613955d9_47 : Rule :=
  ⟨"违反本办法规定的行为", "依照法律、法规的规定，予以处罚", .refer⟩
theorem rule_6171613955d9_47 (e : Evidence) :
    inspectCase check_6171613955d9_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6171613955d9_47.situation = .yes ∧ e.responseScope check_6171613955d9_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6171613955d9_47.branch e = .yes ∧
    e.record check_6171613955d9_47.branch check_6171613955d9_47.response = .yes :=
  documented_iff check_6171613955d9_47 e
example : tests check_6171613955d9_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第六十二条（节选）　法律、行政法规对侵害消费者合法权益的行为，已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_f0d85173c229_62 : Rule :=
  ⟨"法律、行政法规对侵害消费者合法权益的行为，已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_f0d85173c229_62 (e : Evidence) :
    inspectCase check_f0d85173c229_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0d85173c229_62.situation = .yes ∧ e.responseScope check_f0d85173c229_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0d85173c229_62.branch e = .yes ∧
    e.record check_f0d85173c229_62.branch check_f0d85173c229_62.response = .yes :=
  documented_iff check_f0d85173c229_62 e
example : tests check_f0d85173c229_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第四十四条（节选）　违反本条例规定的行为，依照法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_85c5596222b0_44 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定予以处罚", .refer⟩
theorem rule_85c5596222b0_44 (e : Evidence) :
    inspectCase check_85c5596222b0_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_85c5596222b0_44.situation = .yes ∧ e.responseScope check_85c5596222b0_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_85c5596222b0_44.branch e = .yes ∧
    e.record check_85c5596222b0_44.branch check_85c5596222b0_44.response = .yes :=
  documented_iff check_85c5596222b0_44 e
example : tests check_85c5596222b0_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第五十二条（节选）　违反本条例规定的行为，依照法律法规的规定，予以处罚。
处理依据转引核对
-/
def check_564b468649c5_52 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律法规的规定，予以处罚", .refer⟩
theorem rule_564b468649c5_52 (e : Evidence) :
    inspectCase check_564b468649c5_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_564b468649c5_52.situation = .yes ∧ e.responseScope check_564b468649c5_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_564b468649c5_52.branch e = .yes ∧
    e.record check_564b468649c5_52.branch check_564b468649c5_52.response = .yes :=
  documented_iff check_564b468649c5_52 e
example : tests check_564b468649c5_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第三十七条（节选）　违反本条例第二十一条、第三十一条之规定，有未经批准擅自取用地下水、旧井更新后未封井或者回填、对计量数据进行篡改或者擅自停止使用水计量设施等行为的，依照《中华人民共和国生态环境法典》、《中华人民共和国水法》和国务院《地下水管理条例》、《取水许可和水资源费征收管理条例》等法律、行政法规的规定处罚。
处理依据转引核对
-/
def check_ae6cbba6408a_37 : Rule :=
  ⟨"违反本条例第二十一条、第三十一条之规定，有未经批准擅自取用地下水、旧井更新后未封井或者回填、对计量数据进行篡改或者擅自停止使用水计量设施等行为的", "依照《中华人民共和国生态环境法典》、《中华人民共和国水法》和国务院《地下水管理条例》、《取水许可和水资源费征收管理条例》等法律、行政法规的规定处罚", .refer⟩
theorem rule_ae6cbba6408a_37 (e : Evidence) :
    inspectCase check_ae6cbba6408a_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ae6cbba6408a_37.situation = .yes ∧ e.responseScope check_ae6cbba6408a_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ae6cbba6408a_37.branch e = .yes ∧
    e.record check_ae6cbba6408a_37.branch check_ae6cbba6408a_37.response = .yes :=
  documented_iff check_ae6cbba6408a_37 e
example : tests check_ae6cbba6408a_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第二十一条（节选）　违反本规定的其他行为，由有关部门按照有关法律法规规定处罚。
处罚条件及认定核对
-/
def check_53e39423bf9b_21 : Rule :=
  ⟨"违反本规定的其他行为", "由有关部门按照有关法律法规规定处罚", .impose⟩
theorem rule_53e39423bf9b_21 (e : Evidence) :
    inspectCase check_53e39423bf9b_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_53e39423bf9b_21.situation = .yes ∧ e.responseScope check_53e39423bf9b_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_53e39423bf9b_21.branch e = .yes ∧
    e.record check_53e39423bf9b_21.branch check_53e39423bf9b_21.response = .yes :=
  documented_iff check_53e39423bf9b_21 e
example : tests check_53e39423bf9b_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第六十三条（节选）　违反本条例规定的行为，依照法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_f2dfcc3c08bb_63 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定予以处罚", .refer⟩
theorem rule_f2dfcc3c08bb_63 (e : Evidence) :
    inspectCase check_f2dfcc3c08bb_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f2dfcc3c08bb_63.situation = .yes ∧ e.responseScope check_f2dfcc3c08bb_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f2dfcc3c08bb_63.branch e = .yes ∧
    e.record check_f2dfcc3c08bb_63.branch check_f2dfcc3c08bb_63.response = .yes :=
  documented_iff check_f2dfcc3c08bb_63 e
example : tests check_f2dfcc3c08bb_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第二十九条（节选）　违反本条例规定的行为，依照《中华人民共和国精神卫生法》予以处罚。
处理依据转引核对
-/
def check_306315bf40c7_29 : Rule :=
  ⟨"违反本条例规定的行为", "依照《中华人民共和国精神卫生法》予以处罚", .refer⟩
theorem rule_306315bf40c7_29 (e : Evidence) :
    inspectCase check_306315bf40c7_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_306315bf40c7_29.situation = .yes ∧ e.responseScope check_306315bf40c7_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_306315bf40c7_29.branch e = .yes ∧
    e.record check_306315bf40c7_29.branch check_306315bf40c7_29.response = .yes :=
  documented_iff check_306315bf40c7_29 e
example : tests check_306315bf40c7_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第四十条（节选）　违反国家有关规定对外提供尚未公布的统计资料或者利用尚未公布的统计资料谋取不正当利益的，由任免机关或者监察机关依法给予处分，并由县级以上人民政府统计机构予以通报；对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分。
处分对象及认定核对
-/
def check_2072d20e77dd_40 : Rule :=
  ⟨"违反国家有关规定对外提供尚未公布的统计资料或者利用尚未公布的统计资料谋取不正当利益的", "由任免机关或者监察机关依法给予处分，并由县级以上人民政府统计机构予以通报", .discipline⟩
theorem rule_2072d20e77dd_40 (e : Evidence) :
    inspectCase check_2072d20e77dd_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2072d20e77dd_40.situation = .yes ∧ e.responseScope check_2072d20e77dd_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2072d20e77dd_40.branch e = .yes ∧
    e.record check_2072d20e77dd_40.branch check_2072d20e77dd_40.response = .yes :=
  documented_iff check_2072d20e77dd_40 e
example : tests check_2072d20e77dd_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第三十二条（节选）　未经批准擅自举办职业学校、职业培训机构的，由教育行政部门或者人力资源和社会保障行政部门依法取缔，责令限期退还学生所缴费用；有违法所得的，没收违法所得。
责令事项及前提核对
-/
def check_19d7ba6ff740_32 : Rule :=
  ⟨"未经批准擅自举办职业学校、职业培训机构的", "由教育行政部门或者人力资源和社会保障行政部门依法取缔，责令限期退还学生所缴费用", .rectify⟩
theorem rule_19d7ba6ff740_32 (e : Evidence) :
    inspectCase check_19d7ba6ff740_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_19d7ba6ff740_32.situation = .yes ∧ e.responseScope check_19d7ba6ff740_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_19d7ba6ff740_32.branch e = .yes ∧
    e.record check_19d7ba6ff740_32.branch check_19d7ba6ff740_32.response = .yes :=
  documented_iff check_19d7ba6ff740_32 e
example : tests check_19d7ba6ff740_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百一十八条（节选）　其他客车载人超过核定人数百分之二十或者违反规定载货的，对驾驶人处二百元罚款。
处罚条件及认定核对
-/
def check_00d78b626194_118 : Rule :=
  ⟨"其他客车载人超过核定人数百分之二十或者违反规定载货的", "对驾驶人处二百元罚款", .impose⟩
theorem rule_00d78b626194_118 (e : Evidence) :
    inspectCase check_00d78b626194_118 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00d78b626194_118.situation = .yes ∧ e.responseScope check_00d78b626194_118.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00d78b626194_118.branch e = .yes ∧
    e.record check_00d78b626194_118.branch check_00d78b626194_118.response = .yes :=
  documented_iff check_00d78b626194_118 e
example : tests check_00d78b626194_118 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第六十一条（节选）　县级以上人民政府及有关部门违反有关法律法规规定编制、报送预算草案、预算调整方案、决算草案和部门预算、决算以及进行预算调整的，责令改正，对负有直接责任的主管人员和其他直接责任人员依法追究行政责任。
责令事项及前提核对
-/
def check_82d8b8c1f167_61 : Rule :=
  ⟨"县级以上人民政府及有关部门违反有关法律法规规定编制、报送预算草案、预算调整方案、决算草案和部门预算、决算以及进行预算调整的", "责令改正，对负有直接责任的主管人员和其他直接责任人员依法追究行政责任", .rectify⟩
theorem rule_82d8b8c1f167_61 (e : Evidence) :
    inspectCase check_82d8b8c1f167_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_82d8b8c1f167_61.situation = .yes ∧ e.responseScope check_82d8b8c1f167_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_82d8b8c1f167_61.branch e = .yes ∧
    e.record check_82d8b8c1f167_61.branch check_82d8b8c1f167_61.response = .yes :=
  documented_iff check_82d8b8c1f167_61 e
example : tests check_82d8b8c1f167_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第五十一条（节选）　食品小作坊、小经营店和小摊点违反本条例第十四条、第十五条规定的，按照国家相关法律和行政法规规定予以处罚。
处理依据转引核对
-/
def check_7331dedaea1a_51 : Rule :=
  ⟨"食品小作坊、小经营店和小摊点违反本条例第十四条、第十五条规定的", "按照国家相关法律和行政法规规定予以处罚", .refer⟩
theorem rule_7331dedaea1a_51 (e : Evidence) :
    inspectCase check_7331dedaea1a_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7331dedaea1a_51.situation = .yes ∧ e.responseScope check_7331dedaea1a_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7331dedaea1a_51.branch e = .yes ∧
    e.record check_7331dedaea1a_51.branch check_7331dedaea1a_51.response = .yes :=
  documented_iff check_7331dedaea1a_51 e
example : tests check_7331dedaea1a_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第二十五条（节选）　违反本条例第十六条、第十七条、第十八条规定的，按照有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_1e1f4e18ed9e_25 : Rule :=
  ⟨"违反本条例第十六条、第十七条、第十八条规定的", "按照有关法律、法规的规定处罚", .refer⟩
theorem rule_1e1f4e18ed9e_25 (e : Evidence) :
    inspectCase check_1e1f4e18ed9e_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1e1f4e18ed9e_25.situation = .yes ∧ e.responseScope check_1e1f4e18ed9e_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1e1f4e18ed9e_25.branch e = .yes ∧
    e.record check_1e1f4e18ed9e_25.branch check_1e1f4e18ed9e_25.response = .yes :=
  documented_iff check_1e1f4e18ed9e_25 e
example : tests check_1e1f4e18ed9e_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
