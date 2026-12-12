import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第十三条（节选）　城市风貌保护名录的编制和调整，由市城市风貌保护行政主管部门会同有关部门、区（县级市）人民政府研究提出，经专家评审、社会公示后，报市人民政府批准后公布，
报批后单项程序核对
-/
def check_aa6d0d64f364_13 : Rule := ⟨"城市风貌保护名录的编制和调整，由市城市风貌保护行政主管部门会同有关部门、区（县级市）人民政府研究提出，经专家评审、社会公示后，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_aa6d0d64f364_13 (e : Evidence) : review check_aa6d0d64f364_13 e = .met ↔ inOrder check_aa6d0d64f364_13 e :=
  ordered_iff check_aa6d0d64f364_13 e
example : tests check_aa6d0d64f364_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第八条（节选）　市、区（县级市）人民政府自然资源主管部门会同发展改革、工业和信息化、生态环境、水行政等部门，编制温泉资源保护利用规划，经本级人民政府同意后，报上一级人民政府自然资源主管部门批准后向社会公布实施。
报批后两项程序核对
-/
def check_5aebaae81f5b_8 : Rule := ⟨"市、区（县级市）人民政府自然资源主管部门会同发展改革、工业和信息化、生态环境、水行政等部门，编制温泉资源保护利用规划，经本级人民政府同意后，", "报", "上一级人民政府自然资源主管部门", .approval, .publicNotice, some .implement⟩
theorem rule_5aebaae81f5b_8 (e : Evidence) : review check_5aebaae81f5b_8 e = .met ↔ inOrder check_5aebaae81f5b_8 e :=
  ordered_iff check_5aebaae81f5b_8 e
example : tests check_5aebaae81f5b_8 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第十一条（节选）　市、区（县级市）人民政府应当依法划定一定范围的水域、陆域作为饮用水水源保护区，报请山东省人民政府批准后公布。
报批后单项程序核对
-/
def check_ccbaa8488601_11 : Rule := ⟨"市、区（县级市）人民政府应当依法划定一定范围的水域、陆域作为饮用水水源保护区，", "报请", "山东省人民政府", .approval, .publish, none⟩
theorem rule_ccbaa8488601_11 (e : Evidence) : review check_ccbaa8488601_11 e = .met ↔ inOrder check_ccbaa8488601_11 e :=
  ordered_iff check_ccbaa8488601_11 e
example : tests check_ccbaa8488601_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
