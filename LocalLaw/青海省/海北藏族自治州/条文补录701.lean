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

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第四条（节选）　村（居）民委员会应当协助生态环境、林业和草原等有关部门开展生态环境保护工作，通过村规民约等方式宣传和引导群众参与生态环境保护工作。
村居委员会职责
-/
def check_5f7d6001e15f_4 : Rule := ⟨.committees, "村（居）民委员会", "协助生态环境、林业和草原等有关部门开展生态环境保护工作，通过村规民约等方式宣传和引导群众参与生态环境保护工作", false⟩
theorem rule_5f7d6001e15f_4 (xs : List Entry) :
    review check_5f7d6001e15f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f7d6001e15f_4 x :=
  witness _ _
example : tests check_5f7d6001e15f_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
