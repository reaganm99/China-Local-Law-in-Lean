import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第十一条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_abeffa6fad7c_11 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_abeffa6fad7c_11 (e : Evidence) :
    review check_abeffa6fad7c_11 e = .missing ↔ gap check_abeffa6fad7c_11 e :=
  gap_iff check_abeffa6fad7c_11 e
example : tests check_abeffa6fad7c_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第八条（节选）　住房和城乡建设、规划、环境保护、水务、公安、民政、工商质监、食品药品监督、交通运输、文化广电新闻出版和商务等管理部门，应当按照各自职责，共同做好城市管理工作。
依明示要求办理
-/
def check_48202f8019e7_8 : Rule := ⟨"住房和城乡建设、规划、环境保护、水务、公安、民政、工商质监、食品药品监督、交通运输、文化广电新闻出版和商务等管理部门，", .instruction, "按照各自职责", "共同做好城市管理工作"⟩
theorem rule_48202f8019e7_8 (e : Evidence) :
    review check_48202f8019e7_8 e = .missing ↔ gap check_48202f8019e7_8 e :=
  gap_iff check_48202f8019e7_8 e
example : tests check_48202f8019e7_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
