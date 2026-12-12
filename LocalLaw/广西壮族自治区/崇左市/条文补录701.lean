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

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当依托农村留守儿童信息管理平台，建立健全农村留守儿童信息台账，做到一人一档案，实行动态管理、精准施策，为农村留守儿童关爱保护工作提供支持。
乡镇和街道职责
-/
def check_7e40c4a6a930_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "依托农村留守儿童信息管理平台，建立健全农村留守儿童信息台账，做到一人一档案，实行动态管理、精准施策，为农村留守儿童关爱保护工作提供支持", false⟩
theorem rule_7e40c4a6a930_7 (xs : List Entry) :
    review check_7e40c4a6a930_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7e40c4a6a930_7 x :=
  witness _ _
example : tests check_7e40c4a6a930_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第二十六条（节选）　任何组织和个人不得利用壮族天琴艺术名义和影响力从事危害国家安全、损害社会公共利益和其他违反法律法规的活动。
普遍禁止
-/
def check_5f4d92354701_26 : Rule := ⟨.publicActors, "任何组织和个人", "利用壮族天琴艺术名义和影响力从事危害国家安全、损害社会公共利益和其他违反法律法规的活动", true⟩
theorem rule_5f4d92354701_26 (xs : List Entry) :
    review check_5f4d92354701_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f4d92354701_26 x :=
  witness _ _
example : tests check_5f4d92354701_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第二十条（节选）　任何单位和个人不得擅自在左江花山岩画文化景观保护区域河道内运输危险化学品。
普遍禁止
-/
def check_99fabc6ed951_20 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在左江花山岩画文化景观保护区域河道内运输危险化学品", true⟩
theorem rule_99fabc6ed951_20 (xs : List Entry) :
    review check_99fabc6ed951_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_99fabc6ed951_20 x :=
  witness _ _
example : tests check_99fabc6ed951_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
