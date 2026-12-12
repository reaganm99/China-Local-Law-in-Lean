import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第二十六条（节选）　取用地下水的单位和个人应当依法缴纳水资源费，
行动合法性核对
-/
def check_399ec06182be_26 : Rule := ⟨"取用地下水的单位和个人", .lawful, "依法", "缴纳水资源费"⟩
theorem rule_399ec06182be_26 (e : Evidence) :
    review check_399ec06182be_26 e = .met ↔ fulfilled check_399ec06182be_26 e :=
  met_iff check_399ec06182be_26 e
example : tests check_399ec06182be_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第十五条（节选）　责任人应当按照责任区的责任要求履行职责，
行动与明示依据核对
-/
def check_9747cfaed074_15 : Rule := ⟨"责任人", .reference, "按照责任区的责任要求", "履行职责"⟩
theorem rule_9747cfaed074_15 (e : Evidence) :
    review check_9747cfaed074_15 e = .met ↔ fulfilled check_9747cfaed074_15 e :=
  met_iff check_9747cfaed074_15 e
example : tests check_9747cfaed074_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第二十八条（节选）　应当合理控制亮度，
办理程度核对
-/
def check_9747cfaed074_28 : Rule := ⟨"", .quality, "合理", "控制亮度"⟩
theorem rule_9747cfaed074_28 (e : Evidence) :
    review check_9747cfaed074_28 e = .met ↔ fulfilled check_9747cfaed074_28 e :=
  met_iff check_9747cfaed074_28 e
example : tests check_9747cfaed074_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第三十条（节选）　环境保护主管部门应当依法对污水处理设施的出水水质、水量进行监督检查。
行动合法性核对
-/
def check_7cad9ed62e72_30 : Rule := ⟨"环境保护主管部门", .lawful, "依法", "对污水处理设施的出水水质、水量进行监督检查"⟩
theorem rule_7cad9ed62e72_30 (e : Evidence) :
    review check_7cad9ed62e72_30 e = .met ↔ fulfilled check_7cad9ed62e72_30 e :=
  met_iff check_7cad9ed62e72_30 e
example : tests check_7cad9ed62e72_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第三十四条（节选）　广播电视、报刊、网络等媒体，应当积极宣传文明行为规范，
办理程度核对
-/
def check_a05c95beddff_34 : Rule := ⟨"广播电视、报刊、网络等媒体，", .quality, "积极", "宣传文明行为规范"⟩
theorem rule_a05c95beddff_34 (e : Evidence) :
    review check_a05c95beddff_34 e = .met ↔ fulfilled check_a05c95beddff_34 e :=
  met_iff check_a05c95beddff_34 e
example : tests check_a05c95beddff_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
