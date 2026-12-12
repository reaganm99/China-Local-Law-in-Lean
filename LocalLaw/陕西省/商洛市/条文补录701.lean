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

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第十九条（节选）　任何单位和个人不得损坏或者擅自移动海绵城市设施的警示标识标牌。
普遍禁止
-/
def check_1b6df95c55ff_19 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自移动海绵城市设施的警示标识标牌", true⟩
theorem rule_1b6df95c55ff_19 (xs : List Entry) :
    review check_1b6df95c55ff_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b6df95c55ff_19 x :=
  witness _ _
example : tests check_1b6df95c55ff_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《商洛市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1
原文节选
第四条（节选）　村（居）民委员会应当配合做好烟花爆竹燃放管理工作，宣传、教育和引导村（居）民移风易俗，依法、文明、安全燃放烟花爆竹。
村居委员会职责
-/
def check_9c05a0e62d30_4 : Rule := ⟨.committees, "村（居）民委员会", "配合做好烟花爆竹燃放管理工作，宣传、教育和引导村（居）民移风易俗，依法、文明、安全燃放烟花爆竹", false⟩
theorem rule_9c05a0e62d30_4 (xs : List Entry) :
    review check_9c05a0e62d30_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c05a0e62d30_4 x :=
  witness _ _
example : tests check_9c05a0e62d30_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第七条（节选）　村民委员会、居民委员会应当协助做好非物质文化遗产保护、保存相关工作。
村居委员会职责
-/
def check_3a9cfdb4771e_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好非物质文化遗产保护、保存相关工作", false⟩
theorem rule_3a9cfdb4771e_7 (xs : List Entry) :
    review check_3a9cfdb4771e_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a9cfdb4771e_7 x :=
  witness _ _
example : tests check_3a9cfdb4771e_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
