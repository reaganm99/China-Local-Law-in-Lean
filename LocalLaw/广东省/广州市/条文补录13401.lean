import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第三十七条（节选）　仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构可以与调解协会、商事调解组织等争议解决机构开展合作，建立仲裁前调解机制，促进仲裁案件当事人自愿和解与主动履行，探索实施符合粤港澳大湾区建设、共建“一带一路”需要的仲调衔接机制。
机构身份与可选事项记录
-/
def check_30f6a0731878_37 : Rule :=
  ⟨"仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构", "与调解协会、商事调解组织等争议解决机构开展合作，建立仲裁前调解机制，促进仲裁案件当事人自愿和解与主动履行，探索实施符合粤港澳大湾区建设、共建“一带一路”需要的仲调衔接机制", .permission⟩
theorem rule_30f6a0731878_37 (e : Evidence) :
    review check_30f6a0731878_37 e = finding check_30f6a0731878_37.role true ↔ e.sameCase = true ∧
    e.identity check_30f6a0731878_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_30f6a0731878_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_30f6a0731878_37.office check_30f6a0731878_37.remit = .yes :=
  seen_iff check_30f6a0731878_37 e
example : tests check_30f6a0731878_37 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第三十九条（节选）　市司法行政部门应当依职权规范仲裁行业发展秩序，对仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构违反登记管理规定、违规开展仲裁业务、扰乱仲裁行业发展秩序等行为，报请上级司法行政部门依法处理。
机构身份与应办事项记录
-/
def check_30f6a0731878_39 : Rule :=
  ⟨"市司法行政部门", "依职权规范仲裁行业发展秩序，对仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构违反登记管理规定、违规开展仲裁业务、扰乱仲裁行业发展秩序等行为，报请上级司法行政部门依法处理", .duty⟩
theorem rule_30f6a0731878_39 (e : Evidence) :
    review check_30f6a0731878_39 e = finding check_30f6a0731878_39.role true ↔ e.sameCase = true ∧
    e.identity check_30f6a0731878_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_30f6a0731878_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_30f6a0731878_39.office check_30f6a0731878_39.remit = .yes :=
  seen_iff check_30f6a0731878_39 e
example : tests check_30f6a0731878_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第二十八条（节选）　不动产登记机构应当将地役权登记的相关事项分别记载于需役地和供役地登记簿。
机构身份与应办事项记录
-/
def check_7def60b050f4_28 : Rule :=
  ⟨"不动产登记机构", "将地役权登记的相关事项分别记载于需役地和供役地登记簿", .duty⟩
theorem rule_7def60b050f4_28 (e : Evidence) :
    review check_7def60b050f4_28 e = finding check_7def60b050f4_28.role true ↔ e.sameCase = true ∧
    e.identity check_7def60b050f4_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7def60b050f4_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7def60b050f4_28.office check_7def60b050f4_28.remit = .yes :=
  seen_iff check_7def60b050f4_28 e
example : tests check_7def60b050f4_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市公共场所外语标识管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e65df1c0e84
原文节选
第五条（节选）　公共场所管理者或者经营者负责公共场所外语标识的设置及维护，对外语标识定期检查，并保持外语标识的准确、完整、清晰。
机构身份与职责记录
-/
def check_6b5e15663763_5 : Rule :=
  ⟨"公共场所管理者或者经营者", "公共场所外语标识的设置及维护，对外语标识定期检查，并保持外语标识的准确、完整、清晰", .responsible⟩
theorem rule_6b5e15663763_5 (e : Evidence) :
    review check_6b5e15663763_5 e = finding check_6b5e15663763_5.role true ↔ e.sameCase = true ∧
    e.identity check_6b5e15663763_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b5e15663763_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b5e15663763_5.office check_6b5e15663763_5.remit = .yes :=
  seen_iff check_6b5e15663763_5 e
example : tests check_6b5e15663763_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第六条（节选）　市人民政府设立的南沙新区管理机构负责南沙新区的规划、建设、管理和服务等工作，并组织实施本条例。
机构身份与职责记录
-/
def check_2779f59e98d6_6 : Rule :=
  ⟨"市人民政府设立的南沙新区管理机构", "南沙新区的规划、建设、管理和服务等工作，并组织实施本条例", .responsible⟩
theorem rule_2779f59e98d6_6 (e : Evidence) :
    review check_2779f59e98d6_6 e = finding check_2779f59e98d6_6.role true ↔ e.sameCase = true ∧
    e.identity check_2779f59e98d6_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2779f59e98d6_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2779f59e98d6_6.office check_2779f59e98d6_6.remit = .yes :=
  seen_iff check_2779f59e98d6_6 e
example : tests check_2779f59e98d6_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第五十八条（节选）　市规划和自然资源行政主管部门负责低效用地调查认定，将低效用地纳入国土空间规划“一张图”实施监督信息系统管理。
机构身份与职责记录
-/
def check_394abda6a156_58 : Rule :=
  ⟨"市规划和自然资源行政主管部门", "低效用地调查认定，将低效用地纳入国土空间规划“一张图”实施监督信息系统管理", .responsible⟩
theorem rule_394abda6a156_58 (e : Evidence) :
    review check_394abda6a156_58 e = finding check_394abda6a156_58.role true ↔ e.sameCase = true ∧
    e.identity check_394abda6a156_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_394abda6a156_58.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_394abda6a156_58.office check_394abda6a156_58.remit = .yes :=
  seen_iff check_394abda6a156_58 e
example : tests check_394abda6a156_58 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第四十一条（节选）　无障碍设施所有人、管理人负责维护和管理无障碍设施，确保无障碍设施正常使用。
机构身份与职责记录
-/
def check_44d37c6babfb_41 : Rule :=
  ⟨"无障碍设施所有人、管理人", "维护和管理无障碍设施，确保无障碍设施正常使用", .responsible⟩
theorem rule_44d37c6babfb_41 (e : Evidence) :
    review check_44d37c6babfb_41 e = finding check_44d37c6babfb_41.role true ↔ e.sameCase = true ∧
    e.identity check_44d37c6babfb_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_44d37c6babfb_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_44d37c6babfb_41.office check_44d37c6babfb_41.remit = .yes :=
  seen_iff check_44d37c6babfb_41 e
example : tests check_44d37c6babfb_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市物业小区电动汽车充电设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781
原文节选
第五条（节选）　供电企业负责充电设施配套电网建设改造工作，提供物业小区充电设施用电报装和电力增容等服务，制定公布充电设施报装业务办理指南。
机构身份与职责记录
-/
def check_1fe36ad3fe2d_5 : Rule :=
  ⟨"供电企业", "充电设施配套电网建设改造工作，提供物业小区充电设施用电报装和电力增容等服务，制定公布充电设施报装业务办理指南", .responsible⟩
theorem rule_1fe36ad3fe2d_5 (e : Evidence) :
    review check_1fe36ad3fe2d_5 e = finding check_1fe36ad3fe2d_5.role true ↔ e.sameCase = true ∧
    e.identity check_1fe36ad3fe2d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1fe36ad3fe2d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1fe36ad3fe2d_5.office check_1fe36ad3fe2d_5.remit = .yes :=
  seen_iff check_1fe36ad3fe2d_5 e
example : tests check_1fe36ad3fe2d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第四条（节选）　市、区生态环境保护委员会负责统筹协调本行政区域生态环境保护工作，制定生态环境保护工作的重要政策措施，协调解决生态环境保护工作中的重大问题，督促落实生态环境保护工作责任。
机构身份与职责记录
-/
def check_369481497de3_4 : Rule :=
  ⟨"市、区生态环境保护委员会", "统筹协调本行政区域生态环境保护工作，制定生态环境保护工作的重要政策措施，协调解决生态环境保护工作中的重大问题，督促落实生态环境保护工作责任", .responsible⟩
theorem rule_369481497de3_4 (e : Evidence) :
    review check_369481497de3_4 e = finding check_369481497de3_4.role true ↔ e.sameCase = true ∧
    e.identity check_369481497de3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_369481497de3_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_369481497de3_4.office check_369481497de3_4.remit = .yes :=
  seen_iff check_369481497de3_4 e
example : tests check_369481497de3_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第二十条（节选）　镇人民政府、街道办事处可以通过招募志愿者或者向第三方购买服务等方式，在居住区设立生活垃圾分类指导员，普及生活垃圾分类知识，指导、督促居民开展生活垃圾分类投放。
机构身份与可选事项记录
-/
def check_b0306e9adc9d_20 : Rule :=
  ⟨"镇人民政府、街道办事处", "通过招募志愿者或者向第三方购买服务等方式，在居住区设立生活垃圾分类指导员，普及生活垃圾分类知识，指导、督促居民开展生活垃圾分类投放", .permission⟩
theorem rule_b0306e9adc9d_20 (e : Evidence) :
    review check_b0306e9adc9d_20 e = finding check_b0306e9adc9d_20.role true ↔ e.sameCase = true ∧
    e.identity check_b0306e9adc9d_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b0306e9adc9d_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b0306e9adc9d_20.office check_b0306e9adc9d_20.remit = .yes :=
  seen_iff check_b0306e9adc9d_20 e
example : tests check_b0306e9adc9d_20 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第十三条（节选）　（二）自来水、电力、燃气、电信、有线电视、电梯等生产经营企业不得为没有建设工程规划许可证、乡村建设规划许可证或者建设工程规划条件核实未通过的建设工程项目提供临时性或者永久性服务。
机构身份与禁止事项记录
-/
def check_a4f4e0273283_13 : Rule :=
  ⟨"（二）自来水、电力、燃气、电信、有线电视、电梯等生产经营企业", "为没有建设工程规划许可证、乡村建设规划许可证或者建设工程规划条件核实未通过的建设工程项目提供临时性或者永久性服务", .prohibition⟩
theorem rule_a4f4e0273283_13 (e : Evidence) :
    review check_a4f4e0273283_13 e = finding check_a4f4e0273283_13.role true ↔ e.sameCase = true ∧
    e.identity check_a4f4e0273283_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a4f4e0273283_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a4f4e0273283_13.office check_a4f4e0273283_13.remit = .yes :=
  seen_iff check_a4f4e0273283_13 e
example : tests check_a4f4e0273283_13 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
