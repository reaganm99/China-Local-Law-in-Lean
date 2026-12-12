import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第十条（节选）　市人民代表大会会议举行前，召开预备会议，预备会议议程包括：（一）选举主席团和秘书长；（二）表决会议议程草案；
列举前两项归类核对
-/
def check_89354d4785b3_10 : Rule :=
  ⟨"市人民代表大会会议举行前，召开预备会议，预备会议议程包括", .member, "选举主席团和秘书长", "表决会议议程草案"⟩
theorem rule_89354d4785b3_10 (e : Evidence) (i : Position) :
    review check_89354d4785b3_10 e i = .listed ↔
    e.applies check_89354d4785b3_10 i (words check_89354d4785b3_10 i) = .yes ∧
    e.fact check_89354d4785b3_10 i (words check_89354d4785b3_10 i) = .yes :=
  positive_iff check_89354d4785b3_10 e i
example : tests check_89354d4785b3_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第十五条（节选）　从事水工程管理的单位和个人，其主要职责是：（一）按水工程管理规范要求，制订日常管理规则，做好水工程检查、观测等工作，并建立完整的水工程管理档案；（二）维修养护水工程及其附属设备，确保水工程设施正常运行；
列举前两项归类核对
-/
def check_2a1923a44b40_15 : Rule :=
  ⟨"从事水工程管理的单位和个人，其主要职责是", .member, "按水工程管理规范要求，制订日常管理规则，做好水工程检查、观测等工作，并建立完整的水工程管理档案", "维修养护水工程及其附属设备，确保水工程设施正常运行"⟩
theorem rule_2a1923a44b40_15 (e : Evidence) (i : Position) :
    review check_2a1923a44b40_15 e i = .listed ↔
    e.applies check_2a1923a44b40_15 i (words check_2a1923a44b40_15 i) = .yes ∧
    e.fact check_2a1923a44b40_15 i (words check_2a1923a44b40_15 i) = .yes :=
  positive_iff check_2a1923a44b40_15 e i
example : tests check_2a1923a44b40_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第十一条（节选）　本市的海丝史迹包括：（一）圣寿宝塔、迥龙桥及邢港码头、怀安接官道码头、潭头登文道码头等海（河）港设施；（二）怀安窑址、闽清义窑等对外贸易商品生产基地；
列举前两项归类核对
-/
def check_04200050cec4_11 : Rule :=
  ⟨"本市的海丝史迹包括", .member, "圣寿宝塔、迥龙桥及邢港码头、怀安接官道码头、潭头登文道码头等海（河）港设施", "怀安窑址、闽清义窑等对外贸易商品生产基地"⟩
theorem rule_04200050cec4_11 (e : Evidence) (i : Position) :
    review check_04200050cec4_11 e i = .listed ↔
    e.applies check_04200050cec4_11 i (words check_04200050cec4_11 i) = .yes ∧
    e.fact check_04200050cec4_11 i (words check_04200050cec4_11 i) = .yes :=
  positive_iff check_04200050cec4_11 e i
example : tests check_04200050cec4_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第三条（节选）　本规定所称的闽菜技艺文化，是指闽菜在福州形成、发展过程中所产生的地方饮食文化的总称，包括：（一）刀功、烹饪、果蔬雕刻、装盘美术等制作技艺；（二）传统饮食习俗；
列举前两项归类核对
-/
def check_00618cc66b09_3 : Rule :=
  ⟨"本规定所称的闽菜技艺文化，是指闽菜在福州形成、发展过程中所产生的地方饮食文化的总称，包括", .member, "刀功、烹饪、果蔬雕刻、装盘美术等制作技艺", "传统饮食习俗"⟩
theorem rule_00618cc66b09_3 (e : Evidence) (i : Position) :
    review check_00618cc66b09_3 e i = .listed ↔
    e.applies check_00618cc66b09_3 i (words check_00618cc66b09_3 i) = .yes ∧
    e.fact check_00618cc66b09_3 i (words check_00618cc66b09_3 i) = .yes :=
  positive_iff check_00618cc66b09_3 e i
example : tests check_00618cc66b09_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
