import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第一条（节选）　为了加强乌梁素海流域的生态保护，保障生态安全，根据《中华人民共和国生态环境法典》、《中华人民共和国黄河保护法》、《内蒙古自治区建设我国北方重要生态安全屏障促进条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_48e279dddc45_1 : Rule :=
  ⟨"加强乌梁素海流域的生态保护", "保障生态安全", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国黄河保护法》、《内蒙古自治区建设我国北方重要生态安全屏障促进条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_48e279dddc45_1 (e : Evidence) :
    review check_48e279dddc45_1 e = .allSupported ↔ aligned check_48e279dddc45_1 e :=
  allSupported_iff check_48e279dddc45_1 e
example : tests check_48e279dddc45_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第一条（节选）　为了规范巴彦淖尔市人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d40e41838301_1 : Rule :=
  ⟨"规范巴彦淖尔市人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d40e41838301_1 (e : Evidence) :
    review check_d40e41838301_1 e = .allSupported ↔ aligned check_d40e41838301_1 e :=
  allSupported_iff check_d40e41838301_1 e
example : tests check_d40e41838301_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第一条（节选）　为了加强农田灌溉用水管理，推进水资源节约集约利用，提高水资源利用效率，保障农业可持续发展，根据《中华人民共和国水法》、《中华人民共和国黄河保护法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9230279037de_1 : Rule :=
  ⟨"加强农田灌溉用水管理", "推进水资源节约集约利用", ["提高水资源利用效率", "保障农业可持续发展"], (some "根据《中华人民共和国水法》、《中华人民共和国黄河保护法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9230279037de_1 (e : Evidence) :
    review check_9230279037de_1 e = .allSupported ↔ aligned check_9230279037de_1 e :=
  allSupported_iff check_9230279037de_1 e
example : tests check_9230279037de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第一条（节选）　为了规范城市客运交通秩序，加强城市客运交通管理，保障运营安全，提高服务质量，维护乘客、经营者和从业人员的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b15b544c0e05_1 : Rule :=
  ⟨"规范城市客运交通秩序", "加强城市客运交通管理", ["保障运营安全", "提高服务质量", "维护乘客、经营者和从业人员的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b15b544c0e05_1 (e : Evidence) :
    review check_b15b544c0e05_1 e = .allSupported ↔ aligned check_b15b544c0e05_1 e :=
  allSupported_iff check_b15b544c0e05_1 e
example : tests check_b15b544c0e05_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、文明、美丽的城市环境，根据国务院《城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_08783636acd4_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、文明、美丽的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_08783636acd4_1 (e : Evidence) :
    review check_08783636acd4_1 e = .allSupported ↔ aligned check_08783636acd4_1 e :=
  allSupported_iff check_08783636acd4_1 e
example : tests check_08783636acd4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第一条（节选）　为了加强巴彦淖尔市河套灌区（下称灌区）水利工程的科学管理和有效保护，保障水利工程正常运行，充分发挥水利工程综合效益，根据《中华人民共和国水法》、国务院《农田水利条例》等法律、法规，结合灌区实际，制定本条例。
并列立法目的与制定依据
-/
def check_846b11b91c01_1 : Rule :=
  ⟨"加强巴彦淖尔市河套灌区（下称灌区）水利工程的科学管理和有效保护", "保障水利工程正常运行", ["充分发挥水利工程综合效益"], (some "根据《中华人民共和国水法》、国务院《农田水利条例》等法律、法规"), (some "结合灌区实际")⟩
theorem rule_846b11b91c01_1 (e : Evidence) :
    review check_846b11b91c01_1 e = .allSupported ↔ aligned check_846b11b91c01_1 e :=
  allSupported_iff check_846b11b91c01_1 e
example : tests check_846b11b91c01_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴彦淖尔市阴山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
原文节选
第一条（节选）　为了继承中华民族优秀文化遗产，保护巴彦淖尔市阴山岩画（以下简称阴山岩画），促进科学研究，根据《中华人民共和国文物保护法》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fdd9be111385_1 : Rule :=
  ⟨"继承中华民族优秀文化遗产", "保护巴彦淖尔市阴山岩画（以下简称阴山岩画）", ["促进科学研究"], (some "根据《中华人民共和国文物保护法》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_fdd9be111385_1 (e : Evidence) :
    review check_fdd9be111385_1 e = .allSupported ↔ aligned check_fdd9be111385_1 e :=
  allSupported_iff check_fdd9be111385_1 e
example : tests check_fdd9be111385_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，维护公众生命安全和身体健康，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《内蒙古自治区饮用水水源保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_53f7e8d3f7b3_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", ["维护公众生命安全和身体健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《内蒙古自治区饮用水水源保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_53f7e8d3f7b3_1 (e : Evidence) :
    review check_53f7e8d3f7b3_1 e = .allSupported ↔ aligned check_53f7e8d3f7b3_1 e :=
  allSupported_iff check_53f7e8d3f7b3_1 e
example : tests check_53f7e8d3f7b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
