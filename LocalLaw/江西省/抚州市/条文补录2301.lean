import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第十六条（节选）　地下管线工程的勘察、测绘、设计、施工和监理单位，应当具有相应的资质等级，按照有关标准和要求参与地下管线工程建设，并对所完成的工作质量负责。
并列行为核对
-/
def check_d8dcdb765c55_16 : Rule := ⟨"地下管线工程的勘察、测绘、设计、施工和监理单位，", "具有相应的资质等级，按照有关标准和要求参与地下管线工程建设", .none, "对所完成的工作质量负责"⟩
theorem rule_d8dcdb765c55_16 (e : Evidence) :
    review check_d8dcdb765c55_16 e = .met ↔ fulfilled check_d8dcdb765c55_16 e :=
  met_iff check_d8dcdb765c55_16 e
example : tests check_d8dcdb765c55_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
