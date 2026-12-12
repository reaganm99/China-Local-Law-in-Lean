import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第四条（节选）　市、区（县）人民政府应当按照分级管理、分工负责的原则，建立以财政拨款为主、多渠道筹措基础教育经费为辅的体制，
依明示要求办理
-/
def check_807c81afc841_4 : Rule := ⟨"市、区（县）人民政府", .instruction, "按照分级管理、分工负责的原则", "建立以财政拨款为主、多渠道筹措基础教育经费为辅的体制"⟩
theorem rule_807c81afc841_4 (e : Evidence) :
    review check_807c81afc841_4 e = .missing ↔ gap check_807c81afc841_4 e :=
  gap_iff check_807c81afc841_4 e
example : tests check_807c81afc841_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第十五条（节选）　旅游景区（点）应当根据旅游安全、环境保护、文物保护以及服务质量等要求，确定旅游接待承载能力，
依明示要求办理
-/
def check_80080adb45c9_15 : Rule := ⟨"旅游景区（点）", .instruction, "根据旅游安全、环境保护、文物保护以及服务质量等要求", "确定旅游接待承载能力"⟩
theorem rule_80080adb45c9_15 (e : Evidence) :
    review check_80080adb45c9_15 e = .missing ↔ gap check_80080adb45c9_15 e :=
  gap_iff check_80080adb45c9_15 e
example : tests check_80080adb45c9_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
