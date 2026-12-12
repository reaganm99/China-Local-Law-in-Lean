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

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第四条（节选）　村民委员会、居民委员会应当配合做好历史文化名城保护工作。
村居委员会职责
-/
def check_25ca18dd5896_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "配合做好历史文化名城保护工作", false⟩
theorem rule_25ca18dd5896_4 (xs : List Entry) :
    review check_25ca18dd5896_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_25ca18dd5896_4 x :=
  witness _ _
example : tests check_25ca18dd5896_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《潍坊市志愿服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e072919484aa6
原文节选
第四条（节选）　居民委员会、村民委员会应当鼓励和引导辖区居民、村民和单位参与志愿服务活动。
村居委员会职责
-/
def check_b454a8964a22_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "鼓励和引导辖区居民、村民和单位参与志愿服务活动", false⟩
theorem rule_b454a8964a22_4 (xs : List Entry) :
    review check_b454a8964a22_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b454a8964a22_4 x :=
  witness _ _
example : tests check_b454a8964a22_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第五条（节选）　村民委员会、居民委员会应当加强文明行为宣传、教育和引导，协助做好文明行为促进工作。
村居委员会职责
-/
def check_13f2540452ed_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强文明行为宣传、教育和引导，协助做好文明行为促进工作", false⟩
theorem rule_13f2540452ed_5 (xs : List Entry) :
    review check_13f2540452ed_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13f2540452ed_5 x :=
  witness _ _
example : tests check_13f2540452ed_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第八条（节选）　任何单位和个人不得损毁或者破坏海岸带防灾减灾设施设备。
普遍禁止
-/
def check_52b38420a9d9_8 : Rule := ⟨.publicActors, "任何单位和个人", "损毁或者破坏海岸带防灾减灾设施设备", true⟩
theorem rule_52b38420a9d9_8 (xs : List Entry) :
    review check_52b38420a9d9_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52b38420a9d9_8 x :=
  witness _ _
example : tests check_52b38420a9d9_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第二十八条（节选）　任何单位和个人不得擅自或者过量开采地下水。
普遍禁止
-/
def check_52b38420a9d9_28 : Rule := ⟨.publicActors, "任何单位和个人", "擅自或者过量开采地下水", true⟩
theorem rule_52b38420a9d9_28 (xs : List Entry) :
    review check_52b38420a9d9_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52b38420a9d9_28 x :=
  witness _ _
example : tests check_52b38420a9d9_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文节选
第四条（节选）　村（居）民委员会应当协助人民政府做好剧毒、高毒农药的相关工作。
村居委员会职责
-/
def check_0f345feee653_4 : Rule := ⟨.committees, "村（居）民委员会", "协助人民政府做好剧毒、高毒农药的相关工作", false⟩
theorem rule_0f345feee653_4 (xs : List Entry) :
    review check_0f345feee653_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f345feee653_4 x :=
  witness _ _
example : tests check_0f345feee653_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
