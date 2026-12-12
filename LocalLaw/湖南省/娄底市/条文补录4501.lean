import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第三十一条（节选）　本条例所规定的允许建设居民住宅、建造坟墓、露天烧烤等特定活动的地域范围，由娄底市自然资源和规划部门会同仙女寨区域管理机构、水府庙国家湿地公园管理机构等单位按照仙女寨区域规划依法划定，报娄底市人民政府批准后，向社会公布。
报批后单项程序核对
-/
def check_4f09f67f024d_31 : Rule := ⟨"本条例所规定的允许建设居民住宅、建造坟墓、露天烧烤等特定活动的地域范围，由娄底市自然资源和规划部门会同仙女寨区域管理机构、水府庙国家湿地公园管理机构等单位按照仙女寨区域规划依法划定，", "报", "娄底市人民政府", .approval, .publicNotice, none⟩
theorem rule_4f09f67f024d_31 (e : Evidence) : review check_4f09f67f024d_31 e = .met ↔ inOrder check_4f09f67f024d_31 e :=
  ordered_iff check_4f09f67f024d_31 e
example : tests check_4f09f67f024d_31 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
