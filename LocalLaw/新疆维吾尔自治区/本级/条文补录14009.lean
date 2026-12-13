import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第九条（节选）　自治区人民政府煤炭行业管理部门根据自治区煤田火区普查情况，组织编制自治区煤田火区灭火规划，经自治区人民政府核准，报国务院有关部门批准后实施。
报批后单项程序核对
-/
def check_c204dc3959b8_9 : Rule := ⟨"自治区人民政府煤炭行业管理部门根据自治区煤田火区普查情况，组织编制自治区煤田火区灭火规划，经自治区人民政府核准，", "报", "国务院有关部门", .approval, .implement, none⟩
theorem rule_c204dc3959b8_9 (e : Evidence) : review check_c204dc3959b8_9 e = .met ↔ inOrder check_c204dc3959b8_9 e :=
  ordered_iff check_c204dc3959b8_9 e
example : tests check_c204dc3959b8_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第三十七条（节选）　自治区市场监督管理部门根据本条例相关规定，结合食品安全监督抽验和食品安全风险评估结果制定食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营目录或者禁止生产经营目录，报自治区人民政府批准后施行，
报批后单项程序核对
-/
def check_60dd0b435128_37 : Rule := ⟨"自治区市场监督管理部门根据本条例相关规定，结合食品安全监督抽验和食品安全风险评估结果制定食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营目录或者禁止生产经营目录，", "报", "自治区人民政府", .approval, .commence, none⟩
theorem rule_60dd0b435128_37 (e : Evidence) : review check_60dd0b435128_37 e = .met ↔ inOrder check_60dd0b435128_37 e :=
  ordered_iff check_60dd0b435128_37 e
example : tests check_60dd0b435128_37 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
