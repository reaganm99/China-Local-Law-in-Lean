import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第三条（节选）　传统村落保护应当遵循保护优先、合理利用、活态传承、政府引导、村民主体的原则。
并列原则核对
-/
def check_7902e4e621f0_3 : Rule := ⟨.principles, "传统村落保护", "遵循", "保护优先", ["合理利用", "活态传承", "政府引导", "村民主体"]⟩
theorem rule_7902e4e621f0_3 (e : Evidence) :
    review check_7902e4e621f0_3 e = .unmet ↔ gap check_7902e4e621f0_3 e :=
  gap_iff check_7902e4e621f0_3 e
example : tests check_7902e4e621f0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第十七条（节选）　改建、重建、修缮和装饰装修建（构）筑物，设置标识、广告等，应当符合传统村落保护发展规划的要求，
规划方案核对
-/
def check_7902e4e621f0_17 : Rule := ⟨.planning, "改建、重建、修缮和装饰装修建（构）筑物，设置标识、广告等，", "符合", "传统村落保护发展规划的要求", []⟩
theorem rule_7902e4e621f0_17 (e : Evidence) :
    review check_7902e4e621f0_17 e = .unmet ↔ gap check_7902e4e621f0_17 e :=
  gap_iff check_7902e4e621f0_17 e
example : tests check_7902e4e621f0_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第十八条（节选）　在传统村落建设控制区内，新建、扩建、改建、重建、修缮和装饰装修建（构）筑物的，应当符合传统村落保护发展规划的要求，
规划方案核对
-/
def check_7902e4e621f0_18 : Rule := ⟨.planning, "在传统村落建设控制区内，新建、扩建、改建、重建、修缮和装饰装修建（构）筑物的，", "符合", "传统村落保护发展规划的要求", []⟩
theorem rule_7902e4e621f0_18 (e : Evidence) :
    review check_7902e4e621f0_18 e = .unmet ↔ gap check_7902e4e621f0_18 e :=
  gap_iff check_7902e4e621f0_18 e
example : tests check_7902e4e621f0_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第六十四条（节选）　开展协同立法应当坚持平等协商、优势互补、合作共赢、务实高效的原则，
并列原则核对
-/
def check_e412f7978218_64 : Rule := ⟨.principles, "开展协同立法", "坚持", "平等协商", ["优势互补", "合作共赢", "务实高效"]⟩
theorem rule_e412f7978218_64 (e : Evidence) :
    review check_e412f7978218_64 e = .unmet ↔ gap check_e412f7978218_64 e :=
  gap_iff check_e412f7978218_64 e
example : tests check_e412f7978218_64 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文节选
第三条（节选）　南明湖的保护管理应当遵循科学规划、保护优先、综合管理、合理利用的原则。
并列原则核对
-/
def check_2e6147f04e90_3 : Rule := ⟨.principles, "南明湖的保护管理", "遵循", "科学规划", ["保护优先", "综合管理", "合理利用"]⟩
theorem rule_2e6147f04e90_3 (e : Evidence) :
    review check_2e6147f04e90_3 e = .unmet ↔ gap check_2e6147f04e90_3 e :=
  gap_iff check_2e6147f04e90_3 e
example : tests check_2e6147f04e90_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文节选
第九条（节选）　南明湖保护规划应当符合丽水市国土空间规划及相应流域、区域规划，
规划方案核对
-/
def check_2e6147f04e90_9 : Rule := ⟨.planning, "南明湖保护规划", "符合", "丽水市国土空间规划及相应流域、区域规划", []⟩
theorem rule_2e6147f04e90_9 (e : Evidence) :
    review check_2e6147f04e90_9 e = .unmet ↔ gap check_2e6147f04e90_9 e :=
  gap_iff check_2e6147f04e90_9 e
example : tests check_2e6147f04e90_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文节选
第十一条（节选）　南明湖范围内建设项目的选址、布局，建（构）筑物的高度、体量、造型、风格和色调等，应当符合南明湖保护规划，
规划方案核对
-/
def check_2e6147f04e90_11 : Rule := ⟨.planning, "南明湖范围内建设项目的选址、布局，建（构）筑物的高度、体量、造型、风格和色调等，", "符合", "南明湖保护规划", []⟩
theorem rule_2e6147f04e90_11 (e : Evidence) :
    review check_2e6147f04e90_11 e = .unmet ↔ gap check_2e6147f04e90_11 e :=
  gap_iff check_2e6147f04e90_11 e
example : tests check_2e6147f04e90_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第十五条（节选）　在环境控制区内，建设活动应当符合遗址保护规划要求，
规划方案核对
-/
def check_81adc6cd3826_15 : Rule := ⟨.planning, "在环境控制区内，建设活动", "符合", "遗址保护规划要求", []⟩
theorem rule_81adc6cd3826_15 (e : Evidence) :
    review check_81adc6cd3826_15 e = .unmet ↔ gap check_81adc6cd3826_15 e :=
  gap_iff check_81adc6cd3826_15 e
example : tests check_81adc6cd3826_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第九条（节选）　从事居家养老服务的各类主体公平地享受政府给予的扶持政策，并应当执行政府制定的养老服务质量规范，
标准规范核对
-/
def check_30d928cca349_9 : Rule := ⟨.technical, "从事居家养老服务的各类主体公平地享受政府给予的扶持政策，并", "执行", "政府制定的养老服务质量规范", []⟩
theorem rule_30d928cca349_9 (e : Evidence) :
    review check_30d928cca349_9 e = .unmet ↔ gap check_30d928cca349_9 e :=
  gap_iff check_30d928cca349_9 e
example : tests check_30d928cca349_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第二十四条（节选）　革命遗址修缮，应当遵循不改变原状、不破坏革命历史风貌的原则，
并列原则核对
-/
def check_73fbb7c1012e_24 : Rule := ⟨.principles, "革命遗址修缮，", "遵循", "不改变原状", ["不破坏革命历史风貌"]⟩
theorem rule_73fbb7c1012e_24 (e : Evidence) :
    review check_73fbb7c1012e_24 e = .unmet ↔ gap check_73fbb7c1012e_24 e :=
  gap_iff check_73fbb7c1012e_24 e
example : tests check_73fbb7c1012e_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第十条（节选）　饮用水水源生态保护补偿应当遵循权责一致、突出重点、统筹兼顾、公开透明的原则。
并列原则核对
-/
def check_e73df4ca2105_10 : Rule := ⟨.principles, "饮用水水源生态保护补偿", "遵循", "权责一致", ["突出重点", "统筹兼顾", "公开透明"]⟩
theorem rule_e73df4ca2105_10 (e : Evidence) :
    review check_e73df4ca2105_10 e = .unmet ↔ gap check_e73df4ca2105_10 e :=
  gap_iff check_e73df4ca2105_10 e
example : tests check_e73df4ca2105_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
