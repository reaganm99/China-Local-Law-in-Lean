import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第七十四条（节选）　擅自生产、销售未经国家机动车产品主管部门许可生产的机动车型的，或者生产、销售拼装、擅自改装的机动车的，处非法产品价值五倍的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_89eb25c392be_74 : Rule :=
  ⟨"擅自生产、销售未经国家机动车产品主管部门许可生产的机动车型的，或者生产、销售拼装、擅自改装的机动车的", "处非法产品价值五倍的罚款", .impose⟩
theorem rule_89eb25c392be_74 (e : Evidence) :
    inspectCase check_89eb25c392be_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89eb25c392be_74.situation = .yes ∧ e.responseScope check_89eb25c392be_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89eb25c392be_74.branch e = .yes ∧
    e.record check_89eb25c392be_74.branch check_89eb25c392be_74.response = .yes :=
  documented_iff check_89eb25c392be_74 e
example : tests check_89eb25c392be_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第三十三条（节选）　伪造产品产地的，伪造或者冒用他人厂名、厂址的，伪造或者冒用认证标志等质量标志的，责令改正，没收违法生产、销售的产品，并处违法生产、销售产品（包括已售出和未售出的产品）货值金额等值以下的罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_cbb4cd943c9c_33 : Rule :=
  ⟨"伪造产品产地的，伪造或者冒用他人厂名、厂址的，伪造或者冒用认证标志等质量标志的", "责令改正，没收违法生产、销售的产品，并处违法生产、销售产品（包括已售出和未售出的产品）货值金额等值以下的罚款", .impose⟩
theorem rule_cbb4cd943c9c_33 (e : Evidence) :
    inspectCase check_cbb4cd943c9c_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbb4cd943c9c_33.situation = .yes ∧ e.responseScope check_cbb4cd943c9c_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbb4cd943c9c_33.branch e = .yes ∧
    e.record check_cbb4cd943c9c_33.branch check_cbb4cd943c9c_33.response = .yes :=
  documented_iff check_cbb4cd943c9c_33 e
example : tests check_cbb4cd943c9c_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第四十三条（节选）　违反本条例第二十三条、第二十四条规定，无收费许可证或不亮证收费的，不使用法定专用收据收费的，责令改正，没收违法所得，并可处违法所得一倍以下罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_b18bf3acba7a_43 : Rule :=
  ⟨"违反本条例第二十三条、第二十四条规定，无收费许可证或不亮证收费的，不使用法定专用收据收费的", "责令改正，没收违法所得，并可处违法所得一倍以下罚款", .impose⟩
theorem rule_b18bf3acba7a_43 (e : Evidence) :
    inspectCase check_b18bf3acba7a_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b18bf3acba7a_43.situation = .yes ∧ e.responseScope check_b18bf3acba7a_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b18bf3acba7a_43.branch e = .yes ∧
    e.record check_b18bf3acba7a_43.branch check_b18bf3acba7a_43.response = .yes :=
  documented_iff check_b18bf3acba7a_43 e
example : tests check_b18bf3acba7a_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第十七条（节选）　对违反本条例规定，增加企业负担的单位领导人员和直接责任人员，由有权机关给予行政处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_7cfa0f38d60f_17 : Rule :=
  ⟨"对违反本条例规定", "增加企业负担的单位领导人员和直接责任人员，由有权机关给予行政处分", .discipline⟩
theorem rule_7cfa0f38d60f_17 (e : Evidence) :
    inspectCase check_7cfa0f38d60f_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7cfa0f38d60f_17.situation = .yes ∧ e.responseScope check_7cfa0f38d60f_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7cfa0f38d60f_17.branch e = .yes ∧
    e.record check_7cfa0f38d60f_17.branch check_7cfa0f38d60f_17.response = .yes :=
  documented_iff check_7cfa0f38d60f_17 e
example : tests check_7cfa0f38d60f_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第三十四条（节选）　情节严重的，予以行政处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_0b15e21c1158_34 : Rule :=
  ⟨"情节严重的", "予以行政处分", .discipline⟩
theorem rule_0b15e21c1158_34 (e : Evidence) :
    inspectCase check_0b15e21c1158_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b15e21c1158_34.situation = .yes ∧ e.responseScope check_0b15e21c1158_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b15e21c1158_34.branch e = .yes ∧
    e.record check_0b15e21c1158_34.branch check_0b15e21c1158_34.response = .yes :=
  documented_iff check_0b15e21c1158_34 e
example : tests check_0b15e21c1158_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第三十六条（节选）　造成林地破坏或其他实际损失的，责令赔偿损失。
本项后果与明列前提下的赔偿和致损归属核对
-/
def check_0b15e21c1158_36 : Rule :=
  ⟨"造成林地破坏或其他实际损失的", "责令赔偿损失", .compensate⟩
theorem rule_0b15e21c1158_36 (e : Evidence) :
    inspectCase check_0b15e21c1158_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b15e21c1158_36.situation = .yes ∧ e.responseScope check_0b15e21c1158_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b15e21c1158_36.branch e = .yes ∧
    e.record check_0b15e21c1158_36.branch check_0b15e21c1158_36.response = .yes :=
  documented_iff check_0b15e21c1158_36 e
example : tests check_0b15e21c1158_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第四十条（节选）　缴款义务人拒缴非税收入的，执收单位或者法律、法规规定的有关部门应当责令其改正，收缴应当上缴的非税收入，并按照有关法律、法规、规章的规定予以处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_9285a0a8458d_40 : Rule :=
  ⟨"缴款义务人拒缴非税收入的", "执收单位或者法律、法规规定的有关部门应当责令其改正，收缴应当上缴的非税收入，并按照有关法律、法规、规章的规定予以处罚", .impose⟩
theorem rule_9285a0a8458d_40 (e : Evidence) :
    inspectCase check_9285a0a8458d_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9285a0a8458d_40.situation = .yes ∧ e.responseScope check_9285a0a8458d_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9285a0a8458d_40.branch e = .yes ∧
    e.record check_9285a0a8458d_40.branch check_9285a0a8458d_40.response = .yes :=
  documented_iff check_9285a0a8458d_40 e
example : tests check_9285a0a8458d_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
