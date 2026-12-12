import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第三条（节选）　村民委员会、居民委员会应当根据居民需求开展群众性文化体育活动，协助开展公共文化服务均衡发展促进工作。
村居委员会职责
-/
def check_261dd8764af0_3 : Rule := ⟨.committees, "村民委员会、居民委员会", "根据居民需求开展群众性文化体育活动，协助开展公共文化服务均衡发展促进工作", false⟩
theorem rule_261dd8764af0_3 (xs : List Entry) :
    review check_261dd8764af0_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_261dd8764af0_3 x :=
  witness _ _
example : tests check_261dd8764af0_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第十三条（节选）　各级人民政府及其有关部门应当按照有关规定完善全民阅读设施，提供全民阅读服务，培养公民阅读习惯，提高公民文明素质。
各级职责
-/
def check_261dd8764af0_13 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "按照有关规定完善全民阅读设施，提供全民阅读服务，培养公民阅读习惯，提高公民文明素质", false⟩
theorem rule_261dd8764af0_13 (xs : List Entry) :
    review check_261dd8764af0_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_261dd8764af0_13 x :=
  witness _ _
example : tests check_261dd8764af0_13 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
