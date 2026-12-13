import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》、《湖北省人民代表大会及其常务委员会立法条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e62c40738f6_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》、《湖北省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0e62c40738f6_1 (e : Evidence) :
    review check_0e62c40738f6_1 e = .allSupported ↔ aligned check_0e62c40738f6_1 e :=
  allSupported_iff check_0e62c40738f6_1 e
example : tests check_0e62c40738f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第一条（节选）　为了规范建筑垃圾管理，维护市容和环境卫生，推进无废城市建设，保护和改善生态环境，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e953b6735b21_1 : Rule :=
  ⟨"规范建筑垃圾管理", "维护市容和环境卫生", ["推进无废城市建设", "保护和改善生态环境"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e953b6735b21_1 (e : Evidence) :
    review check_e953b6735b21_1 e = .allSupported ↔ aligned check_e953b6735b21_1 e :=
  allSupported_iff check_e953b6735b21_1 e
example : tests check_e953b6735b21_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第一条（节选）　为了防治扬尘污染，改善大气质量，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》、《湖北省大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_07c1cb5ad336_1 : Rule :=
  ⟨"防治扬尘污染", "改善大气质量", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《湖北省大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_07c1cb5ad336_1 (e : Evidence) :
    review check_07c1cb5ad336_1 e = .allSupported ↔ aligned check_07c1cb5ad336_1 e :=
  allSupported_iff check_07c1cb5ad336_1 e
example : tests check_07c1cb5ad336_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第一条（节选）　为了加强湖泊保护，推进生态文明建设，促进绿色发展，根据《中华人民共和国生态环境法典》、《湖北省湖泊保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2def3514f422_1 : Rule :=
  ⟨"加强湖泊保护", "推进生态文明建设", ["促进绿色发展"], (some "根据《中华人民共和国生态环境法典》、《湖北省湖泊保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2def3514f422_1 (e : Evidence) :
    review check_2def3514f422_1 e = .allSupported ↔ aligned check_2def3514f422_1 e :=
  allSupported_iff check_2def3514f422_1 e
example : tests check_2def3514f422_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第一条（节选）　为了促进现代物流业发展，加快国家物流枢纽经济区建设，推动产业转型升级，实现经济高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f56d63836b01_1 : Rule :=
  ⟨"促进现代物流业发展", "加快国家物流枢纽经济区建设", ["推动产业转型升级", "实现经济高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f56d63836b01_1 (e : Evidence) :
    review check_f56d63836b01_1 e = .allSupported ↔ aligned check_f56d63836b01_1 e :=
  allSupported_iff check_f56d63836b01_1 e
example : tests check_f56d63836b01_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第一条（节选）　为了加强长港河生态保护，发挥河道综合效益，促进长江大保护，根据《中华人民共和国水法》、《中华人民共和国长江保护法》、《湖北省水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_749cfb72197b_1 : Rule :=
  ⟨"加强长港河生态保护", "发挥河道综合效益", ["促进长江大保护"], (some "根据《中华人民共和国水法》、《中华人民共和国长江保护法》、《湖北省水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_749cfb72197b_1 (e : Evidence) :
    review check_749cfb72197b_1 e = .allSupported ↔ aligned check_749cfb72197b_1 e :=
  allSupported_iff check_749cfb72197b_1 e
example : tests check_749cfb72197b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第一条（节选）　为了加强餐饮服务业油烟污染防治，改善大气环境质量，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》、《湖北省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_641d34ee6e63_1 : Rule :=
  ⟨"加强餐饮服务业油烟污染防治", "改善大气环境质量", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《湖北省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_641d34ee6e63_1 (e : Evidence) :
    review check_641d34ee6e63_1 e = .allSupported ↔ aligned check_641d34ee6e63_1 e :=
  allSupported_iff check_641d34ee6e63_1 e
example : tests check_641d34ee6e63_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
