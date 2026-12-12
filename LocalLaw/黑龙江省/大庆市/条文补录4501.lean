import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第三十八条（节选）　市精神文明建设指导委员会工作机构负责组织制定不文明行为重点治理清单，报市精神文明建设指导委员会批准后向社会公布。
报批后单项程序核对
-/
def check_7db97db6278d_38 : Rule := ⟨"市精神文明建设指导委员会工作机构负责组织制定不文明行为重点治理清单，", "报", "市精神文明建设指导委员会", .approval, .publicNotice, none⟩
theorem rule_7db97db6278d_38 (e : Evidence) : review check_7db97db6278d_38 e = .met ↔ inOrder check_7db97db6278d_38 e :=
  ordered_iff check_7db97db6278d_38 e
example : tests check_7db97db6278d_38 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第十一条（节选）　市、县住房和城乡建设主管部门负责会同其他有关部门，依法编制海绵城市专项规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_bf5663d9e07e_11 : Rule := ⟨"市、县住房和城乡建设主管部门负责会同其他有关部门，依法编制海绵城市专项规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_bf5663d9e07e_11 (e : Evidence) : review check_bf5663d9e07e_11 e = .met ↔ inOrder check_bf5663d9e07e_11 e :=
  ordered_iff check_bf5663d9e07e_11 e
example : tests check_bf5663d9e07e_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第十二条（节选）　市、县住房和城乡建设主管部门负责会同其他有关部门，结合本地实际，依法制定海绵城市建设项目豁免清单，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_bf5663d9e07e_12 : Rule := ⟨"市、县住房和城乡建设主管部门负责会同其他有关部门，结合本地实际，依法制定海绵城市建设项目豁免清单，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_bf5663d9e07e_12 (e : Evidence) : review check_bf5663d9e07e_12 e = .met ↔ inOrder check_bf5663d9e07e_12 e :=
  ordered_iff check_bf5663d9e07e_12 e
example : tests check_bf5663d9e07e_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
