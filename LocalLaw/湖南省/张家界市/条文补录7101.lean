import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，维护社会主义法制的统一，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定，结合本地实际，制定本条例。
并列立法目的与制定依据
-/
def check_97552dd6ac9a_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["维护社会主义法制的统一", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定"), (some "结合本地实际")⟩
theorem rule_97552dd6ac9a_1 (e : Evidence) :
    review check_97552dd6ac9a_1 e = .allSupported ↔ aligned check_97552dd6ac9a_1 e :=
  allSupported_iff check_97552dd6ac9a_1 e
example : tests check_97552dd6ac9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第一条（节选）　为了加强农村村民住房规划建设管理，节约利用土地，改善农村人居环境，根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等有关法律法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_0116f0dbdeb8_1 : Rule :=
  ⟨"加强农村村民住房规划建设管理", "节约利用土地", ["改善农村人居环境"], (some "根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_0116f0dbdeb8_1 (e : Evidence) :
    review check_0116f0dbdeb8_1 e = .allSupported ↔ aligned check_0116f0dbdeb8_1 e :=
  allSupported_iff check_0116f0dbdeb8_1 e
example : tests check_0116f0dbdeb8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第一条（节选）　为加强古树名木保护，促进生态文明建设和经济社会协调发展，根据《中华人民共和国森林法》《城市绿化条例》等法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2a9fef91f002_1 : Rule :=
  ⟨"加强古树名木保护", "促进生态文明建设和经济社会协调发展", [], (some "根据《中华人民共和国森林法》《城市绿化条例》等法律法规规定"), (some "结合本市实际")⟩
theorem rule_2a9fef91f002_1 (e : Evidence) :
    review check_2a9fef91f002_1 e = .allSupported ↔ aligned check_2a9fef91f002_1 e :=
  allSupported_iff check_2a9fef91f002_1 e
example : tests check_2a9fef91f002_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第一条（节选）　为了完善城乡风貌管理制度，加强城乡建筑风貌管理，提升城乡建筑风貌和品质，保护和传承地方建筑特色，加快建设世界一流旅游目的地，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bad13381ab3a_1 : Rule :=
  ⟨"完善城乡风貌管理制度", "加强城乡建筑风貌管理", ["提升城乡建筑风貌和品质", "保护和传承地方建筑特色", "加快建设世界一流旅游目的地"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_bad13381ab3a_1 (e : Evidence) :
    review check_bad13381ab3a_1 e = .allSupported ↔ aligned check_bad13381ab3a_1 e :=
  allSupported_iff check_bad13381ab3a_1 e
example : tests check_bad13381ab3a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第一条（节选）　为了加强生态文明建设，发展城镇绿化事业，建设绿色宜居宜游张家界，根据国务院《城市绿化条例》及相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2a96f01a021d_1 : Rule :=
  ⟨"加强生态文明建设", "发展城镇绿化事业", ["建设绿色宜居宜游张家界"], (some "根据国务院《城市绿化条例》及相关法律法规"), (some "结合本市实际")⟩
theorem rule_2a96f01a021d_1 (e : Evidence) :
    review check_2a96f01a021d_1 e = .allSupported ↔ aligned check_2a96f01a021d_1 e :=
  allSupported_iff check_2a96f01a021d_1 e
example : tests check_2a96f01a021d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文节选
第一条（节选）　为了规范户外广告和招牌设置管理，维护旅游城市良好形象与风貌，根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》《湖南省实施〈中华人民共和国广告法〉办法》和《湖南省城市综合管理条例》等有关法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e14654e20914_1 : Rule :=
  ⟨"规范户外广告和招牌设置管理", "维护旅游城市良好形象与风貌", [], (some "根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》《湖南省实施〈中华人民共和国广告法〉办法》和《湖南省城市综合管理条例》等有关法律法规规定"), (some "结合本市实际")⟩
theorem rule_e14654e20914_1 (e : Evidence) :
    review check_e14654e20914_1 e = .allSupported ↔ aligned check_e14654e20914_1 e :=
  allSupported_iff check_e14654e20914_1 e
example : tests check_e14654e20914_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》《湖南省大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9cc4ad6b4b80_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》《湖南省大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_9cc4ad6b4b80_1 (e : Evidence) :
    review check_9cc4ad6b4b80_1 e = .allSupported ↔ aligned check_9cc4ad6b4b80_1 e :=
  allSupported_iff check_9cc4ad6b4b80_1 e
example : tests check_9cc4ad6b4b80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，传承和弘扬中华优秀传统文化，提升社会文明程度，推进张家界国内外知名旅游胜地建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ec67b33b8f9_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "传承和弘扬中华优秀传统文化", ["提升社会文明程度", "推进张家界国内外知名旅游胜地建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6ec67b33b8f9_1 (e : Evidence) :
    review check_6ec67b33b8f9_1 e = .allSupported ↔ aligned check_6ec67b33b8f9_1 e :=
  allSupported_iff check_6ec67b33b8f9_1 e
example : tests check_6ec67b33b8f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
原文节选
第一条（节选）　为加强和规范景区无障碍环境建设，提升张家界市社会文明程度，推动世界一流旅游目的地建设，依照有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_50eba88030dc_1 : Rule :=
  ⟨"加强和规范景区无障碍环境建设", "提升张家界市社会文明程度", ["推动世界一流旅游目的地建设"], (some "依照有关法律法规"), (some "结合本市实际")⟩
theorem rule_50eba88030dc_1 (e : Evidence) :
    review check_50eba88030dc_1 e = .allSupported ↔ aligned check_50eba88030dc_1 e :=
  allSupported_iff check_50eba88030dc_1 e
example : tests check_50eba88030dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第一条（节选）　为了加强机动车停车管理，规范停车秩序，改善停车环境与道路通行状况，根据《中华人民共和国道路交通安全法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ccf69c6c2aaf_1 : Rule :=
  ⟨"加强机动车停车管理", "规范停车秩序", ["改善停车环境与道路通行状况"], (some "根据《中华人民共和国道路交通安全法》等法律法规"), (some "结合本市实际")⟩
theorem rule_ccf69c6c2aaf_1 (e : Evidence) :
    review check_ccf69c6c2aaf_1 e = .allSupported ↔ aligned check_ccf69c6c2aaf_1 e :=
  allSupported_iff check_ccf69c6c2aaf_1 e
example : tests check_ccf69c6c2aaf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第一条（节选）　为了加强爱国卫生工作，提高社会卫生水平，保障公民身体健康，根据国家和省有关法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee65727510aa_1 : Rule :=
  ⟨"加强爱国卫生工作", "提高社会卫生水平", ["保障公民身体健康"], (some "根据国家和省有关法律法规规定"), (some "结合本市实际")⟩
theorem rule_ee65727510aa_1 (e : Evidence) :
    review check_ee65727510aa_1 e = .allSupported ↔ aligned check_ee65727510aa_1 e :=
  allSupported_iff check_ee65727510aa_1 e
example : tests check_ee65727510aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
原文节选
第一条（节选）　为了规范本市生活垃圾管理，提升生活垃圾减量化、资源化、无害化水平，改善人居环境，推进生态文明建设，促进经济社会可持续发展，根据相关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_c0c05191171b_1 : Rule :=
  ⟨"规范本市生活垃圾管理", "提升生活垃圾减量化、资源化、无害化水平", ["改善人居环境", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_c0c05191171b_1 (e : Evidence) :
    review check_c0c05191171b_1 e = .allSupported ↔ aligned check_c0c05191171b_1 e :=
  allSupported_iff check_c0c05191171b_1 e
example : tests check_c0c05191171b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
