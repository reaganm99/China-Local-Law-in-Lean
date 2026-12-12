import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第五条（节选）　市、县（区）人民政府应当按照属地管理原则，建立农贸市场管理协调机制，
依明示要求办理
-/
def check_7783ed141a44_5 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照属地管理原则", "建立农贸市场管理协调机制"⟩
theorem rule_7783ed141a44_5 (e : Evidence) :
    review check_7783ed141a44_5 e = .missing ↔ gap check_7783ed141a44_5 e :=
  gap_iff check_7783ed141a44_5 e
example : tests check_7783ed141a44_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第二十八条（节选）　市人民政府应当按照国家、省的有关规定，依法划定并逐步扩大高污染燃料禁燃区的范围。
依明示要求办理
-/
def check_575e05332953_28 : Rule := ⟨"市人民政府", .instruction, "按照国家、省的有关规定", "依法划定并逐步扩大高污染燃料禁燃区的范围"⟩
theorem rule_575e05332953_28 (e : Evidence) :
    review check_575e05332953_28 e = .missing ↔ gap check_575e05332953_28 e :=
  gap_iff check_575e05332953_28 e
example : tests check_575e05332953_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第三十条（节选）　石油、化工及其他使用有机溶剂的企业事业单位和其他生产经营者应当按照生态环境部门的规定，建立泄漏检测与修复制度，
依明示要求办理
-/
def check_575e05332953_30 : Rule := ⟨"石油、化工及其他使用有机溶剂的企业事业单位和其他生产经营者", .instruction, "按照生态环境部门的规定", "建立泄漏检测与修复制度"⟩
theorem rule_575e05332953_30 (e : Evidence) :
    review check_575e05332953_30 e = .missing ↔ gap check_575e05332953_30 e :=
  gap_iff check_575e05332953_30 e
example : tests check_575e05332953_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第四十五条（节选）　市人民政府应当根据大气环境质量改善目标发布夏季臭氧防治管控方案和秋冬季大气环境质量保障管控方案，确定管控时间、管控范围、管控单位名单等措施。
依明示要求办理
-/
def check_575e05332953_45 : Rule := ⟨"市人民政府", .instruction, "根据大气环境质量改善目标发布夏季臭氧防治管控方案和秋冬季大气环境质量保障管控方案", "确定管控时间、管控范围、管控单位名单等措施"⟩
theorem rule_575e05332953_45 (e : Evidence) :
    review check_575e05332953_45 e = .missing ↔ gap check_575e05332953_45 e :=
  gap_iff check_575e05332953_45 e
example : tests check_575e05332953_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
