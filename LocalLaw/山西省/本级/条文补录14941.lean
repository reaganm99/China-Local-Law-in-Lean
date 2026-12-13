import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第七条（节选）　常务委员会根据本省的具体情况和实际需要，在不同宪法、法律、行政法规相抵触的前提下，制定和颁布地方性法规，批准较大的市的人民代表大会及其常务委员会制定的地方性法规，并报全国人民代表大会常务委员会和国务院备案。
明示公共机构与工作事项核对
-/
def check_091aa65d4696_7 : Rule :=
  ⟨"常务委员会", "根据本省的具体情况和实际需要，在不同宪法、法律、行政法规相抵触的前提下，制定和颁布地方性法规，批准较大的市的人民代表大会及其常务委员会制定的地方性法规，并报全国人民代表大会常务委员会和国务院备案", .responsible⟩
theorem rule_091aa65d4696_7 (e : Evidence) :
    review check_091aa65d4696_7 e = finding check_091aa65d4696_7.role true ↔ e.sameCase = true ∧
    e.identity check_091aa65d4696_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_091aa65d4696_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_091aa65d4696_7.office check_091aa65d4696_7.remit = .yes :=
  seen_iff check_091aa65d4696_7 e
example : tests check_091aa65d4696_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第十四条（节选）　常务委员会指导县级以下人民代表大会代表的选举工作。
明示公共机构与工作事项核对
-/
def check_091aa65d4696_14 : Rule :=
  ⟨"常务委员会", "指导县级以下人民代表大会代表的选举工作", .responsible⟩
theorem rule_091aa65d4696_14 (e : Evidence) :
    review check_091aa65d4696_14 e = finding check_091aa65d4696_14.role true ↔ e.sameCase = true ∧
    e.identity check_091aa65d4696_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_091aa65d4696_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_091aa65d4696_14.office check_091aa65d4696_14.remit = .yes :=
  seen_iff check_091aa65d4696_14 e
example : tests check_091aa65d4696_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第八条（节选）　省人民政府农业农村主管部门负责组织普查、收集、整理、鉴定、登记、保存、交流和利用农作物种质资源，并定期公布本省重点保护和可供利用的农作物种质资源目录。
明示公共机构与工作事项核对
-/
def check_9b896986ddf7_8 : Rule :=
  ⟨"省人民政府农业农村主管部门", "负责组织普查、收集、整理、鉴定、登记、保存、交流和利用农作物种质资源，并定期公布本省重点保护和可供利用的农作物种质资源目录", .responsible⟩
theorem rule_9b896986ddf7_8 (e : Evidence) :
    review check_9b896986ddf7_8 e = finding check_9b896986ddf7_8.role true ↔ e.sameCase = true ∧
    e.identity check_9b896986ddf7_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9b896986ddf7_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9b896986ddf7_8.office check_9b896986ddf7_8.remit = .yes :=
  seen_iff check_9b896986ddf7_8 e
example : tests check_9b896986ddf7_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第五十一条（节选）　县级以上的各级人民代表大会常务委员会或者乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_4d4f4eb0ccae_51 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会或者乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_4d4f4eb0ccae_51 (e : Evidence) :
    review check_4d4f4eb0ccae_51 e = finding check_4d4f4eb0ccae_51.role true ↔ e.sameCase = true ∧
    e.identity check_4d4f4eb0ccae_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d4f4eb0ccae_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d4f4eb0ccae_51.office check_4d4f4eb0ccae_51.remit = .yes :=
  seen_iff check_4d4f4eb0ccae_51 e
example : tests check_4d4f4eb0ccae_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第一百零二条（节选）　省人民政府和设区的市人民政府制定规章的程序，执行国务院的规定。
明示公共机构与工作事项核对
-/
def check_5801dd930fe3_102 : Rule :=
  ⟨"省人民政府和设区的市人民政府", "制定规章的程序，执行国务院的规定", .responsible⟩
theorem rule_5801dd930fe3_102 (e : Evidence) :
    review check_5801dd930fe3_102 e = finding check_5801dd930fe3_102.role true ↔ e.sameCase = true ∧
    e.identity check_5801dd930fe3_102.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5801dd930fe3_102.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5801dd930fe3_102.office check_5801dd930fe3_102.remit = .yes :=
  seen_iff check_5801dd930fe3_102 e
example : tests check_5801dd930fe3_102 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第三条（节选）　城乡垃圾管理坚持政府推动、社会参与、城乡统筹、因地制宜的原则，推动实现城乡垃圾减量化、资源化、无害化。
明示公共机构与工作事项核对
-/
def check_87fdbc05e6f0_3 : Rule :=
  ⟨"城乡垃圾管理坚持政府", "推动、社会参与、城乡统筹、因地制宜的原则，推动实现城乡垃圾减量化、资源化、无害化", .responsible⟩
theorem rule_87fdbc05e6f0_3 (e : Evidence) :
    review check_87fdbc05e6f0_3 e = finding check_87fdbc05e6f0_3.role true ↔ e.sameCase = true ∧
    e.identity check_87fdbc05e6f0_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_87fdbc05e6f0_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_87fdbc05e6f0_3.office check_87fdbc05e6f0_3.remit = .yes :=
  seen_iff check_87fdbc05e6f0_3 e
example : tests check_87fdbc05e6f0_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第二条（节选）　县级以上人民代表大会常务委员会依法行使监督职权，健全监督工作机制，明确监督工作重点，综合运用监督方式，增强监督实效。
明示公共机构与工作事项核对
-/
def check_3b4db355cb08_2 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "依法行使监督职权，健全监督工作机制，明确监督工作重点，综合运用监督方式，增强监督实效", .responsible⟩
theorem rule_3b4db355cb08_2 (e : Evidence) :
    review check_3b4db355cb08_2 e = finding check_3b4db355cb08_2.role true ↔ e.sameCase = true ∧
    e.identity check_3b4db355cb08_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3b4db355cb08_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3b4db355cb08_2.office check_3b4db355cb08_2.remit = .yes :=
  seen_iff check_3b4db355cb08_2 e
example : tests check_3b4db355cb08_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第三十二条（节选）　各级人民政府对生活确有困难的残疾人，通过多种渠道给予生活、医疗、教育、住房和其他方面的社会救助。
明示公共机构与工作事项核对
-/
def check_1f7b732711b3_32 : Rule :=
  ⟨"各级人民政府", "对生活确有困难的残疾人，通过多种渠道给予生活、医疗、教育、住房和其他方面的社会救助", .responsible⟩
theorem rule_1f7b732711b3_32 (e : Evidence) :
    review check_1f7b732711b3_32 e = finding check_1f7b732711b3_32.role true ↔ e.sameCase = true ∧
    e.identity check_1f7b732711b3_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1f7b732711b3_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1f7b732711b3_32.office check_1f7b732711b3_32.remit = .yes :=
  seen_iff check_1f7b732711b3_32 e
example : tests check_1f7b732711b3_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第五条（节选）　县级以上人民政府应急管理部门对本行政区域内的消防工作实施监督管理，本级人民政府消防救援机构负责实施。
明示公共机构与工作事项核对
-/
def check_926a84e4ae54_5 : Rule :=
  ⟨"县级以上人民政府应急管理部门", "对本行政区域内的消防工作实施监督管理，本级人民政府消防救援机构负责实施", .responsible⟩
theorem rule_926a84e4ae54_5 (e : Evidence) :
    review check_926a84e4ae54_5 e = finding check_926a84e4ae54_5.role true ↔ e.sameCase = true ∧
    e.identity check_926a84e4ae54_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_926a84e4ae54_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_926a84e4ae54_5.office check_926a84e4ae54_5.remit = .yes :=
  seen_iff check_926a84e4ae54_5 e
example : tests check_926a84e4ae54_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第四条（节选）　上级公安机关指导、监督下级公安机关辅警管理工作。
明示公共机构与工作事项核对
-/
def check_ffd170fc038b_4 : Rule :=
  ⟨"上级公安机关", "指导、监督下级公安机关辅警管理工作", .responsible⟩
theorem rule_ffd170fc038b_4 (e : Evidence) :
    review check_ffd170fc038b_4 e = finding check_ffd170fc038b_4.role true ↔ e.sameCase = true ∧
    e.identity check_ffd170fc038b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffd170fc038b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffd170fc038b_4.office check_ffd170fc038b_4.remit = .yes :=
  seen_iff check_ffd170fc038b_4 e
example : tests check_ffd170fc038b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第八条（节选）　省人民政府公安机关会同同级人力资源和社会保障部门组织实施省本级辅警招聘工作。
明示公共机构与工作事项核对
-/
def check_ffd170fc038b_8 : Rule :=
  ⟨"省人民政府公安机关", "会同同级人力资源和社会保障部门组织实施省本级辅警招聘工作", .responsible⟩
theorem rule_ffd170fc038b_8 (e : Evidence) :
    review check_ffd170fc038b_8 e = finding check_ffd170fc038b_8.role true ↔ e.sameCase = true ∧
    e.identity check_ffd170fc038b_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffd170fc038b_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffd170fc038b_8.office check_ffd170fc038b_8.remit = .yes :=
  seen_iff check_ffd170fc038b_8 e
example : tests check_ffd170fc038b_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
