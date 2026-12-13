import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第一条（节选）　为了促进全民健身活动开展，保障公民在全民健身活动中的合法权益，提高公民身体素质，根据《中华人民共和国体育法》、国务院《全民健身条例》、《山东省全民健身条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_01a8c92a13f5_1 : Rule :=
  ⟨"促进全民健身活动开展", "保障公民在全民健身活动中的合法权益", ["提高公民身体素质"], (some "根据《中华人民共和国体育法》、国务院《全民健身条例》、《山东省全民健身条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_01a8c92a13f5_1 (e : Evidence) :
    review check_01a8c92a13f5_1 e = .allSupported ↔ aligned check_01a8c92a13f5_1 e :=
  allSupported_iff check_01a8c92a13f5_1 e
example : tests check_01a8c92a13f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第一条（节选）　为了积极应对人口老龄化，完善养老服务体系，规范养老服务工作，促进养老服务健康发展，根据《中华人民共和国老年人权益保障法》、《山东省养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ea2533851d58_1 : Rule :=
  ⟨"积极应对人口老龄化", "完善养老服务体系", ["规范养老服务工作", "促进养老服务健康发展"], (some "根据《中华人民共和国老年人权益保障法》、《山东省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ea2533851d58_1 (e : Evidence) :
    review check_ea2533851d58_1 e = .allSupported ↔ aligned check_ea2533851d58_1 e :=
  allSupported_iff check_ea2533851d58_1 e
example : tests check_ea2533851d58_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第一条（节选）　为了规范地方立法活动，保证立法质量，发挥立法的引领和推动作用，推进法治德州建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《山东省地方立法条例》等法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_36473c9b213a_1 : Rule :=
  ⟨"规范地方立法活动", "保证立法质量", ["发挥立法的引领和推动作用", "推进法治德州建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《山东省地方立法条例》等法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_36473c9b213a_1 (e : Evidence) :
    review check_36473c9b213a_1 e = .allSupported ↔ aligned check_36473c9b213a_1 e :=
  allSupported_iff check_36473c9b213a_1 e
example : tests check_36473c9b213a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文节选
第一条（节选）　为了防止餐饮浪费，引导社会公众养成珍惜食物、反对浪费的用餐习惯，促进全链条节粮减损，保障粮食安全，根据《中华人民共和国反食品浪费法》《山东省反食品浪费规定》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7762918f51a3_1 : Rule :=
  ⟨"防止餐饮浪费", "引导社会公众养成珍惜食物、反对浪费的用餐习惯", ["促进全链条节粮减损", "保障粮食安全"], (some "根据《中华人民共和国反食品浪费法》《山东省反食品浪费规定》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7762918f51a3_1 (e : Evidence) :
    review check_7762918f51a3_1 e = .allSupported ↔ aligned check_7762918f51a3_1 e :=
  allSupported_iff check_7762918f51a3_1 e
example : tests check_7762918f51a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第一条（节选）　为了加强城乡供水管理，满足城乡生活、生产用水以及其他用水需求，保障城乡供水质量和安全，维护供水用水双方的合法权益，根据《中华人民共和国水法》《中华人民共和国水污染防治法》、国务院《城市供水条例》《山东省农村供水条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_85f4f6db0340_1 : Rule :=
  ⟨"加强城乡供水管理", "满足城乡生活、生产用水以及其他用水需求", ["保障城乡供水质量和安全", "维护供水用水双方的合法权益"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》、国务院《城市供水条例》《山东省农村供水条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_85f4f6db0340_1 (e : Evidence) :
    review check_85f4f6db0340_1 e = .allSupported ↔ aligned check_85f4f6db0340_1 e :=
  allSupported_iff check_85f4f6db0340_1 e
example : tests check_85f4f6db0340_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第一条（节选）　为了促进城市绿化事业高质量发展，保护和改善城市生态环境，提高城市宜业宜居水平，根据国务院《城市绿化条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc2b1d646032_1 : Rule :=
  ⟨"促进城市绿化事业高质量发展", "保护和改善城市生态环境", ["提高城市宜业宜居水平"], (some "根据国务院《城市绿化条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_fc2b1d646032_1 (e : Evidence) :
    review check_fc2b1d646032_1 e = .allSupported ↔ aligned check_fc2b1d646032_1 e :=
  allSupported_iff check_fc2b1d646032_1 e
example : tests check_fc2b1d646032_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第一条（节选）　为了加强大运河文化遗产保护，促进大运河文化遗产传承利用，推进区域经济社会高质量发展，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c277aa3a10cc_1 : Rule :=
  ⟨"加强大运河文化遗产保护", "促进大运河文化遗产传承利用", ["推进区域经济社会高质量发展"], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c277aa3a10cc_1 (e : Evidence) :
    review check_c277aa3a10cc_1 e = .allSupported ↔ aligned check_c277aa3a10cc_1 e :=
  allSupported_iff check_c277aa3a10cc_1 e
example : tests check_c277aa3a10cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文节选
第一条（节选）　为了加强引黄灌区干渠的建设、管理和保护，高效利用黄河水资源，推动经济社会高质量发展，根据《中华人民共和国水法》《中华人民共和国黄河保护法》《中华人民共和国河道管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_84f50167c1c4_1 : Rule :=
  ⟨"加强引黄灌区干渠的建设、管理和保护", "高效利用黄河水资源", ["推动经济社会高质量发展"], (some "根据《中华人民共和国水法》《中华人民共和国黄河保护法》《中华人民共和国河道管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_84f50167c1c4_1 (e : Evidence) :
    review check_84f50167c1c4_1 e = .allSupported ↔ aligned check_84f50167c1c4_1 e :=
  allSupported_iff check_84f50167c1c4_1 e
example : tests check_84f50167c1c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第一条（节选）　为了保护德州市扒鸡品牌，传承扒鸡传统制作技艺，弘扬扒鸡文化，保证扒鸡产品质量，促进扒鸡产业持续健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5203a01d21d4_1 : Rule :=
  ⟨"保护德州市扒鸡品牌", "传承扒鸡传统制作技艺", ["弘扬扒鸡文化", "保证扒鸡产品质量", "促进扒鸡产业持续健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5203a01d21d4_1 (e : Evidence) :
    review check_5203a01d21d4_1 e = .allSupported ↔ aligned check_5203a01d21d4_1 e :=
  allSupported_iff check_5203a01d21d4_1 e
example : tests check_5203a01d21d4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》和《山东省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0470e0d492b7_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》和《山东省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0470e0d492b7_1 (e : Evidence) :
    review check_0470e0d492b7_1 e = .allSupported ↔ aligned check_0470e0d492b7_1 e :=
  allSupported_iff check_0470e0d492b7_1 e
example : tests check_0470e0d492b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第一条（节选）　为了加强文物保护，传承优秀历史文化遗产，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》和《山东省文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_493a620375db_1 : Rule :=
  ⟨"加强文物保护", "传承优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》和《山东省文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_493a620375db_1 (e : Evidence) :
    review check_493a620375db_1 e = .allSupported ↔ aligned check_493a620375db_1 e :=
  allSupported_iff check_493a620375db_1 e
example : tests check_493a620375db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，保护公民生命、财产安全和公共安全，维护用户和燃气经营企业的合法权益，根据国务院《城镇燃气管理条例》《山东省燃气管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_02cc5790fb53_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["保护公民生命、财产安全和公共安全", "维护用户和燃气经营企业的合法权益"], (some "根据国务院《城镇燃气管理条例》《山东省燃气管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_02cc5790fb53_1 (e : Evidence) :
    review check_02cc5790fb53_1 e = .allSupported ↔ aligned check_02cc5790fb53_1 e :=
  allSupported_iff check_02cc5790fb53_1 e
example : tests check_02cc5790fb53_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第一条（节选）　为了推进生活垃圾分类管理工作，改善人居环境，保障公众健康，促进生态文明建设，根据《中华人民共和国生态环境法典》《山东省生活垃圾管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5258097beab7_1 : Rule :=
  ⟨"推进生活垃圾分类管理工作", "改善人居环境", ["保障公众健康", "促进生态文明建设"], (some "根据《中华人民共和国生态环境法典》《山东省生活垃圾管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5258097beab7_1 (e : Evidence) :
    review check_5258097beab7_1 e = .allSupported ↔ aligned check_5258097beab7_1 e :=
  allSupported_iff check_5258097beab7_1 e
example : tests check_5258097beab7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
