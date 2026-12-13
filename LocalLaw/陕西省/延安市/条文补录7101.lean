import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第一条（节选）　为了加强农村供水用水管理，保障农村供水用水安全，维护供水用水双方合法权益，根据《中华人民共和国水法》、国务院《供水条例》、《陕西省城乡供水用水条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0f646405c291_1 : Rule :=
  ⟨"加强农村供水用水管理", "保障农村供水用水安全", ["维护供水用水双方合法权益"], (some "根据《中华人民共和国水法》、国务院《供水条例》、《陕西省城乡供水用水条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_0f646405c291_1 (e : Evidence) :
    review check_0f646405c291_1 e = .allSupported ↔ aligned check_0f646405c291_1 e :=
  allSupported_iff check_0f646405c291_1 e
example : tests check_0f646405c291_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第一条（节选）　为了加强农村集体聚餐食品安全管理，防范食品安全风险，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》《中华人民共和国食品安全法实施条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0cfe4cb3aca7_1 : Rule :=
  ⟨"加强农村集体聚餐食品安全管理", "防范食品安全风险", ["保障公众身体健康和生命安全"], (some "根据《中华人民共和国食品安全法》《中华人民共和国食品安全法实施条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_0cfe4cb3aca7_1 (e : Evidence) :
    review check_0cfe4cb3aca7_1 e = .allSupported ↔ aligned check_0cfe4cb3aca7_1 e :=
  allSupported_iff check_0cfe4cb3aca7_1 e
example : tests check_0cfe4cb3aca7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，保证宪法、法律和法规的实施，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《陕西省地方立法条例》和相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eda75d09a9c1_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "保证宪法、法律和法规的实施"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《陕西省地方立法条例》和相关法律法规"), (some "结合本市实际")⟩
theorem rule_eda75d09a9c1_1 (e : Evidence) :
    review check_eda75d09a9c1_1 e = .allSupported ↔ aligned check_eda75d09a9c1_1 e :=
  allSupported_iff check_eda75d09a9c1_1 e
example : tests check_eda75d09a9c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第一条（节选）　为了加强城市市容市貌管理，营造干净、整洁、有序、安全的城市环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_acb4bdf41d93_1 : Rule :=
  ⟨"加强城市市容市貌管理", "营造干净、整洁、有序、安全的城市环境", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_acb4bdf41d93_1 (e : Evidence) :
    review check_acb4bdf41d93_1 e = .allSupported ↔ aligned check_acb4bdf41d93_1 e :=
  allSupported_iff check_acb4bdf41d93_1 e
example : tests check_acb4bdf41d93_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第一条（节选）　为了防治大气污染，提升环境质量，贯彻新发展理念，落实碳达峰、碳中和的战略决策，建立健全绿色低碳循环经济体系，保障公众健康，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9baf11b4df71_1 : Rule :=
  ⟨"防治大气污染", "提升环境质量", ["贯彻新发展理念", "落实碳达峰、碳中和的战略决策", "建立健全绿色低碳循环经济体系", "保障公众健康", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_9baf11b4df71_1 (e : Evidence) :
    review check_9baf11b4df71_1 e = .allSupported ↔ aligned check_9baf11b4df71_1 e :=
  allSupported_iff check_9baf11b4df71_1 e
example : tests check_9baf11b4df71_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第一条（节选）　为了保护传承发展安塞腰鼓，弘扬中华优秀传统文化，根据《中华人民共和国非物质文化遗产法》、《陕西省非物质文化遗产条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dc808ef86621_1 : Rule :=
  ⟨"保护传承发展安塞腰鼓", "弘扬中华优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》、《陕西省非物质文化遗产条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_dc808ef86621_1 (e : Evidence) :
    review check_dc808ef86621_1 e = .allSupported ↔ aligned check_dc808ef86621_1 e :=
  allSupported_iff check_dc808ef86621_1 e
example : tests check_dc808ef86621_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第一条（节选）　为了防治延河流域水污染，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》及有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_58458c5574c3_1 : Rule :=
  ⟨"防治延河流域水污染", "促进经济社会可持续发展", [], (some "根据《中华人民共和国生态环境法典》及有关法律法规"), (some "结合本市实际")⟩
theorem rule_58458c5574c3_1 (e : Evidence) :
    review check_58458c5574c3_1 e = .allSupported ↔ aligned check_58458c5574c3_1 e :=
  allSupported_iff check_58458c5574c3_1 e
example : tests check_58458c5574c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第一条（节选）　为了推进海绵城市建设，规范海绵城市管理，建设韧性、宜居城市，促进人与自然和谐发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4c81fa3ef5d0_1 : Rule :=
  ⟨"推进海绵城市建设", "规范海绵城市管理", ["建设韧性、宜居城市", "促进人与自然和谐发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4c81fa3ef5d0_1 (e : Evidence) :
    review check_4c81fa3ef5d0_1 e = .allSupported ↔ aligned check_4c81fa3ef5d0_1 e :=
  allSupported_iff check_4c81fa3ef5d0_1 e
example : tests check_4c81fa3ef5d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第一条（节选）　为了促进延安苹果产业高质量发展，推动乡村全面振兴，根据《中华人民共和国农产品质量安全法》、《陕西省果业条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3cef652fa6bf_1 : Rule :=
  ⟨"促进延安苹果产业高质量发展", "推动乡村全面振兴", [], (some "根据《中华人民共和国农产品质量安全法》、《陕西省果业条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_3cef652fa6bf_1 (e : Evidence) :
    review check_3cef652fa6bf_1 e = .allSupported ↔ aligned check_3cef652fa6bf_1 e :=
  allSupported_iff check_3cef652fa6bf_1 e
example : tests check_3cef652fa6bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第一条（节选）　为了加强陕北民歌的保护传承发展，弘扬中华优秀传统文化，传承红色基因，坚定文化自信，根据《中华人民共和国非物质文化遗产法》、《中华人民共和国公共文化服务保障法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b33a8b7e0bf3_1 : Rule :=
  ⟨"加强陕北民歌的保护传承发展", "弘扬中华优秀传统文化", ["传承红色基因", "坚定文化自信"], (some "根据《中华人民共和国非物质文化遗产法》、《中华人民共和国公共文化服务保障法》等法律法规"), (some "结合本市实际")⟩
theorem rule_b33a8b7e0bf3_1 (e : Evidence) :
    review check_b33a8b7e0bf3_1 e = .allSupported ↔ aligned check_b33a8b7e0bf3_1 e :=
  allSupported_iff check_b33a8b7e0bf3_1 e
example : tests check_b33a8b7e0bf3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第一条（节选）　为了加强非物质文化遗产保护工作，传承陕北历史文脉，继承和弘扬中华民族优秀传统文化，推进黄河流域高质量发展，根据《中华人民共和国非物质文化遗产法》《陕西省非物质文化遗产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a8d9de1585a_1 : Rule :=
  ⟨"加强非物质文化遗产保护工作", "传承陕北历史文脉", ["继承和弘扬中华民族优秀传统文化", "推进黄河流域高质量发展"], (some "根据《中华人民共和国非物质文化遗产法》《陕西省非物质文化遗产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1a8d9de1585a_1 (e : Evidence) :
    review check_1a8d9de1585a_1 e = .allSupported ↔ aligned check_1a8d9de1585a_1 e :=
  allSupported_iff check_1a8d9de1585a_1 e
example : tests check_1a8d9de1585a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
