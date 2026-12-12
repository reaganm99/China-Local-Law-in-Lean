import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第二十三条（节选）　对危害工业遗产保护单位安全、破坏工业遗产保护单位历史风貌和环境风貌的建筑物、构筑物，所在地人民政府应当及时调查处理，
履行时间限定核对
-/
def check_50efdab57984_23 : Rule :=
  ⟨"对危害工业遗产保护单位安全、破坏工业遗产保护单位历史风貌和环境风貌的建筑物、构筑物，所在地人民政府应当", "调查处理", .timely, none⟩
theorem rule_50efdab57984_23 (e : Evidence) :
    review check_50efdab57984_23 e = .met ↔ fulfilled check_50efdab57984_23 e :=
  met_iff check_50efdab57984_23 e
example : tests check_50efdab57984_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第十条（节选）　房屋实际使用人或者管理人发现有危害或者影响房屋安全情形的，应当及时告知房屋所有权人。
履行时间限定核对
-/
def check_706422380809_10 : Rule :=
  ⟨"房屋实际使用人或者管理人发现有危害或者影响房屋安全情形的，应当", "告知房屋所有权人", .timely, none⟩
theorem rule_706422380809_10 (e : Evidence) :
    review check_706422380809_10 e = .met ↔ fulfilled check_706422380809_10 e :=
  met_iff check_706422380809_10 e
example : tests check_706422380809_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
