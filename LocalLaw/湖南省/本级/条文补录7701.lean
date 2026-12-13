import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第三条（节选）　防震减灾工作，按照预防为主、防御与救助相结合的方针，
协同原则与两端核对
-/
def check_119536dbe657_3 : Rule :=
  ⟨"防震减灾工作，按照", "防御", "救助", .combine⟩
theorem rule_119536dbe657_3 (e : Evidence) :
    review check_119536dbe657_3 e = .matched ↔ confirmed check_119536dbe657_3 e :=
  matched_iff check_119536dbe657_3 e
example : tests check_119536dbe657_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《湖南省民族自治地方科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884d9483cda
原文节选
第二条（节选）　民族自治地方科学技术进步实行自治机关自主管理和上级国家机关扶持帮助相结合，
协同原则与两端核对
-/
def check_704c6151e89b_2 : Rule :=
  ⟨"民族自治地方科学技术进步实行", "自治机关自主管理", "上级国家机关扶持帮助", .combine⟩
theorem rule_704c6151e89b_2 (e : Evidence) :
    review check_704c6151e89b_2 e = .matched ↔ confirmed check_704c6151e89b_2 e :=
  matched_iff check_704c6151e89b_2 e
example : tests check_704c6151e89b_2 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第三条（节选）　货运车辆超限超载治理工作坚持政府领导、部门联动、源头管控与通行监管相结合的原则。
协同原则与两端核对
-/
def check_58d2dc9e7847_3 : Rule :=
  ⟨"货运车辆超限超载治理工作坚持", "源头管控", "通行监管", .combine⟩
theorem rule_58d2dc9e7847_3 (e : Evidence) :
    review check_58d2dc9e7847_3 e = .matched ↔ confirmed check_58d2dc9e7847_3 e :=
  matched_iff check_58d2dc9e7847_3 e
example : tests check_58d2dc9e7847_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第三条（节选）　消费者权益保护实行国家保护、社会监督和经营者自律相结合。
协同原则与两端核对
-/
def check_9719d3949c56_3 : Rule :=
  ⟨"消费者权益保护实行", "社会监督", "经营者自律", .combine⟩
theorem rule_9719d3949c56_3 (e : Evidence) :
    review check_9719d3949c56_3 e = .matched ↔ confirmed check_9719d3949c56_3 e :=
  matched_iff check_9719d3949c56_3 e
example : tests check_9719d3949c56_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
