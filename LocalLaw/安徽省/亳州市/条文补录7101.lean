import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第一条（节选）　为了加强历史文化名城的保护，传承和弘扬优秀历史文化，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_58af7047817d_1 : Rule :=
  ⟨"加强历史文化名城的保护", "传承和弘扬优秀历史文化", [], (some "根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_58af7047817d_1 (e : Evidence) :
    review check_58af7047817d_1 e = .allSupported ↔ aligned check_58af7047817d_1 e :=
  allSupported_iff check_58af7047817d_1 e
example : tests check_58af7047817d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第一条（节选）　为了规范住宅小区物业管理活动，维护物业管理相关主体的合法权益，营造安全文明和谐的人居环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc821af5943a_1 : Rule :=
  ⟨"规范住宅小区物业管理活动", "维护物业管理相关主体的合法权益", ["营造安全文明和谐的人居环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_fc821af5943a_1 (e : Evidence) :
    review check_fc821af5943a_1 e = .allSupported ↔ aligned check_fc821af5943a_1 e :=
  allSupported_iff check_fc821af5943a_1 e
example : tests check_fc821af5943a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文节选
第一条（节选）　为了加强住宅电梯安全管理，预防和减少事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d66c86b18850_1 : Rule :=
  ⟨"加强住宅电梯安全管理", "预防和减少事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d66c86b18850_1 (e : Evidence) :
    review check_d66c86b18850_1 e = .allSupported ↔ aligned check_d66c86b18850_1 e :=
  allSupported_iff check_d66c86b18850_1 e
example : tests check_d66c86b18850_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明的城市环境，根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba2e2f132241_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明的城市环境", [], (some "根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ba2e2f132241_1 (e : Evidence) :
    review check_ba2e2f132241_1 e = .allSupported ↔ aligned check_ba2e2f132241_1 e :=
  allSupported_iff check_ba2e2f132241_1 e
example : tests check_ba2e2f132241_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第一条（节选）　为了促进城市绿化事业的发展，保护和改善城市生态环境，根据《中华人民共和国生态环境法典》、国务院《城市绿化条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf94f0279985_1 : Rule :=
  ⟨"促进城市绿化事业的发展", "保护和改善城市生态环境", [], (some "根据《中华人民共和国生态环境法典》、国务院《城市绿化条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_cf94f0279985_1 (e : Evidence) :
    review check_cf94f0279985_1 e = .allSupported ↔ aligned check_cf94f0279985_1 e :=
  allSupported_iff check_cf94f0279985_1 e
example : tests check_cf94f0279985_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第一条（节选）　为了维护城市道路交通秩序，保障城市道路交通有序、安全、畅通，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》和有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cec91aac5cfd_1 : Rule :=
  ⟨"维护城市道路交通秩序", "保障城市道路交通有序、安全、畅通", [], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》和有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_cec91aac5cfd_1 (e : Evidence) :
    review check_cec91aac5cfd_1 e = .allSupported ↔ aligned check_cec91aac5cfd_1 e :=
  allSupported_iff check_cec91aac5cfd_1 e
example : tests check_cec91aac5cfd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第一条（节选）　为了规范居家养老服务工作，完善居家养老服务体系，促进居家养老服务健康发展，提高老年人生活质量，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6008dd937911_1 : Rule :=
  ⟨"规范居家养老服务工作", "完善居家养老服务体系", ["促进居家养老服务健康发展", "提高老年人生活质量"], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6008dd937911_1 (e : Evidence) :
    review check_6008dd937911_1 e = .allSupported ↔ aligned check_6008dd937911_1 e :=
  allSupported_iff check_6008dd937911_1 e
example : tests check_6008dd937911_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第一条（节选）　为了有效保护和科学利用旅游资源，规范旅游市场秩序，优化旅游环境，保障旅游者和旅游经营者及其从业人员的合法权益，促进旅游业高质量发展，根据《中华人民共和国旅游法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a488190405c7_1 : Rule :=
  ⟨"有效保护和科学利用旅游资源", "规范旅游市场秩序", ["优化旅游环境", "保障旅游者和旅游经营者及其从业人员的合法权益", "促进旅游业高质量发展"], (some "根据《中华人民共和国旅游法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a488190405c7_1 (e : Evidence) :
    review check_a488190405c7_1 e = .allSupported ↔ aligned check_a488190405c7_1 e :=
  allSupported_iff check_a488190405c7_1 e
example : tests check_a488190405c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
