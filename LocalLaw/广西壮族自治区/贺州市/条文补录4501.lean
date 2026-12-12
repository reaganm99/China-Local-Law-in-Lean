import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第七条（节选）　市市场监督管理部门会同住房城乡建设、自然资源、农业农村、城市管理、生态环境、应急管理等有关部门，制定农贸市场建设标准和验收规范，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_70c63090629f_7 : Rule := ⟨"市市场监督管理部门会同住房城乡建设、自然资源、农业农村、城市管理、生态环境、应急管理等有关部门，制定农贸市场建设标准和验收规范，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_70c63090629f_7 (e : Evidence) : review check_70c63090629f_7 e = .met ↔ inOrder check_70c63090629f_7 e :=
  ordered_iff check_70c63090629f_7 e
example : tests check_70c63090629f_7 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第二条（节选）　具体范围由市人民政府提出划定方案，报自治区人民政府批准后公布。
报批后单项程序核对
-/
def check_9547c38a30c2_2 : Rule := ⟨"具体范围由市人民政府提出划定方案，", "报", "自治区人民政府", .approval, .publish, none⟩
theorem rule_9547c38a30c2_2 (e : Evidence) : review check_9547c38a30c2_2 e = .met ↔ inOrder check_9547c38a30c2_2 e :=
  ordered_iff check_9547c38a30c2_2 e
example : tests check_9547c38a30c2_2 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
