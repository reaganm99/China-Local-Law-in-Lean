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

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第六条（节选）　村（居）民委员会应当协助做好本辖区内的生活垃圾分类管理工作，鼓励将生活垃圾分类管理要求纳入村规民约和居民公约。
村居委员会职责
-/
def check_8aaffd0a314c_6 : Rule := ⟨.committees, "村（居）民委员会", "协助做好本辖区内的生活垃圾分类管理工作，鼓励将生活垃圾分类管理要求纳入村规民约和居民公约", false⟩
theorem rule_8aaffd0a314c_6 (xs : List Entry) :
    review check_8aaffd0a314c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8aaffd0a314c_6 x :=
  witness _ _
example : tests check_8aaffd0a314c_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第三十二条（节选）　任何单位、个人不得擅自改变城市绿化规划用地性质，损坏绿化规划用地的地形、地貌、水体、植被和绿化景观。
普遍禁止
-/
def check_66e083786c55_32 : Rule := ⟨.publicActors, "任何单位、个人", "擅自改变城市绿化规划用地性质，损坏绿化规划用地的地形、地貌、水体、植被和绿化景观", true⟩
theorem rule_66e083786c55_32 (xs : List Entry) :
    review check_66e083786c55_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66e083786c55_32 x :=
  witness _ _
example : tests check_66e083786c55_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为的宣传引导，协助做好文明行为促进工作。
村居委员会职责
-/
def check_7e89b130f6b0_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为的宣传引导，协助做好文明行为促进工作", false⟩
theorem rule_7e89b130f6b0_5 (xs : List Entry) :
    review check_7e89b130f6b0_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7e89b130f6b0_5 x :=
  witness _ _
example : tests check_7e89b130f6b0_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第十七条（节选）　任何单位和个人不得损毁、改变或者擅自移动保护区地理界标、警示标志和隔离防护设施。
普遍禁止
-/
def check_c3ea6ddcb00c_17 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、改变或者擅自移动保护区地理界标、警示标志和隔离防护设施", true⟩
theorem rule_c3ea6ddcb00c_17 (xs : List Entry) :
    review check_c3ea6ddcb00c_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c3ea6ddcb00c_17 x :=
  witness _ _
example : tests check_c3ea6ddcb00c_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
