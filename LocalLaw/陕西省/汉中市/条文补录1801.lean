import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第二十七条（节选）　钢铁、火电、建材等行业企业应当按照国家、省的要求，实施超低排放改造，
依明示要求办理
-/
def check_dec71b6852e1_27 : Rule := ⟨"钢铁、火电、建材等行业企业", .instruction, "按照国家、省的要求", "实施超低排放改造"⟩
theorem rule_dec71b6852e1_27 (e : Evidence) :
    review check_dec71b6852e1_27 e = .missing ↔ gap check_dec71b6852e1_27 e :=
  gap_iff check_dec71b6852e1_27 e
example : tests check_dec71b6852e1_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第十三条（节选）　停车场建设应当按照相关建设标准和设计规范，配建照明、通讯、给水排水、通风、消防、视频监控、停车引导等系统，
依明示要求办理
-/
def check_81c89f070323_13 : Rule := ⟨"停车场建设", .instruction, "按照相关建设标准和设计规范", "配建照明、通讯、给水排水、通风、消防、视频监控、停车引导等系统"⟩
theorem rule_81c89f070323_13 (e : Evidence) :
    review check_81c89f070323_13 e = .missing ↔ gap check_81c89f070323_13 e :=
  gap_iff check_81c89f070323_13 e
example : tests check_81c89f070323_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第三十二条（节选）　市、县（区）人民政府应当根据本地汉江流域水质保护和水污染防治需要，制定并组织实施养殖水域滩涂规划，
根据实际情况办理
-/
def check_119ab8d99c60_32 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据本地汉江流域水质保护和水污染防治需要", "制定并组织实施养殖水域滩涂规划"⟩
theorem rule_119ab8d99c60_32 (e : Evidence) :
    review check_119ab8d99c60_32 e = .missing ↔ gap check_119ab8d99c60_32 e :=
  gap_iff check_119ab8d99c60_32 e
example : tests check_119ab8d99c60_32 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
