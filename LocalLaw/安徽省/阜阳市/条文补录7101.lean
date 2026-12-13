import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场主体活力和社会创造力，提高投资吸引力和发展竞争力，推动高质量发展，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c6a2eefc720_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场主体活力和社会创造力", "提高投资吸引力和发展竞争力", "推动高质量发展"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3c6a2eefc720_1 (e : Evidence) :
    review check_3c6a2eefc720_1 e = .allSupported ↔ aligned check_3c6a2eefc720_1 e :=
  allSupported_iff check_3c6a2eefc720_1 e
example : tests check_3c6a2eefc720_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第一条（节选）　为了规范住宅小区物业管理活动，维护物业管理相关主体合法权益，根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_abd2098a1b60_1 : Rule :=
  ⟨"规范住宅小区物业管理活动", "维护物业管理相关主体合法权益", [], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_abd2098a1b60_1 (e : Evidence) :
    review check_abd2098a1b60_1 e = .allSupported ↔ aligned check_abd2098a1b60_1 e :=
  allSupported_iff check_abd2098a1b60_1 e
example : tests check_abd2098a1b60_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第一条（节选）　为了加强地下水保护，合理开发地下水，实现地下水资源的可持续利用，根据《中华人民共和国水法》以及有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_399ec06182be_1 : Rule :=
  ⟨"加强地下水保护", "合理开发地下水", ["实现地下水资源的可持续利用"], (some "根据《中华人民共和国水法》以及有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_399ec06182be_1 (e : Evidence) :
    review check_399ec06182be_1 e = .allSupported ↔ aligned check_399ec06182be_1 e :=
  allSupported_iff check_399ec06182be_1 e
example : tests check_399ec06182be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明、宜居的环境，根据国务院《城市市容和环境卫生管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9747cfaed074_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明、宜居的环境", [], (some "根据国务院《城市市容和环境卫生管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_9747cfaed074_1 (e : Evidence) :
    review check_9747cfaed074_1 e = .allSupported ↔ aligned check_9747cfaed074_1 e :=
  allSupported_iff check_9747cfaed074_1 e
example : tests check_9747cfaed074_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第一条（节选）　为了加强城市排水与污水处理的管理，保障城市排水与污水处理设施安全运行，防治水污染和内涝灾害，保护和改善城市水环境，促进经济社会全面协调可持续发展，根据《中华人民共和国水污染防治法》、国务院《城镇排水与污水处理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cad9ed62e72_1 : Rule :=
  ⟨"加强城市排水与污水处理的管理", "保障城市排水与污水处理设施安全运行", ["防治水污染和内涝灾害", "保护和改善城市水环境", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国水污染防治法》、国务院《城镇排水与污水处理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_7cad9ed62e72_1 (e : Evidence) :
    review check_7cad9ed62e72_1 e = .allSupported ↔ aligned check_7cad9ed62e72_1 e :=
  allSupported_iff check_7cad9ed62e72_1 e
example : tests check_7cad9ed62e72_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第一条（节选）　为了促进绿化事业的发展，改善城市生态环境，根据国务院《城市绿化条例》以及有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a46551985046_1 : Rule :=
  ⟨"促进绿化事业的发展", "改善城市生态环境", [], (some "根据国务院《城市绿化条例》以及有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a46551985046_1 (e : Evidence) :
    review check_a46551985046_1 e = .allSupported ↔ aligned check_a46551985046_1 e :=
  allSupported_iff check_a46551985046_1 e
example : tests check_a46551985046_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第一条（节选）　为了加强城镇燃气管理，规范燃气的经营和使用，防止和减少燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气用户和燃气经营企业的合法权益，促进燃气事业健康发展，根据国务院《城镇燃气管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_20b1da958355_1 : Rule :=
  ⟨"加强城镇燃气管理", "规范燃气的经营和使用", ["防止和减少燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气用户和燃气经营企业的合法权益", "促进燃气事业健康发展"], (some "根据国务院《城镇燃气管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_20b1da958355_1 (e : Evidence) :
    review check_20b1da958355_1 e = .allSupported ↔ aligned check_20b1da958355_1 e :=
  allSupported_iff check_20b1da958355_1 e
example : tests check_20b1da958355_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，提高公民文明素质和社会文明程度，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a05c95beddff_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "提高公民文明素质和社会文明程度", [], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a05c95beddff_1 (e : Evidence) :
    review check_a05c95beddff_1 e = .allSupported ↔ aligned check_a05c95beddff_1 e :=
  allSupported_iff check_a05c95beddff_1 e
example : tests check_a05c95beddff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强消防安全管理，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》和有关法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d5d737dec897_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强消防安全管理", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d5d737dec897_1 (e : Evidence) :
    review check_d5d737dec897_1 e = .allSupported ↔ aligned check_d5d737dec897_1 e :=
  allSupported_iff check_d5d737dec897_1 e
example : tests check_d5d737dec897_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第一条（节选）　为加强城乡生活垃圾的管理，改善城乡人居环境，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》和有关法律、行政法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3e9bab3be2d2_1 : Rule :=
  ⟨"加强城乡生活垃圾的管理", "改善城乡人居环境", ["促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》和有关法律、行政法规规定"), (some "结合本市实际")⟩
theorem rule_3e9bab3be2d2_1 (e : Evidence) :
    review check_3e9bab3be2d2_1 e = .allSupported ↔ aligned check_3e9bab3be2d2_1 e :=
  allSupported_iff check_3e9bab3be2d2_1 e
example : tests check_3e9bab3be2d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文节选
第一条（节选）　为了加强电梯安全管理，预防电梯安全事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和有关法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_c3bd49e4f748_1 : Rule :=
  ⟨"加强电梯安全管理", "预防电梯安全事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c3bd49e4f748_1 (e : Evidence) :
    review check_c3bd49e4f748_1 e = .allSupported ↔ aligned check_c3bd49e4f748_1 e :=
  allSupported_iff check_c3bd49e4f748_1 e
example : tests check_c3bd49e4f748_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第一条（节选）　为了传承和弘扬优秀传统文化，加强非物质文化遗产保护，根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_32ac79206290_1 : Rule :=
  ⟨"传承和弘扬优秀传统文化", "加强非物质文化遗产保护", [], (some "根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_32ac79206290_1 (e : Evidence) :
    review check_32ac79206290_1 e = .allSupported ↔ aligned check_32ac79206290_1 e :=
  allSupported_iff check_32ac79206290_1 e
example : tests check_32ac79206290_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜阳市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f6f03911ebe
原文节选
第一条（节选）　为了保证餐饮服务卫生和食品安全，保障公众身体健康，根据《中华人民共和国食品安全法》和有关法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_b8af5bcee49b_1 : Rule :=
  ⟨"保证餐饮服务卫生和食品安全", "保障公众身体健康", [], (some "根据《中华人民共和国食品安全法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b8af5bcee49b_1 (e : Evidence) :
    review check_b8af5bcee49b_1 e = .allSupported ↔ aligned check_b8af5bcee49b_1 e :=
  allSupported_iff check_b8af5bcee49b_1 e
example : tests check_b8af5bcee49b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，维护公众健康，推进生态文明建设，根据《中华人民共和国水污染防治法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52420e97313a_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", ["维护公众健康", "推进生态文明建设"], (some "根据《中华人民共和国水污染防治法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_52420e97313a_1 (e : Evidence) :
    review check_52420e97313a_1 e = .allSupported ↔ aligned check_52420e97313a_1 e :=
  allSupported_iff check_52420e97313a_1 e
example : tests check_52420e97313a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
