import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第六条（节选）　传统村落所在地的乡（镇）人民政府、街道办事处履行下列职责：（一）配合编制、实施传统村落保护与利用规划和实施方案；（二）负责传统村落的管理、维护、风貌整治；
列举前两项归类核对
-/
def check_1a9fd1a0ccfc_6 : Rule :=
  ⟨"传统村落所在地的乡（镇）人民政府、街道办事处履行下列职责", .member, "配合编制、实施传统村落保护与利用规划和实施方案", "负责传统村落的管理、维护、风貌整治"⟩
theorem rule_1a9fd1a0ccfc_6 (e : Evidence) (i : Position) :
    review check_1a9fd1a0ccfc_6 e i = .listed ↔
    e.applies check_1a9fd1a0ccfc_6 i (words check_1a9fd1a0ccfc_6 i) = .yes ∧
    e.fact check_1a9fd1a0ccfc_6 i (words check_1a9fd1a0ccfc_6 i) = .yes :=
  positive_iff check_1a9fd1a0ccfc_6 e i
example : tests check_1a9fd1a0ccfc_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第十一条（节选）　森林、林木、林地和草原的经营管理单位和个人，自然保护地、风景名胜区等区域的管理机构以及在森林防火区和草原从事生产经营活动的单位和个人应当履行下列职责：（一）建立森林草原防火责任制，划定森林草原防火责任区，明确森林草原防火责任人；（二）开展森林草原防灭火安全知识宣传教育；
列举前两项分别核对
-/
def check_e735523eaed2_11 : Rule :=
  ⟨"森林、林木、林地和草原的经营管理单位和个人，自然保护地、风景名胜区等区域的管理机构以及在森林防火区和草原从事生产经营活动的单位和个人应当履行下列职责", .must, "建立森林草原防火责任制，划定森林草原防火责任区，明确森林草原防火责任人", "开展森林草原防灭火安全知识宣传教育"⟩
theorem rule_e735523eaed2_11 (e : Evidence) (i : Position) :
    review check_e735523eaed2_11 e i = .fulfilled ↔
    e.applies check_e735523eaed2_11 i (words check_e735523eaed2_11 i) = .yes ∧
    e.fact check_e735523eaed2_11 i (words check_e735523eaed2_11 i) = .yes :=
  positive_iff check_e735523eaed2_11 e i
example : tests check_e735523eaed2_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
