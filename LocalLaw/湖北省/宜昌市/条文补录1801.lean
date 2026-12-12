import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第二十五条（节选）　市人民政府自然资源和城乡建设、林业和园林、住房和城市更新、文化和旅游等部门应当依据各自职责，引导和规范公共环境艺术品的配置和维护。
依明示要求办理
-/
def check_6fdaed2cfb66_25 : Rule := ⟨"市人民政府自然资源和城乡建设、林业和园林、住房和城市更新、文化和旅游等部门", .instruction, "依据各自职责", "引导和规范公共环境艺术品的配置和维护"⟩
theorem rule_6fdaed2cfb66_25 (e : Evidence) :
    review check_6fdaed2cfb66_25 e = .missing ↔ gap check_6fdaed2cfb66_25 e :=
  gap_iff check_6fdaed2cfb66_25 e
example : tests check_6fdaed2cfb66_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第三十七条（节选）　工会、共产主义青年团、妇女联合会等群团组织应当根据各自章程规定，发挥自身优势，
依明示要求办理
-/
def check_ac409b269bea_37 : Rule := ⟨"工会、共产主义青年团、妇女联合会等群团组织", .instruction, "根据各自章程规定", "发挥自身优势"⟩
theorem rule_ac409b269bea_37 (e : Evidence) :
    review check_ac409b269bea_37 e = .missing ↔ gap check_ac409b269bea_37 e :=
  gap_iff check_ac409b269bea_37 e
example : tests check_ac409b269bea_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
