import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第二十一条（节选）　镇人民政府、街道办事处协助区（市）交通运输主管部门做好县道、乡道的保护工作，并负责做好本行政区域内村道的保护工作，发现危害村道安全行为的，应当当场予以制止或者要求限期改正，
履行时间限定核对
-/
def check_896bd4a8338d_21 : Rule :=
  ⟨"镇人民政府、街道办事处协助区（市）交通运输主管部门做好县道、乡道的保护工作，并负责做好本行政区域内村道的保护工作，发现危害村道安全行为的，应当", "予以制止或者要求限期改正", .onSite, none⟩
theorem rule_896bd4a8338d_21 (e : Evidence) :
    review check_896bd4a8338d_21 e = .met ↔ fulfilled check_896bd4a8338d_21 e :=
  met_iff check_896bd4a8338d_21 e
example : tests check_896bd4a8338d_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第四十五条（节选）　地方性法规批准后，枣庄市人民代表大会常务委员会公报、枣庄日报以及枣庄市人大门户网站应当及时刊载。
履行时间限定核对
-/
def check_1a1ff0c24bb8_45 : Rule :=
  ⟨"地方性法规批准后，枣庄市人民代表大会常务委员会公报、枣庄日报以及枣庄市人大门户网站应当", "刊载", .timely, none⟩
theorem rule_1a1ff0c24bb8_45 (e : Evidence) :
    review check_1a1ff0c24bb8_45 e = .met ↔ fulfilled check_1a1ff0c24bb8_45 e :=
  met_iff check_1a1ff0c24bb8_45 e
example : tests check_1a1ff0c24bb8_45 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
