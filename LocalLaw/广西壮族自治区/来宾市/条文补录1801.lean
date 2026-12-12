import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第十二条（节选）　新建、改建、扩建的公共建筑、商业街区、居住区、旅游景点、大（中）型建筑等，应当按照配建标准或设计规范的要求，配建、增建停车场。
依明示要求办理
-/
def check_e272a4ac54cd_12 : Rule := ⟨"新建、改建、扩建的公共建筑、商业街区、居住区、旅游景点、大（中）型建筑等，", .instruction, "按照配建标准或设计规范的要求", "配建、增建停车场"⟩
theorem rule_e272a4ac54cd_12 (e : Evidence) :
    review check_e272a4ac54cd_12 e = .missing ↔ gap check_e272a4ac54cd_12 e :=
  gap_iff check_e272a4ac54cd_12 e
example : tests check_e272a4ac54cd_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第十四条（节选）　常务委员会法制工作机构应当按照常务委员会的要求，采取听取汇报、专项检查等方式督促立法规划和立法计划的落实。
依明示要求办理
-/
def check_7e25c278474b_14 : Rule := ⟨"常务委员会法制工作机构", .instruction, "按照常务委员会的要求", "采取听取汇报、专项检查等方式督促立法规划和立法计划的落实"⟩
theorem rule_7e25c278474b_14 (e : Evidence) :
    review check_7e25c278474b_14 e = .missing ↔ gap check_7e25c278474b_14 e :=
  gap_iff check_7e25c278474b_14 e
example : tests check_7e25c278474b_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
