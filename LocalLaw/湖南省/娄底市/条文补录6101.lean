import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第五条（节选）　娄星区人民政府设立的仙女寨区域管理机构，履行以下主要职责：（一）宣传贯彻有关仙女寨区域保护和管理的法律、法规；（二）组织调查仙女寨区域内的自然和人文资源，建立数据档案；
列举前两项归类核对
-/
def check_4f09f67f024d_5 : Rule :=
  ⟨"娄星区人民政府设立的仙女寨区域管理机构，履行以下主要职责", .member, "宣传贯彻有关仙女寨区域保护和管理的法律、法规", "组织调查仙女寨区域内的自然和人文资源，建立数据档案"⟩
theorem rule_4f09f67f024d_5 (e : Evidence) (i : Position) :
    review check_4f09f67f024d_5 e i = .listed ↔
    e.applies check_4f09f67f024d_5 i (words check_4f09f67f024d_5 i) = .yes ∧
    e.fact check_4f09f67f024d_5 i (words check_4f09f67f024d_5 i) = .yes :=
  positive_iff check_4f09f67f024d_5 e i
example : tests check_4f09f67f024d_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第九条（节选）　市人民政府统一领导孙水河保护工作，履行以下主要职责：（一）将孙水河保护纳入国民经济和社会发展计划；（二）组织孙水河保护规划的制定与实施；
列举前两项归类核对
-/
def check_eda45f650239_9 : Rule :=
  ⟨"市人民政府统一领导孙水河保护工作，履行以下主要职责", .member, "将孙水河保护纳入国民经济和社会发展计划", "组织孙水河保护规划的制定与实施"⟩
theorem rule_eda45f650239_9 (e : Evidence) (i : Position) :
    review check_eda45f650239_9 e i = .listed ↔
    e.applies check_eda45f650239_9 i (words check_eda45f650239_9 i) = .yes ∧
    e.fact check_eda45f650239_9 i (words check_eda45f650239_9 i) = .yes :=
  positive_iff check_eda45f650239_9 e i
example : tests check_eda45f650239_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第十条（节选）　孙水河流域县级人民政府履行以下主要职责：（一）将本行政区域内孙水河保护纳入国民经济和社会发展计划；（二）统筹协调本行政区域内孙水河保护事务，建立对违法行为的举报受理机制，对本行政区域内孙水河保护工作负责；
列举前两项归类核对
-/
def check_eda45f650239_10 : Rule :=
  ⟨"孙水河流域县级人民政府履行以下主要职责", .member, "将本行政区域内孙水河保护纳入国民经济和社会发展计划", "统筹协调本行政区域内孙水河保护事务，建立对违法行为的举报受理机制，对本行政区域内孙水河保护工作负责"⟩
theorem rule_eda45f650239_10 (e : Evidence) (i : Position) :
    review check_eda45f650239_10 e i = .listed ↔
    e.applies check_eda45f650239_10 i (words check_eda45f650239_10 i) = .yes ∧
    e.fact check_eda45f650239_10 i (words check_eda45f650239_10 i) = .yes :=
  positive_iff check_eda45f650239_10 e i
example : tests check_eda45f650239_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第六条（节选）　其主要职责是：（一）宣传、贯彻有关风景名胜区保护和管理的法律、法规；（二）参与编制并具体实施风景名胜区总体规划、详细规划，合理开发、科学利用风景名胜资源；
列举前两项归类核对
-/
def check_b65071f4cc50_6 : Rule :=
  ⟨"其主要职责是", .member, "宣传、贯彻有关风景名胜区保护和管理的法律、法规", "参与编制并具体实施风景名胜区总体规划、详细规划，合理开发、科学利用风景名胜资源"⟩
theorem rule_b65071f4cc50_6 (e : Evidence) (i : Position) :
    review check_b65071f4cc50_6 e i = .listed ↔
    e.applies check_b65071f4cc50_6 i (words check_b65071f4cc50_6 i) = .yes ∧
    e.fact check_b65071f4cc50_6 i (words check_b65071f4cc50_6 i) = .yes :=
  positive_iff check_b65071f4cc50_6 e i
example : tests check_b65071f4cc50_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
