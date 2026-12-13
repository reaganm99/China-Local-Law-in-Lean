import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第一条（节选）　为促进和保障中新广州知识城（以下简称知识城）的建设和发展，构建开放型区域创新体系，营造适宜人才集聚、创新创业的环境，发展知识经济，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_49c462488d24_1 : Rule :=
  ⟨"促进和保障中新广州知识城（以下简称知识城）的建设和发展", "构建开放型区域创新体系", ["营造适宜人才集聚、创新创业的环境", "发展知识经济"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_49c462488d24_1 (e : Evidence) :
    review check_49c462488d24_1 e = .allSupported ↔ aligned check_49c462488d24_1 e :=
  allSupported_iff check_49c462488d24_1 e
example : tests check_49c462488d24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第一条（节选）　为了促进和保障临空经济区建设，推动经济高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4c678874e1e1_1 : Rule :=
  ⟨"促进和保障临空经济区建设", "推动经济高质量发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4c678874e1e1_1 (e : Evidence) :
    review check_4c678874e1e1_1 e = .allSupported ↔ aligned check_4c678874e1e1_1 e :=
  allSupported_iff check_4c678874e1e1_1 e
example : tests check_4c678874e1e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第一条（节选）　为规范市人民代表大会代表议案的提出和处理，保障市人民代表大会代表的提议案权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9fcdfb0695fa_1 : Rule :=
  ⟨"规范市人民代表大会代表议案的提出和处理", "保障市人民代表大会代表的提议案权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定"), (some "结合本市实际")⟩
theorem rule_9fcdfb0695fa_1 (e : Evidence) :
    review check_9fcdfb0695fa_1 e = .allSupported ↔ aligned check_9fcdfb0695fa_1 e :=
  allSupported_iff check_9fcdfb0695fa_1 e
example : tests check_9fcdfb0695fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第一条（节选）　为持续优化营商环境，激发市场活力和社会创造力，维护市场主体合法权益，加快建设现代化经济体系，推动经济高质量发展，根据国务院《优化营商环境条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b518ae15e59_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场活力和社会创造力", ["维护市场主体合法权益", "加快建设现代化经济体系", "推动经济高质量发展"], (some "根据国务院《优化营商环境条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_0b518ae15e59_1 (e : Evidence) :
    review check_0b518ae15e59_1 e = .allSupported ↔ aligned check_0b518ae15e59_1 e :=
  allSupported_iff check_0b518ae15e59_1 e
example : tests check_0b518ae15e59_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第一条（节选）　为了加强供水用水管理，保障供水用水安全和质量，满足生活、生产以及其他用水需求，促进经济社会可持续发展，根据《中华人民共和国水法》《城市供水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e2181b9fd90_1 : Rule :=
  ⟨"加强供水用水管理", "保障供水用水安全和质量", ["满足生活、生产以及其他用水需求", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》《城市供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4e2181b9fd90_1 (e : Evidence) :
    review check_4e2181b9fd90_1 e = .allSupported ↔ aligned check_4e2181b9fd90_1 e :=
  allSupported_iff check_4e2181b9fd90_1 e
example : tests check_4e2181b9fd90_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第一条（节选）　为了贯彻习近平法治思想，深入推进依法行政，全面建设法治政府，规范行政权力运行，保护公民、法人和其他组织的合法权益，根据有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_d6ee9170b8fc_1 : Rule :=
  ⟨"贯彻习近平法治思想", "深入推进依法行政", ["全面建设法治政府", "规范行政权力运行", "保护公民、法人和其他组织的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_d6ee9170b8fc_1 (e : Evidence) :
    review check_d6ee9170b8fc_1 e = .allSupported ↔ aligned check_d6ee9170b8fc_1 e :=
  allSupported_iff check_d6ee9170b8fc_1 e
example : tests check_d6ee9170b8fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第一条（节选）　为加快信息化建设，规范信息化管理，提高信息化水平，促进经济发展和社会进步，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee33a9bef93f_1 : Rule :=
  ⟨"加快信息化建设", "规范信息化管理", ["提高信息化水平", "促进经济发展和社会进步"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ee33a9bef93f_1 (e : Evidence) :
    review check_ee33a9bef93f_1 e = .allSupported ↔ aligned check_ee33a9bef93f_1 e :=
  allSupported_iff check_ee33a9bef93f_1 e
example : tests check_ee33a9bef93f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第一条（节选）　为促进全民健身活动的开展，保障市民在全民健身活动中的合法权益，增强市民体质，根据《中华人民共和国体育法》、《全民健身条例》、《公共文化体育设施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8e710213dd4_1 : Rule :=
  ⟨"促进全民健身活动的开展", "保障市民在全民健身活动中的合法权益", ["增强市民体质"], (some "根据《中华人民共和国体育法》、《全民健身条例》、《公共文化体育设施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f8e710213dd4_1 (e : Evidence) :
    review check_f8e710213dd4_1 e = .allSupported ↔ aligned check_f8e710213dd4_1 e :=
  allSupported_iff check_f8e710213dd4_1 e
example : tests check_f8e710213dd4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第一条（节选）　为促进公共图书馆事业发展，满足公众对知识、信息及相关文化活动的需求，实现与保障公众的基本文化权益，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c0555304d246_1 : Rule :=
  ⟨"促进公共图书馆事业发展", "满足公众对知识、信息及相关文化活动的需求", ["实现与保障公众的基本文化权益"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_c0555304d246_1 (e : Evidence) :
    review check_c0555304d246_1 e = .allSupported ↔ aligned check_c0555304d246_1 e :=
  allSupported_iff check_c0555304d246_1 e
example : tests check_c0555304d246_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第一条（节选）　为了加强公园的规划、建设、管理和服务，促进公园事业健康发展，改善城市生态和人居环境，根据有关法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f49e8eb3eca_1 : Rule :=
  ⟨"加强公园的规划、建设、管理和服务", "促进公园事业健康发展", ["改善城市生态和人居环境"], (some "根据有关法律法规规定"), (some "结合本市实际")⟩
theorem rule_7f49e8eb3eca_1 (e : Evidence) :
    review check_7f49e8eb3eca_1 e = .allSupported ↔ aligned check_7f49e8eb3eca_1 e :=
  allSupported_iff check_7f49e8eb3eca_1 e
example : tests check_7f49e8eb3eca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第一条（节选）　为规范养犬行为和养犬管理，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c559b71113f0_1 : Rule :=
  ⟨"规范养犬行为和养犬管理", "保障公民健康和人身安全", ["维护社会公共秩序和市容环境卫生"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c559b71113f0_1 (e : Evidence) :
    review check_c559b71113f0_1 e = .allSupported ↔ aligned check_c559b71113f0_1 e :=
  allSupported_iff check_c559b71113f0_1 e
example : tests check_c559b71113f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第一条（节选）　为了规范养老服务工作，完善养老服务体系，促进养老服务健康发展，保障老年人的合法权益，实现老有颐养，根据《中华人民共和国老年人权益保障法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9082bdd79955_1 : Rule :=
  ⟨"规范养老服务工作", "完善养老服务体系", ["促进养老服务健康发展", "保障老年人的合法权益", "实现老有颐养"], (some "根据《中华人民共和国老年人权益保障法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_9082bdd79955_1 (e : Evidence) :
    review check_9082bdd79955_1 e = .allSupported ↔ aligned check_9082bdd79955_1 e :=
  allSupported_iff check_9082bdd79955_1 e
example : tests check_9082bdd79955_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第一条（节选）　为建立、健全劳动关系三方协商机制，促进劳动关系和谐稳定，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》和其他有关法律法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_a711f98c7327_1 : Rule :=
  ⟨"建立、健全劳动关系三方协商机制", "促进劳动关系和谐稳定", [], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》和其他有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_a711f98c7327_1 (e : Evidence) :
    review check_a711f98c7327_1 e = .allSupported ↔ aligned check_a711f98c7327_1 e :=
  allSupported_iff check_a711f98c7327_1 e
example : tests check_a711f98c7327_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第一条（节选）　为保障和促进广州南沙新区科学发展，发挥粤港澳全面合作示范区功能，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2779f59e98d6_1 : Rule :=
  ⟨"保障和促进广州南沙新区科学发展", "发挥粤港澳全面合作示范区功能", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2779f59e98d6_1 (e : Evidence) :
    review check_2779f59e98d6_1 e = .allSupported ↔ aligned check_2779f59e98d6_1 e :=
  allSupported_iff check_2779f59e98d6_1 e
example : tests check_2779f59e98d6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第一条（节选）　为了促进本市博物馆事业的发展，发挥博物馆功能，提高公共文化服务水平，满足公众精神文化需求，提高公民思想道德和科学文化素质，提升城市文化影响力，根据《中华人民共和国公共文化服务保障法》《博物馆条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_a7d4bffbd845_1 : Rule :=
  ⟨"促进本市博物馆事业的发展", "发挥博物馆功能", ["提高公共文化服务水平", "满足公众精神文化需求", "提高公民思想道德和科学文化素质", "提升城市文化影响力"], (some "根据《中华人民共和国公共文化服务保障法》《博物馆条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a7d4bffbd845_1 (e : Evidence) :
    review check_a7d4bffbd845_1 e = .allSupported ↔ aligned check_a7d4bffbd845_1 e :=
  allSupported_iff check_a7d4bffbd845_1 e
example : tests check_a7d4bffbd845_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第一条（节选）　为了加强本市历史文化名城的保护与管理，传承和弘扬优秀历史文化，促进城乡建设与社会文化协调发展，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9130055c8cc_1 : Rule :=
  ⟨"加强本市历史文化名城的保护与管理", "传承和弘扬优秀历史文化", ["促进城乡建设与社会文化协调发展"], (some "根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f9130055c8cc_1 (e : Evidence) :
    review check_f9130055c8cc_1 e = .allSupported ↔ aligned check_f9130055c8cc_1 e :=
  allSupported_iff check_f9130055c8cc_1 e
example : tests check_f9130055c8cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第一条（节选）　为了保障规划科学，防止规划失误和规划折腾，加强本市国土空间规划制定、实施、监督、治理以及国土空间开发保护建设等活动的管理，优化国土空间格局，促进国土空间合理利用和有效保护，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，实现经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_394abda6a156_1 : Rule :=
  ⟨"保障规划科学", "防止规划失误和规划折腾", ["加强本市国土空间规划制定、实施、监督、治理以及国土空间开发保护建设等活动的管理", "优化国土空间格局", "促进国土空间合理利用和有效保护", "建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市", "实现经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_394abda6a156_1 (e : Evidence) :
    review check_394abda6a156_1 e = .allSupported ↔ aligned check_394abda6a156_1 e :=
  allSupported_iff check_394abda6a156_1 e
example : tests check_394abda6a156_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第一条（节选）　为加强地名管理，适应城乡建设、经济社会发展、人民生活和国内外交往的需要，保护和传承地名文化，根据《地名管理条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_0bddd17f4d7f_1 : Rule :=
  ⟨"加强地名管理", "适应城乡建设、经济社会发展、人民生活和国内外交往的需要", ["保护和传承地名文化"], (some "根据《地名管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_0bddd17f4d7f_1 (e : Evidence) :
    review check_0bddd17f4d7f_1 e = .allSupported ↔ aligned check_0bddd17f4d7f_1 e :=
  allSupported_iff check_0bddd17f4d7f_1 e
example : tests check_0bddd17f4d7f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_c864b564e634_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》"), (some "结合本市实际情况")⟩
theorem rule_c864b564e634_1 (e : Evidence) :
    review check_c864b564e634_1 e = .allSupported ↔ aligned check_c864b564e634_1 e :=
  allSupported_iff check_c864b564e634_1 e
example : tests check_c864b564e634_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第一条（节选）　为了满足公共利益需要，推进和规范城中村改造，优化城市空间布局，改善人居环境，促进产业转型升级，提升城市品质和城市发展质量，根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b0f3d1000090_1 : Rule :=
  ⟨"满足公共利益需要", "推进和规范城中村改造", ["优化城市空间布局", "改善人居环境", "促进产业转型升级", "提升城市品质和城市发展质量"], (some "根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b0f3d1000090_1 (e : Evidence) :
    review check_b0f3d1000090_1 e = .allSupported ↔ aligned check_b0f3d1000090_1 e :=
  allSupported_iff check_b0f3d1000090_1 e
example : tests check_b0f3d1000090_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第一条（节选）　为加强城市快速路的路政管理，保障城市快速路完好、安全、畅通，根据国务院《城市道路管理条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2697bb2360ec_1 : Rule :=
  ⟨"加强城市快速路的路政管理", "保障城市快速路完好、安全、畅通", [], (some "根据国务院《城市道路管理条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2697bb2360ec_1 (e : Evidence) :
    review check_2697bb2360ec_1 e = .allSupported ↔ aligned check_2697bb2360ec_1 e :=
  allSupported_iff check_2697bb2360ec_1 e
example : tests check_2697bb2360ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第一条（节选）　为了规范城市轨道交通管理，保障城市轨道交通建设的顺利进行和安全运营，维护乘客的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd6d64d17615_1 : Rule :=
  ⟨"规范城市轨道交通管理", "保障城市轨道交通建设的顺利进行和安全运营", ["维护乘客的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bd6d64d17615_1 (e : Evidence) :
    review check_bd6d64d17615_1 e = .allSupported ↔ aligned check_bd6d64d17615_1 e :=
  allSupported_iff check_bd6d64d17615_1 e
example : tests check_bd6d64d17615_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等，依据《中华人民共和国妇女权益保障法》和《广东省实施〈中华人民共和国妇女权益保障法〉办法》等相关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_9b8b8c0ce158_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等", [], (some "依据《中华人民共和国妇女权益保障法》和《广东省实施〈中华人民共和国妇女权益保障法〉办法》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_9b8b8c0ce158_1 (e : Evidence) :
    review check_9b8b8c0ce158_1 e = .allSupported ↔ aligned check_9b8b8c0ce158_1 e :=
  allSupported_iff check_9b8b8c0ce158_1 e
example : tests check_9b8b8c0ce158_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第一条（节选）　为了加强学校安全教育和管理，保障学生、教职工和学校的安全，维护学校正常的教育教学秩序，预防和妥善处理学校安全事故，根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ae4730b3c2da_1 : Rule :=
  ⟨"加强学校安全教育和管理", "保障学生、教职工和学校的安全", ["维护学校正常的教育教学秩序", "预防和妥善处理学校安全事故"], (some "根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_ae4730b3c2da_1 (e : Evidence) :
    review check_ae4730b3c2da_1 e = .allSupported ↔ aligned check_ae4730b3c2da_1 e :=
  allSupported_iff check_ae4730b3c2da_1 e
example : tests check_ae4730b3c2da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第一条（节选）　为了加强安全生产监督管理，防止和减少生产安全事故，保障人身和财产安全，促进经济发展和社会和谐，根据《中华人民共和国安全生产法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf01e52da037_1 : Rule :=
  ⟨"加强安全生产监督管理", "防止和减少生产安全事故", ["保障人身和财产安全", "促进经济发展和社会和谐"], (some "根据《中华人民共和国安全生产法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bf01e52da037_1 (e : Evidence) :
    review check_bf01e52da037_1 e = .allSupported ↔ aligned check_bf01e52da037_1 e :=
  allSupported_iff check_bf01e52da037_1 e
example : tests check_bf01e52da037_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据《宗教事务条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e73e734fcea9_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据《宗教事务条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e73e734fcea9_1 (e : Evidence) :
    review check_e73e734fcea9_1 e = .allSupported ↔ aligned check_e73e734fcea9_1 e :=
  allSupported_iff check_e73e734fcea9_1 e
example : tests check_e73e734fcea9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第一条（节选）　为了规范巡游出租汽车客运管理，维护巡游出租汽车客运市场秩序，保障乘客、驾驶员和经营者的合法权益，促进巡游出租汽车行业健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_78c65d315673_1 : Rule :=
  ⟨"规范巡游出租汽车客运管理", "维护巡游出租汽车客运市场秩序", ["保障乘客、驾驶员和经营者的合法权益", "促进巡游出租汽车行业健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_78c65d315673_1 (e : Evidence) :
    review check_78c65d315673_1 e = .allSupported ↔ aligned check_78c65d315673_1 e :=
  allSupported_iff check_78c65d315673_1 e
example : tests check_78c65d315673_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第一条（节选）　为加强本市市容和环境卫生管理工作，创造整洁、优美、文明的生活和工作环境，保障人民身体健康，根据国务院《城市市容和环境卫生管理条例》和有关法律、法规的规定，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_96bfb17d468d_1 : Rule :=
  ⟨"加强本市市容和环境卫生管理工作", "创造整洁、优美、文明的生活和工作环境", ["保障人民身体健康"], (some "根据国务院《城市市容和环境卫生管理条例》和有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_96bfb17d468d_1 (e : Evidence) :
    review check_96bfb17d468d_1 e = .allSupported ↔ aligned check_96bfb17d468d_1 e :=
  allSupported_iff check_96bfb17d468d_1 e
example : tests check_96bfb17d468d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第一条（节选）　为了防范和化解社会风险，营造共建共治共享社会治理格局，建设平安广州，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_139a36455d9b_1 : Rule :=
  ⟨"防范和化解社会风险", "营造共建共治共享社会治理格局", ["建设平安广州"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_139a36455d9b_1 (e : Evidence) :
    review check_139a36455d9b_1 e = .allSupported ↔ aligned check_139a36455d9b_1 e :=
  allSupported_iff check_139a36455d9b_1 e
example : tests check_139a36455d9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第一条（节选）　为了加强本市幼儿园的建设与管理，维护幼儿合法权益，促进幼儿教育事业健康发展，根据《中华人民共和国教育法》《中华人民共和国民办教育促进法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d783a2744d0_1 : Rule :=
  ⟨"加强本市幼儿园的建设与管理", "维护幼儿合法权益", ["促进幼儿教育事业健康发展"], (some "根据《中华人民共和国教育法》《中华人民共和国民办教育促进法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9d783a2744d0_1 (e : Evidence) :
    review check_9d783a2744d0_1 e = .allSupported ↔ aligned check_9d783a2744d0_1 e :=
  allSupported_iff check_9d783a2744d0_1 e
example : tests check_9d783a2744d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第一条（节选）　为了加强对本市行政区域内建筑废弃物排放、收集、贮存、运输、消纳、综合利用的监督管理，促进循环经济发展，保护和改善生态环境，根据《中华人民共和国固体废物污染环境防治法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a50098e4f01b_1 : Rule :=
  ⟨"加强对本市行政区域内建筑废弃物排放、收集、贮存、运输、消纳、综合利用的监督管理", "促进循环经济发展", ["保护和改善生态环境"], (some "根据《中华人民共和国固体废物污染环境防治法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a50098e4f01b_1 (e : Evidence) :
    review check_a50098e4f01b_1 e = .allSupported ↔ aligned check_a50098e4f01b_1 e :=
  allSupported_iff check_a50098e4f01b_1 e
example : tests check_a50098e4f01b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第一条（节选）　为了加强快递业的规范管理，促进快递业高质量发展，保护快递用户、快递企业和从业人员合法权益，保障快递安全，根据《中华人民共和国邮政法》《快递暂行条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_66dcc5a3f5d9_1 : Rule :=
  ⟨"加强快递业的规范管理", "促进快递业高质量发展", ["保护快递用户、快递企业和从业人员合法权益", "保障快递安全"], (some "根据《中华人民共和国邮政法》《快递暂行条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_66dcc5a3f5d9_1 (e : Evidence) :
    review check_66dcc5a3f5d9_1 e = .allSupported ↔ aligned check_66dcc5a3f5d9_1 e :=
  allSupported_iff check_66dcc5a3f5d9_1 e
example : tests check_66dcc5a3f5d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第一条（节选）　为了加强排水管理，保障排水与污水处理设施安全运行，防治水污染和内涝灾害，保障公众人身、财产安全和公共安全，推进生态文明建设，根据《中华人民共和国水污染防治法》《城镇排水与污水处理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a15888d3b283_1 : Rule :=
  ⟨"加强排水管理", "保障排水与污水处理设施安全运行", ["防治水污染和内涝灾害", "保障公众人身、财产安全和公共安全", "推进生态文明建设"], (some "根据《中华人民共和国水污染防治法》《城镇排水与污水处理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a15888d3b283_1 (e : Evidence) :
    review check_a15888d3b283_1 e = .allSupported ↔ aligned check_a15888d3b283_1 e :=
  allSupported_iff check_a15888d3b283_1 e
example : tests check_a15888d3b283_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第一条（节选）　为了优化民营经济发展环境，促进民营经济发展壮大，保护民营经济组织合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_74a02a9f1691_1 : Rule :=
  ⟨"优化民营经济发展环境", "促进民营经济发展壮大", ["保护民营经济组织合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_74a02a9f1691_1 (e : Evidence) :
    review check_74a02a9f1691_1 e = .allSupported ↔ aligned check_74a02a9f1691_1 e :=
  allSupported_iff check_74a02a9f1691_1 e
example : tests check_74a02a9f1691_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第一条（节选）　为保障教育经费投入，加强教育经费管理，根据《中华人民共和国教育法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_82e2f0530a7e_1 : Rule :=
  ⟨"保障教育经费投入", "加强教育经费管理", [], (some "根据《中华人民共和国教育法》"), (some "结合本市实际")⟩
theorem rule_82e2f0530a7e_1 (e : Evidence) :
    review check_82e2f0530a7e_1 e = .allSupported ↔ aligned check_82e2f0530a7e_1 e :=
  allSupported_iff check_82e2f0530a7e_1 e
example : tests check_82e2f0530a7e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第一条（节选）　为了促进数字经济发展，推动数字技术同实体经济深度融合，加快城市数字化转型，实现经济社会高质量发展，建设具有全球影响力的数字经济引领型城市，根据有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_7fd2a85a6232_1 : Rule :=
  ⟨"促进数字经济发展", "推动数字技术同实体经济深度融合", ["加快城市数字化转型", "实现经济社会高质量发展", "建设具有全球影响力的数字经济引领型城市"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_7fd2a85a6232_1 (e : Evidence) :
    review check_7fd2a85a6232_1 e = .allSupported ↔ aligned check_7fd2a85a6232_1 e :=
  allSupported_iff check_7fd2a85a6232_1 e
example : tests check_7fd2a85a6232_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第一条（节选）　为了规范和促进本市数据流通交易、产业发展、安全保障等活动，加快形成新质生产力，推动经济社会高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_97846c2bffa8_1 : Rule :=
  ⟨"规范和促进本市数据流通交易、产业发展、安全保障等活动", "加快形成新质生产力", ["推动经济社会高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_97846c2bffa8_1 (e : Evidence) :
    review check_97846c2bffa8_1 e = .allSupported ↔ aligned check_97846c2bffa8_1 e :=
  allSupported_iff check_97846c2bffa8_1 e
example : tests check_97846c2bffa8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第一条（节选）　为加强文物保护，规范文物管理和利用，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_e055e87aa3da_1 : Rule :=
  ⟨"加强文物保护", "规范文物管理和利用", [], (some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e055e87aa3da_1 (e : Evidence) :
    review check_e055e87aa3da_1 e = .allSupported ↔ aligned check_e055e87aa3da_1 e :=
  allSupported_iff check_e055e87aa3da_1 e
example : tests check_e055e87aa3da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第一条（节选）　为了保护未成年人的合法权益，促进未成年人品德、心理、智力、体质等方面全面发展，根据《中华人民共和国未成年人保护法》、《广东省未成年人保护条例》和有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d166b0c88325_1 : Rule :=
  ⟨"保护未成年人的合法权益", "促进未成年人品德、心理、智力、体质等方面全面发展", [], (some "根据《中华人民共和国未成年人保护法》、《广东省未成年人保护条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d166b0c88325_1 (e : Evidence) :
    review check_d166b0c88325_1 e = .allSupported ↔ aligned check_d166b0c88325_1 e :=
  allSupported_iff check_d166b0c88325_1 e
example : tests check_d166b0c88325_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第一条（节选）　为防治机动车排气污染，保护和改善大气环境，保障公众健康，促进社会、环境、经济的协调发展，根据《中华人民共和国大气污染防治法》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_a1515c96c81a_1 : Rule :=
  ⟨"防治机动车排气污染", "保护和改善大气环境", ["保障公众健康", "促进社会、环境、经济的协调发展"], (some "根据《中华人民共和国大气污染防治法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a1515c96c81a_1 (e : Evidence) :
    review check_a1515c96c81a_1 e = .allSupported ↔ aligned check_a1515c96c81a_1 e :=
  allSupported_iff check_a1515c96c81a_1 e
example : tests check_a1515c96c81a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第一条（节选）　为规范森林公园的规划、建设和管理，保护、培育和利用森林风景资源，改善生态环境，发展森林旅游事业，根据《中华人民共和国森林法》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b64f3448075_1 : Rule :=
  ⟨"规范森林公园的规划、建设和管理", "保护、培育和利用森林风景资源", ["改善生态环境", "发展森林旅游事业"], (some "根据《中华人民共和国森林法》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_0b64f3448075_1 (e : Evidence) :
    review check_0b64f3448075_1 e = .allSupported ↔ aligned check_0b64f3448075_1 e :=
  allSupported_iff check_0b64f3448075_1 e
example : tests check_0b64f3448075_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第一条（节选）　为维护和保障残疾人的合法权益，发展残疾人事业，根据《中华人民共和国残疾人保障法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_44d37c6babfb_1 : Rule :=
  ⟨"维护和保障残疾人的合法权益", "发展残疾人事业", [], (some "根据《中华人民共和国残疾人保障法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_44d37c6babfb_1 (e : Evidence) :
    review check_44d37c6babfb_1 e = .allSupported ↔ aligned check_44d37c6babfb_1 e :=
  allSupported_iff check_44d37c6babfb_1 e
example : tests check_44d37c6babfb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第一条（节选）　为加强殡葬管理，推进殡葬改革，保护环境资源，促进社会主义精神文明建设，根据国家殡葬管理的法规和有关规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_32b2fa54186e_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["保护环境资源", "促进社会主义精神文明建设"], (some "根据国家殡葬管理的法规和有关规定"), (some "结合本市实际")⟩
theorem rule_32b2fa54186e_1 (e : Evidence) :
    review check_32b2fa54186e_1 e = .allSupported ↔ aligned check_32b2fa54186e_1 e :=
  allSupported_iff check_32b2fa54186e_1 e
example : tests check_32b2fa54186e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第一条（节选）　为了加强水域市容环境卫生管理，创造优美、清洁的水域市容环境，推进生态城市建设，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3b001ac09d2_1 : Rule :=
  ⟨"加强水域市容环境卫生管理", "创造优美、清洁的水域市容环境", ["推进生态城市建设"], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d3b001ac09d2_1 (e : Evidence) :
    review check_d3b001ac09d2_1 e = .allSupported ↔ aligned check_d3b001ac09d2_1 e :=
  allSupported_iff check_d3b001ac09d2_1 e
example : tests check_d3b001ac09d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强消防和相关应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_6ed59a425910_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强消防和相关应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6ed59a425910_1 (e : Evidence) :
    review check_6ed59a425910_1 e = .allSupported ↔ aligned check_6ed59a425910_1 e :=
  allSupported_iff check_6ed59a425910_1 e
example : tests check_6ed59a425910_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市物业小区电动汽车充电设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781
原文节选
第一条（节选）　为了规范和促进本市物业小区电动汽车充电设施的建设和管理，满足电动汽车充电需求，促进电动汽车产业高质量发展，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_1fe36ad3fe2d_1 : Rule :=
  ⟨"规范和促进本市物业小区电动汽车充电设施的建设和管理", "满足电动汽车充电需求", ["促进电动汽车产业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1fe36ad3fe2d_1 (e : Evidence) :
    review check_1fe36ad3fe2d_1 e = .allSupported ↔ aligned check_1fe36ad3fe2d_1 e :=
  allSupported_iff check_1fe36ad3fe2d_1 e
example : tests check_1fe36ad3fe2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第一条（节选）　为了规范本市物业管理活动，维护业主、物业使用人和物业服务人的合法权益，营造安全、舒适、文明、和谐的居住和工作环境，构建共建共治共享的社会治理格局，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0297df22a88d_1 : Rule :=
  ⟨"规范本市物业管理活动", "维护业主、物业使用人和物业服务人的合法权益", ["营造安全、舒适、文明、和谐的居住和工作环境", "构建共建共治共享的社会治理格局"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_0297df22a88d_1 (e : Evidence) :
    review check_0297df22a88d_1 e = .allSupported ↔ aligned check_0297df22a88d_1 e :=
  allSupported_iff check_0297df22a88d_1 e
example : tests check_0297df22a88d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第一条（节选）　为加强生态公益林的规划、建设、保护和管理，改善生态环境，维护生态安全，保护生态公益林所有者、承包者和经营者的合法权益，根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_94541b94951b_1 : Rule :=
  ⟨"加强生态公益林的规划、建设、保护和管理", "改善生态环境", ["维护生态安全", "保护生态公益林所有者、承包者和经营者的合法权益"], (some "根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_94541b94951b_1 (e : Evidence) :
    review check_94541b94951b_1 e = .allSupported ↔ aligned check_94541b94951b_1 e :=
  allSupported_iff check_94541b94951b_1 e
example : tests check_94541b94951b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第一条（节选）　为了加强生态环境保护，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_369481497de3_1 : Rule :=
  ⟨"加强生态环境保护", "推进生态文明建设", ["促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_369481497de3_1 (e : Evidence) :
    review check_369481497de3_1 e = .allSupported ↔ aligned check_369481497de3_1 e :=
  allSupported_iff check_369481497de3_1 e
example : tests check_369481497de3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第一条（节选）　为了加强本市生活垃圾分类管理，控制污染，保护环境，节约资源，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b0306e9adc9d_1 : Rule :=
  ⟨"加强本市生活垃圾分类管理", "控制污染", ["保护环境", "节约资源"], (some "根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b0306e9adc9d_1 (e : Evidence) :
    review check_b0306e9adc9d_1 e = .allSupported ↔ aligned check_b0306e9adc9d_1 e :=
  allSupported_iff check_b0306e9adc9d_1 e
example : tests check_b0306e9adc9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第一条（节选）　为了加强对本市电动自行车生产、销售、维修、登记、通行、停放、充电、回收等管理，预防各种安全事故，保护人身、财产安全，根据《中华人民共和国道路交通安全法》、《中华人民共和国产品质量法》、《中华人民共和国消防法》等有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_4d4de3aad202_1 : Rule :=
  ⟨"加强对本市电动自行车生产、销售、维修、登记、通行、停放、充电、回收等管理", "预防各种安全事故", ["保护人身、财产安全"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国产品质量法》、《中华人民共和国消防法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_4d4de3aad202_1 (e : Evidence) :
    review check_4d4de3aad202_1 e = .allSupported ↔ aligned check_4d4de3aad202_1 e :=
  allSupported_iff check_4d4de3aad202_1 e
example : tests check_4d4de3aad202_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第一条（节选）　为了促进和规范社会工作服务，推动社会工作人才队伍建设和社会工作服务机构发展，提升社会工作服务水平，营造共建共治共享的社会治理格局，结合本市实际，制定本条例。
并列立法目的及地方背景
-/
def check_6b7cfa451e48_1 : Rule :=
  ⟨"促进和规范社会工作服务", "推动社会工作人才队伍建设和社会工作服务机构发展", ["提升社会工作服务水平", "营造共建共治共享的社会治理格局"], none, (some "结合本市实际")⟩
theorem rule_6b7cfa451e48_1 (e : Evidence) :
    review check_6b7cfa451e48_1 e = .allSupported ↔ aligned check_6b7cfa451e48_1 e :=
  allSupported_iff check_6b7cfa451e48_1 e
example : tests check_6b7cfa451e48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第一条（节选）　为加强科学技术普及工作，提高公民科学文化素质，推动社会进步，根据《中华人民共和国科学技术普及法》、《广东省社会科学普及条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b067e99f7ea_1 : Rule :=
  ⟨"加强科学技术普及工作", "提高公民科学文化素质", ["推动社会进步"], (some "根据《中华人民共和国科学技术普及法》、《广东省社会科学普及条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4b067e99f7ea_1 (e : Evidence) :
    review check_4b067e99f7ea_1 e = .allSupported ↔ aligned check_4b067e99f7ea_1 e :=
  allSupported_iff check_4b067e99f7ea_1 e
example : tests check_4b067e99f7ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第一条（节选）　为加强邮政建设和管理，促进邮政事业的发展，根据《中华人民共和国邮政法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_34af9452b85c_1 : Rule :=
  ⟨"加强邮政建设和管理", "促进邮政事业的发展", [], (some "根据《中华人民共和国邮政法》"), (some "结合本市实际")⟩
theorem rule_34af9452b85c_1 (e : Evidence) :
    review check_34af9452b85c_1 e = .allSupported ↔ aligned check_34af9452b85c_1 e :=
  allSupported_iff check_34af9452b85c_1 e
example : tests check_34af9452b85c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第一条（节选）　为了加强非机动车和摩托车管理，保障道路交通有序、安全和畅通，保护公民、法人和其他组织的合法权益，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_670724c0a563_1 : Rule :=
  ⟨"加强非机动车和摩托车管理", "保障道路交通有序、安全和畅通", ["保护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_670724c0a563_1 (e : Evidence) :
    review check_670724c0a563_1 e = .allSupported ↔ aligned check_670724c0a563_1 e :=
  allSupported_iff check_670724c0a563_1 e
example : tests check_670724c0a563_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第一条（节选）　为了加强预防职务犯罪工作，遏制和减少职务犯罪，促进国家机关和有关单位及其工作人员依法履行职责，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5f65e098446_1 : Rule :=
  ⟨"加强预防职务犯罪工作", "遏制和减少职务犯罪", ["促进国家机关和有关单位及其工作人员依法履行职责"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d5f65e098446_1 (e : Evidence) :
    review check_d5f65e098446_1 e = .allSupported ↔ aligned check_d5f65e098446_1 e :=
  allSupported_iff check_d5f65e098446_1 e
example : tests check_d5f65e098446_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第一条（节选）　为了防治餐饮场所污染，保障公众健康，促进餐饮业绿色发展，保护和改善环境，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_daa0d0b27457_1 : Rule :=
  ⟨"防治餐饮场所污染", "保障公众健康", ["促进餐饮业绿色发展", "保护和改善环境", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_daa0d0b27457_1 (e : Evidence) :
    review check_daa0d0b27457_1 e = .allSupported ↔ aligned check_daa0d0b27457_1 e :=
  allSupported_iff check_daa0d0b27457_1 e
example : tests check_daa0d0b27457_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第一条（节选）　为了防治饮用水水源污染，保障饮用水安全和公众健康，根据《中华人民共和国水法》《中华人民共和国水污染防治法》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_3f6dbab5c7fe_1 : Rule :=
  ⟨"防治饮用水水源污染", "保障饮用水安全和公众健康", [], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3f6dbab5c7fe_1 (e : Evidence) :
    review check_3f6dbab5c7fe_1 e = .allSupported ↔ aligned check_3f6dbab5c7fe_1 e :=
  allSupported_iff check_3f6dbab5c7fe_1 e
example : tests check_3f6dbab5c7fe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
