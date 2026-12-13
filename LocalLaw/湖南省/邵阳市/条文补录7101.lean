import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《邵阳市乡村公路管理养护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
原文节选
第一条（节选）　为了建设好、管理好、养护好、运营好乡村公路，促进公路事业发展，提升乡村公路的路域环境、路况水平和通行能力，服务和支撑乡村振兴，根据《中华人民共和国公路法》《湖南省乡村公路条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_193bcf9ccfb6_1 : Rule :=
  ⟨"建设好、管理好、养护好、运营好乡村公路", "促进公路事业发展", ["提升乡村公路的路域环境、路况水平和通行能力", "服务和支撑乡村振兴"], (some "根据《中华人民共和国公路法》《湖南省乡村公路条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_193bcf9ccfb6_1 (e : Evidence) :
    review check_193bcf9ccfb6_1 e = .allSupported ↔ aligned check_193bcf9ccfb6_1 e :=
  allSupported_iff check_193bcf9ccfb6_1 e
example : tests check_193bcf9ccfb6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第一条（节选）　为了改善人居环境，建设美丽乡村，推动乡村振兴，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c0b764f00d2f_1 : Rule :=
  ⟨"改善人居环境", "建设美丽乡村", ["推动乡村振兴"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_c0b764f00d2f_1 (e : Evidence) :
    review check_c0b764f00d2f_1 e = .allSupported ↔ aligned check_c0b764f00d2f_1 e :=
  allSupported_iff check_c0b764f00d2f_1 e
example : tests check_c0b764f00d2f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，维护社会主义法制的统一，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_75fba41cc3e6_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["维护社会主义法制的统一", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_75fba41cc3e6_1 (e : Evidence) :
    review check_75fba41cc3e6_1 e = .allSupported ↔ aligned check_75fba41cc3e6_1 e :=
  allSupported_iff check_75fba41cc3e6_1 e
example : tests check_75fba41cc3e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邵阳市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686
原文节选
第一条（节选）　为了加强传统村落的保护和发展，维护传统村落风貌，传承优秀历史文化，推进乡村振兴，根据有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_01c33a4a831a_1 : Rule :=
  ⟨"加强传统村落的保护和发展", "维护传统村落风貌", ["传承优秀历史文化", "推进乡村振兴"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_01c33a4a831a_1 (e : Evidence) :
    review check_01c33a4a831a_1 e = .allSupported ↔ aligned check_01c33a4a831a_1 e :=
  allSupported_iff check_01c33a4a831a_1 e
example : tests check_01c33a4a831a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第一条（节选）　为了弘扬本市传统饮食文化，传承与发展地方特色食品制作技艺，推动地方特色食品产业高质量发展，根据相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_94c339873187_1 : Rule :=
  ⟨"弘扬本市传统饮食文化", "传承与发展地方特色食品制作技艺", ["推动地方特色食品产业高质量发展"], (some "根据相关法律法规"), (some "结合本市实际")⟩
theorem rule_94c339873187_1 (e : Evidence) :
    review check_94c339873187_1 e = .allSupported ↔ aligned check_94c339873187_1 e :=
  allSupported_iff check_94c339873187_1 e
example : tests check_94c339873187_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文节选
第一条（节选）　为了规范城市公园、广场的管理与服务，改善城市生态和人居环境，结合本市实际，制定本条例。
并列立法目的及地方背景
-/
def check_fce4dcc2ca80_1 : Rule :=
  ⟨"规范城市公园、广场的管理与服务", "改善城市生态和人居环境", [], none, (some "结合本市实际")⟩
theorem rule_fce4dcc2ca80_1 (e : Evidence) :
    review check_fce4dcc2ca80_1 e = .allSupported ↔ aligned check_fce4dcc2ca80_1 e :=
  allSupported_iff check_fce4dcc2ca80_1 e
example : tests check_fce4dcc2ca80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第一条（节选）　为加强生态文明建设，促进城市绿化事业可持续发展，根据国务院《城市绿化条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_20e99a3c1324_1 : Rule :=
  ⟨"加强生态文明建设", "促进城市绿化事业可持续发展", [], (some "根据国务院《城市绿化条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_20e99a3c1324_1 (e : Evidence) :
    review check_20e99a3c1324_1 e = .allSupported ↔ aligned check_20e99a3c1324_1 e :=
  allSupported_iff check_20e99a3c1324_1 e
example : tests check_20e99a3c1324_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第一条（节选）　为了防治大气颗粒物污染，保护和改善大气环境，保障公众健康和生态环境权益，推进生态文明建设，根据《中华人民共和国生态环境法典》《湖南省大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a75f9036b285_1 : Rule :=
  ⟨"防治大气颗粒物污染", "保护和改善大气环境", ["保障公众健康和生态环境权益", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》《湖南省大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_a75f9036b285_1 (e : Evidence) :
    review check_a75f9036b285_1 e = .allSupported ↔ aligned check_a75f9036b285_1 e :=
  allSupported_iff check_a75f9036b285_1 e
example : tests check_a75f9036b285_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第一条（节选）　为了加强村庄规划和村民建房管理，切实保护耕地，建设美丽乡村,推进乡村振兴，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d61771679628_1 : Rule :=
  ⟨"加强村庄规划和村民建房管理", "切实保护耕地", ["建设美丽乡村,推进乡村振兴"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_d61771679628_1 (e : Evidence) :
    review check_d61771679628_1 e = .allSupported ↔ aligned check_d61771679628_1 e :=
  allSupported_iff check_d61771679628_1 e
example : tests check_d61771679628_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邵阳市武冈历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7e1efc795a
原文节选
第一条（节选）　为了加强武冈历史文化名城保护，传承和弘扬优秀历史文化，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_18fa914de3e6_1 : Rule :=
  ⟨"加强武冈历史文化名城保护", "传承和弘扬优秀历史文化", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_18fa914de3e6_1 (e : Evidence) :
    review check_18fa914de3e6_1 e = .allSupported ↔ aligned check_18fa914de3e6_1 e :=
  allSupported_iff check_18fa914de3e6_1 e
example : tests check_18fa914de3e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第一条（节选）　为了加强资江流域生态环境保护与修复，促进资源合理高效利用，推进资江流域高质量发展，实现人与自然和谐共生，根据《中华人民共和国长江保护法》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_35b2af2797c6_1 : Rule :=
  ⟨"加强资江流域生态环境保护与修复", "促进资源合理高效利用", ["推进资江流域高质量发展", "实现人与自然和谐共生"], (some "根据《中华人民共和国长江保护法》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_35b2af2797c6_1 (e : Evidence) :
    review check_35b2af2797c6_1 e = .allSupported ↔ aligned check_35b2af2797c6_1 e :=
  allSupported_iff check_35b2af2797c6_1 e
example : tests check_35b2af2797c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第一条（节选）　为了加强邵水保护，防治水污染，改善水环境，推进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_324d4842daa0_1 : Rule :=
  ⟨"加强邵水保护", "防治水污染", ["改善水环境", "推进生态文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_324d4842daa0_1 (e : Evidence) :
    review check_324d4842daa0_1 e = .allSupported ↔ aligned check_324d4842daa0_1 e :=
  allSupported_iff check_324d4842daa0_1 e
example : tests check_324d4842daa0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
