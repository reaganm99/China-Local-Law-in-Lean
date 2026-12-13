import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法程序，健全地方立法制度，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》等有关法律、法规，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_fe4c05c628f2_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法程序", "健全地方立法制度", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fe4c05c628f2_1 (e : Evidence) :
    review check_fe4c05c628f2_1 e = .allSupported ↔ aligned check_fe4c05c628f2_1 e :=
  allSupported_iff check_fe4c05c628f2_1 e
example : tests check_fe4c05c628f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第一条（节选）　为了规范城镇供热用热活动，维护供热用热双方合法权益，促进供热用热事业可持续发展，根据相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f61ebcd47d51_1 : Rule :=
  ⟨"规范城镇供热用热活动", "维护供热用热双方合法权益", ["促进供热用热事业可持续发展"], (some "根据相关法律法规"), (some "结合本市实际")⟩
theorem rule_f61ebcd47d51_1 (e : Evidence) :
    review check_f61ebcd47d51_1 e = .allSupported ↔ aligned check_f61ebcd47d51_1 e :=
  allSupported_iff check_f61ebcd47d51_1 e
example : tests check_f61ebcd47d51_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第一条（节选）　为了促进定西市岷县当归产业持续健康发展，提升岷县当归品质，保护岷县当归品牌，弘扬岷县当归文化，根据《中华人民共和国种子法》《中华人民共和国农产品质量安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ea9200a929a_1 : Rule :=
  ⟨"促进定西市岷县当归产业持续健康发展", "提升岷县当归品质", ["保护岷县当归品牌", "弘扬岷县当归文化"], (some "根据《中华人民共和国种子法》《中华人民共和国农产品质量安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4ea9200a929a_1 (e : Evidence) :
    review check_4ea9200a929a_1 e = .allSupported ↔ aligned check_4ea9200a929a_1 e :=
  allSupported_iff check_4ea9200a929a_1 e
example : tests check_4ea9200a929a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务人的合法权益，提高业主自治能力，促进和谐社区建设，优化居住环境，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a5538cdc7801_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务人的合法权益", ["提高业主自治能力", "促进和谐社区建设", "优化居住环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a5538cdc7801_1 (e : Evidence) :
    review check_a5538cdc7801_1 e = .allSupported ↔ aligned check_a5538cdc7801_1 e :=
  allSupported_iff check_a5538cdc7801_1 e
example : tests check_a5538cdc7801_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第一条（节选）　为了加强对全国重点文物保护单位马家窑遗址、辛店遗址和寺洼遗址的保护，传承弘扬优秀历史文化，根据《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d193f1f3c781_1 : Rule :=
  ⟨"加强对全国重点文物保护单位马家窑遗址、辛店遗址和寺洼遗址的保护", "传承弘扬优秀历史文化", [], (some "根据《中华人民共和国文物保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d193f1f3c781_1 (e : Evidence) :
    review check_d193f1f3c781_1 e = .allSupported ↔ aligned check_d193f1f3c781_1 e :=
  allSupported_iff check_d193f1f3c781_1 e
example : tests check_d193f1f3c781_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
