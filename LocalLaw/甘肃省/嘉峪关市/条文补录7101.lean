import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造清洁、优美、文明、宜居的生活和工作环境，根据国务院《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_67478a49b90c_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造清洁、优美、文明、宜居的生活和工作环境", [], (some "根据国务院《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_67478a49b90c_1 (e : Evidence) :
    review check_67478a49b90c_1 e = .allSupported ↔ aligned check_67478a49b90c_1 e :=
  allSupported_iff check_67478a49b90c_1 e
example : tests check_67478a49b90c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第一条（节选）　为了规范物业服务管理活动，维护业主和物业服务人的合法权益，保障物业的依法、安全、合理使用，建设和谐宜居社区，根据《中华人民共和国民法典》和国务院《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7aabbf2f887c_1 : Rule :=
  ⟨"规范物业服务管理活动", "维护业主和物业服务人的合法权益", ["保障物业的依法、安全、合理使用", "建设和谐宜居社区"], (some "根据《中华人民共和国民法典》和国务院《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7aabbf2f887c_1 (e : Evidence) :
    review check_7aabbf2f887c_1 e = .allSupported ↔ aligned check_7aabbf2f887c_1 e :=
  allSupported_iff check_7aabbf2f887c_1 e
example : tests check_7aabbf2f887c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法程序，提高立法质量，维护法制统一，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_212ad163d4c3_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法程序", "提高立法质量", ["维护法制统一"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》的有关规定"), (some "结合本市实际")⟩
theorem rule_212ad163d4c3_1 (e : Evidence) :
    review check_212ad163d4c3_1 e = .allSupported ↔ aligned check_212ad163d4c3_1 e :=
  allSupported_iff check_212ad163d4c3_1 e
example : tests check_212ad163d4c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
