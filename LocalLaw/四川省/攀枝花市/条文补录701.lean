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

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第二十三条（节选）　任何单位和个人不得擅自移植、砍伐城市绿地上的树木。
普遍禁止
-/
def check_7d6264079e64_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移植、砍伐城市绿地上的树木", true⟩
theorem rule_7d6264079e64_23 (xs : List Entry) :
    review check_7d6264079e64_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d6264079e64_23 x :=
  witness _ _
example : tests check_7d6264079e64_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第三十四条（节选）　村（居）民委员会应当将文明行为规范依法纳入村规民约或者居民公约，建立健全村（居）民议事会、道德评议会、红白理事会等基层群众性自治组织，推进移风易俗。
村居委员会职责
-/
def check_541bb13ef9fa_34 : Rule := ⟨.committees, "村（居）民委员会", "将文明行为规范依法纳入村规民约或者居民公约，建立健全村（居）民议事会、道德评议会、红白理事会等基层群众性自治组织，推进移风易俗", false⟩
theorem rule_541bb13ef9fa_34 (xs : List Entry) :
    review check_541bb13ef9fa_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_541bb13ef9fa_34 x :=
  witness _ _
example : tests check_541bb13ef9fa_34 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第二十六条（节选）　乡（镇）人民政府、街道办事处应当督促村（居）民委员会推行村民挂牌轮流值班和巡山护林员制度。
乡镇和街道职责
-/
def check_c23d817f35af_26 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "督促村（居）民委员会推行村民挂牌轮流值班和巡山护林员制度", false⟩
theorem rule_c23d817f35af_26 (xs : List Entry) :
    review check_c23d817f35af_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c23d817f35af_26 x :=
  witness _ _
example : tests check_c23d817f35af_26 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
