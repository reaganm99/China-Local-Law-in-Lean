import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第三十三条（节选）　市、县（市、区）精神文明建设指导委员会、人民政府应当通过新时代文明实践中心等公共文化建设平台、媒体，开展中华优秀传统文化、地方特色文化、社会公德、职业道德、家庭美德、个人品德以及法律法规、职业技能等宣传教育，引导和促进文明行为。报刊、杂志、广播、电视、网络、移动客户端等媒体和文艺团体应当积极宣传文明行为，倡导文明理念，褒扬文明行为先进事迹，依法监督不文明行为，营造全社会促进文明行为的氛围。
两项义务分句核对
-/
def check_bc072e6bf9dd_33 : Rule :=
  ⟨⟨"市、县（市、区）精神文明建设指导委员会、人民政府", .must, "通过新时代文明实践中心等公共文化建设平台、媒体，开展中华优秀传统文化、地方特色文化、社会公德、职业道德、家庭美德、个人品德以及法律法规、职业技能等宣传教育，引导和促进文明行为"⟩, ⟨"报刊、杂志、广播、电视、网络、移动客户端等媒体和文艺团体", .must, "积极宣传文明行为，倡导文明理念，褒扬文明行为先进事迹，依法监督不文明行为，营造全社会促进文明行为的氛围"⟩⟩
theorem rule_bc072e6bf9dd_33 (e : Evidence) :
    review check_bc072e6bf9dd_33 e = (.satisfied, .satisfied) ↔
      (e.applies true check_bc072e6bf9dd_33.first = .yes ∧ e.happened true check_bc072e6bf9dd_33.first = desired .must) ∧
      (e.applies false check_bc072e6bf9dd_33.second = .yes ∧ e.happened false check_bc072e6bf9dd_33.second = desired .must) :=
  both_iff check_bc072e6bf9dd_33 e
example : tests check_bc072e6bf9dd_33 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
