import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第四十八条（节选）　地方性法规经自治区人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布，其文本以及草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报和《呼和浩特日报》以及呼和浩特人大网上全文刊载。
履行时间限定核对
-/
def check_6d9f1df4566d_48 : Rule :=
  ⟨"地方性法规经自治区人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布，其文本以及草案的说明、审议结果报告等，应当", "在市人民代表大会常务委员会公报和《呼和浩特日报》以及呼和浩特人大网上全文刊载", .timely, none⟩
theorem rule_6d9f1df4566d_48 (e : Evidence) :
    review check_6d9f1df4566d_48 e = .met ↔ fulfilled check_6d9f1df4566d_48 e :=
  met_iff check_6d9f1df4566d_48 e
example : tests check_6d9f1df4566d_48 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第十七条（节选）　再生水销售收入应当优先用于再生水利用设施的建设、经营、维护以及社会资本投资的回报和收益。
履行方式限定核对
-/
def check_f939f8f6d0f4_17 : Rule :=
  ⟨"再生水销售收入应当", "用于再生水利用设施的建设、经营、维护以及社会资本投资的回报和收益", .priority, none⟩
theorem rule_f939f8f6d0f4_17 (e : Evidence) :
    review check_f939f8f6d0f4_17 e = .met ↔ fulfilled check_f939f8f6d0f4_17 e :=
  met_iff check_f939f8f6d0f4_17 e
example : tests check_f939f8f6d0f4_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第四十二条（节选）　公益性公墓和坟墓因国家建设用地需要搬迁的，由所在地人民政府登报或者张贴通告限期办理迁坟事宜，由用地单位发给坟墓搬迁补偿费，坟墓所有人应当主动协助并配合迁出坟墓，
履行方式限定核对
-/
def check_8804e5c6d0ff_42 : Rule :=
  ⟨"公益性公墓和坟墓因国家建设用地需要搬迁的，由所在地人民政府登报或者张贴通告限期办理迁坟事宜，由用地单位发给坟墓搬迁补偿费，坟墓所有人应当", "协助并配合迁出坟墓", .proactive, none⟩
theorem rule_8804e5c6d0ff_42 (e : Evidence) :
    review check_8804e5c6d0ff_42 e = .met ↔ fulfilled check_8804e5c6d0ff_42 e :=
  met_iff check_8804e5c6d0ff_42 e
example : tests check_8804e5c6d0ff_42 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第十七条（节选）　各级人民政府及有关部门应当及时、准确地公开政府信息，
履行双限定核对
-/
def check_fd355c1b82ca_17 : Rule :=
  ⟨"各级人民政府及有关部门应当", "地公开政府信息", .timely, (some .accurate)⟩
theorem rule_fd355c1b82ca_17 (e : Evidence) :
    review check_fd355c1b82ca_17 e = .met ↔ fulfilled check_fd355c1b82ca_17 e :=
  met_iff check_fd355c1b82ca_17 e
example : tests check_fd355c1b82ca_17 =
    [.met, .wrongPrimary, .pending, .wrongAdditional, .pending, .bothWrong, .wrongAdditional,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
