import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《株洲市公共安全视频图像信息系统管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1
原文节选
第四条（节选）　市人民政府应当充分利用和整合视频图像信息系统资源，
办理程度核对
-/
def check_47f443314003_4 : Rule := ⟨"市人民政府", .quality, "充分", "利用和整合视频图像信息系统资源"⟩
theorem rule_47f443314003_4 (e : Evidence) :
    review check_47f443314003_4 e = .met ↔ fulfilled check_47f443314003_4 e :=
  met_iff check_47f443314003_4 e
example : tests check_47f443314003_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第二十七条（节选）　散养户应当依法采取有效的污染防治措施，
行动合法性核对
-/
def check_824367abfa9d_27 : Rule := ⟨"散养户", .lawful, "依法", "采取有效的污染防治措施"⟩
theorem rule_824367abfa9d_27 (e : Evidence) :
    review check_824367abfa9d_27 e = .met ↔ fulfilled check_824367abfa9d_27 e :=
  met_iff check_824367abfa9d_27 e
example : tests check_824367abfa9d_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
