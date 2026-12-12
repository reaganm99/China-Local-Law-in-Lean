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

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第三十三条（节选）　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_336cf44b95eb_33 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_336cf44b95eb_33 (xs : List Entry) :
    review check_336cf44b95eb_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_336cf44b95eb_33 x :=
  witness _ _
example : tests check_336cf44b95eb_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助做好辖区内机动车公共停车场管理的工作，指导村（居）民委员会、业主委员会、物业服务人等开展相关工作。
乡镇和街道职责
-/
def check_dea53478dd04_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好辖区内机动车公共停车场管理的工作，指导村（居）民委员会、业主委员会、物业服务人等开展相关工作", false⟩
theorem rule_dea53478dd04_5 (xs : List Entry) :
    review check_dea53478dd04_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dea53478dd04_5 x :=
  witness _ _
example : tests check_dea53478dd04_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第六条（节选）　居民委员会、村民委员会应当依法协助街道办事处、乡镇人民政府开展相关工作。
村居委员会职责
-/
def check_7e556fc8ed1b_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "依法协助街道办事处、乡镇人民政府开展相关工作", false⟩
theorem rule_7e556fc8ed1b_6 (xs : List Entry) :
    review check_7e556fc8ed1b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7e556fc8ed1b_6 x :=
  witness _ _
example : tests check_7e556fc8ed1b_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第四十一条（节选）　任何单位和个人不得挪用、侵占、擅自使用业主共有资金。
普遍禁止
-/
def check_7e556fc8ed1b_41 : Rule := ⟨.publicActors, "任何单位和个人", "挪用、侵占、擅自使用业主共有资金", true⟩
theorem rule_7e556fc8ed1b_41 (xs : List Entry) :
    review check_7e556fc8ed1b_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7e556fc8ed1b_41 x :=
  witness _ _
example : tests check_7e556fc8ed1b_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
