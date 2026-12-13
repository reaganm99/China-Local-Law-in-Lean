import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，维护社会主义法制的统一，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7b1e84ae1de_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["维护社会主义法制的统一", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_c7b1e84ae1de_1 (e : Evidence) :
    review check_c7b1e84ae1de_1 e = .allSupported ↔ aligned check_c7b1e84ae1de_1 e :=
  allSupported_iff check_c7b1e84ae1de_1 e
example : tests check_c7b1e84ae1de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第一条（节选）　为了贯彻落实习近平生态文明思想，推进生态文明建设，保护仙女寨区域生态环境，发挥仙女寨区域生态服务功能，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f09f67f024d_1 : Rule :=
  ⟨"贯彻落实习近平生态文明思想", "推进生态文明建设", ["保护仙女寨区域生态环境", "发挥仙女寨区域生态服务功能"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4f09f67f024d_1 (e : Evidence) :
    review check_4f09f67f024d_1 e = .allSupported ↔ aligned check_4f09f67f024d_1 e :=
  allSupported_iff check_4f09f67f024d_1 e
example : tests check_4f09f67f024d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文节选
第一条（节选）　为了规范农村人居环境治理，建设美丽宜居乡村，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27f368b6d440_1 : Rule :=
  ⟨"规范农村人居环境治理", "建设美丽宜居乡村", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_27f368b6d440_1 (e : Evidence) :
    review check_27f368b6d440_1 e = .allSupported ↔ aligned check_27f368b6d440_1 e :=
  allSupported_iff check_27f368b6d440_1 e
example : tests check_27f368b6d440_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第一条（节选）　为了加强大熊山国家森林公园（以下简称森林公园）管理，保护和合理利用森林公园的自然和人文资源，发展森林旅游，促进生态文明建设，根据《中华人民共和国森林法》《湖南省森林公园条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_61a10b6a14ea_1 : Rule :=
  ⟨"加强大熊山国家森林公园（以下简称森林公园）管理", "保护和合理利用森林公园的自然和人文资源", ["发展森林旅游", "促进生态文明建设"], (some "根据《中华人民共和国森林法》《湖南省森林公园条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_61a10b6a14ea_1 (e : Evidence) :
    review check_61a10b6a14ea_1 e = .allSupported ↔ aligned check_61a10b6a14ea_1 e :=
  allSupported_iff check_61a10b6a14ea_1 e
example : tests check_61a10b6a14ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第一条（节选）　为了加强孙水河保护，防治水污染，改善水环境，保障饮用水安全，推进生态文明建设，根据《中华人民共和国生态环境法典》《中华人民共和国水法》《中华人民共和国长江保护法》等法律法规的规定，结合孙水河流域实际，制定本条例。
并列立法目的与制定依据
-/
def check_eda45f650239_1 : Rule :=
  ⟨"加强孙水河保护", "防治水污染", ["改善水环境", "保障饮用水安全", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》《中华人民共和国长江保护法》等法律法规的规定"), (some "结合孙水河流域实际")⟩
theorem rule_eda45f650239_1 (e : Evidence) :
    review check_eda45f650239_1 e = .allSupported ↔ aligned check_eda45f650239_1 e :=
  allSupported_iff check_eda45f650239_1 e
example : tests check_eda45f650239_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《娄底市户外广告和招牌设置管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a
原文节选
第一条（节选）　为规范户外广告和招牌的设置管理，优化市容环境，保障公共安全，根据《中华人民共和国广告法》、国务院《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_e8a57e1c866d_1 : Rule :=
  ⟨"规范户外广告和招牌的设置管理", "优化市容环境", ["保障公共安全"], (some "根据《中华人民共和国广告法》、国务院《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e8a57e1c866d_1 (e : Evidence) :
    review check_e8a57e1c866d_1 e = .allSupported ↔ aligned check_e8a57e1c866d_1 e :=
  allSupported_iff check_e8a57e1c866d_1 e
example : tests check_e8a57e1c866d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第一条（节选）　为了加强对湄江风景名胜区的保护和管理，合理利用风景名胜资源，根据国务院《风景名胜区条例》和《湖南省风景名胜区条例》等有关法律、法规的规定，结合湄江风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_b65071f4cc50_1 : Rule :=
  ⟨"加强对湄江风景名胜区的保护和管理", "合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和《湖南省风景名胜区条例》等有关法律、法规的规定"), (some "结合湄江风景名胜区实际")⟩
theorem rule_b65071f4cc50_1 (e : Evidence) :
    review check_b65071f4cc50_1 e = .allSupported ↔ aligned check_b65071f4cc50_1 e :=
  allSupported_iff check_b65071f4cc50_1 e
example : tests check_b65071f4cc50_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
