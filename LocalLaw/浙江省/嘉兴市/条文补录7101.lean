import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护业主和物业服务人的合法权益，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a4ffbbdf7ea_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护业主和物业服务人的合法权益", [], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1a4ffbbdf7ea_1 (e : Evidence) :
    review check_1a4ffbbdf7ea_1 e = .allSupported ↔ aligned check_1a4ffbbdf7ea_1 e :=
  allSupported_iff check_1a4ffbbdf7ea_1 e
example : tests check_1a4ffbbdf7ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《嘉兴市住房租赁管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae
原文节选
第一条（节选）　为了加强住房租赁管理，保障住房租赁当事人的合法权益，维护社会秩序和公共安全，根据《中华人民共和国城市房地产管理法》《浙江省消防条例》《浙江省流动人口居住登记条例》《浙江省房屋使用安全管理条例》和有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_9ec12d692b17_1 : Rule :=
  ⟨"加强住房租赁管理", "保障住房租赁当事人的合法权益", ["维护社会秩序和公共安全"], (some "根据《中华人民共和国城市房地产管理法》《浙江省消防条例》《浙江省流动人口居住登记条例》《浙江省房屋使用安全管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9ec12d692b17_1 (e : Evidence) :
    review check_9ec12d692b17_1 e = .allSupported ↔ aligned check_9ec12d692b17_1 e :=
  allSupported_iff check_9ec12d692b17_1 e
example : tests check_9ec12d692b17_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第一条（节选）　为了推进儿童友好城市建设，优化儿童成长环境，保障儿童权利，促进儿童更好成长，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c267787f2b9_1 : Rule :=
  ⟨"推进儿童友好城市建设", "优化儿童成长环境", ["保障儿童权利", "促进儿童更好成长"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7c267787f2b9_1 (e : Evidence) :
    review check_7c267787f2b9_1 e = .allSupported ↔ aligned check_7c267787f2b9_1 e :=
  allSupported_iff check_7c267787f2b9_1 e
example : tests check_7c267787f2b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第一条（节选）　为了提升全民健身服务水平，保障全民健身活动开展，增强全民体质，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa5b38d0eb39_1 : Rule :=
  ⟨"提升全民健身服务水平", "保障全民健身活动开展", ["增强全民体质"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fa5b38d0eb39_1 (e : Evidence) :
    review check_fa5b38d0eb39_1 e = .allSupported ↔ aligned check_fa5b38d0eb39_1 e :=
  allSupported_iff check_fa5b38d0eb39_1 e
example : tests check_fa5b38d0eb39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第一条（节选）　为了加强城乡公共文化服务体系一体建设，促进公共文化服务均衡发展，丰富人民群众精神文化生活，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_261dd8764af0_1 : Rule :=
  ⟨"加强城乡公共文化服务体系一体建设", "促进公共文化服务均衡发展", ["丰富人民群众精神文化生活"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_261dd8764af0_1 (e : Evidence) :
    review check_261dd8764af0_1 e = .allSupported ↔ aligned check_261dd8764af0_1 e :=
  allSupported_iff check_261dd8764af0_1 e
example : tests check_261dd8764af0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，提高地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_75f964af02f9_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["提高地方立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_75f964af02f9_1 (e : Evidence) :
    review check_75f964af02f9_1 e = .allSupported ↔ aligned check_75f964af02f9_1 e :=
  allSupported_iff check_75f964af02f9_1 e
example : tests check_75f964af02f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文节选
第一条（节选）　为了促进城市绿化，改善人居环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_410af4dcbffe_1 : Rule :=
  ⟨"促进城市绿化", "改善人居环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_410af4dcbffe_1 (e : Evidence) :
    review check_410af4dcbffe_1 e = .allSupported ↔ aligned check_410af4dcbffe_1 e :=
  allSupported_iff check_410af4dcbffe_1 e
example : tests check_410af4dcbffe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《嘉兴市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
原文节选
第一条（节选）　为了加强机动车停车场规划和建设，规范机动车停车场使用和管理，改善停车环境，促进城市交通高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b6589fee1801_1 : Rule :=
  ⟨"加强机动车停车场规划和建设", "规范机动车停车场使用和管理", ["改善停车环境", "促进城市交通高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b6589fee1801_1 (e : Evidence) :
    review check_b6589fee1801_1 e = .allSupported ↔ aligned check_b6589fee1801_1 e :=
  allSupported_iff check_b6589fee1801_1 e
example : tests check_b6589fee1801_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第一条（节选）　为了提升金融服务科技创新水平，优化科技创新环境，培育和发展新质生产力，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5af9795e48ed_1 : Rule :=
  ⟨"提升金融服务科技创新水平", "优化科技创新环境", ["培育和发展新质生产力"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5af9795e48ed_1 (e : Evidence) :
    review check_5af9795e48ed_1 e = .allSupported ↔ aligned check_5af9795e48ed_1 e :=
  allSupported_iff check_5af9795e48ed_1 e
example : tests check_5af9795e48ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文节选
第一条（节选）　为了防止大气污染，保护生态环境，维护公共安全，促进秸秆综合利用和农业生产可持续发展，根据《中华人民共和国大气污染防治法》《中华人民共和国循环经济促进法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_29dd184984ab_1 : Rule :=
  ⟨"防止大气污染", "保护生态环境", ["维护公共安全", "促进秸秆综合利用和农业生产可持续发展"], (some "根据《中华人民共和国大气污染防治法》《中华人民共和国循环经济促进法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_29dd184984ab_1 (e : Evidence) :
    review check_29dd184984ab_1 e = .allSupported ↔ aligned check_29dd184984ab_1 e :=
  allSupported_iff check_29dd184984ab_1 e
example : tests check_29dd184984ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《嘉兴市餐饮业油烟管理办法》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
原文节选
第一条（节选）　为了加强餐饮业油烟污染防治，保护和改善环境，保障公众健康，促进经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_b6c7f9a13011_1 : Rule :=
  ⟨"加强餐饮业油烟污染防治", "保护和改善环境", ["保障公众健康", "促进经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b6c7f9a13011_1 (e : Evidence) :
    review check_b6c7f9a13011_1 e = .allSupported ↔ aligned check_b6c7f9a13011_1 e :=
  allSupported_iff check_b6c7f9a13011_1 e
example : tests check_b6c7f9a13011_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
