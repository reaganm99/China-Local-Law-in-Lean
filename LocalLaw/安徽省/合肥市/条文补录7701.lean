import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第三条（节选）　养犬管理实行严格管理、禁限结合、养犬人自律和公众监督相结合的原则。
协同原则与两端核对
-/
def check_0ed234e1bec3_3 : Rule :=
  ⟨"养犬管理实行", "养犬人自律", "公众监督", .combine⟩
theorem rule_0ed234e1bec3_3 (e : Evidence) :
    review check_0ed234e1bec3_3 e = .matched ↔ confirmed check_0ed234e1bec3_3 e :=
  matched_iff check_0ed234e1bec3_3 e
example : tests check_0ed234e1bec3_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第四条（节选）　城市用水坚持开源与节流并重的原则，
并重原则与两端核对
-/
def check_218386b4a27e_4 : Rule :=
  ⟨"城市用水坚持", "开源", "节流", .equalWeight⟩
theorem rule_218386b4a27e_4 (e : Evidence) :
    review check_218386b4a27e_4 e = .matched ↔ confirmed check_218386b4a27e_4 e :=
  matched_iff check_218386b4a27e_4 e
example : tests check_218386b4a27e_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第三条（节选）　市容和环境卫生工作，实行统一领导、分级负责、以块为主、条块结合、专业人员管理与群众管理相结合、教育与处罚相结合的原则。
协同原则与两端核对
-/
def check_de04d8fbddfd_3 : Rule :=
  ⟨"市容和环境卫生工作，实行", "专业人员管理", "群众管理", .combine⟩
theorem rule_de04d8fbddfd_3 (e : Evidence) :
    review check_de04d8fbddfd_3 e = .matched ↔ confirmed check_de04d8fbddfd_3 e :=
  matched_iff check_de04d8fbddfd_3 e
example : tests check_de04d8fbddfd_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第三条（节选）　文明行为促进工作应当坚持法治和德治相结合，
协同原则与两端核对
-/
def check_78a127bf9176_3 : Rule :=
  ⟨"文明行为促进工作应当坚持", "法治", "德治", .combine⟩
theorem rule_78a127bf9176_3 (e : Evidence) :
    review check_78a127bf9176_3 e = .matched ↔ confirmed check_78a127bf9176_3 e :=
  matched_iff check_78a127bf9176_3 e
example : tests check_78a127bf9176_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第三条（节选）　防震减灾工作应当坚持预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_4c977261ece8_3 : Rule :=
  ⟨"防震减灾工作应当坚持", "防御", "救助", .combine⟩
theorem rule_4c977261ece8_3 (e : Evidence) :
    review check_4c977261ece8_3 e = .matched ↔ confirmed check_4c977261ece8_3 e :=
  matched_iff check_4c977261ece8_3 e
example : tests check_4c977261ece8_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
