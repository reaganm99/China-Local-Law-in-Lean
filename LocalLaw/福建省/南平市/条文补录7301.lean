import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第三条（节选）　本办法所称城市绿地，是指以自然植被和人工植被为主要存在形态的城市用地。
定义的属类与限定语核对
-/
def check_fb5617368fec_3 : Rule :=
  ⟨"城市绿地", "以自然植被和人工植被为主要存在形态", "城市用地", []⟩
theorem rule_fb5617368fec_3 (e : Evidence) :
    review check_fb5617368fec_3 e = .matched ↔ fits check_fb5617368fec_3 e :=
  matched_iff check_fb5617368fec_3 e
example : tests check_fb5617368fec_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第三条（节选）　本办法所称户外广告设施，是指利用户外场所、空间、设施等设置的各种形式的广告设施。
定义的属类与限定语核对
-/
def check_2d0f699c5cce_3 : Rule :=
  ⟨"户外广告设施", "利用户外场所、空间、设施等设置的各种形式", "广告设施", []⟩
theorem rule_2d0f699c5cce_3 (e : Evidence) :
    review check_2d0f699c5cce_3 e = .matched ↔ fits check_2d0f699c5cce_3 e :=
  matched_iff check_2d0f699c5cce_3 e
example : tests check_2d0f699c5cce_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
