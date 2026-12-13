import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第一条（节选）　为了防治不可降解塑料制品污染，保护和改善生态环境，保障公众健康，推进生态文明建设，促进经济社会高质量发展，实现人与自然和谐共生，根据《中华人民共和国青藏高原生态保护法》《中华人民共和国固体废物污染环境防治法》等法律法规，结合自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_91f41f89ee51_1 : Rule :=
  ⟨"防治不可降解塑料制品污染", "保护和改善生态环境", ["保障公众健康", "推进生态文明建设", "促进经济社会高质量发展", "实现人与自然和谐共生"], (some "根据《中华人民共和国青藏高原生态保护法》《中华人民共和国固体废物污染环境防治法》等法律法规"), (some "结合自治州实际")⟩
theorem rule_91f41f89ee51_1 (e : Evidence) :
    review check_91f41f89ee51_1 e = .allSupported ↔ aligned check_91f41f89ee51_1 e :=
  allSupported_iff check_91f41f89ee51_1 e
example : tests check_91f41f89ee51_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第一条（节选）　为了规范海南藏族自治州人民代表大会及其常务委员会（以下简称州人民代表大会及其常务委员会）的立法活动，健全立法制度，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国民族区域自治法》《中华人民共和国立法法》等有关规定，结合自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce90999cf0a1_1 : Rule :=
  ⟨"规范海南藏族自治州人民代表大会及其常务委员会（以下简称州人民代表大会及其常务委员会）的立法活动", "健全立法制度", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国民族区域自治法》《中华人民共和国立法法》等有关规定"), (some "结合自治州实际")⟩
theorem rule_ce90999cf0a1_1 (e : Evidence) :
    review check_ce90999cf0a1_1 e = .allSupported ↔ aligned check_ce90999cf0a1_1 e :=
  allSupported_iff check_ce90999cf0a1_1 e
example : tests check_ce90999cf0a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第一条（节选）　为了促进快递业健康发展，保障快递服务质量和安全，维护快递用户、从业人员和经营快递业务的企业的合法权益，加强对快递市场的监督管理，根据《中华人民共和国邮政法》、《快递暂行条例》等法律、法规，结合自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_8bb3989fbee3_1 : Rule :=
  ⟨"促进快递业健康发展", "保障快递服务质量和安全", ["维护快递用户、从业人员和经营快递业务的企业的合法权益", "加强对快递市场的监督管理"], (some "根据《中华人民共和国邮政法》、《快递暂行条例》等法律、法规"), (some "结合自治州实际")⟩
theorem rule_8bb3989fbee3_1 (e : Evidence) :
    review check_8bb3989fbee3_1 e = .allSupported ↔ aligned check_8bb3989fbee3_1 e :=
  allSupported_iff check_8bb3989fbee3_1 e
example : tests check_8bb3989fbee3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
