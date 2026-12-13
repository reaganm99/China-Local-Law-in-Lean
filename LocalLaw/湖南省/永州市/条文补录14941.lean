import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第十四条（节选）　市、县（区）人民政府依据土地管理、城乡规划管理有关法律法规规定和当地实际，制定和公布乡村住房建设标准，合理确定乡村住房的用地面积、基底面积、建筑面积，严格控制建筑层数和建筑高度。
明示公共机构与工作事项核对
-/
def check_60a7b5b6846c_14 : Rule :=
  ⟨"市、县（区）人民政府", "依据土地管理、城乡规划管理有关法律法规规定和当地实际，制定和公布乡村住房建设标准，合理确定乡村住房的用地面积、基底面积、建筑面积，严格控制建筑层数和建筑高度", .responsible⟩
theorem rule_60a7b5b6846c_14 (e : Evidence) :
    review check_60a7b5b6846c_14 e = finding check_60a7b5b6846c_14.role true ↔ e.sameCase = true ∧
    e.identity check_60a7b5b6846c_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60a7b5b6846c_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60a7b5b6846c_14.office check_60a7b5b6846c_14.remit = .yes :=
  seen_iff check_60a7b5b6846c_14 e
example : tests check_60a7b5b6846c_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第三十二条（节选）　市、县(区)人民政府鼓励整理、挖掘、研究和利用历史文化资源，打造区域品牌，开发具有地方特色的文化创意产品。
明示公共机构与工作事项核对
-/
def check_a45f5beba1f6_32 : Rule :=
  ⟨"市、县(区)人民政府", "鼓励整理、挖掘、研究和利用历史文化资源，打造区域品牌，开发具有地方特色的文化创意产品", .responsible⟩
theorem rule_a45f5beba1f6_32 (e : Evidence) :
    review check_a45f5beba1f6_32 e = finding check_a45f5beba1f6_32.role true ↔ e.sameCase = true ∧
    e.identity check_a45f5beba1f6_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a45f5beba1f6_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a45f5beba1f6_32.office check_a45f5beba1f6_32.remit = .yes :=
  seen_iff check_a45f5beba1f6_32 e
example : tests check_a45f5beba1f6_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《永州市饮用水水源地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530
原文节选
第七条（节选）　乡镇人民政府、街道办事处根据实际需要，在市、县（区）人民政府有关主管部门的指导下，划定山塘、渠道、井（泉）水等饮用水水源的保护范围。
明示公共机构与工作事项核对
-/
def check_0c2142efe1a9_7 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "根据实际需要，在市、县（区）人民政府有关主管部门的指导下，划定山塘、渠道、井（泉）水等饮用水水源的保护范围", .responsible⟩
theorem rule_0c2142efe1a9_7 (e : Evidence) :
    review check_0c2142efe1a9_7 e = finding check_0c2142efe1a9_7.role true ↔ e.sameCase = true ∧
    e.identity check_0c2142efe1a9_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0c2142efe1a9_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0c2142efe1a9_7.office check_0c2142efe1a9_7.remit = .yes :=
  seen_iff check_0c2142efe1a9_7 e
example : tests check_0c2142efe1a9_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
