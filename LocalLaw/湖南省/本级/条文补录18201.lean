import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《《湖南省实施<中华人民共和国种子法>办法》》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df6bde4114de1
原文节选
第一条（节选）　根据《中华人民共和国种子法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_9e61bd5e16bb_1 : Rule :=
  ⟨"根据《中华人民共和国种子法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_9e61bd5e16bb_1 (e : Evidence) :
    review check_9e61bd5e16bb_1 e = .recorded ↔ e.scope check_9e61bd5e16bb_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9e61bd5e16bb_1 e = .yes ∧ e.record check_9e61bd5e16bb_1.action = .yes ∧
      e.follows check_9e61bd5e16bb_1.basis check_9e61bd5e16bb_1.action = .yes :=
  recorded_iff check_9e61bd5e16bb_1 e
example : tests check_9e61bd5e16bb_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第一条（节选）　根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合省人民代表大会的实际情况，制定本规则。
地方制定条款中的本地实际
-/
def check_af71b7de1f3a_1 : Rule :=
  ⟨"根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，", .circumstance, "结合省人民代表大会的实际情况", "制定本规则"⟩
theorem rule_af71b7de1f3a_1 (e : Evidence) :
    review check_af71b7de1f3a_1 e = .recorded ↔ e.scope check_af71b7de1f3a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_af71b7de1f3a_1 e = .yes ∧ e.record check_af71b7de1f3a_1.action = .yes ∧
      e.follows check_af71b7de1f3a_1.basis check_af71b7de1f3a_1.action = .yes :=
  recorded_iff check_af71b7de1f3a_1 e
example : tests check_af71b7de1f3a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第一条（节选）　根据《中华人民共和国可再生能源法》和其他有关法律的规定，结合本省农村实际，制定本条例。
地方制定条款中的本地实际
-/
def check_3c4cde2b26c8_1 : Rule :=
  ⟨"根据《中华人民共和国可再生能源法》和其他有关法律的规定，", .circumstance, "结合本省农村实际", "制定本条例"⟩
theorem rule_3c4cde2b26c8_1 (e : Evidence) :
    review check_3c4cde2b26c8_1 e = .recorded ↔ e.scope check_3c4cde2b26c8_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3c4cde2b26c8_1 e = .yes ∧ e.record check_3c4cde2b26c8_1.action = .yes ∧
      e.follows check_3c4cde2b26c8_1.basis check_3c4cde2b26c8_1.action = .yes :=
  recorded_iff check_3c4cde2b26c8_1 e
example : tests check_3c4cde2b26c8_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，结合本省实际，制定本细则。
地方制定条款中的本地实际
-/
def check_27397d0c188a_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，", .circumstance, "结合本省实际", "制定本细则"⟩
theorem rule_27397d0c188a_1 (e : Evidence) :
    review check_27397d0c188a_1 e = .recorded ↔ e.scope check_27397d0c188a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_27397d0c188a_1 e = .yes ∧ e.record check_27397d0c188a_1.action = .yes ∧
      e.follows check_27397d0c188a_1.basis check_27397d0c188a_1.action = .yes :=
  recorded_iff check_27397d0c188a_1 e
example : tests check_27397d0c188a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第一条（节选）　根据《中华人民共和国生态环境法典》和其他有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_f247cf0f2efd_1 : Rule :=
  ⟨"根据《中华人民共和国生态环境法典》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_f247cf0f2efd_1 (e : Evidence) :
    review check_f247cf0f2efd_1 e = .recorded ↔ e.scope check_f247cf0f2efd_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f247cf0f2efd_1 e = .yes ∧ e.record check_f247cf0f2efd_1.action = .yes ∧
      e.follows check_f247cf0f2efd_1.basis check_f247cf0f2efd_1.action = .yes :=
  recorded_iff check_f247cf0f2efd_1 e
example : tests check_f247cf0f2efd_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第一条（节选）　根据《中华人民共和国安全生产法》和其他有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_a33ab50857a3_1 : Rule :=
  ⟨"根据《中华人民共和国安全生产法》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_a33ab50857a3_1 (e : Evidence) :
    review check_a33ab50857a3_1 e = .recorded ↔ e.scope check_a33ab50857a3_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a33ab50857a3_1 e = .yes ∧ e.record check_a33ab50857a3_1.action = .yes ∧
      e.follows check_a33ab50857a3_1.basis check_a33ab50857a3_1.action = .yes :=
  recorded_iff check_a33ab50857a3_1 e
example : tests check_a33ab50857a3_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第一条（节选）　根据《中华人民共和国中小企业促进法》和其他有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_9df1f1e7481e_1 : Rule :=
  ⟨"根据《中华人民共和国中小企业促进法》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_9df1f1e7481e_1 (e : Evidence) :
    review check_9df1f1e7481e_1 e = .recorded ↔ e.scope check_9df1f1e7481e_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9df1f1e7481e_1 e = .yes ∧ e.record check_9df1f1e7481e_1.action = .yes ∧
      e.follows check_9df1f1e7481e_1.basis check_9df1f1e7481e_1.action = .yes :=
  recorded_iff check_9df1f1e7481e_1 e
example : tests check_9df1f1e7481e_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第一条（节选）　根据《中华人民共和国义务教育法》和其他有关法律、行政法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_86fa7b368847_1 : Rule :=
  ⟨"根据《中华人民共和国义务教育法》和其他有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_86fa7b368847_1 (e : Evidence) :
    review check_86fa7b368847_1 e = .recorded ↔ e.scope check_86fa7b368847_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_86fa7b368847_1 e = .yes ∧ e.record check_86fa7b368847_1.action = .yes ∧
      e.follows check_86fa7b368847_1.basis check_86fa7b368847_1.action = .yes :=
  recorded_iff check_86fa7b368847_1 e
example : tests check_86fa7b368847_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第一条（节选）　根据《中华人民共和国会计法》（以下简称会计法）和其他有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_a645d43621d8_1 : Rule :=
  ⟨"根据《中华人民共和国会计法》（以下简称会计法）和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_a645d43621d8_1 (e : Evidence) :
    review check_a645d43621d8_1 e = .recorded ↔ e.scope check_a645d43621d8_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a645d43621d8_1 e = .yes ∧ e.record check_a645d43621d8_1.action = .yes ∧
      e.follows check_a645d43621d8_1.basis check_a645d43621d8_1.action = .yes :=
  recorded_iff check_a645d43621d8_1 e
example : tests check_a645d43621d8_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第一条（节选）　根据《中华人民共和国促进科技成果转化法》和其他有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_47414119b925_1 : Rule :=
  ⟨"根据《中华人民共和国促进科技成果转化法》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_47414119b925_1 (e : Evidence) :
    review check_47414119b925_1 e = .recorded ↔ e.scope check_47414119b925_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_47414119b925_1 e = .yes ∧ e.record check_47414119b925_1.action = .yes ∧
      e.follows check_47414119b925_1.basis check_47414119b925_1.action = .yes :=
  recorded_iff check_47414119b925_1 e
example : tests check_47414119b925_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第一条（节选）　根据《中华人民共和国公共文化服务保障法》和其他有关法律、行政法规规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_09ac27ab7732_1 : Rule :=
  ⟨"根据《中华人民共和国公共文化服务保障法》和其他有关法律、行政法规规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_09ac27ab7732_1 (e : Evidence) :
    review check_09ac27ab7732_1 e = .recorded ↔ e.scope check_09ac27ab7732_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_09ac27ab7732_1 e = .yes ∧ e.record check_09ac27ab7732_1.action = .yes ∧
      e.follows check_09ac27ab7732_1.basis check_09ac27ab7732_1.action = .yes :=
  recorded_iff check_09ac27ab7732_1 e
example : tests check_09ac27ab7732_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第一条（节选）　根据《中华人民共和国公路法》（以下简称《公路法》）和有关法律、法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_34628f8b2e6d_1 : Rule :=
  ⟨"根据《中华人民共和国公路法》（以下简称《公路法》）和有关法律、法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_34628f8b2e6d_1 (e : Evidence) :
    review check_34628f8b2e6d_1 e = .recorded ↔ e.scope check_34628f8b2e6d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_34628f8b2e6d_1 e = .yes ∧ e.record check_34628f8b2e6d_1.action = .yes ∧
      e.follows check_34628f8b2e6d_1.basis check_34628f8b2e6d_1.action = .yes :=
  recorded_iff check_34628f8b2e6d_1 e
example : tests check_34628f8b2e6d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第一条（节选）　根据《中华人民共和国农业技术推广法》的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_0850954ee4bd_1 : Rule :=
  ⟨"根据《中华人民共和国农业技术推广法》的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_0850954ee4bd_1 (e : Evidence) :
    review check_0850954ee4bd_1 e = .recorded ↔ e.scope check_0850954ee4bd_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0850954ee4bd_1 e = .yes ∧ e.record check_0850954ee4bd_1.action = .yes ∧
      e.follows check_0850954ee4bd_1.basis check_0850954ee4bd_1.action = .yes :=
  recorded_iff check_0850954ee4bd_1 e
example : tests check_0850954ee4bd_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第一条（节选）　根据《中华人民共和国农村土地承包法》(以下简称《农村土地承包法》)，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_48c22238d545_1 : Rule :=
  ⟨"根据《中华人民共和国农村土地承包法》(以下简称《农村土地承包法》)，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_48c22238d545_1 (e : Evidence) :
    review check_48c22238d545_1 e = .recorded ↔ e.scope check_48c22238d545_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_48c22238d545_1 e = .yes ∧ e.record check_48c22238d545_1.action = .yes ∧
      e.follows check_48c22238d545_1.basis check_48c22238d545_1.action = .yes :=
  recorded_iff check_48c22238d545_1 e
example : tests check_48c22238d545_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第一条（节选）　根据《中华人民共和国农民专业合作社法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_f303f6afd141_1 : Rule :=
  ⟨"根据《中华人民共和国农民专业合作社法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_f303f6afd141_1 (e : Evidence) :
    review check_f303f6afd141_1 e = .recorded ↔ e.scope check_f303f6afd141_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f303f6afd141_1 e = .yes ∧ e.record check_f303f6afd141_1.action = .yes ∧
      e.follows check_f303f6afd141_1.basis check_f303f6afd141_1.action = .yes :=
  recorded_iff check_f303f6afd141_1 e
example : tests check_f303f6afd141_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第一条（节选）　根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》和其他有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_fc4674586c53_1 : Rule :=
  ⟨"根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_fc4674586c53_1 (e : Evidence) :
    review check_fc4674586c53_1 e = .recorded ↔ e.scope check_fc4674586c53_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fc4674586c53_1 e = .yes ∧ e.record check_fc4674586c53_1.action = .yes ∧
      e.follows check_fc4674586c53_1.basis check_fc4674586c53_1.action = .yes :=
  recorded_iff check_fc4674586c53_1 e
example : tests check_fc4674586c53_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第一条（节选）　根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》和其他有关法律、行政法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_291b9d3cfd4d_1 : Rule :=
  ⟨"根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》和其他有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_291b9d3cfd4d_1 (e : Evidence) :
    review check_291b9d3cfd4d_1 e = .recorded ↔ e.scope check_291b9d3cfd4d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_291b9d3cfd4d_1 e = .yes ∧ e.record check_291b9d3cfd4d_1.action = .yes ∧
      e.follows check_291b9d3cfd4d_1.basis check_291b9d3cfd4d_1.action = .yes :=
  recorded_iff check_291b9d3cfd4d_1 e
example : tests check_291b9d3cfd4d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第一条（节选）　根据《中华人民共和国土壤污染防治法》和其他有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_08778ddacb4f_1 : Rule :=
  ⟨"根据《中华人民共和国土壤污染防治法》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_08778ddacb4f_1 (e : Evidence) :
    review check_08778ddacb4f_1 e = .recorded ↔ e.scope check_08778ddacb4f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_08778ddacb4f_1 e = .yes ∧ e.record check_08778ddacb4f_1.action = .yes ∧
      e.follows check_08778ddacb4f_1.basis check_08778ddacb4f_1.action = .yes :=
  recorded_iff check_08778ddacb4f_1 e
example : tests check_08778ddacb4f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第一条（节选）　根据《中华人民共和国城乡规划法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_b1c5fb2e22f5_1 : Rule :=
  ⟨"根据《中华人民共和国城乡规划法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_b1c5fb2e22f5_1 (e : Evidence) :
    review check_b1c5fb2e22f5_1 e = .recorded ↔ e.scope check_b1c5fb2e22f5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b1c5fb2e22f5_1 e = .yes ∧ e.record check_b1c5fb2e22f5_1.action = .yes ∧
      e.follows check_b1c5fb2e22f5_1.basis check_b1c5fb2e22f5_1.action = .yes :=
  recorded_iff check_b1c5fb2e22f5_1 e
example : tests check_b1c5fb2e22f5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第一条（节选）　根据《中华人民共和国就业促进法》和其他有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_af64e3cfc67c_1 : Rule :=
  ⟨"根据《中华人民共和国就业促进法》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_af64e3cfc67c_1 (e : Evidence) :
    review check_af64e3cfc67c_1 e = .recorded ↔ e.scope check_af64e3cfc67c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_af64e3cfc67c_1 e = .yes ∧ e.record check_af64e3cfc67c_1.action = .yes ∧
      e.follows check_af64e3cfc67c_1.basis check_af64e3cfc67c_1.action = .yes :=
  recorded_iff check_af64e3cfc67c_1 e
example : tests check_af64e3cfc67c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第一条（节选）　根据《中华人民共和国工会法》（以下简称《工会法》）和有关法律、法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_5b42be4ab311_1 : Rule :=
  ⟨"根据《中华人民共和国工会法》（以下简称《工会法》）和有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_5b42be4ab311_1 (e : Evidence) :
    review check_5b42be4ab311_1 e = .recorded ↔ e.scope check_5b42be4ab311_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5b42be4ab311_1 e = .yes ∧ e.record check_5b42be4ab311_1.action = .yes ∧
      e.follows check_5b42be4ab311_1.basis check_5b42be4ab311_1.action = .yes :=
  recorded_iff check_5b42be4ab311_1 e
example : tests check_5b42be4ab311_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第一条（节选）　根据《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》和其他有关法律、法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_b1fc0502039e_1 : Rule :=
  ⟨"根据《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》和其他有关法律、法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_b1fc0502039e_1 (e : Evidence) :
    review check_b1fc0502039e_1 e = .recorded ↔ e.scope check_b1fc0502039e_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b1fc0502039e_1 e = .yes ∧ e.record check_b1fc0502039e_1.action = .yes ∧
      e.follows check_b1fc0502039e_1.basis check_b1fc0502039e_1.action = .yes :=
  recorded_iff check_b1fc0502039e_1 e
example : tests check_b1fc0502039e_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第一条（节选）　根据《中华人民共和国招标投标法》和国家其他有关法律法规规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_4067b4996b07_1 : Rule :=
  ⟨"根据《中华人民共和国招标投标法》和国家其他有关法律法规规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_4067b4996b07_1 (e : Evidence) :
    review check_4067b4996b07_1 e = .recorded ↔ e.scope check_4067b4996b07_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4067b4996b07_1 e = .yes ∧ e.record check_4067b4996b07_1.action = .yes ∧
      e.follows check_4067b4996b07_1.basis check_4067b4996b07_1.action = .yes :=
  recorded_iff check_4067b4996b07_1 e
example : tests check_4067b4996b07_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第一条（节选）　根据《中华人民共和国教师法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_971b2ff5f8e6_1 : Rule :=
  ⟨"根据《中华人民共和国教师法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_971b2ff5f8e6_1 (e : Evidence) :
    review check_971b2ff5f8e6_1 e = .recorded ↔ e.scope check_971b2ff5f8e6_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_971b2ff5f8e6_1 e = .yes ∧ e.record check_971b2ff5f8e6_1.action = .yes ∧
      e.follows check_971b2ff5f8e6_1.basis check_971b2ff5f8e6_1.action = .yes :=
  recorded_iff check_971b2ff5f8e6_1 e
example : tests check_971b2ff5f8e6_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第一条（节选）　根据《中华人民共和国旅游法》和其他有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_bfc04408d493_1 : Rule :=
  ⟨"根据《中华人民共和国旅游法》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_bfc04408d493_1 (e : Evidence) :
    review check_bfc04408d493_1 e = .recorded ↔ e.scope check_bfc04408d493_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bfc04408d493_1 e = .yes ∧ e.record check_bfc04408d493_1.action = .yes ∧
      e.follows check_bfc04408d493_1.basis check_bfc04408d493_1.action = .yes :=
  recorded_iff check_bfc04408d493_1 e
example : tests check_bfc04408d493_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第一条（节选）　根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_6e5d76538edc_1 : Rule :=
  ⟨"根据《中华人民共和国村民委员会组织法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_6e5d76538edc_1 (e : Evidence) :
    review check_6e5d76538edc_1 e = .recorded ↔ e.scope check_6e5d76538edc_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6e5d76538edc_1 e = .yes ∧ e.record check_6e5d76538edc_1.action = .yes ∧
      e.follows check_6e5d76538edc_1.basis check_6e5d76538edc_1.action = .yes :=
  recorded_iff check_6e5d76538edc_1 e
example : tests check_6e5d76538edc_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第一条（节选）　根据《中华人民共和国残疾人保障法》和其他有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_8ff6bb81b949_1 : Rule :=
  ⟨"根据《中华人民共和国残疾人保障法》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_8ff6bb81b949_1 (e : Evidence) :
    review check_8ff6bb81b949_1 e = .recorded ↔ e.scope check_8ff6bb81b949_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8ff6bb81b949_1 e = .yes ∧ e.record check_8ff6bb81b949_1.action = .yes ∧
      e.follows check_8ff6bb81b949_1.basis check_8ff6bb81b949_1.action = .yes :=
  recorded_iff check_8ff6bb81b949_1 e
example : tests check_8ff6bb81b949_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第一条（节选）　根据《中华人民共和国母婴保健法》（以下简称《母婴保健法》），结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_d836c11ece02_1 : Rule :=
  ⟨"根据《中华人民共和国母婴保健法》（以下简称《母婴保健法》），", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_d836c11ece02_1 (e : Evidence) :
    review check_d836c11ece02_1 e = .recorded ↔ e.scope check_d836c11ece02_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d836c11ece02_1 e = .yes ∧ e.record check_d836c11ece02_1.action = .yes ∧
      e.follows check_d836c11ece02_1.basis check_d836c11ece02_1.action = .yes :=
  recorded_iff check_d836c11ece02_1 e
example : tests check_d836c11ece02_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第一条（节选）　根据《中华人民共和国民办教育促进法》和《中华人民共和国民办教育促进法实施条例》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_72f84cd5052d_1 : Rule :=
  ⟨"根据《中华人民共和国民办教育促进法》和《中华人民共和国民办教育促进法实施条例》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_72f84cd5052d_1 (e : Evidence) :
    review check_72f84cd5052d_1 e = .recorded ↔ e.scope check_72f84cd5052d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_72f84cd5052d_1 e = .yes ∧ e.record check_72f84cd5052d_1.action = .yes ∧
      e.follows check_72f84cd5052d_1.basis check_72f84cd5052d_1.action = .yes :=
  recorded_iff check_72f84cd5052d_1 e
example : tests check_72f84cd5052d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第一条（节选）　根据《中华人民共和国民族区域自治法》和《国务院实施〈中华人民共和国民族区域自治法〉若干规定》，结合本省实际，制定本规定。
地方制定条款中的本地实际
-/
def check_643b93908dd5_1 : Rule :=
  ⟨"根据《中华人民共和国民族区域自治法》和《国务院实施〈中华人民共和国民族区域自治法〉若干规定》，", .circumstance, "结合本省实际", "制定本规定"⟩
theorem rule_643b93908dd5_1 (e : Evidence) :
    review check_643b93908dd5_1 e = .recorded ↔ e.scope check_643b93908dd5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_643b93908dd5_1 e = .yes ∧ e.record check_643b93908dd5_1.action = .yes ∧
      e.follows check_643b93908dd5_1.basis check_643b93908dd5_1.action = .yes :=
  recorded_iff check_643b93908dd5_1 e
example : tests check_643b93908dd5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第一条（节选）　据《中华人民共和国气象法》和其他有关法律、法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_33a8cb61dc35_1 : Rule :=
  ⟨"据《中华人民共和国气象法》和其他有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_33a8cb61dc35_1 (e : Evidence) :
    review check_33a8cb61dc35_1 e = .recorded ↔ e.scope check_33a8cb61dc35_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_33a8cb61dc35_1 e = .yes ∧ e.record check_33a8cb61dc35_1.action = .yes ∧
      e.follows check_33a8cb61dc35_1.basis check_33a8cb61dc35_1.action = .yes :=
  recorded_iff check_33a8cb61dc35_1 e
example : tests check_33a8cb61dc35_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第一条（节选）　根据《中华人民共和国水法》(以下简称水法)，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_85db4955626b_1 : Rule :=
  ⟨"根据《中华人民共和国水法》(以下简称水法)，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_85db4955626b_1 (e : Evidence) :
    review check_85db4955626b_1 e = .recorded ↔ e.scope check_85db4955626b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_85db4955626b_1 e = .yes ∧ e.record check_85db4955626b_1.action = .yes ∧
      e.follows check_85db4955626b_1.basis check_85db4955626b_1.action = .yes :=
  recorded_iff check_85db4955626b_1 e
example : tests check_85db4955626b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国法治宣传教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eb0a2cee11cc3
原文节选
第一条（节选）　根据《中华人民共和国法治宣传教育法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_2eaf0377d442_1 : Rule :=
  ⟨"根据《中华人民共和国法治宣传教育法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_2eaf0377d442_1 (e : Evidence) :
    review check_2eaf0377d442_1 e = .recorded ↔ e.scope check_2eaf0377d442_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2eaf0377d442_1 e = .yes ∧ e.record check_2eaf0377d442_1.action = .yes ∧
      e.follows check_2eaf0377d442_1.basis check_2eaf0377d442_1.action = .yes :=
  recorded_iff check_2eaf0377d442_1 e
example : tests check_2eaf0377d442_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第一条（节选）　根据《中华人民共和国消防法》（以下简称消防法），结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_043552042f00_1 : Rule :=
  ⟨"根据《中华人民共和国消防法》（以下简称消防法），", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_043552042f00_1 (e : Evidence) :
    review check_043552042f00_1 e = .recorded ↔ e.scope check_043552042f00_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_043552042f00_1 e = .yes ∧ e.record check_043552042f00_1.action = .yes ∧
      e.follows check_043552042f00_1.basis check_043552042f00_1.action = .yes :=
  recorded_iff check_043552042f00_1 e
example : tests check_043552042f00_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第一条（节选）　根据《中华人民共和国港口法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_45418695b22d_1 : Rule :=
  ⟨"根据《中华人民共和国港口法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_45418695b22d_1 (e : Evidence) :
    review check_45418695b22d_1 e = .recorded ↔ e.scope check_45418695b22d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_45418695b22d_1 e = .yes ∧ e.record check_45418695b22d_1.action = .yes ∧
      e.follows check_45418695b22d_1.basis check_45418695b22d_1.action = .yes :=
  recorded_iff check_45418695b22d_1 e
example : tests check_45418695b22d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第一条（节选）　根据《中华人民共和国献血法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_47a5c4ea0190_1 : Rule :=
  ⟨"根据《中华人民共和国献血法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_47a5c4ea0190_1 (e : Evidence) :
    review check_47a5c4ea0190_1 e = .recorded ↔ e.scope check_47a5c4ea0190_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_47a5c4ea0190_1 e = .yes ∧ e.record check_47a5c4ea0190_1.action = .yes ∧
      e.follows check_47a5c4ea0190_1.basis check_47a5c4ea0190_1.action = .yes :=
  recorded_iff check_47a5c4ea0190_1 e
example : tests check_47a5c4ea0190_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第一条（节选）　根据《中华人民共和国矿山安全法》(以下简称《矿山安全法》)的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_fd41d37ee818_1 : Rule :=
  ⟨"根据《中华人民共和国矿山安全法》(以下简称《矿山安全法》)的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_fd41d37ee818_1 (e : Evidence) :
    review check_fd41d37ee818_1 e = .recorded ↔ e.scope check_fd41d37ee818_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fd41d37ee818_1 e = .yes ∧ e.record check_fd41d37ee818_1.action = .yes ∧
      e.follows check_fd41d37ee818_1.basis check_fd41d37ee818_1.action = .yes :=
  recorded_iff check_fd41d37ee818_1 e
example : tests check_fd41d37ee818_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第一条（节选）　根据《中华人民共和国禁毒法》、《戒毒条例》及其他有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_796b1feae33f_1 : Rule :=
  ⟨"根据《中华人民共和国禁毒法》、《戒毒条例》及其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_796b1feae33f_1 (e : Evidence) :
    review check_796b1feae33f_1 e = .recorded ↔ e.scope check_796b1feae33f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_796b1feae33f_1 e = .yes ∧ e.record check_796b1feae33f_1.action = .yes ∧
      e.follows check_796b1feae33f_1.basis check_796b1feae33f_1.action = .yes :=
  recorded_iff check_796b1feae33f_1 e
example : tests check_796b1feae33f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第一条（节选）　根据《中华人民共和国突发事件应对法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_29affa43c86a_1 : Rule :=
  ⟨"根据《中华人民共和国突发事件应对法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_29affa43c86a_1 (e : Evidence) :
    review check_29affa43c86a_1 e = .recorded ↔ e.scope check_29affa43c86a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_29affa43c86a_1 e = .yes ∧ e.record check_29affa43c86a_1.action = .yes ∧
      e.follows check_29affa43c86a_1.basis check_29affa43c86a_1.action = .yes :=
  recorded_iff check_29affa43c86a_1 e
example : tests check_29affa43c86a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189fbe203782b4d
原文节选
第一条（节选）　根据《中华人民共和国红十字会法》和其他有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_d16895b023b7_1 : Rule :=
  ⟨"根据《中华人民共和国红十字会法》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_d16895b023b7_1 (e : Evidence) :
    review check_d16895b023b7_1 e = .recorded ↔ e.scope check_d16895b023b7_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d16895b023b7_1 e = .yes ∧ e.record check_d16895b023b7_1.action = .yes ∧
      e.follows check_d16895b023b7_1.basis check_d16895b023b7_1.action = .yes :=
  recorded_iff check_d16895b023b7_1 e
example : tests check_d16895b023b7_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第一条（节选）　根据《中华人民共和国老年人权益保障法》和其他有关法律、行政法规,结合本省实际,制定本办法。
地方制定条款中的本地实际
-/
def check_7771e2965c12_1 : Rule :=
  ⟨"根据《中华人民共和国老年人权益保障法》和其他有关法律、行政法规,", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_7771e2965c12_1 (e : Evidence) :
    review check_7771e2965c12_1 e = .recorded ↔ e.scope check_7771e2965c12_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7771e2965c12_1 e = .yes ∧ e.record check_7771e2965c12_1.action = .yes ∧
      e.follows check_7771e2965c12_1.basis check_7771e2965c12_1.action = .yes :=
  recorded_iff check_7771e2965c12_1 e
example : tests check_7771e2965c12_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a288383ef1
原文节选
第一条（节选）　根据《中华人民共和国节约能源法》（以下简称《节约能源法》）和其他有关法律、法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_4c35e58240bc_1 : Rule :=
  ⟨"根据《中华人民共和国节约能源法》（以下简称《节约能源法》）和其他有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_4c35e58240bc_1 (e : Evidence) :
    review check_4c35e58240bc_1 e = .recorded ↔ e.scope check_4c35e58240bc_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4c35e58240bc_1 e = .yes ∧ e.record check_4c35e58240bc_1.action = .yes ∧
      e.follows check_4c35e58240bc_1.basis check_4c35e58240bc_1.action = .yes :=
  recorded_iff check_4c35e58240bc_1 e
example : tests check_4c35e58240bc_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》（以下简称《道路交通安全法》）、《中华人民共和国道路交通安全法实施条例》（以下简称《实施条例》），结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_bd2f37a387fe_1 : Rule :=
  ⟨"根据《中华人民共和国道路交通安全法》（以下简称《道路交通安全法》）、《中华人民共和国道路交通安全法实施条例》（以下简称《实施条例》），", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_bd2f37a387fe_1 (e : Evidence) :
    review check_bd2f37a387fe_1 e = .recorded ↔ e.scope check_bd2f37a387fe_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bd2f37a387fe_1 e = .yes ∧ e.record check_bd2f37a387fe_1.action = .yes ∧
      e.follows check_bd2f37a387fe_1.basis check_bd2f37a387fe_1.action = .yes :=
  recorded_iff check_bd2f37a387fe_1 e
example : tests check_bd2f37a387fe_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第一条（节选）　根据《中华人民共和国非物质文化遗产法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_026da5afed9f_1 : Rule :=
  ⟨"根据《中华人民共和国非物质文化遗产法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_026da5afed9f_1 (e : Evidence) :
    review check_026da5afed9f_1 e = .recorded ↔ e.scope check_026da5afed9f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_026da5afed9f_1 e = .yes ∧ e.record check_026da5afed9f_1.action = .yes ∧
      e.follows check_026da5afed9f_1.basis check_026da5afed9f_1.action = .yes :=
  recorded_iff check_026da5afed9f_1 e
example : tests check_026da5afed9f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第一条（节选）　根据《中华人民共和国预防未成年人犯罪法》(以下简称预防未成年人犯罪法)和有关法律、行政法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_edab4d55ca21_1 : Rule :=
  ⟨"根据《中华人民共和国预防未成年人犯罪法》(以下简称预防未成年人犯罪法)和有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_edab4d55ca21_1 (e : Evidence) :
    review check_edab4d55ca21_1 e = .recorded ↔ e.scope check_edab4d55ca21_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_edab4d55ca21_1 e = .yes ∧ e.record check_edab4d55ca21_1.action = .yes ∧
      e.follows check_edab4d55ca21_1.basis check_edab4d55ca21_1.action = .yes :=
  recorded_iff check_edab4d55ca21_1 e
example : tests check_edab4d55ca21_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第一条（节选）　根据《中华人民共和国高等教育法》和其他有关法律、行政法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_d743c0f69e36_1 : Rule :=
  ⟨"根据《中华人民共和国高等教育法》和其他有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_d743c0f69e36_1 (e : Evidence) :
    review check_d743c0f69e36_1 e = .recorded ↔ e.scope check_d743c0f69e36_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d743c0f69e36_1 e = .yes ∧ e.record check_d743c0f69e36_1.action = .yes ∧
      e.follows check_d743c0f69e36_1.basis check_d743c0f69e36_1.action = .yes :=
  recorded_iff check_d743c0f69e36_1 e
example : tests check_d743c0f69e36_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第一条（节选）　为了做好征兵工作，保证兵员质量和征兵工作的顺利进行，根据《中华人民共和国兵役法》和国务院、中央军委《征兵工作条例》，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_aee67845f267_1 : Rule :=
  ⟨"为了做好征兵工作，保证兵员质量和征兵工作的顺利进行，根据《中华人民共和国兵役法》和国务院、中央军委《征兵工作条例》，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_aee67845f267_1 (e : Evidence) :
    review check_aee67845f267_1 e = .recorded ↔ e.scope check_aee67845f267_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_aee67845f267_1 e = .yes ∧ e.record check_aee67845f267_1.action = .yes ∧
      e.follows check_aee67845f267_1.basis check_aee67845f267_1.action = .yes :=
  recorded_iff check_aee67845f267_1 e
example : tests check_aee67845f267_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第一条（节选）　根据《中华人民共和国文物保护法》和《中华人民共和国文物保护法实施条例》，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_62f449e0197c_1 : Rule :=
  ⟨"根据《中华人民共和国文物保护法》和《中华人民共和国文物保护法实施条例》，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_62f449e0197c_1 (e : Evidence) :
    review check_62f449e0197c_1 e = .recorded ↔ e.scope check_62f449e0197c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_62f449e0197c_1 e = .yes ∧ e.record check_62f449e0197c_1.action = .yes ∧
      e.follows check_62f449e0197c_1.basis check_62f449e0197c_1.action = .yes :=
  recorded_iff check_62f449e0197c_1 e
example : tests check_62f449e0197c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第一条（节选）　根据《中华人民共和国森林法》（以下简称《森林法》）、《中华人民共和国森林法实施条例》（以下简称《森林法实施条例》）和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_fd04f3864540_1 : Rule :=
  ⟨"根据《中华人民共和国森林法》（以下简称《森林法》）、《中华人民共和国森林法实施条例》（以下简称《森林法实施条例》）和其他有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_fd04f3864540_1 (e : Evidence) :
    review check_fd04f3864540_1 e = .recorded ↔ e.scope check_fd04f3864540_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fd04f3864540_1 e = .yes ∧ e.record check_fd04f3864540_1.action = .yes ∧
      e.follows check_fd04f3864540_1.basis check_fd04f3864540_1.action = .yes :=
  recorded_iff check_fd04f3864540_1 e
example : tests check_fd04f3864540_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第一条（节选）　根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》等法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_8a4430e6e9e7_1 : Rule :=
  ⟨"根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》等法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_8a4430e6e9e7_1 (e : Evidence) :
    review check_8a4430e6e9e7_1 e = .recorded ↔ e.scope check_8a4430e6e9e7_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8a4430e6e9e7_1 e = .yes ∧ e.record check_8a4430e6e9e7_1.action = .yes ∧
      e.follows check_8a4430e6e9e7_1.basis check_8a4430e6e9e7_1.action = .yes :=
  recorded_iff check_8a4430e6e9e7_1 e
example : tests check_8a4430e6e9e7_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文节选
第一条（节选）　根据《中华人民共和国森林法》、国务院《森林防火条例》等有关法律、行政法规，结合本省实际，制定本规定。
地方制定条款中的本地实际
-/
def check_fed5621a1f4d_1 : Rule :=
  ⟨"根据《中华人民共和国森林法》、国务院《森林防火条例》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本规定"⟩
theorem rule_fed5621a1f4d_1 (e : Evidence) :
    review check_fed5621a1f4d_1 e = .recorded ↔ e.scope check_fed5621a1f4d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fed5621a1f4d_1 e = .yes ∧ e.record check_fed5621a1f4d_1.action = .yes ∧
      e.follows check_fed5621a1f4d_1.basis check_fed5621a1f4d_1.action = .yes :=
  recorded_iff check_fed5621a1f4d_1 e
example : tests check_fed5621a1f4d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文节选
第一条（节选）　根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国水文条例》等法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_989158f71ca5_1 : Rule :=
  ⟨"根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国水文条例》等法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_989158f71ca5_1 (e : Evidence) :
    review check_989158f71ca5_1 e = .recorded ↔ e.scope check_989158f71ca5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_989158f71ca5_1 e = .yes ∧ e.record check_989158f71ca5_1.action = .yes ∧
      e.follows check_989158f71ca5_1.basis check_989158f71ca5_1.action = .yes :=
  recorded_iff check_989158f71ca5_1 e
example : tests check_989158f71ca5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第一条（节选）　根据《中华人民共和国测绘法》和其他有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_9f50402cc913_1 : Rule :=
  ⟨"根据《中华人民共和国测绘法》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_9f50402cc913_1 (e : Evidence) :
    review check_9f50402cc913_1 e = .recorded ↔ e.scope check_9f50402cc913_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9f50402cc913_1 e = .yes ∧ e.record check_9f50402cc913_1.action = .yes ∧
      e.follows check_9f50402cc913_1.basis check_9f50402cc913_1.action = .yes :=
  recorded_iff check_9f50402cc913_1 e
example : tests check_9f50402cc913_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第一条（节选）　根据《中华人民共和国消费者权益保护法》（以下简称《消费者权益保护法》）和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_9719d3949c56_1 : Rule :=
  ⟨"根据《中华人民共和国消费者权益保护法》（以下简称《消费者权益保护法》）和其他有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_9719d3949c56_1 (e : Evidence) :
    review check_9719d3949c56_1 e = .recorded ↔ e.scope check_9719d3949c56_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9719d3949c56_1 e = .yes ∧ e.record check_9719d3949c56_1.action = .yes ∧
      e.follows check_9719d3949c56_1.basis check_9719d3949c56_1.action = .yes :=
  recorded_iff check_9719d3949c56_1 e
example : tests check_9719d3949c56_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第一条（节选）　根据《中华人民共和国渔业法》和《中华人民共和国渔业法实施细则》，结合我省实际情况，制定本条例。
地方制定条款中的本地实际
-/
def check_120c656d809b_1 : Rule :=
  ⟨"根据《中华人民共和国渔业法》和《中华人民共和国渔业法实施细则》，", .circumstance, "结合我省实际情况", "制定本条例"⟩
theorem rule_120c656d809b_1 (e : Evidence) :
    review check_120c656d809b_1 e = .recorded ↔ e.scope check_120c656d809b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_120c656d809b_1 e = .yes ∧ e.record check_120c656d809b_1.action = .yes ∧
      e.follows check_120c656d809b_1.basis check_120c656d809b_1.action = .yes :=
  recorded_iff check_120c656d809b_1 e
example : tests check_120c656d809b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcc92921161f
原文节选
第一条（节选）　根据《中华人民共和国湿地保护法》和其他有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_9e7caa90ef8e_1 : Rule :=
  ⟨"根据《中华人民共和国湿地保护法》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_9e7caa90ef8e_1 (e : Evidence) :
    review check_9e7caa90ef8e_1 e = .recorded ↔ e.scope check_9e7caa90ef8e_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9e7caa90ef8e_1 e = .yes ∧ e.record check_9e7caa90ef8e_1.action = .yes ∧
      e.follows check_9e7caa90ef8e_1.basis check_9e7caa90ef8e_1.action = .yes :=
  recorded_iff check_9e7caa90ef8e_1 e
example : tests check_9e7caa90ef8e_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第一条（节选）　根据《中华人民共和国科学技术进步法》等法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_93489db5f353_1 : Rule :=
  ⟨"根据《中华人民共和国科学技术进步法》等法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_93489db5f353_1 (e : Evidence) :
    review check_93489db5f353_1 e = .recorded ↔ e.scope check_93489db5f353_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_93489db5f353_1 e = .yes ∧ e.record check_93489db5f353_1.action = .yes ∧
      e.follows check_93489db5f353_1.basis check_93489db5f353_1.action = .yes :=
  recorded_iff check_93489db5f353_1 e
example : tests check_93489db5f353_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第一条（节选）　根据《中华人民共和国统计法》《中华人民共和国统计法实施条例》等法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_e7735d7e2f8d_1 : Rule :=
  ⟨"根据《中华人民共和国统计法》《中华人民共和国统计法实施条例》等法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_e7735d7e2f8d_1 (e : Evidence) :
    review check_e7735d7e2f8d_1 e = .recorded ↔ e.scope check_e7735d7e2f8d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e7735d7e2f8d_1 e = .yes ∧ e.record check_e7735d7e2f8d_1.action = .yes ∧
      e.follows check_e7735d7e2f8d_1.basis check_e7735d7e2f8d_1.action = .yes :=
  recorded_iff check_e7735d7e2f8d_1 e
example : tests check_e7735d7e2f8d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第一条（节选）　根据《中华人民共和国邮政法》和有关法律、法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_02f218506635_1 : Rule :=
  ⟨"根据《中华人民共和国邮政法》和有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_02f218506635_1 (e : Evidence) :
    review check_02f218506635_1 e = .recorded ↔ e.scope check_02f218506635_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_02f218506635_1 e = .yes ∧ e.record check_02f218506635_1.action = .yes ∧
      e.follows check_02f218506635_1.basis check_02f218506635_1.action = .yes :=
  recorded_iff check_02f218506635_1 e
example : tests check_02f218506635_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
