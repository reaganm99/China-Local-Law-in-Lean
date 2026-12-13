import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第一条（节选）　为了持续优化营商环境，保护市场主体合法权益，激发市场主体活力，推动高质量发展，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6de6d2071930_1 : Rule :=
  ⟨"持续优化营商环境", "保护市场主体合法权益", ["激发市场主体活力", "推动高质量发展"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6de6d2071930_1 (e : Evidence) :
    review check_6de6d2071930_1 e = .allSupported ↔ aligned check_6de6d2071930_1 e :=
  allSupported_iff check_6de6d2071930_1 e
example : tests check_6de6d2071930_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第一条（节选）　为了加强住宅电梯安全管理，预防住宅电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4863eca0bb04_1 : Rule :=
  ⟨"加强住宅电梯安全管理", "预防住宅电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_4863eca0bb04_1 (e : Evidence) :
    review check_4863eca0bb04_1 e = .allSupported ↔ aligned check_4863eca0bb04_1 e :=
  allSupported_iff check_4863eca0bb04_1 e
example : tests check_4863eca0bb04_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第一条（节选）　为了加强城市生活污水排放管理，保障排水设施安全运行，防治水污染，根据《中华人民共和国水污染防治法》、国务院《城镇排水与污水处理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ab94f3eed60_1 : Rule :=
  ⟨"加强城市生活污水排放管理", "保障排水设施安全运行", ["防治水污染"], (some "根据《中华人民共和国水污染防治法》、国务院《城镇排水与污水处理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0ab94f3eed60_1 (e : Evidence) :
    review check_0ab94f3eed60_1 e = .allSupported ↔ aligned check_0ab94f3eed60_1 e :=
  allSupported_iff check_0ab94f3eed60_1 e
example : tests check_0ab94f3eed60_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第一条（节选）　为了加强城市绿化规划、建设、保护和管理，改善生态环境，根据《城市绿化条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_118ab32d3244_1 : Rule :=
  ⟨"加强城市绿化规划、建设、保护和管理", "改善生态环境", [], (some "根据《城市绿化条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_118ab32d3244_1 (e : Evidence) :
    review check_118ab32d3244_1 e = .allSupported ↔ aligned check_118ab32d3244_1 e :=
  allSupported_iff check_118ab32d3244_1 e
example : tests check_118ab32d3244_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第一条（节选）　为了加强对工业遗产的保护与利用，传承和展示铜陵工业文明，弘扬历史文化，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6215f8bd69db_1 : Rule :=
  ⟨"加强对工业遗产的保护与利用", "传承和展示铜陵工业文明", ["弘扬历史文化"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6215f8bd69db_1 (e : Evidence) :
    review check_6215f8bd69db_1 e = .allSupported ↔ aligned check_6215f8bd69db_1 e :=
  allSupported_iff check_6215f8bd69db_1 e
example : tests check_6215f8bd69db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》和有关法律、行政法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_94eb813a40e6_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_94eb813a40e6_1 (e : Evidence) :
    review check_94eb813a40e6_1 e = .allSupported ↔ aligned check_94eb813a40e6_1 e :=
  allSupported_iff check_94eb813a40e6_1 e
example : tests check_94eb813a40e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第一条（节选）　为了规范既有多层住宅加装电梯工作，完善既有多层住宅使用功能，推进无障碍环境建设，提升居民生活品质，促进经济社会发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_39a349172ede_1 : Rule :=
  ⟨"规范既有多层住宅加装电梯工作", "完善既有多层住宅使用功能", ["推进无障碍环境建设", "提升居民生活品质", "促进经济社会发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_39a349172ede_1 (e : Evidence) :
    review check_39a349172ede_1 e = .allSupported ↔ aligned check_39a349172ede_1 e :=
  allSupported_iff check_39a349172ede_1 e
example : tests check_39a349172ede_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d9ed3b481b33_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d9ed3b481b33_1 (e : Evidence) :
    review check_d9ed3b481b33_1 e = .allSupported ↔ aligned check_d9ed3b481b33_1 e :=
  allSupported_iff check_d9ed3b481b33_1 e
example : tests check_d9ed3b481b33_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第一条（节选）　为了规范生活垃圾分类管理，促进生活垃圾减量化、资源化、无害化，根据《中华人民共和国生态环境法典》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_31ab88d00845_1 : Rule :=
  ⟨"规范生活垃圾分类管理", "促进生活垃圾减量化、资源化、无害化", [], (some "根据《中华人民共和国生态环境法典》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_31ab88d00845_1 (e : Evidence) :
    review check_31ab88d00845_1 e = .allSupported ↔ aligned check_31ab88d00845_1 e :=
  allSupported_iff check_31ab88d00845_1 e
example : tests check_31ab88d00845_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第一条（节选）　为了继承和发展优秀传统文化，弘扬社会主义核心价值观，加强非物质文化遗产保护、保存、传承和利用，根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_474061609a1e_1 : Rule :=
  ⟨"继承和发展优秀传统文化", "弘扬社会主义核心价值观", ["加强非物质文化遗产保护、保存、传承和利用"], (some "根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_474061609a1e_1 (e : Evidence) :
    review check_474061609a1e_1 e = .allSupported ↔ aligned check_474061609a1e_1 e :=
  allSupported_iff check_474061609a1e_1 e
example : tests check_474061609a1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文节选
第一条（节选）　为了规范餐厨垃圾管理，促进餐厨垃圾减量化、资源化、无害化，根据《中华人民共和国固体废物污染环境防治法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a50ec50996c_1 : Rule :=
  ⟨"规范餐厨垃圾管理", "促进餐厨垃圾减量化、资源化、无害化", [], (some "根据《中华人民共和国固体废物污染环境防治法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0a50ec50996c_1 (e : Evidence) :
    review check_0a50ec50996c_1 e = .allSupported ↔ aligned check_0a50ec50996c_1 e :=
  allSupported_iff check_0a50ec50996c_1 e
example : tests check_0a50ec50996c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
