import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第七条（节选）　地（市）公安机关根据社会治安状况和经济发展水平，统一调配本行政区域内核定的辅警用人额度。
分句明示机构与承办事项
-/
def check_07d966e92372_7 : Rule :=
  ⟨"地（市）公安机关", "根据社会治安状况和经济发展水平，统一调配本行政区域内核定的辅警用人额度", .responsible⟩
theorem rule_07d966e92372_7 (e : Evidence) :
    review check_07d966e92372_7 e = finding check_07d966e92372_7.role true ↔ e.sameCase = true ∧
    e.identity check_07d966e92372_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07d966e92372_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07d966e92372_7.office check_07d966e92372_7.remit = .yes :=
  seen_iff check_07d966e92372_7 e
example : tests check_07d966e92372_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第三十三条（节选）　交通主管部门根据鉴定结果，依照有关法律、法规追究相关单位和责任人的责任。
分句明示机构与承办事项
-/
def check_e82a8b2dd0b1_33 : Rule :=
  ⟨"交通主管部门", "根据鉴定结果，依照有关法律、法规追究相关单位和责任人的责任", .responsible⟩
theorem rule_e82a8b2dd0b1_33 (e : Evidence) :
    review check_e82a8b2dd0b1_33 e = finding check_e82a8b2dd0b1_33.role true ↔ e.sameCase = true ∧
    e.identity check_e82a8b2dd0b1_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e82a8b2dd0b1_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e82a8b2dd0b1_33.office check_e82a8b2dd0b1_33.remit = .yes :=
  seen_iff check_e82a8b2dd0b1_33 e
example : tests check_e82a8b2dd0b1_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第五条（节选）　村民委员会协助乡、民族乡、镇的人民政府开展工作。
分句明示机构与承办事项
-/
def check_d25459ebc595_5 : Rule :=
  ⟨"村民委员会", "协助乡、民族乡、镇的人民政府开展工作", .responsible⟩
theorem rule_d25459ebc595_5 (e : Evidence) :
    review check_d25459ebc595_5 e = finding check_d25459ebc595_5.role true ↔ e.sameCase = true ∧
    e.identity check_d25459ebc595_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d25459ebc595_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d25459ebc595_5.office check_d25459ebc595_5.remit = .yes :=
  seen_iff check_d25459ebc595_5 e
example : tests check_d25459ebc595_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第四条（节选）　医疗、保健机构依法为公民提供婚前和孕产期的保健服务，为产妇提供科学育儿、合理营养和母乳喂养的指导，为新生儿和婴儿提供医疗保健服务。
分句明示机构与承办事项
-/
def check_2d3f842df26e_4 : Rule :=
  ⟨"医疗、保健机构", "依法为公民提供婚前和孕产期的保健服务，为产妇提供科学育儿、合理营养和母乳喂养的指导，为新生儿和婴儿提供医疗保健服务", .responsible⟩
theorem rule_2d3f842df26e_4 (e : Evidence) :
    review check_2d3f842df26e_4 e = finding check_2d3f842df26e_4.role true ↔ e.sameCase = true ∧
    e.identity check_2d3f842df26e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2d3f842df26e_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2d3f842df26e_4.office check_2d3f842df26e_4.remit = .yes :=
  seen_iff check_2d3f842df26e_4 e
example : tests check_2d3f842df26e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第六条（节选）　市（地）、县人民政府林业行政主管部门主管本市（地）、县野生动物保护管理工作，业务上受自治区野生动物行政主管部门的监督指导。
分句明示机构与承办事项
-/
def check_87584af74f84_6 : Rule :=
  ⟨"市（地）、县人民政府林业行政主管部门", "主管本市（地）、县野生动物保护管理工作，业务上受自治区野生动物行政主管部门的监督指导", .responsible⟩
theorem rule_87584af74f84_6 (e : Evidence) :
    review check_87584af74f84_6 e = finding check_87584af74f84_6.role true ↔ e.sameCase = true ∧
    e.identity check_87584af74f84_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_87584af74f84_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_87584af74f84_6.office check_87584af74f84_6.remit = .yes :=
  seen_iff check_87584af74f84_6 e
example : tests check_87584af74f84_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第五条（节选）　县级以上人民政府对本行政区域内的药品监督管理工作负责，统一领导、组织、协调本行政区域内的药品监督管理工作，明确监督管理责任，完善监督管理体系，建立健全药品监督管理工作协调机制、信息公开共享机制以及药品安全突发事件应对机制。
分句明示机构与承办事项
-/
def check_bcd8c72adc58_5 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内的药品监督管理工作负责，统一领导、组织、协调本行政区域内的药品监督管理工作，明确监督管理责任，完善监督管理体系，建立健全药品监督管理工作协调机制、信息公开共享机制以及药品安全突发事件应对机制", .responsible⟩
theorem rule_bcd8c72adc58_5 (e : Evidence) :
    review check_bcd8c72adc58_5 e = finding check_bcd8c72adc58_5.role true ↔ e.sameCase = true ∧
    e.identity check_bcd8c72adc58_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bcd8c72adc58_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bcd8c72adc58_5.office check_bcd8c72adc58_5.remit = .yes :=
  seen_iff check_bcd8c72adc58_5 e
example : tests check_bcd8c72adc58_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第四条（节选）　县级以上人民代表大会审查本级总预算草案及总预算执行情况的报告；
分句明示机构与承办事项
-/
def check_fff913ea8e78_4 : Rule :=
  ⟨"县级以上人民代表大会", "审查本级总预算草案及总预算执行情况的报告", .responsible⟩
theorem rule_fff913ea8e78_4 (e : Evidence) :
    review check_fff913ea8e78_4 e = finding check_fff913ea8e78_4.role true ↔ e.sameCase = true ∧
    e.identity check_fff913ea8e78_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fff913ea8e78_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fff913ea8e78_4.office check_fff913ea8e78_4.remit = .yes :=
  seen_iff check_fff913ea8e78_4 e
example : tests check_fff913ea8e78_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
