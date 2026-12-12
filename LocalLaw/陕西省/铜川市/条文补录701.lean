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

/- 《铜川市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e4e41390d15
原文节选
第二条（节选）　乡（镇）人民政府、街道办事处应当支持辖区内中医药的推广、应用，发挥中医药在基层健康服务中的作用。
乡镇和街道职责
-/
def check_f2ddba0326f9_2 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "支持辖区内中医药的推广、应用，发挥中医药在基层健康服务中的作用", false⟩
theorem rule_f2ddba0326f9_2 (xs : List Entry) :
    review check_f2ddba0326f9_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2ddba0326f9_2 x :=
  witness _ _
example : tests check_f2ddba0326f9_2 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第五条（节选）　居民委员会、村民委员会应当加强文明行为宣传和引导，积极开展文明行为促进工作。
村居委员会职责
-/
def check_f20c5e627f87_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "加强文明行为宣传和引导，积极开展文明行为促进工作", false⟩
theorem rule_f20c5e627f87_5 (xs : List Entry) :
    review check_f20c5e627f87_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f20c5e627f87_5 x :=
  witness _ _
example : tests check_f20c5e627f87_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第三十一条（节选）　居民委员会、村民委员会应当组织实施居民公约、村规民约，开展精神文明建设、移风易俗等工作，制止铺张浪费和相互攀比等行为。
村居委员会职责
-/
def check_f20c5e627f87_31 : Rule := ⟨.committees, "居民委员会、村民委员会", "组织实施居民公约、村规民约，开展精神文明建设、移风易俗等工作，制止铺张浪费和相互攀比等行为", false⟩
theorem rule_f20c5e627f87_31 (xs : List Entry) :
    review check_f20c5e627f87_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f20c5e627f87_31 x :=
  witness _ _
example : tests check_f20c5e627f87_31 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第三十三条（节选）　乡（镇）人民政府、街道办事处应当加强对生活垃圾分类管理责任人履行职责情况的监督。
乡镇和街道职责
-/
def check_b3e9e3a88205_33 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强对生活垃圾分类管理责任人履行职责情况的监督", false⟩
theorem rule_b3e9e3a88205_33 (xs : List Entry) :
    review check_b3e9e3a88205_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3e9e3a88205_33 x :=
  witness _ _
example : tests check_b3e9e3a88205_33 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第十三条（节选）　任何组织和个人不得损毁照金革命旧址的保护标志和界碑。
普遍禁止
-/
def check_0b59817a509b_13 : Rule := ⟨.publicActors, "任何组织和个人", "损毁照金革命旧址的保护标志和界碑", true⟩
theorem rule_0b59817a509b_13 (xs : List Entry) :
    review check_0b59817a509b_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b59817a509b_13 x :=
  witness _ _
example : tests check_0b59817a509b_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第十四条（节选）　任何单位和个人不得擅自移动、拆除、损毁魏长城保护标识、隔离设施和警示标志。
普遍禁止
-/
def check_81a53972a5c9_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、拆除、损毁魏长城保护标识、隔离设施和警示标志", true⟩
theorem rule_81a53972a5c9_14 (xs : List Entry) :
    review check_81a53972a5c9_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81a53972a5c9_14 x :=
  witness _ _
example : tests check_81a53972a5c9_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
