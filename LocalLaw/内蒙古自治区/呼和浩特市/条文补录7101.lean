import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第一条（节选）　为了保护中心城区环城水带，拓展绿色开敞空间，促进生态资源可持续利用，提升城市品质，根据《中华人民共和国城乡规划法》《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_40258fe1ead0_1 : Rule :=
  ⟨"保护中心城区环城水带", "拓展绿色开敞空间", ["促进生态资源可持续利用", "提升城市品质"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_40258fe1ead0_1 (e : Evidence) :
    review check_40258fe1ead0_1 e = .allSupported ↔ aligned check_40258fe1ead0_1 e :=
  allSupported_iff check_40258fe1ead0_1 e
example : tests check_40258fe1ead0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第一条（节选）　为保障市人民代表大会代表依法履行职责，发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》《内蒙古自治区实施〈中华人民共和国全国人民代表大会和地方各级人民代表大会代表法〉办法》，结合我市代表工作的实际，制定本条例。
并列立法目的与制定依据
-/
def check_271db2382d6f_1 : Rule :=
  ⟨"保障市人民代表大会代表依法履行职责", "发挥代表作用", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》《内蒙古自治区实施〈中华人民共和国全国人民代表大会和地方各级人民代表大会代表法〉办法》"), (some "结合我市代表工作的实际")⟩
theorem rule_271db2382d6f_1 (e : Evidence) :
    review check_271db2382d6f_1 e = .allSupported ↔ aligned check_271db2382d6f_1 e :=
  allSupported_iff check_271db2382d6f_1 e
example : tests check_271db2382d6f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d9f1df4566d_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6d9f1df4566d_1 (e : Evidence) :
    review check_6d9f1df4566d_1 e = .allSupported ↔ aligned check_6d9f1df4566d_1 e :=
  allSupported_iff check_6d9f1df4566d_1 e
example : tests check_6d9f1df4566d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第一条（节选）　为了保障市人民代表大会依法行使职权，提高议事质量和效率，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定，结合市人民代表大会工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_c55ad1cb84af_1 : Rule :=
  ⟨"保障市人民代表大会依法行使职权", "提高议事质量和效率", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定"), (some "结合市人民代表大会工作实际")⟩
theorem rule_c55ad1cb84af_1 (e : Evidence) :
    review check_c55ad1cb84af_1 e = .allSupported ↔ aligned check_c55ad1cb84af_1 e :=
  allSupported_iff check_c55ad1cb84af_1 e
example : tests check_c55ad1cb84af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第一条（节选）　为了规范住宅小区物业管理活动，维护业主和物业服务人的合法权益，营造安全文明和谐的居住环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和《内蒙古自治区物业管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_09efb66b2d87_1 : Rule :=
  ⟨"规范住宅小区物业管理活动", "维护业主和物业服务人的合法权益", ["营造安全文明和谐的居住环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《内蒙古自治区物业管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_09efb66b2d87_1 (e : Evidence) :
    review check_09efb66b2d87_1 e = .allSupported ↔ aligned check_09efb66b2d87_1 e :=
  allSupported_iff check_09efb66b2d87_1 e
example : tests check_09efb66b2d87_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第一条（节选）　为了加强公路路政管理，保障公路完好、安全、畅通，适应经济社会高质量发展，根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》、国务院《公路安全保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_36fb88c595ba_1 : Rule :=
  ⟨"加强公路路政管理", "保障公路完好、安全、畅通", ["适应经济社会高质量发展"], (some "根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》、国务院《公路安全保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_36fb88c595ba_1 (e : Evidence) :
    review check_36fb88c595ba_1 e = .allSupported ↔ aligned check_36fb88c595ba_1 e :=
  allSupported_iff check_36fb88c595ba_1 e
example : tests check_36fb88c595ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第一条（节选）　为了加强本市再生水利用和管理，防治水污染，改善水环境，实现水资源可持续利用，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f939f8f6d0f4_1 : Rule :=
  ⟨"加强本市再生水利用和管理", "防治水污染", ["改善水环境", "实现水资源可持续利用"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_f939f8f6d0f4_1 (e : Evidence) :
    review check_f939f8f6d0f4_1 e = .allSupported ↔ aligned check_f939f8f6d0f4_1 e :=
  allSupported_iff check_f939f8f6d0f4_1 e
example : tests check_f939f8f6d0f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第一条（节选）　为了促进博物馆事业发展，发挥博物馆功能，提高公共文化服务水平，满足公民精神文化需求，提升城市文化影响力，根据《中华人民共和国公共文化服务保障法》、国务院《博物馆条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_088866b86a31_1 : Rule :=
  ⟨"促进博物馆事业发展", "发挥博物馆功能", ["提高公共文化服务水平", "满足公民精神文化需求", "提升城市文化影响力"], (some "根据《中华人民共和国公共文化服务保障法》、国务院《博物馆条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_088866b86a31_1 (e : Evidence) :
    review check_088866b86a31_1 e = .allSupported ↔ aligned check_088866b86a31_1 e :=
  allSupported_iff check_088866b86a31_1 e
example : tests check_088866b86a31_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第一条（节选）　为了保护古树名木，维护历史文化名城风貌，促进生态文明建设，根据国务院《古树名木保护条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0f193815e908_1 : Rule :=
  ⟨"保护古树名木", "维护历史文化名城风貌", ["促进生态文明建设"], (some "根据国务院《古树名木保护条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0f193815e908_1 (e : Evidence) :
    review check_0f193815e908_1 e = .allSupported ↔ aligned check_0f193815e908_1 e :=
  allSupported_iff check_0f193815e908_1 e
example : tests check_0f193815e908_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第一条（节选）　为加强地名管理，实现地名标准化和规范化，根据国务院《地名管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9eac690d36ba_1 : Rule :=
  ⟨"加强地名管理", "实现地名标准化和规范化", [], (some "根据国务院《地名管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9eac690d36ba_1 (e : Evidence) :
    review check_9eac690d36ba_1 e = .allSupported ↔ aligned check_9eac690d36ba_1 e :=
  allSupported_iff check_9eac690d36ba_1 e
example : tests check_9eac690d36ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《内蒙古自治区城乡规划条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_24cb41f81f3e_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《内蒙古自治区城乡规划条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_24cb41f81f3e_1 (e : Evidence) :
    review check_24cb41f81f3e_1 e = .allSupported ↔ aligned check_24cb41f81f3e_1 e :=
  allSupported_iff check_24cb41f81f3e_1 e
example : tests check_24cb41f81f3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第一条（节选）　为保证城市中小学、幼儿园规划和建设与城市发展相适应，促进教育事业发展，根据《中华人民共和国教育法》和《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2c3829f3f39_1 : Rule :=
  ⟨"保证城市中小学、幼儿园规划和建设与城市发展相适应", "促进教育事业发展", [], (some "根据《中华人民共和国教育法》和《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c2c3829f3f39_1 (e : Evidence) :
    review check_c2c3829f3f39_1 e = .allSupported ↔ aligned check_c2c3829f3f39_1 e :=
  allSupported_iff check_c2c3829f3f39_1 e
example : tests check_c2c3829f3f39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第一条（节选）　为了加强城市供热（以下简称供热）管理工作，保障供热，维护供用热双方合法权益，规范供热市场秩序，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_56ef24c27cfe_1 : Rule :=
  ⟨"加强城市供热（以下简称供热）管理工作", "保障供热", ["维护供用热双方合法权益", "规范供热市场秩序"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_56ef24c27cfe_1 (e : Evidence) :
    review check_56ef24c27cfe_1 e = .allSupported ↔ aligned check_56ef24c27cfe_1 e :=
  allSupported_iff check_56ef24c27cfe_1 e
example : tests check_56ef24c27cfe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第一条（节选）　为加强城市公共汽车客运管理，规范城市公共汽车客运市场秩序，维护乘客、经营者和从业人员的合法权益，促进城市公共汽车客运事业的健康发展，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_207b63113ee8_1 : Rule :=
  ⟨"加强城市公共汽车客运管理", "规范城市公共汽车客运市场秩序", ["维护乘客、经营者和从业人员的合法权益", "促进城市公共汽车客运事业的健康发展"], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_207b63113ee8_1 (e : Evidence) :
    review check_207b63113ee8_1 e = .allSupported ↔ aligned check_207b63113ee8_1 e :=
  allSupported_iff check_207b63113ee8_1 e
example : tests check_207b63113ee8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第一条（节选）　为了加强城市房地产交易管理，维护房地产交易市场秩序，保障房地产交易当事人的合法权益，根据《中华人民共和国民法典》、《中华人民共和国城市房地产管理法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc7e751185bc_1 : Rule :=
  ⟨"加强城市房地产交易管理", "维护房地产交易市场秩序", ["保障房地产交易当事人的合法权益"], (some "根据《中华人民共和国民法典》、《中华人民共和国城市房地产管理法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_fc7e751185bc_1 (e : Evidence) :
    review check_fc7e751185bc_1 e = .allSupported ↔ aligned check_fc7e751185bc_1 e :=
  allSupported_iff check_fc7e751185bc_1 e
example : tests check_fc7e751185bc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第一条（节选）　为了加强城市排水管理，确保城市排水设施的完好和正常运行，防治洪涝灾害，改善水环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b736f9ce5ff_1 : Rule :=
  ⟨"加强城市排水管理", "确保城市排水设施的完好和正常运行", ["防治洪涝灾害", "改善水环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8b736f9ce5ff_1 (e : Evidence) :
    review check_8b736f9ce5ff_1 e = .allSupported ↔ aligned check_8b736f9ce5ff_1 e :=
  allSupported_iff check_8b736f9ce5ff_1 e
example : tests check_8b736f9ce5ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第一条（节选）　为了加强城市绿地的规划、建设、保护和管理，促进绿化事业发展，改善生态环境和人居环境，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4c762e9c138_1 : Rule :=
  ⟨"加强城市绿地的规划、建设、保护和管理", "促进绿化事业发展", ["改善生态环境和人居环境"], (some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e4c762e9c138_1 (e : Evidence) :
    review check_e4c762e9c138_1 e = .allSupported ↔ aligned check_e4c762e9c138_1 e :=
  allSupported_iff check_e4c762e9c138_1 e
example : tests check_e4c762e9c138_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第一条（节选）　为了加强城市道路设施的规划、建设和管理，充分发挥城市道路设施的功能，促进首府经济发展，根据国务院《城市道路管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_096d2dc21377_1 : Rule :=
  ⟨"加强城市道路设施的规划、建设和管理", "充分发挥城市道路设施的功能", ["促进首府经济发展"], (some "根据国务院《城市道路管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_096d2dc21377_1 (e : Evidence) :
    review check_096d2dc21377_1 e = .allSupported ↔ aligned check_096d2dc21377_1 e :=
  allSupported_iff check_096d2dc21377_1 e
example : tests check_096d2dc21377_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第一条（节选）　为了保护生态环境，防治大气污染和其他公害，保障公众健康和生态环境权益，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27e40f54ab2c_1 : Rule :=
  ⟨"保护生态环境", "防治大气污染和其他公害", ["保障公众健康和生态环境权益", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_27e40f54ab2c_1 (e : Evidence) :
    review check_27e40f54ab2c_1 e = .allSupported ↔ aligned check_27e40f54ab2c_1 e :=
  allSupported_iff check_27e40f54ab2c_1 e
example : tests check_27e40f54ab2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第一条（节选）　为保护大青山前坡生态环境，合理开发利用大青山前坡资源，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ccca55c5d98f_1 : Rule :=
  ⟨"保护大青山前坡生态环境", "合理开发利用大青山前坡资源", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ccca55c5d98f_1 (e : Evidence) :
    review check_ccca55c5d98f_1 e = .allSupported ↔ aligned check_ccca55c5d98f_1 e :=
  allSupported_iff check_ccca55c5d98f_1 e
example : tests check_ccca55c5d98f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第一条（节选）　为了加强呼和浩特市大黑河郊野公园（以下简称大黑河郊野公园）生态保护，促进生态资源可持续利用，建设高品质城市，根据《中华人民共和国生态环境法典》、国务院《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2fa5d33bf04_1 : Rule :=
  ⟨"加强呼和浩特市大黑河郊野公园（以下简称大黑河郊野公园）生态保护", "促进生态资源可持续利用", ["建设高品质城市"], (some "根据《中华人民共和国生态环境法典》、国务院《城市绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e2fa5d33bf04_1 (e : Evidence) :
    review check_e2fa5d33bf04_1 e = .allSupported ↔ aligned check_e2fa5d33bf04_1 e :=
  allSupported_iff check_e2fa5d33bf04_1 e
example : tests check_e2fa5d33bf04_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第一条（节选）　为实施《中华人民共和国工会法》，保障工会在国家政治、经济和社会生活中的地位，维护职工的合法权益，发挥工会在改革、发展、稳定中的作用，结合本市实际，制定本办法。
并列立法目的及地方背景
-/
def check_267bdf562330_1 : Rule :=
  ⟨"实施《中华人民共和国工会法》", "保障工会在国家政治、经济和社会生活中的地位", ["维护职工的合法权益", "发挥工会在改革、发展、稳定中的作用"], none, (some "结合本市实际")⟩
theorem rule_267bdf562330_1 (e : Evidence) :
    review check_267bdf562330_1 e = .allSupported ↔ aligned check_267bdf562330_1 e :=
  allSupported_iff check_267bdf562330_1 e
example : tests check_267bdf562330_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第一条（节选）　为了规范客运出租汽车运营管理，维护客运出租汽车市场秩序，保障客运出租汽车经营者、驾驶员、乘客的合法权益，促进客运出租汽车行业健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_36f1bc958b6e_1 : Rule :=
  ⟨"规范客运出租汽车运营管理", "维护客运出租汽车市场秩序", ["保障客运出租汽车经营者、驾驶员、乘客的合法权益", "促进客运出租汽车行业健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_36f1bc958b6e_1 (e : Evidence) :
    review check_36f1bc958b6e_1 e = .allSupported ↔ aligned check_36f1bc958b6e_1 e :=
  allSupported_iff check_36f1bc958b6e_1 e
example : tests check_36f1bc958b6e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第一条（节选）　为了促进高质量充分就业，推进宜业城市建设，构建就业友好型发展方式，推动经济社会发展与扩大就业良性互动，维护社会和谐稳定，根据《中华人民共和国就业促进法》、《内蒙古自治区就业促进条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b867e2a67988_1 : Rule :=
  ⟨"促进高质量充分就业", "推进宜业城市建设", ["构建就业友好型发展方式", "推动经济社会发展与扩大就业良性互动", "维护社会和谐稳定"], (some "根据《中华人民共和国就业促进法》、《内蒙古自治区就业促进条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b867e2a67988_1 (e : Evidence) :
    review check_b867e2a67988_1 e = .allSupported ↔ aligned check_b867e2a67988_1 e :=
  allSupported_iff check_b867e2a67988_1 e
example : tests check_b867e2a67988_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市废弃食用油脂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3
原文节选
第一条（节选）　为规范废弃食用油脂管理，防治废弃食用油脂污染环境，保障人体健康和环境安全，促进经济社会可持续发展，根据《中华人民共和国环境保护法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cea6d59afd3e_1 : Rule :=
  ⟨"规范废弃食用油脂管理", "防治废弃食用油脂污染环境", ["保障人体健康和环境安全", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cea6d59afd3e_1 (e : Evidence) :
    review check_cea6d59afd3e_1 e = .allSupported ↔ aligned check_cea6d59afd3e_1 e :=
  allSupported_iff check_cea6d59afd3e_1 e
example : tests check_cea6d59afd3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第一条（节选）　为了加强建设工程招标投标管理，保护招标投标当事人的合法权益，维护建设市场秩序，确保工程质量，提高投资效益，根据《中华人民共和国招标投标法》、《中华人民共和国招标投标法实施条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ec59706402f5_1 : Rule :=
  ⟨"加强建设工程招标投标管理", "保护招标投标当事人的合法权益", ["维护建设市场秩序", "确保工程质量", "提高投资效益"], (some "根据《中华人民共和国招标投标法》、《中华人民共和国招标投标法实施条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ec59706402f5_1 (e : Evidence) :
    review check_ec59706402f5_1 e = .allSupported ↔ aligned check_ec59706402f5_1 e :=
  allSupported_iff check_ec59706402f5_1 e
example : tests check_ec59706402f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第一条（节选）　为保障房屋使用安全，维护公共安全和公众利益，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c6254c05db57_1 : Rule :=
  ⟨"保障房屋使用安全", "维护公共安全和公众利益", [], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c6254c05db57_1 (e : Evidence) :
    review check_c6254c05db57_1 e = .allSupported ↔ aligned check_c6254c05db57_1 e :=
  allSupported_iff check_c6254c05db57_1 e
example : tests check_c6254c05db57_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第一条（节选）　为了加强党建引领基层治理能力建设，规范接诉即办工作，推进12345政务服务便民热线的建设、管理和运行，提高为民服务水平，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_31938b23826a_1 : Rule :=
  ⟨"加强党建引领基层治理能力建设", "规范接诉即办工作", ["推进12345政务服务便民热线的建设、管理和运行", "提高为民服务水平"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_31938b23826a_1 (e : Evidence) :
    review check_31938b23826a_1 e = .allSupported ↔ aligned check_31938b23826a_1 e :=
  allSupported_iff check_31938b23826a_1 e
example : tests check_31938b23826a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第一条（节选）　为了加强旅游业管理，合理开发、利用和保护旅游资源，规范旅游市场秩序，维护旅游者和旅游经营者的合法权益，促进旅游业发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_664afed4335e_1 : Rule :=
  ⟨"加强旅游业管理", "合理开发、利用和保护旅游资源", ["规范旅游市场秩序", "维护旅游者和旅游经营者的合法权益", "促进旅游业发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_664afed4335e_1 (e : Evidence) :
    review check_664afed4335e_1 e = .allSupported ↔ aligned check_664afed4335e_1 e :=
  allSupported_iff check_664afed4335e_1 e
example : tests check_664afed4335e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第一条（节选）　为了加强村庄、集镇规划建设管理，改善村庄、集镇生产、生活环境，促进农村经济和社会发展，根据国务院《村庄和集镇规划建设管理条例》及有关法律法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5da3b8f500b4_1 : Rule :=
  ⟨"加强村庄、集镇规划建设管理", "改善村庄、集镇生产、生活环境", ["促进农村经济和社会发展"], (some "根据国务院《村庄和集镇规划建设管理条例》及有关法律法规"), (some "结合我市实际")⟩
theorem rule_5da3b8f500b4_1 (e : Evidence) :
    review check_5da3b8f500b4_1 e = .allSupported ↔ aligned check_5da3b8f500b4_1 e :=
  allSupported_iff check_5da3b8f500b4_1 e
example : tests check_5da3b8f500b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第一条（节选）　为维护和保障残疾人的合法权益，发展残疾人事业，根据《中华人民共和国残疾人保障法》、《残疾人就业条例》、《残疾人教育条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b0f34160bb11_1 : Rule :=
  ⟨"维护和保障残疾人的合法权益", "发展残疾人事业", [], (some "根据《中华人民共和国残疾人保障法》、《残疾人就业条例》、《残疾人教育条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b0f34160bb11_1 (e : Evidence) :
    review check_b0f34160bb11_1 e = .allSupported ↔ aligned check_b0f34160bb11_1 e :=
  allSupported_iff check_b0f34160bb11_1 e
example : tests check_b0f34160bb11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第一条（节选）　为了加强水资源管理，合理开发、利用、节约和保护水资源，实现水资源可持续利用，促进黄河流域生态保护和高质量发展，根据《中华人民共和国水法》、《中华人民共和国黄河保护法》、国务院《地下水管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_254c8a2a0995_1 : Rule :=
  ⟨"加强水资源管理", "合理开发、利用、节约和保护水资源", ["实现水资源可持续利用", "促进黄河流域生态保护和高质量发展"], (some "根据《中华人民共和国水法》、《中华人民共和国黄河保护法》、国务院《地下水管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_254c8a2a0995_1 (e : Evidence) :
    review check_254c8a2a0995_1 e = .allSupported ↔ aligned check_254c8a2a0995_1 e :=
  allSupported_iff check_254c8a2a0995_1 e
example : tests check_254c8a2a0995_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第一条（节选）　为了加快推进海绵城市建设，规范海绵城市建设管理，保护和改善城市水生态环境、涵养水资源、保障城市水安全，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ca3361116b48_1 : Rule :=
  ⟨"加快推进海绵城市建设", "规范海绵城市建设管理", ["保护和改善城市水生态环境、涵养水资源、保障城市水安全"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ca3361116b48_1 (e : Evidence) :
    review check_ca3361116b48_1 e = .allSupported ↔ aligned check_ca3361116b48_1 e :=
  allSupported_iff check_ca3361116b48_1 e
example : tests check_ca3361116b48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第一条（节选）　为了促进燃气事业的健康发展，保障人民生命财产安全和社会公共安全，维护燃气用户和燃气经营者的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_88d370355f8e_1 : Rule :=
  ⟨"促进燃气事业的健康发展", "保障人民生命财产安全和社会公共安全", ["维护燃气用户和燃气经营者的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_88d370355f8e_1 (e : Evidence) :
    review check_88d370355f8e_1 e = .allSupported ↔ aligned check_88d370355f8e_1 e :=
  allSupported_iff check_88d370355f8e_1 e
example : tests check_88d370355f8e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第一条（节选）　为了加强电动自行车消防安全管理，预防和减少电动自行车火灾事故发生，保护人身、财产安全，根据《中华人民共和国消防法》《内蒙古自治区消防条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd4f3347fa18_1 : Rule :=
  ⟨"加强电动自行车消防安全管理", "预防和减少电动自行车火灾事故发生", ["保护人身、财产安全"], (some "根据《中华人民共和国消防法》《内蒙古自治区消防条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fd4f3347fa18_1 (e : Evidence) :
    review check_fd4f3347fa18_1 e = .allSupported ↔ aligned check_fd4f3347fa18_1 e :=
  allSupported_iff check_fd4f3347fa18_1 e
example : tests check_fd4f3347fa18_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第一条（节选）　为了推进市域社会治理现代化，完善社会治理体系，促进社会安定有序，构建共建共治共享的社会治理格局，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_926fa9078f70_1 : Rule :=
  ⟨"推进市域社会治理现代化", "完善社会治理体系", ["促进社会安定有序", "构建共建共治共享的社会治理格局"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_926fa9078f70_1 (e : Evidence) :
    review check_926fa9078f70_1 e = .allSupported ↔ aligned check_926fa9078f70_1 e :=
  allSupported_iff check_926fa9078f70_1 e
example : tests check_926fa9078f70_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第一条（节选）　为促进科学技术进步，推动科学技术为经济建设和社会发展服务，建设创新型城市，根据《中华人民共和国科学技术进步法》、《内蒙古自治区科学技术进步条例》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_adc4bb2b4d44_1 : Rule :=
  ⟨"促进科学技术进步", "推动科学技术为经济建设和社会发展服务", ["建设创新型城市"], (some "根据《中华人民共和国科学技术进步法》、《内蒙古自治区科学技术进步条例》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_adc4bb2b4d44_1 (e : Evidence) :
    review check_adc4bb2b4d44_1 e = .allSupported ↔ aligned check_adc4bb2b4d44_1 e :=
  allSupported_iff check_adc4bb2b4d44_1 e
example : tests check_adc4bb2b4d44_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第一条（节选）　为了防治耕地污染，促进农业绿色、高质量发展，保障农产品质量安全与公众健康，根据《中华人民共和国生态环境法典》及有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_869544b9b7d2_1 : Rule :=
  ⟨"防治耕地污染", "促进农业绿色、高质量发展", ["保障农产品质量安全与公众健康"], (some "根据《中华人民共和国生态环境法典》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_869544b9b7d2_1 (e : Evidence) :
    review check_869544b9b7d2_1 e = .allSupported ↔ aligned check_869544b9b7d2_1 e :=
  allSupported_iff check_869544b9b7d2_1 e
example : tests check_869544b9b7d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第一条（节选）　为了加强节约用水管理，合理利用和保护水资源，全面推进节水型社会建设，根据《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f1a076bad943_1 : Rule :=
  ⟨"加强节约用水管理", "合理利用和保护水资源", ["全面推进节水型社会建设"], (some "根据《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f1a076bad943_1 (e : Evidence) :
    review check_f1a076bad943_1 e = .allSupported ↔ aligned check_f1a076bad943_1 e :=
  allSupported_iff check_f1a076bad943_1 e
example : tests check_f1a076bad943_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第一条（节选）　为了加强草原丝绸之路公园文化轴带的保护，拓展城市公共文化空间，丰富人民群众精神文化生活，弘扬社会主义核心价值观，推进中华民族共有精神家园建设，根据《中华人民共和国公共文化服务保障法》《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_81a747b44da5_1 : Rule :=
  ⟨"加强草原丝绸之路公园文化轴带的保护", "拓展城市公共文化空间", ["丰富人民群众精神文化生活", "弘扬社会主义核心价值观", "推进中华民族共有精神家园建设"], (some "根据《中华人民共和国公共文化服务保障法》《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_81a747b44da5_1 (e : Evidence) :
    review check_81a747b44da5_1 e = .allSupported ↔ aligned check_81a747b44da5_1 e :=
  allSupported_iff check_81a747b44da5_1 e
example : tests check_81a747b44da5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第一条（节选）　为了加强街道办事处建设，规范和保障街道办事处依法履职，提高公共服务和管理水平，推进基层治理体系和治理能力现代化建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0d140b1bfe4_1 : Rule :=
  ⟨"加强街道办事处建设", "规范和保障街道办事处依法履职", ["提高公共服务和管理水平", "推进基层治理体系和治理能力现代化建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f0d140b1bfe4_1 (e : Evidence) :
    review check_f0d140b1bfe4_1 e = .allSupported ↔ aligned check_f0d140b1bfe4_1 e :=
  allSupported_iff check_f0d140b1bfe4_1 e
example : tests check_f0d140b1bfe4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第一条（节选）　为了保障和促进呼和浩特经济技术开发区建设和发展，发挥开发区引领示范和带动作用，加快发展新质生产力，推动经济社会高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0cf026b22bab_1 : Rule :=
  ⟨"保障和促进呼和浩特经济技术开发区建设和发展", "发挥开发区引领示范和带动作用", ["加快发展新质生产力", "推动经济社会高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_0cf026b22bab_1 (e : Evidence) :
    review check_0cf026b22bab_1 e = .allSupported ↔ aligned check_0cf026b22bab_1 e :=
  allSupported_iff check_0cf026b22bab_1 e
example : tests check_0cf026b22bab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
