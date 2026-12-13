import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第一条（节选）　为了保护和改善万峰湖生态环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《中华人民共和国水法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ab2bef1e2114_1 : Rule :=
  ⟨"保护和改善万峰湖生态环境", "推进生态文明建设", ["促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《中华人民共和国水法》等法律法规"), (some "结合本市实际")⟩
theorem rule_ab2bef1e2114_1 (e : Evidence) :
    review check_ab2bef1e2114_1 e = .allSupported ↔ aligned check_ab2bef1e2114_1 e :=
  allSupported_iff check_ab2bef1e2114_1 e
example : tests check_ab2bef1e2114_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第一条（节选）　为了加强停车场的规划、建设、使用和管理，规范停车活动，维护道路交通安全秩序，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》《广西壮族自治区道路交通安全条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d8bfaac483b1_1 : Rule :=
  ⟨"加强停车场的规划、建设、使用和管理", "规范停车活动", ["维护道路交通安全秩序"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》《广西壮族自治区道路交通安全条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d8bfaac483b1_1 (e : Evidence) :
    review check_d8bfaac483b1_1 e = .allSupported ↔ aligned check_d8bfaac483b1_1 e :=
  allSupported_iff check_d8bfaac483b1_1 e
example : tests check_d8bfaac483b1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第一条（节选）　为了加强农贸市场的建设和监督管理，维护农贸市场交易秩序，保护农贸市场开办者、经营管理者、经营者和消费者的合法权益，促进农贸市场的健康发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a218b639cc4c_1 : Rule :=
  ⟨"加强农贸市场的建设和监督管理", "维护农贸市场交易秩序", ["保护农贸市场开办者、经营管理者、经营者和消费者的合法权益", "促进农贸市场的健康发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_a218b639cc4c_1 (e : Evidence) :
    review check_a218b639cc4c_1 e = .allSupported ↔ aligned check_a218b639cc4c_1 e :=
  allSupported_iff check_a218b639cc4c_1 e
example : tests check_a218b639cc4c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第一条（节选）　为了保护和改善右江流域水环境，防治水污染，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_61ffad8d2e7d_1 : Rule :=
  ⟨"保护和改善右江流域水环境", "防治水污染", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_61ffad8d2e7d_1 (e : Evidence) :
    review check_61ffad8d2e7d_1 e = .allSupported ↔ aligned check_61ffad8d2e7d_1 e :=
  allSupported_iff check_61ffad8d2e7d_1 e
example : tests check_61ffad8d2e7d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁优美、规范有序、文明和谐的城市环境，根据国务院《城市市容和环境卫生管理条例》以及有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5e148edcf900_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁优美、规范有序、文明和谐的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》以及有关法律法规"), (some "结合本市实际")⟩
theorem rule_5e148edcf900_1 (e : Evidence) :
    review check_5e148edcf900_1 e = .allSupported ↔ aligned check_5e148edcf900_1 e :=
  allSupported_iff check_5e148edcf900_1 e
example : tests check_5e148edcf900_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《广西壮族自治区大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dda2eaa1bdba_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《广西壮族自治区大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_dda2eaa1bdba_1 (e : Evidence) :
    review check_dda2eaa1bdba_1 e = .allSupported ↔ aligned check_dda2eaa1bdba_1 e :=
  allSupported_iff check_dda2eaa1bdba_1 e
example : tests check_dda2eaa1bdba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第一条（节选）　为了加强对百色市旧石器时代遗址的保护，传承人类文明，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《广西壮族自治区文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_751e73347d25_1 : Rule :=
  ⟨"加强对百色市旧石器时代遗址的保护", "传承人类文明", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《广西壮族自治区文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_751e73347d25_1 (e : Evidence) :
    review check_751e73347d25_1 e = .allSupported ↔ aligned check_751e73347d25_1 e :=
  allSupported_iff check_751e73347d25_1 e
example : tests check_751e73347d25_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第一条（节选）　为了规范海绵城市建设管理，增强城市防涝能力，保护和改善城市水生态环境，提升城市公共空间品质，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0201aaa4c06d_1 : Rule :=
  ⟨"规范海绵城市建设管理", "增强城市防涝能力", ["保护和改善城市水生态环境", "提升城市公共空间品质"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0201aaa4c06d_1 (e : Evidence) :
    review check_0201aaa4c06d_1 e = .allSupported ↔ aligned check_0201aaa4c06d_1 e :=
  allSupported_iff check_0201aaa4c06d_1 e
example : tests check_0201aaa4c06d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第一条（节选）　为了加强澄碧河水库水质保护，改善水库生态环境，防治饮用水水源污染，保障饮用水安全，根据《中华人民共和国水污染防治法》、《中华人民共和国水法》、《广西壮族自治区饮用水水源保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f6e60c8bd0c_1 : Rule :=
  ⟨"加强澄碧河水库水质保护", "改善水库生态环境", ["防治饮用水水源污染", "保障饮用水安全"], (some "根据《中华人民共和国水污染防治法》、《中华人民共和国水法》、《广西壮族自治区饮用水水源保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1f6e60c8bd0c_1 (e : Evidence) :
    review check_1f6e60c8bd0c_1 e = .allSupported ↔ aligned check_1f6e60c8bd0c_1 e :=
  allSupported_iff check_1f6e60c8bd0c_1 e
example : tests check_1f6e60c8bd0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进法治百色建设，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a34a827487c2_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进法治百色建设"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a34a827487c2_1 (e : Evidence) :
    review check_a34a827487c2_1 e = .allSupported ↔ aligned check_a34a827487c2_1 e :=
  allSupported_iff check_a34a827487c2_1 e
example : tests check_a34a827487c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第一条（节选）　为了加强非物质文化遗产的保护工作，传承中华优秀传统文化，根据《中华人民共和国非物质文化遗产法》《广西壮族自治区非物质文化遗产保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c6bd195432b_1 : Rule :=
  ⟨"加强非物质文化遗产的保护工作", "传承中华优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》《广西壮族自治区非物质文化遗产保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7c6bd195432b_1 (e : Evidence) :
    review check_7c6bd195432b_1 e = .allSupported ↔ aligned check_7c6bd195432b_1 e :=
  allSupported_iff check_7c6bd195432b_1 e
example : tests check_7c6bd195432b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
