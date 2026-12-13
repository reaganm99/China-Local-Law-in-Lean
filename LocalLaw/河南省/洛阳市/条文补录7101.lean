import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第一条（节选）　为了鼓励发明创造，促进专利运用，加强专利保护，推动经济社会发展，根据《中华人民共和国专利法》《中华人民共和国专利法实施细则》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a1bbd7e17e95_1 : Rule :=
  ⟨"鼓励发明创造", "促进专利运用", ["加强专利保护", "推动经济社会发展"], (some "根据《中华人民共和国专利法》《中华人民共和国专利法实施细则》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a1bbd7e17e95_1 (e : Evidence) :
    review check_a1bbd7e17e95_1 e = .allSupported ↔ aligned check_a1bbd7e17e95_1 e :=
  allSupported_iff check_a1bbd7e17e95_1 e
example : tests check_a1bbd7e17e95_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第一条（节选）　为了加强二里头遗址的保护，推进中华文明探源工程，弘扬优秀传统文化，增强历史自觉、坚定文化自信，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_025ef944d995_1 : Rule :=
  ⟨"加强二里头遗址的保护", "推进中华文明探源工程", ["弘扬优秀传统文化", "增强历史自觉、坚定文化自信"], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等法律、法规"), (some "结合实际")⟩
theorem rule_025ef944d995_1 (e : Evidence) :
    review check_025ef944d995_1 e = .allSupported ↔ aligned check_025ef944d995_1 e :=
  allSupported_iff check_025ef944d995_1 e
example : tests check_025ef944d995_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第一条（节选）　为了规范地方立法活动，保障和发展社会主义民主，维护社会主义法制统一，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_16dfab14d359_1 : Rule :=
  ⟨"规范地方立法活动", "保障和发展社会主义民主", ["维护社会主义法制统一"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》"), (some "结合本市实际")⟩
theorem rule_16dfab14d359_1 (e : Evidence) :
    review check_16dfab14d359_1 e = .allSupported ↔ aligned check_16dfab14d359_1 e :=
  allSupported_iff check_16dfab14d359_1 e
example : tests check_16dfab14d359_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第一条（节选）　为了加强伊洛河流域生态保护，改善水环境，保障水安全，推动高质量发展，根据《中华人民共和国生态环境法典》《中华人民共和国黄河保护法》《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_935c4c01bb83_1 : Rule :=
  ⟨"加强伊洛河流域生态保护", "改善水环境", ["保障水安全", "推动高质量发展"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国黄河保护法》《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_935c4c01bb83_1 (e : Evidence) :
    review check_935c4c01bb83_1 e = .allSupported ↔ aligned check_935c4c01bb83_1 e :=
  allSupported_iff check_935c4c01bb83_1 e
example : tests check_935c4c01bb83_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护业主、物业服务人以及相关主体的合法权益，营造整洁、安全、文明、和谐的生活环境，根据《中华人民共和国民法典》、国务院《物业管理条例》《河南省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f5f9713e0230_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护业主、物业服务人以及相关主体的合法权益", ["营造整洁、安全、文明、和谐的生活环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》《河南省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f5f9713e0230_1 (e : Evidence) :
    review check_f5f9713e0230_1 e = .allSupported ↔ aligned check_f5f9713e0230_1 e :=
  allSupported_iff check_f5f9713e0230_1 e
example : tests check_f5f9713e0230_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第一条（节选）　为了加强本市停车管理，提升停车服务水平，改善城市交通环境，满足人民群众合理停车需求，根据有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_baf0b35fe86c_1 : Rule :=
  ⟨"加强本市停车管理", "提升停车服务水平", ["改善城市交通环境", "满足人民群众合理停车需求"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_baf0b35fe86c_1 (e : Evidence) :
    review check_baf0b35fe86c_1 e = .allSupported ↔ aligned check_baf0b35fe86c_1 e :=
  allSupported_iff check_baf0b35fe86c_1 e
example : tests check_baf0b35fe86c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第一条（节选）　为了加强公园和广场的规划、建设、保护与管理，改善人居环境，推进生态文明建设，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9884e0b93c7b_1 : Rule :=
  ⟨"加强公园和广场的规划、建设、保护与管理", "改善人居环境", ["推进生态文明建设"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_9884e0b93c7b_1 (e : Evidence) :
    review check_9884e0b93c7b_1 e = .allSupported ↔ aligned check_9884e0b93c7b_1 e :=
  allSupported_iff check_9884e0b93c7b_1 e
example : tests check_9884e0b93c7b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第一条（节选）　为了加强对关林的保护，传承弘扬中华优秀传统文化，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《中华人民共和国旅游法》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d1fe0527a545_1 : Rule :=
  ⟨"加强对关林的保护", "传承弘扬中华优秀传统文化", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《中华人民共和国旅游法》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_d1fe0527a545_1 (e : Evidence) :
    review check_d1fe0527a545_1 e = .allSupported ↔ aligned check_d1fe0527a545_1 e :=
  allSupported_iff check_d1fe0527a545_1 e
example : tests check_d1fe0527a545_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第一条（节选）　为加强县乡公路养护管理，提高公路养护质量，保障公路畅通，根据《中华人民共和国公路法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_488d2070ba75_1 : Rule :=
  ⟨"加强县乡公路养护管理", "提高公路养护质量", ["保障公路畅通"], (some "根据《中华人民共和国公路法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_488d2070ba75_1 (e : Evidence) :
    review check_488d2070ba75_1 e = .allSupported ↔ aligned check_488d2070ba75_1 e :=
  allSupported_iff check_488d2070ba75_1 e
example : tests check_488d2070ba75_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第一条（节选）　为了保护古树名木资源，促进生态文明建设，根据《中华人民共和国森林法》和国务院《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e841f9f58b3b_1 : Rule :=
  ⟨"保护古树名木资源", "促进生态文明建设", [], (some "根据《中华人民共和国森林法》和国务院《城市绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e841f9f58b3b_1 (e : Evidence) :
    review check_e841f9f58b3b_1 e = .allSupported ↔ aligned check_e841f9f58b3b_1 e :=
  allSupported_iff check_e841f9f58b3b_1 e
example : tests check_e841f9f58b3b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第一条（节选）　为了加强城乡规划管理，保障城乡规划的实施，根据《中华人民共和国城乡规划法》、《河南省实施〈中华人民共和国城乡规划法〉办法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3a759068a4b_1 : Rule :=
  ⟨"加强城乡规划管理", "保障城乡规划的实施", [], (some "根据《中华人民共和国城乡规划法》、《河南省实施〈中华人民共和国城乡规划法〉办法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a3a759068a4b_1 (e : Evidence) :
    review check_a3a759068a4b_1 e = .allSupported ↔ aligned check_a3a759068a4b_1 e :=
  allSupported_iff check_a3a759068a4b_1 e
example : tests check_a3a759068a4b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造清洁、优美的工作和生活环境，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_093afb1bf54f_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造清洁、优美的工作和生活环境", [], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_093afb1bf54f_1 (e : Evidence) :
    review check_093afb1bf54f_1 e = .allSupported ↔ aligned check_093afb1bf54f_1 e :=
  allSupported_iff check_093afb1bf54f_1 e
example : tests check_093afb1bf54f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第一条（节选）　为了规范城市轨道交通管理，保障城市轨道交通安全，维护各方合法权益，促进城市轨道交通事业健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cbeff2c52096_1 : Rule :=
  ⟨"规范城市轨道交通管理", "保障城市轨道交通安全", ["维护各方合法权益", "促进城市轨道交通事业健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cbeff2c52096_1 (e : Evidence) :
    review check_cbeff2c52096_1 e = .allSupported ↔ aligned check_cbeff2c52096_1 e :=
  allSupported_iff check_cbeff2c52096_1 e
example : tests check_cbeff2c52096_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第一条（节选）　为加强夏玉米制种管理，保证种子质量，推进夏玉米制种产业化，根据《中华人民共和国种子法》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0fd3b75f2297_1 : Rule :=
  ⟨"加强夏玉米制种管理", "保证种子质量", ["推进夏玉米制种产业化"], (some "根据《中华人民共和国种子法》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0fd3b75f2297_1 (e : Evidence) :
    review check_0fd3b75f2297_1 e = .allSupported ↔ aligned check_0fd3b75f2297_1 e :=
  allSupported_iff check_0fd3b75f2297_1 e
example : tests check_0fd3b75f2297_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，全面推进美丽洛阳建设，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》《河南省大气污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_93b9ec6be6c3_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "建设生态文明", "全面推进美丽洛阳建设", "加快推进人与自然和谐共生的现代化"], (some "根据《中华人民共和国生态环境法典》《河南省大气污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_93b9ec6be6c3_1 (e : Evidence) :
    review check_93b9ec6be6c3_1 e = .allSupported ↔ aligned check_93b9ec6be6c3_1 e :=
  allSupported_iff check_93b9ec6be6c3_1 e
example : tests check_93b9ec6be6c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第一条（节选）　为加强市政设施管理，保障市政设施完好，充分发挥市政设施功能，根据有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_9ed1898c7425_1 : Rule :=
  ⟨"加强市政设施管理", "保障市政设施完好", ["充分发挥市政设施功能"], (some "根据有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_9ed1898c7425_1 (e : Evidence) :
    review check_9ed1898c7425_1 e = .allSupported ↔ aligned check_9ed1898c7425_1 e :=
  allSupported_iff check_9ed1898c7425_1 e
example : tests check_9ed1898c7425_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第一条（节选）　为了建立健全科学、民主、高效的政府投资项目决策、实施和监督管理制度，充分发挥政府投资作用，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7af87f512e5e_1 : Rule :=
  ⟨"建立健全科学、民主、高效的政府投资项目决策、实施和监督管理制度", "充分发挥政府投资作用", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7af87f512e5e_1 (e : Evidence) :
    review check_7af87f512e5e_1 e = .allSupported ↔ aligned check_7af87f512e5e_1 e :=
  allSupported_iff check_7af87f512e5e_1 e
example : tests check_7af87f512e5e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第一条（节选）　为了加强水资源管理，合理开发、利用、节约和保护水资源，推进水生态文明和节水型社会建设，促进经济社会高质量发展，根据《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a9d4d3f23301_1 : Rule :=
  ⟨"加强水资源管理", "合理开发、利用、节约和保护水资源", ["推进水生态文明和节水型社会建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a9d4d3f23301_1 (e : Evidence) :
    review check_a9d4d3f23301_1 e = .allSupported ↔ aligned check_a9d4d3f23301_1 e :=
  allSupported_iff check_a9d4d3f23301_1 e
example : tests check_a9d4d3f23301_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第一条（节选）　为了加强法制宣传教育工作，增强公民法律意识，提高公民法律素质，推进依法治市进程，根据宪法和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_745bc3093c10_1 : Rule :=
  ⟨"加强法制宣传教育工作", "增强公民法律意识", ["提高公民法律素质", "推进依法治市进程"], (some "根据宪法和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_745bc3093c10_1 (e : Evidence) :
    review check_745bc3093c10_1 e = .allSupported ↔ aligned check_745bc3093c10_1 e :=
  allSupported_iff check_745bc3093c10_1 e
example : tests check_745bc3093c10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第一条（节选）　为了加强洛浦公园的规划、建设和管理，保护和改善生态环境，创造良好的人居环境，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c8faa8e105d_1 : Rule :=
  ⟨"加强洛浦公园的规划、建设和管理", "保护和改善生态环境", ["创造良好的人居环境"], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2c8faa8e105d_1 (e : Evidence) :
    review check_2c8faa8e105d_1 e = .allSupported ↔ aligned check_2c8faa8e105d_1 e :=
  allSupported_iff check_2c8faa8e105d_1 e
example : tests check_2c8faa8e105d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第一条（节选）　为了加强洛阳三彩的保护，传承弘扬洛阳三彩文化，促进产业发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5bb76533898f_1 : Rule :=
  ⟨"加强洛阳三彩的保护", "传承弘扬洛阳三彩文化", ["促进产业发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5bb76533898f_1 (e : Evidence) :
    review check_5bb76533898f_1 e = .allSupported ↔ aligned check_5bb76533898f_1 e :=
  allSupported_iff check_5bb76533898f_1 e
example : tests check_5bb76533898f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第一条（节选）　为了加强环境保护教育，增强公民环境保护意识，促进生态文明建设，根据《中华人民共和国生态环境法典》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc61a6a7e48a_1 : Rule :=
  ⟨"加强环境保护教育", "增强公民环境保护意识", ["促进生态文明建设"], (some "根据《中华人民共和国生态环境法典》"), (some "结合本市实际")⟩
theorem rule_bc61a6a7e48a_1 (e : Evidence) :
    review check_bc61a6a7e48a_1 e = .allSupported ↔ aligned check_bc61a6a7e48a_1 e :=
  allSupported_iff check_bc61a6a7e48a_1 e
example : tests check_bc61a6a7e48a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文节选
第一条（节选）　为了保障公民的结社自由，维护社会团体的合法权益，加强对社会团体的登记管理，根据国务院《社会团体登记管理条例》和有关法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_9c37f08165b3_1 : Rule :=
  ⟨"保障公民的结社自由", "维护社会团体的合法权益", ["加强对社会团体的登记管理"], (some "根据国务院《社会团体登记管理条例》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_9c37f08165b3_1 (e : Evidence) :
    review check_9c37f08165b3_1 e = .allSupported ↔ aligned check_9c37f08165b3_1 e :=
  allSupported_iff check_9c37f08165b3_1 e
example : tests check_9c37f08165b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第一条（节选）　为了促进科学技术进步，增强科技创新能力，建设创新型城市，根据《中华人民共和国科学技术进步法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9bd25fc7e989_1 : Rule :=
  ⟨"促进科学技术进步", "增强科技创新能力", ["建设创新型城市"], (some "根据《中华人民共和国科学技术进步法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9bd25fc7e989_1 (e : Evidence) :
    review check_9bd25fc7e989_1 e = .allSupported ↔ aligned check_9bd25fc7e989_1 e :=
  allSupported_iff check_9bd25fc7e989_1 e
example : tests check_9bd25fc7e989_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第一条（节选）　为了加强节约用水管理，有效保护和合理利用水资源，建设节水型社会，根据《中华人民共和国水法》、《河南省节约用水管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e0e9044255aa_1 : Rule :=
  ⟨"加强节约用水管理", "有效保护和合理利用水资源", ["建设节水型社会"], (some "根据《中华人民共和国水法》、《河南省节约用水管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e0e9044255aa_1 (e : Evidence) :
    review check_e0e9044255aa_1 e = .allSupported ↔ aligned check_e0e9044255aa_1 e :=
  allSupported_iff check_e0e9044255aa_1 e
example : tests check_e0e9044255aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第一条（节选）　为了维护道路交通秩序，保障道路交通安全，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《河南省道路交通安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a070ede4f66_1 : Rule :=
  ⟨"维护道路交通秩序", "保障道路交通安全", [], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《河南省道路交通安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1a070ede4f66_1 (e : Evidence) :
    review check_1a070ede4f66_1 e = .allSupported ↔ aligned check_1a070ede4f66_1 e :=
  allSupported_iff check_1a070ede4f66_1 e
example : tests check_1a070ede4f66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第一条（节选）　为了加强陆浑水库饮用水水源的保护，防止水质污染，保障居民饮用水安全，推进生态文明建设，根据《中华人民共和国生态环境法典》《河南省水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3cf0aa85e823_1 : Rule :=
  ⟨"加强陆浑水库饮用水水源的保护", "防止水质污染", ["保障居民饮用水安全", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》《河南省水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3cf0aa85e823_1 (e : Evidence) :
    review check_3cf0aa85e823_1 e = .allSupported ↔ aligned check_3cf0aa85e823_1 e :=
  allSupported_iff check_3cf0aa85e823_1 e
example : tests check_3cf0aa85e823_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第一条（节选）　为了保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序，根据《中华人民共和国集会游行示威法》和《河南省〈中华人民共和国集会游行示威法〉实施办法》，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_75a7336ad78d_1 : Rule :=
  ⟨"保障公民依法行使集会、游行、示威的权利", "维护社会安定和公共秩序", [], (some "根据《中华人民共和国集会游行示威法》和《河南省〈中华人民共和国集会游行示威法〉实施办法》"), (some "结合本市实际情况")⟩
theorem rule_75a7336ad78d_1 (e : Evidence) :
    review check_75a7336ad78d_1 e = .allSupported ↔ aligned check_75a7336ad78d_1 e :=
  allSupported_iff check_75a7336ad78d_1 e
example : tests check_75a7336ad78d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第一条（节选）　为了继承和弘扬优秀传统文化，保护非物质文化遗产，根据《中华人民共和国非物质文化遗产法》、《河南省非物质文化遗产保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aef6dd94e169_1 : Rule :=
  ⟨"继承和弘扬优秀传统文化", "保护非物质文化遗产", [], (some "根据《中华人民共和国非物质文化遗产法》、《河南省非物质文化遗产保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_aef6dd94e169_1 (e : Evidence) :
    review check_aef6dd94e169_1 e = .allSupported ↔ aligned check_aef6dd94e169_1 e :=
  allSupported_iff check_aef6dd94e169_1 e
example : tests check_aef6dd94e169_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
