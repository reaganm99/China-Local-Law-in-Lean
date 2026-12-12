import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第十条（节选）　每年5月为本市全民健身月，市、县（市）区体育主管部门和其他有关部门、企业事业单位、社会组织应当在全民健身月开展以下活动：（一）多种形式的全民健身宣传活动；（二）各类免费健身指导服务；
列举前两项分别核对
-/
def check_4e84499d2e10_10 : Rule :=
  ⟨"每年5月为本市全民健身月，市、县（市）区体育主管部门和其他有关部门、企业事业单位、社会组织应当在全民健身月开展以下活动", .must, "多种形式的全民健身宣传活动", "各类免费健身指导服务"⟩
theorem rule_4e84499d2e10_10 (e : Evidence) (i : Position) :
    review check_4e84499d2e10_10 e i = .fulfilled ↔
    e.applies check_4e84499d2e10_10 i (words check_4e84499d2e10_10 i) = .yes ∧
    e.fact check_4e84499d2e10_10 i (words check_4e84499d2e10_10 i) = .yes :=
  positive_iff check_4e84499d2e10_10 e i
example : tests check_4e84499d2e10_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第二十条（节选）　历史城区、历史文化街区保护责任人应当按照保护规划和下列要求履行保护责任：（一）组织开展日常巡查，及时制止危害历史文化名城保护对象的行为；（二）保持保护范围内建筑物、构筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性；
列举前两项分别核对
-/
def check_c0619fd4103b_20 : Rule :=
  ⟨"历史城区、历史文化街区保护责任人应当按照保护规划和下列要求履行保护责任", .must, "组织开展日常巡查，及时制止危害历史文化名城保护对象的行为", "保持保护范围内建筑物、构筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性"⟩
theorem rule_c0619fd4103b_20 (e : Evidence) (i : Position) :
    review check_c0619fd4103b_20 e i = .fulfilled ↔
    e.applies check_c0619fd4103b_20 i (words check_c0619fd4103b_20 i) = .yes ∧
    e.fact check_c0619fd4103b_20 i (words check_c0619fd4103b_20 i) = .yes :=
  positive_iff check_c0619fd4103b_20 e i
example : tests check_c0619fd4103b_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第十一条（节选）　西夏陵实行整体保护，保护对象包括：（一）帝陵；（二）陪葬墓；
列举前两项归类核对
-/
def check_0214f6837fd9_11 : Rule :=
  ⟨"西夏陵实行整体保护，保护对象包括", .member, "帝陵", "陪葬墓"⟩
theorem rule_0214f6837fd9_11 (e : Evidence) (i : Position) :
    review check_0214f6837fd9_11 e i = .listed ↔
    e.applies check_0214f6837fd9_11 i (words check_0214f6837fd9_11 i) = .yes ∧
    e.fact check_0214f6837fd9_11 i (words check_0214f6837fd9_11 i) = .yes :=
  positive_iff check_0214f6837fd9_11 e i
example : tests check_0214f6837fd9_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
