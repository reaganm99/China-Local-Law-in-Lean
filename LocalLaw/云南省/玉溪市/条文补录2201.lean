import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第三十七条（节选）　发生在行政区域交界地，着火点位置不清的森林火灾，由共同的上一级森林防火主管部门组织进行调查和评估。
组织实施主体
-/
def check_0fb1064fbee3_37 : Rule := ⟨"发生在行政区域交界地，着火点位置不清的森林火灾，", "共同的上一级森林防火主管部门", .organize, "组织进行调查和评估", false, false⟩
theorem rule_0fb1064fbee3_37 (e : Evidence) :
    review check_0fb1064fbee3_37 e = .missing ↔ gap check_0fb1064fbee3_37 e :=
  gap_iff check_0fb1064fbee3_37 e
example : tests check_0fb1064fbee3_37 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第三十八条（节选）　起火原因不清的，由森林防火责任单位支付；
办理管理主体
-/
def check_0fb1064fbee3_38 : Rule := ⟨"起火原因不清的，", "森林防火责任单位", .administer, "支付", false, false⟩
theorem rule_0fb1064fbee3_38 (e : Evidence) :
    review check_0fb1064fbee3_38 e = .missing ↔ gap check_0fb1064fbee3_38 e :=
  gap_iff check_0fb1064fbee3_38 e
example : tests check_0fb1064fbee3_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第十二条（节选）　专家咨询委员会的日常工作由文化和旅游行政部门负责。
办理管理主体
-/
def check_5db6512e4cd0_12 : Rule := ⟨"专家咨询委员会的日常工作", "文化和旅游行政部门", .administer, "负责", false, false⟩
theorem rule_5db6512e4cd0_12 (e : Evidence) :
    review check_5db6512e4cd0_12 e = .missing ↔ gap check_5db6512e4cd0_12 e :=
  gap_iff check_5db6512e4cd0_12 e
example : tests check_5db6512e4cd0_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
