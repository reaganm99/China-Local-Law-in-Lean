import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第一条（节选）　为了加强传统村落保护，维护村落传统风貌，传承中华优秀传统文化，合理利用传统村落资源，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e9ff96859dd0_1 : Rule :=
  ⟨"加强传统村落保护", "维护村落传统风貌", ["传承中华优秀传统文化", "合理利用传统村落资源"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_e9ff96859dd0_1 (e : Evidence) :
    review check_e9ff96859dd0_1 e = .allSupported ↔ aligned check_e9ff96859dd0_1 e :=
  allSupported_iff check_e9ff96859dd0_1 e
example : tests check_e9ff96859dd0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第一条（节选）　为了规范住宅小区物业管理活动，维护业主、物业使用人和物业服务企业的合法权益，营造良好的生活环境，根据《中华人民共和国物权法》、国务院《物业管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dab41733de86_1 : Rule :=
  ⟨"规范住宅小区物业管理活动", "维护业主、物业使用人和物业服务企业的合法权益", ["营造良好的生活环境"], (some "根据《中华人民共和国物权法》、国务院《物业管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_dab41733de86_1 (e : Evidence) :
    review check_dab41733de86_1 e = .allSupported ↔ aligned check_dab41733de86_1 e :=
  allSupported_iff check_dab41733de86_1 e
example : tests check_dab41733de86_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第一条（节选）　为了加强城市管理，提高公共服务水平，建设文明、和谐、宜居的城市环境，根据有关法律和行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_48202f8019e7_1 : Rule :=
  ⟨"加强城市管理", "提高公共服务水平", ["建设文明、和谐、宜居的城市环境"], (some "根据有关法律和行政法规"), (some "结合本市实际")⟩
theorem rule_48202f8019e7_1 (e : Evidence) :
    review check_48202f8019e7_1 e = .allSupported ↔ aligned check_48202f8019e7_1 e :=
  allSupported_iff check_48202f8019e7_1 e
example : tests check_48202f8019e7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第一条（节选）　为了促进居家养老服务健康发展，提高居家老年人的养老保障水平，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_045075261cb0_1 : Rule :=
  ⟨"促进居家养老服务健康发展", "提高居家老年人的养老保障水平", [], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_045075261cb0_1 (e : Evidence) :
    review check_045075261cb0_1 e = .allSupported ↔ aligned check_045075261cb0_1 e :=
  allSupported_iff check_045075261cb0_1 e
example : tests check_045075261cb0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第一条（节选）　为了加强敬亭山风景名胜区管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》和有关法律、法规的规定，结合敬亭山风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_44669932dc69_1 : Rule :=
  ⟨"加强敬亭山风景名胜区管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和有关法律、法规的规定"), (some "结合敬亭山风景名胜区实际")⟩
theorem rule_44669932dc69_1 (e : Evidence) :
    review check_44669932dc69_1 e = .allSupported ↔ aligned check_44669932dc69_1 e :=
  allSupported_iff check_44669932dc69_1 e
example : tests check_44669932dc69_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文节选
第一条（节选）　为了加强电梯安全管理，预防电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4bb4480c8135_1 : Rule :=
  ⟨"加强电梯安全管理", "预防电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_4bb4480c8135_1 (e : Evidence) :
    review check_4bb4480c8135_1 e = .allSupported ↔ aligned check_4bb4480c8135_1 e :=
  allSupported_iff check_4bb4480c8135_1 e
example : tests check_4bb4480c8135_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第一条（节选）　为了加强对宣纸制作技艺的保护和传承，促进宣纸产业持续健康发展，发挥非物质文化遗产在文化名市建设中的作用，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_408092141103_1 : Rule :=
  ⟨"加强对宣纸制作技艺的保护和传承", "促进宣纸产业持续健康发展", ["发挥非物质文化遗产在文化名市建设中的作用"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_408092141103_1 (e : Evidence) :
    review check_408092141103_1 e = .allSupported ↔ aligned check_408092141103_1 e :=
  allSupported_iff check_408092141103_1 e
example : tests check_408092141103_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
