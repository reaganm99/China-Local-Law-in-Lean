import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第三十一条（节选）　历史建筑根据其历史、艺术、科学、社会、文化等价值以及建成年代等情况实行分类保护，并在其保护标志上标明保护类别：（一）对历史、艺术、科学、社会、文化等价值高，具有典型代表性的历史建筑实行特殊保护，其结构体系、立面、平面布局和有特色的内部装饰不得改变；（二）对历史、艺术、科学、社会、文化等价值较高，具有一定代表性的历史建筑实行重点保护，其结构体系和立面不得改变；
按共同前提逐项核对前两项归属
-/
def check_1b54e1fab548_31 : Rule :=
  ⟨"历史建筑根据其历史、艺术、科学、社会、文化等价值以及建成年代等情况实行分类保护，并在其保护标志上标明保护类别", .member, "对历史、艺术、科学、社会、文化等价值高，具有典型代表性的历史建筑实行特殊保护，其结构体系、立面、平面布局和有特色的内部装饰不得改变", "对历史、艺术、科学、社会、文化等价值较高，具有一定代表性的历史建筑实行重点保护，其结构体系和立面不得改变"⟩
theorem rule_1b54e1fab548_31 (e : Evidence) (i : Position) :
    review check_1b54e1fab548_31 e i = .listed ↔
    e.applies check_1b54e1fab548_31 i (words check_1b54e1fab548_31 i) = .yes ∧
    e.fact check_1b54e1fab548_31 i (words check_1b54e1fab548_31 i) = .yes :=
  positive_iff check_1b54e1fab548_31 e i
example : tests check_1b54e1fab548_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第二十六条（节选）　禁止在下列建筑内设置合用场所：（一）生产、储存、经营易燃易爆危险品的建筑；（二）按照消防技术标准建筑耐火等级为三级以下的建筑；
按共同前提逐项核对前两项归属
-/
def check_41fd782ea5b0_26 : Rule :=
  ⟨"禁止在下列建筑内设置合用场所", .member, "生产、储存、经营易燃易爆危险品的建筑", "按照消防技术标准建筑耐火等级为三级以下的建筑"⟩
theorem rule_41fd782ea5b0_26 (e : Evidence) (i : Position) :
    review check_41fd782ea5b0_26 e i = .listed ↔
    e.applies check_41fd782ea5b0_26 i (words check_41fd782ea5b0_26 i) = .yes ∧
    e.fact check_41fd782ea5b0_26 i (words check_41fd782ea5b0_26 i) = .yes :=
  positive_iff check_41fd782ea5b0_26 e i
example : tests check_41fd782ea5b0_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第二十七条（节选）　管道燃气设施的维修由燃气经营企业负责，维修费用按照下列规定承担：（一）居民用户：以计量表的表前阀为界，表前阀前（含表前阀）的由燃气经营企业承担，表前阀后的由用户承担；（二）工业及其他用户：中压管道供气用户以城市燃气中压管道支线阀门为界，自燃气供应厂（站）至支线阀门以前的（含支线阀门）由燃气经营企业承担，支线阀门以后的（含调压室、调压器）由用户承担；低压管道供气用户以围墙或者建筑物外缘为界，围墙或者建筑物以内的由用户承担。
按共同前提逐项核对前两项归属
-/
def check_dfc427545f59_27 : Rule :=
  ⟨"管道燃气设施的维修由燃气经营企业负责，维修费用按照下列规定承担", .member, "居民用户：以计量表的表前阀为界，表前阀前（含表前阀）的由燃气经营企业承担，表前阀后的由用户承担", "工业及其他用户：中压管道供气用户以城市燃气中压管道支线阀门为界，自燃气供应厂（站）至支线阀门以前的（含支线阀门）由燃气经营企业承担，支线阀门以后的（含调压室、调压器）由用户承担；低压管道供气用户以围墙或者建筑物外缘为界，围墙或者建筑物以内的由用户承担"⟩
theorem rule_dfc427545f59_27 (e : Evidence) (i : Position) :
    review check_dfc427545f59_27 e i = .listed ↔
    e.applies check_dfc427545f59_27 i (words check_dfc427545f59_27 i) = .yes ∧
    e.fact check_dfc427545f59_27 i (words check_dfc427545f59_27 i) = .yes :=
  positive_iff check_dfc427545f59_27 e i
example : tests check_dfc427545f59_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
