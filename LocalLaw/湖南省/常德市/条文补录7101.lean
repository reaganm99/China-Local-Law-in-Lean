import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文节选
第一条（节选）　为了加强养犬管理，保护公民的身体健康和人身安全，维护社会管理秩序，促进社会文明和谐，根据有关法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb20ec0ccf3c_1 : Rule :=
  ⟨"加强养犬管理", "保护公民的身体健康和人身安全", ["维护社会管理秩序", "促进社会文明和谐"], (some "根据有关法律法规规定"), (some "结合本市实际")⟩
theorem rule_eb20ec0ccf3c_1 (e : Evidence) :
    review check_eb20ec0ccf3c_1 e = .allSupported ↔ aligned check_eb20ec0ccf3c_1 e :=
  allSupported_iff check_eb20ec0ccf3c_1 e
example : tests check_eb20ec0ccf3c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第一条（节选）　为了规范农村村民住房建设管理，切实保护耕地，促进生态宜居美丽乡村建设，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b4cd5f3e43f3_1 : Rule :=
  ⟨"规范农村村民住房建设管理", "切实保护耕地", ["促进生态宜居美丽乡村建设"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_b4cd5f3e43f3_1 (e : Evidence) :
    review check_b4cd5f3e43f3_1 e = .allSupported ↔ aligned check_b4cd5f3e43f3_1 e :=
  allSupported_iff check_b4cd5f3e43f3_1 e
example : tests check_b4cd5f3e43f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
原文节选
第一条（节选）　为了防治大气污染，推进生态文明建设，促进经济社会可持续发展，根据有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_cb3c27fdc79d_1 : Rule :=
  ⟨"防治大气污染", "推进生态文明建设", ["促进经济社会可持续发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_cb3c27fdc79d_1 (e : Evidence) :
    review check_cb3c27fdc79d_1 e = .allSupported ↔ aligned check_cb3c27fdc79d_1 e :=
  allSupported_iff check_cb3c27fdc79d_1 e
example : tests check_cb3c27fdc79d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常德市平安建设网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4b0841324814
原文节选
第一条（节选）　为了规范平安建设网格化服务管理工作，提升基层服务水平和社会治理能力，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7474dc42e152_1 : Rule :=
  ⟨"规范平安建设网格化服务管理工作", "提升基层服务水平和社会治理能力", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_7474dc42e152_1 (e : Evidence) :
    review check_7474dc42e152_1 e = .allSupported ↔ aligned check_7474dc42e152_1 e :=
  allSupported_iff check_7474dc42e152_1 e
example : tests check_7474dc42e152_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第一条（节选）　为了加强生活垃圾管理，促进环境改善，保障公众健康，维护生态安全，促进可持续发展，根据相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b9067eec8956_1 : Rule :=
  ⟨"加强生活垃圾管理", "促进环境改善", ["保障公众健康", "维护生态安全", "促进可持续发展"], (some "根据相关法律法规"), (some "结合本市实际")⟩
theorem rule_b9067eec8956_1 (e : Evidence) :
    review check_b9067eec8956_1 e = .allSupported ↔ aligned check_b9067eec8956_1 e :=
  allSupported_iff check_b9067eec8956_1 e
example : tests check_b9067eec8956_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《常德市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610187031c7ea425ee
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，维护人民群众身体健康，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5d9c831fa02_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", ["维护人民群众身体健康"], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_e5d9c831fa02_1 (e : Evidence) :
    review check_e5d9c831fa02_1 e = .allSupported ↔ aligned check_e5d9c831fa02_1 e :=
  allSupported_iff check_e5d9c831fa02_1 e
example : tests check_e5d9c831fa02_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
