import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第一条（节选）　为了规范营口市人民代表大会及其常务委员会的地方立法活动，完善地方立法程序，提高地方立法质量，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0bcc604ae9f4_1 : Rule :=
  ⟨"规范营口市人民代表大会及其常务委员会的地方立法活动", "完善地方立法程序", ["提高地方立法质量"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》"), (some "结合本市实际")⟩
theorem rule_0bcc604ae9f4_1 (e : Evidence) :
    review check_0bcc604ae9f4_1 e = .allSupported ↔ aligned check_0bcc604ae9f4_1 e :=
  allSupported_iff check_0bcc604ae9f4_1 e
example : tests check_0bcc604ae9f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第一条（节选）　为了优化民营经济发展环境，保证各类经济组织公平参与市场竞争，促进民营经济健康发展和民营经济人士健康成长，根据《中华人民共和国民营经济促进法》《中华人民共和国中小企业促进法》、国务院《优化营商环境条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f29c50d73e8b_1 : Rule :=
  ⟨"优化民营经济发展环境", "保证各类经济组织公平参与市场竞争", ["促进民营经济健康发展和民营经济人士健康成长"], (some "根据《中华人民共和国民营经济促进法》《中华人民共和国中小企业促进法》、国务院《优化营商环境条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_f29c50d73e8b_1 (e : Evidence) :
    review check_f29c50d73e8b_1 e = .allSupported ↔ aligned check_f29c50d73e8b_1 e :=
  allSupported_iff check_f29c50d73e8b_1 e
example : tests check_f29c50d73e8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第一条（节选）　为了进一步规范我市养老服务工作，满足老年人养老服务需求，积极应对人口老龄化，完善养老服务体系，促进养老服务事业健康、高质量发展，根据《中华人民共和国老年人权益保障法》《辽宁省老年人权益保障条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_55da72512b7b_1 : Rule :=
  ⟨"进一步规范我市养老服务工作", "满足老年人养老服务需求", ["积极应对人口老龄化", "完善养老服务体系", "促进养老服务事业健康、高质量发展"], (some "根据《中华人民共和国老年人权益保障法》《辽宁省老年人权益保障条例》"), (some "结合本市实际")⟩
theorem rule_55da72512b7b_1 (e : Evidence) :
    review check_55da72512b7b_1 e = .allSupported ↔ aligned check_55da72512b7b_1 e :=
  allSupported_iff check_55da72512b7b_1 e
example : tests check_55da72512b7b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第一条（节选）　为了加强城市供热用热管理，提高供热质量，维护热用户、供热单位和热源单位的合法权益，节约能源，保护环境，根据《辽宁省城市供热条例》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c75d3640d9e_1 : Rule :=
  ⟨"加强城市供热用热管理", "提高供热质量", ["维护热用户、供热单位和热源单位的合法权益", "节约能源", "保护环境"], (some "根据《辽宁省城市供热条例》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_1c75d3640d9e_1 (e : Evidence) :
    review check_1c75d3640d9e_1 e = .allSupported ↔ aligned check_1c75d3640d9e_1 e :=
  allSupported_iff check_1c75d3640d9e_1 e
example : tests check_1c75d3640d9e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美的城市环境，根据国务院《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b26aa68bdaf5_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b26aa68bdaf5_1 (e : Evidence) :
    review check_b26aa68bdaf5_1 e = .allSupported ↔ aligned check_b26aa68bdaf5_1 e :=
  allSupported_iff check_b26aa68bdaf5_1 e
example : tests check_b26aa68bdaf5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推动生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《辽宁省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_326ad5b7b7fa_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推动生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《辽宁省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_326ad5b7b7fa_1 (e : Evidence) :
    review check_326ad5b7b7fa_1 e = .allSupported ↔ aligned check_326ad5b7b7fa_1 e :=
  allSupported_iff check_326ad5b7b7fa_1 e
example : tests check_326ad5b7b7fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第一条（节选）　为了规范家政服务活动，维护家政服务各方的合法权益，促进家政服务业健康发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe5edb0236a4_1 : Rule :=
  ⟨"规范家政服务活动", "维护家政服务各方的合法权益", ["促进家政服务业健康发展"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_fe5edb0236a4_1 (e : Evidence) :
    review check_fe5edb0236a4_1 e = .allSupported ↔ aligned check_fe5edb0236a4_1 e :=
  allSupported_iff check_fe5edb0236a4_1 e
example : tests check_fe5edb0236a4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，弘扬中华优秀传统文化，推动形成积极健康向上的意识形态，全面提升市民素养和城市文明水平，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1af973c245bb_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "弘扬中华优秀传统文化", ["推动形成积极健康向上的意识形态", "全面提升市民素养和城市文明水平"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_1af973c245bb_1 (e : Evidence) :
    review check_1af973c245bb_1 e = .allSupported ↔ aligned check_1af973c245bb_1 e :=
  allSupported_iff check_1af973c245bb_1 e
example : tests check_1af973c245bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第一条（节选）　为了保护和改善水环境，防治河流水污染，保障河流生态安全，维护公众健康，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《辽宁省水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9fe317f3f6e9_1 : Rule :=
  ⟨"保护和改善水环境", "防治河流水污染", ["保障河流生态安全", "维护公众健康", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《辽宁省水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9fe317f3f6e9_1 (e : Evidence) :
    review check_9fe317f3f6e9_1 e = .allSupported ↔ aligned check_9fe317f3f6e9_1 e :=
  allSupported_iff check_9fe317f3f6e9_1 e
example : tests check_9fe317f3f6e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第一条（节选）　为了维护业主、物业使用人和物业服务人的合法权益，促进物业管理行业规范发展，营造良好的生活和工作环境，根据《中华人民共和国民法典》和国务院《物业管理条例》《辽宁省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c3e7ee6c0924_1 : Rule :=
  ⟨"维护业主、物业使用人和物业服务人的合法权益", "促进物业管理行业规范发展", ["营造良好的生活和工作环境"], (some "根据《中华人民共和国民法典》和国务院《物业管理条例》《辽宁省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c3e7ee6c0924_1 (e : Evidence) :
    review check_c3e7ee6c0924_1 e = .allSupported ↔ aligned check_c3e7ee6c0924_1 e :=
  allSupported_iff check_c3e7ee6c0924_1 e
example : tests check_c3e7ee6c0924_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第一条（节选）　为了加强辽河老街历史文化街区保护、管理和利用，提升营口地域历史文化品位，继承和弘扬优秀历史文化，促进城市建设、文化建设与经济建设协调发展，根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_02d0249ae2b0_1 : Rule :=
  ⟨"加强辽河老街历史文化街区保护、管理和利用", "提升营口地域历史文化品位", ["继承和弘扬优秀历史文化", "促进城市建设、文化建设与经济建设协调发展"], (some "根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_02d0249ae2b0_1 (e : Evidence) :
    review check_02d0249ae2b0_1 e = .allSupported ↔ aligned check_02d0249ae2b0_1 e :=
  allSupported_iff check_02d0249ae2b0_1 e
example : tests check_02d0249ae2b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强非物质文化遗产保护，根据《中华人民共和国非物质文化遗产法》《辽宁省非物质文化遗产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_343f08b9059a_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强非物质文化遗产保护", [], (some "根据《中华人民共和国非物质文化遗产法》《辽宁省非物质文化遗产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_343f08b9059a_1 (e : Evidence) :
    review check_343f08b9059a_1 e = .allSupported ↔ aligned check_343f08b9059a_1 e :=
  allSupported_iff check_343f08b9059a_1 e
example : tests check_343f08b9059a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第一条（节选）　为了加强饮用水水源保护区污染防治，保障饮用水安全，促进经济建设与饮用水水源保护协调发展，根据《中华人民共和国水污染防治法》《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb769f1df913_1 : Rule :=
  ⟨"加强饮用水水源保护区污染防治", "保障饮用水安全", ["促进经济建设与饮用水水源保护协调发展"], (some "根据《中华人民共和国水污染防治法》《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_eb769f1df913_1 (e : Evidence) :
    review check_eb769f1df913_1 e = .allSupported ↔ aligned check_eb769f1df913_1 e :=
  allSupported_iff check_eb769f1df913_1 e
example : tests check_eb769f1df913_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
