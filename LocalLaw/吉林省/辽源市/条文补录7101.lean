import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第一条（节选）　为了保护和改善农村人居环境，建设美丽宜居乡村，促进经济、社会、生态协调发展，依据法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b3804afb5945_1 : Rule :=
  ⟨"保护和改善农村人居环境", "建设美丽宜居乡村", ["促进经济、社会、生态协调发展"], (some "依据法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_b3804afb5945_1 (e : Evidence) :
    review check_b3804afb5945_1 e = .allSupported ↔ aligned check_b3804afb5945_1 e :=
  allSupported_iff check_b3804afb5945_1 e
example : tests check_b3804afb5945_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第一条（节选）　为了充分发挥冰雪资源优势，促进冰雪产业高质量发展，满足人民群众新型消费需求，根据有关法律法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_da4e42fac18c_1 : Rule :=
  ⟨"充分发挥冰雪资源优势", "促进冰雪产业高质量发展", ["满足人民群众新型消费需求"], (some "根据有关法律法规"), (some "结合本市实际情况")⟩
theorem rule_da4e42fac18c_1 (e : Evidence) :
    review check_da4e42fac18c_1 e = .allSupported ↔ aligned check_da4e42fac18c_1 e :=
  allSupported_iff check_da4e42fac18c_1 e
example : tests check_da4e42fac18c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第一条（节选）　为了提升城乡社区治理能力和水平，推进基层治理体系和治理能力现代化，建设和谐有序、绿色文明、创新包容、共建共治共享的城乡社区，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_81363e7a7b78_1 : Rule :=
  ⟨"提升城乡社区治理能力和水平", "推进基层治理体系和治理能力现代化", ["建设和谐有序、绿色文明、创新包容、共建共治共享的城乡社区"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_81363e7a7b78_1 (e : Evidence) :
    review check_81363e7a7b78_1 e = .allSupported ↔ aligned check_81363e7a7b78_1 e :=
  allSupported_iff check_81363e7a7b78_1 e
example : tests check_81363e7a7b78_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第一条（节选）　为加强城市供热管理，规范供热市场秩序，维护供用热双方的合法权益，节约能源，促进城市供热事业的健康发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8899824e13c3_1 : Rule :=
  ⟨"加强城市供热管理", "规范供热市场秩序", ["维护供用热双方的合法权益", "节约能源", "促进城市供热事业的健康发展"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_8899824e13c3_1 (e : Evidence) :
    review check_8899824e13c3_1 e = .allSupported ↔ aligned check_8899824e13c3_1 e :=
  allSupported_iff check_8899824e13c3_1 e
example : tests check_8899824e13c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第一条（节选）　为了加强生活垃圾分类管理，促进生活垃圾减量化、资源化、无害化，保障公众健康，推进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b2583f55ed4_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "促进生活垃圾减量化、资源化、无害化", ["保障公众健康", "推进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_1b2583f55ed4_1 (e : Evidence) :
    review check_1b2583f55ed4_1 e = .allSupported ↔ aligned check_1b2583f55ed4_1 e :=
  allSupported_iff check_1b2583f55ed4_1 e
example : tests check_1b2583f55ed4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第一条（节选）　为了加强室外公共体育设施管理，保障城乡居民开展体育健身活动，根据《中华人民共和国体育法》《公共文化体育设施条例》《吉林省全民健身条例》等法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb748823ec89_1 : Rule :=
  ⟨"加强室外公共体育设施管理", "保障城乡居民开展体育健身活动", [], (some "根据《中华人民共和国体育法》《公共文化体育设施条例》《吉林省全民健身条例》等法律法规规定"), (some "结合本市实际")⟩
theorem rule_bb748823ec89_1 (e : Evidence) :
    review check_bb748823ec89_1 e = .allSupported ↔ aligned check_bb748823ec89_1 e :=
  allSupported_iff check_bb748823ec89_1 e
example : tests check_bb748823ec89_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第一条（节选）　为了加强对杨木水库饮用水水源的保护，提高饮用水水环境质量，保障饮用水安全，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_84ac870ae1df_1 : Rule :=
  ⟨"加强对杨木水库饮用水水源的保护", "提高饮用水水环境质量", ["保障饮用水安全"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规"), (some "结合本市实际")⟩
theorem rule_84ac870ae1df_1 (e : Evidence) :
    review check_84ac870ae1df_1 e = .allSupported ↔ aligned check_84ac870ae1df_1 e :=
  allSupported_iff check_84ac870ae1df_1 e
example : tests check_84ac870ae1df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第一条（节选）　为了更好地保护和利用地方特色农业资源，促进柞蚕产业持续健康发展，推动产业和生态深度融合，根据有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_70e8aa592c56_1 : Rule :=
  ⟨"更好地保护和利用地方特色农业资源", "促进柞蚕产业持续健康发展", ["推动产业和生态深度融合"], (some "根据有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_70e8aa592c56_1 (e : Evidence) :
    review check_70e8aa592c56_1 e = .allSupported ↔ aligned check_70e8aa592c56_1 e :=
  allSupported_iff check_70e8aa592c56_1 e
example : tests check_70e8aa592c56_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第一条（节选）　为了保护和合理利用东丰梅花鹿品种资源，促进梅花鹿产业发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4376fc22870e_1 : Rule :=
  ⟨"保护和合理利用东丰梅花鹿品种资源", "促进梅花鹿产业发展", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_4376fc22870e_1 (e : Evidence) :
    review check_4376fc22870e_1 e = .allSupported ↔ aligned check_4376fc22870e_1 e :=
  allSupported_iff check_4376fc22870e_1 e
example : tests check_4376fc22870e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽源市电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a
原文节选
第一条（节选）　为了加强电动车消防安全管理，预防和减少火灾等事故，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《吉林省消防条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_cf05b6d92fd0_1 : Rule :=
  ⟨"加强电动车消防安全管理", "预防和减少火灾等事故", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《吉林省消防条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_cf05b6d92fd0_1 (e : Evidence) :
    review check_cf05b6d92fd0_1 e = .allSupported ↔ aligned check_cf05b6d92fd0_1 e :=
  allSupported_iff check_cf05b6d92fd0_1 e
example : tests check_cf05b6d92fd0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
