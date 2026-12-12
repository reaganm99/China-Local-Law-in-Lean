import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第三十六条（节选）　街道办事处对本辖区内的违法建设行为应当予以制止，并按照职权配合有关执法部门处理。
并列行为核对
-/
def check_751fefcb07a5_36 : Rule := ⟨"街道办事处对本辖区内的违法建设行为", "予以制止", .none, "按照职权配合有关执法部门处理"⟩
theorem rule_751fefcb07a5_36 (e : Evidence) :
    review check_751fefcb07a5_36 e = .met ↔ fulfilled check_751fefcb07a5_36 e :=
  met_iff check_751fefcb07a5_36 e
example : tests check_751fefcb07a5_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第十三条（节选）　市、县（市）、区人民政府应当根据省政务服务事项基本目录，结合本行政区域实际，编制、更新并公布本级政务服务事项目录。
并列行为核对
-/
def check_c8ebe208d210_13 : Rule := ⟨"市、县（市）、区人民政府", "根据省政务服务事项基本目录，结合本行政区域实际，编制、更新", .none, "公布本级政务服务事项目录"⟩
theorem rule_c8ebe208d210_13 (e : Evidence) :
    review check_c8ebe208d210_13 e = .met ↔ fulfilled check_c8ebe208d210_13 e :=
  met_iff check_c8ebe208d210_13 e
example : tests check_c8ebe208d210_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
