import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《锦州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bd9efd157d2b
原文节选
第十二条（节选）　生活垃圾应当按照下列规定分类处理：（一）可回收物由再生资源回收利用企业，采取资源化回收、利用等方式处理；（二）厨余垃圾由具备相应资质条件的单位进行无害化处理；（三）有害垃圾按照相关规定进行无害化处理；属于危险废物的，按照危险废物处理；（四）其他垃圾采用焚烧发电等资源化、无害化方式处理。
连续编号分项核对·列举事项的分项归属
-/
def check_ca5b42bc3595_12 : Rule :=
  ⟨"生活垃圾应当按照下列规定分类处理：", .candidate, ["可回收物由再生资源回收利用企业，采取资源化回收、利用等方式处理", "厨余垃圾由具备相应资质条件的单位进行无害化处理", "有害垃圾按照相关规定进行无害化处理；属于危险废物的，按照危险废物处理", "其他垃圾采用焚烧发电等资源化、无害化方式处理"]⟩
theorem rule_ca5b42bc3595_12 (e : Evidence) :
    confirmed check_ca5b42bc3595_12 e = true ↔ e.sameCase = true ∧ e.common check_ca5b42bc3595_12.head = .yes ∧
      (∃ s ∈ check_ca5b42bc3595_12.items, matched check_ca5b42bc3595_12 e s = true) ∧
      (requiresAll check_ca5b42bc3595_12.mode = true → ∀ s ∈ check_ca5b42bc3595_12.items, accounted check_ca5b42bc3595_12 e s = true) :=
  confirmed_iff check_ca5b42bc3595_12 e
set_option maxRecDepth 4096 in
example : tests check_ca5b42bc3595_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
