import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第一条（节选）　为了加强中心城区山体保护，改善生态环境，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国城乡规划法》、《中华人民共和国土地管理法》、《中华人民共和国森林法》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7adbee12c46d_1 : Rule :=
  ⟨"加强中心城区山体保护", "改善生态环境", ["促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国城乡规划法》、《中华人民共和国土地管理法》、《中华人民共和国森林法》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_7adbee12c46d_1 (e : Evidence) :
    review check_7adbee12c46d_1 e = .allSupported ↔ aligned check_7adbee12c46d_1 e :=
  allSupported_iff check_7adbee12c46d_1 e
example : tests check_7adbee12c46d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据地方组织法、立法法和我省立法条例的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e85621a53e60_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据地方组织法、立法法和我省立法条例的有关规定"), (some "结合本市实际")⟩
theorem rule_e85621a53e60_1 (e : Evidence) :
    review check_e85621a53e60_1 e = .allSupported ↔ aligned check_e85621a53e60_1 e :=
  allSupported_iff check_e85621a53e60_1 e
example : tests check_e85621a53e60_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第一条（节选）　为了规范物业服务与管理活动，维护业主、物业服务人和其他当事人的合法权益，营造良好的居住环境，根据《中华人民共和国民法典》、《物业管理条例》和《湖北省物业服务和管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c1429b4073b_1 : Rule :=
  ⟨"规范物业服务与管理活动", "维护业主、物业服务人和其他当事人的合法权益", ["营造良好的居住环境"], (some "根据《中华人民共和国民法典》、《物业管理条例》和《湖北省物业服务和管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_2c1429b4073b_1 (e : Evidence) :
    review check_2c1429b4073b_1 e = .allSupported ↔ aligned check_2c1429b4073b_1 e :=
  allSupported_iff check_2c1429b4073b_1 e
example : tests check_2c1429b4073b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第一条（节选）　为了有效防治农业面源污染，持续改善和巩固丹江口水库、汉江流域水质，保护生态环境，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《中华人民共和国农业法》、《湖北省农业生态环境保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2fa121d39c19_1 : Rule :=
  ⟨"有效防治农业面源污染", "持续改善和巩固丹江口水库、汉江流域水质", ["保护生态环境"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《中华人民共和国农业法》、《湖北省农业生态环境保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2fa121d39c19_1 (e : Evidence) :
    review check_2fa121d39c19_1 e = .allSupported ↔ aligned check_2fa121d39c19_1 e :=
  allSupported_iff check_2fa121d39c19_1 e
example : tests check_2fa121d39c19_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》、《湖北省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ac9a2dbc9d8_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《湖北省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9ac9a2dbc9d8_1 (e : Evidence) :
    review check_9ac9a2dbc9d8_1 e = .allSupported ↔ aligned check_9ac9a2dbc9d8_1 e :=
  allSupported_iff check_9ac9a2dbc9d8_1 e
example : tests check_9ac9a2dbc9d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第一条（节选）　为了加强世界文化遗产武当山古建筑群的保护管理和传承利用，促进经济社会建设和历史文化保护协调发展，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》、《宗教事务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e6c0abf6ecb_1 : Rule :=
  ⟨"加强世界文化遗产武当山古建筑群的保护管理和传承利用", "促进经济社会建设和历史文化保护协调发展", [], (some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》、《宗教事务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9e6c0abf6ecb_1 (e : Evidence) :
    review check_9e6c0abf6ecb_1 e = .allSupported ↔ aligned check_9e6c0abf6ecb_1 e :=
  allSupported_iff check_9e6c0abf6ecb_1 e
example : tests check_9e6c0abf6ecb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第一条（节选）　为了加强燃气安全管理工作，防范燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气经营者和燃气用户的合法权益，促进燃气事业高质量发展，根据《中华人民共和国安全生产法》、《城镇燃气管理条例》、《湖北省燃气管理条例》等有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a8b83b4af27_1 : Rule :=
  ⟨"加强燃气安全管理工作", "防范燃气安全事故", ["保障公民生命、财产安全和公共安全", "维护燃气经营者和燃气用户的合法权益", "促进燃气事业高质量发展"], (some "根据《中华人民共和国安全生产法》、《城镇燃气管理条例》、《湖北省燃气管理条例》等有关法律、法规"), (some "结合实际")⟩
theorem rule_0a8b83b4af27_1 (e : Evidence) :
    review check_0a8b83b4af27_1 e = .allSupported ↔ aligned check_0a8b83b4af27_1 e :=
  allSupported_iff check_0a8b83b4af27_1 e
example : tests check_0a8b83b4af27_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第一条（节选）　为了实施生态立市战略，推进生态文明建设，促进人与自然和谐发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c55f873407d4_1 : Rule :=
  ⟨"实施生态立市战略", "推进生态文明建设", ["促进人与自然和谐发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_c55f873407d4_1 (e : Evidence) :
    review check_c55f873407d4_1 e = .allSupported ↔ aligned check_c55f873407d4_1 e :=
  allSupported_iff check_c55f873407d4_1 e
example : tests check_c55f873407d4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文节选
第一条（节选）　为了推动社会保障卡综合应用，推进政务服务数字化、便民化，提升公共服务效能，根据国家和湖北省有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_60a17cdb9197_1 : Rule :=
  ⟨"推动社会保障卡综合应用", "推进政务服务数字化、便民化", ["提升公共服务效能"], (some "根据国家和湖北省有关规定"), (some "结合本市实际")⟩
theorem rule_60a17cdb9197_1 (e : Evidence) :
    review check_60a17cdb9197_1 e = .allSupported ↔ aligned check_60a17cdb9197_1 e :=
  allSupported_iff check_60a17cdb9197_1 e
example : tests check_60a17cdb9197_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第一条（节选）　为了加强绿松石资源保护，推进绿色低碳发展，根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》、《中华人民共和国矿产资源法实施条例》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b0528f446874_1 : Rule :=
  ⟨"加强绿松石资源保护", "推进绿色低碳发展", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》、《中华人民共和国矿产资源法实施条例》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_b0528f446874_1 (e : Evidence) :
    review check_b0528f446874_1 e = .allSupported ↔ aligned check_b0528f446874_1 e :=
  allSupported_iff check_b0528f446874_1 e
example : tests check_b0528f446874_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
