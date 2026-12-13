import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《湖北省人民代表大会及其常务委员会立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d26e9c8970b_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《湖北省人民代表大会及其常务委员会立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_8d26e9c8970b_1 (e : Evidence) :
    review check_8d26e9c8970b_1 e = .allSupported ↔ aligned check_8d26e9c8970b_1 e :=
  allSupported_iff check_8d26e9c8970b_1 e
example : tests check_8d26e9c8970b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第一条（节选）　为了规范住宅小区物业服务和管理活动，维护业主、物业使用人和物业服务人的合法权益，营造良好的工作和生活环境，根据《中华人民共和国民法典》、《物业管理条例》和《湖北省物业服务和管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f1658a0f6288_1 : Rule :=
  ⟨"规范住宅小区物业服务和管理活动", "维护业主、物业使用人和物业服务人的合法权益", ["营造良好的工作和生活环境"], (some "根据《中华人民共和国民法典》、《物业管理条例》和《湖北省物业服务和管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_f1658a0f6288_1 (e : Evidence) :
    review check_f1658a0f6288_1 e = .allSupported ↔ aligned check_f1658a0f6288_1 e :=
  allSupported_iff check_f1658a0f6288_1 e
example : tests check_f1658a0f6288_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第一条（节选）　为了积极应对人口老龄化，健全基本养老服务体系，推动养老事业和养老产业协同发展，改善人民生活品质，根据《中华人民共和国老年人权益保障法》《湖北省实施〈中华人民共和国老年人权益保障法〉办法》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2fd93f15a258_1 : Rule :=
  ⟨"积极应对人口老龄化", "健全基本养老服务体系", ["推动养老事业和养老产业协同发展", "改善人民生活品质"], (some "根据《中华人民共和国老年人权益保障法》《湖北省实施〈中华人民共和国老年人权益保障法〉办法》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_2fd93f15a258_1 (e : Evidence) :
    review check_2fd93f15a258_1 e = .allSupported ↔ aligned check_2fd93f15a258_1 e :=
  allSupported_iff check_2fd93f15a258_1 e
example : tests check_2fd93f15a258_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第一条（节选）　为了加强古树名木的保护，传承历史文化，促进生态文明建设，根据《中华人民共和国森林法》、《古树名木保护条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a9fe1ffa936_1 : Rule :=
  ⟨"加强古树名木的保护", "传承历史文化", ["促进生态文明建设"], (some "根据《中华人民共和国森林法》、《古树名木保护条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0a9fe1ffa936_1 (e : Evidence) :
    review check_0a9fe1ffa936_1 e = .allSupported ↔ aligned check_0a9fe1ffa936_1 e :=
  allSupported_iff check_0a9fe1ffa936_1 e
example : tests check_0a9fe1ffa936_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，创造整洁、优美、文明、宜居的城市环境，根据国务院《城市市容和环境卫生管理条例》和《湖北省城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a8c5ce4c918_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明、宜居的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》和《湖北省城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4a8c5ce4c918_1 (e : Evidence) :
    review check_4a8c5ce4c918_1 e = .allSupported ↔ aligned check_4a8c5ce4c918_1 e :=
  allSupported_iff check_4a8c5ce4c918_1 e
example : tests check_4a8c5ce4c918_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第一条（节选）　为了推进和规范既有住宅加装电梯工作，完善既有住宅使用功能，改善居住条件，方便居民生活，适应人口老龄化和经济社会发展需求，根据《中华人民共和国民法典》、《中华人民共和国无障碍环境建设法》、《中华人民共和国特种设备安全法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b64ef0f7cd7_1 : Rule :=
  ⟨"推进和规范既有住宅加装电梯工作", "完善既有住宅使用功能", ["改善居住条件", "方便居民生活", "适应人口老龄化和经济社会发展需求"], (some "根据《中华人民共和国民法典》、《中华人民共和国无障碍环境建设法》、《中华人民共和国特种设备安全法》等法律法规"), (some "结合本市实际")⟩
theorem rule_9b64ef0f7cd7_1 (e : Evidence) :
    review check_9b64ef0f7cd7_1 e = .allSupported ↔ aligned check_9b64ef0f7cd7_1 e :=
  allSupported_iff check_9b64ef0f7cd7_1 e
example : tests check_9b64ef0f7cd7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第一条（节选）　为了防治畜禽养殖污染，推进畜禽养殖废弃物的综合利用和无害化处理，促进畜禽养殖业绿色发展，保护和改善环境，保障公众健康，根据《中华人民共和国生态环境法典》、《畜禽规模养殖污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d3924ce6023_1 : Rule :=
  ⟨"防治畜禽养殖污染", "推进畜禽养殖废弃物的综合利用和无害化处理", ["促进畜禽养殖业绿色发展", "保护和改善环境", "保障公众健康"], (some "根据《中华人民共和国生态环境法典》、《畜禽规模养殖污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_6d3924ce6023_1 (e : Evidence) :
    review check_6d3924ce6023_1 e = .allSupported ↔ aligned check_6d3924ce6023_1 e :=
  allSupported_iff check_6d3924ce6023_1 e
example : tests check_6d3924ce6023_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第一条（节选）　为了保护和改善白莲河库区水环境，防治水污染，保障饮用水安全，促进库区生态保护和绿色发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4d5783b3d225_1 : Rule :=
  ⟨"保护和改善白莲河库区水环境", "防治水污染", ["保障饮用水安全", "促进库区生态保护和绿色发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规"), (some "结合本市实际")⟩
theorem rule_4d5783b3d225_1 (e : Evidence) :
    review check_4d5783b3d225_1 e = .allSupported ↔ aligned check_4d5783b3d225_1 e :=
  allSupported_iff check_4d5783b3d225_1 e
example : tests check_4d5783b3d225_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第一条（节选）　为加强革命遗址遗迹保护，传承和弘扬革命文化，根据《中华人民共和国文物保护法》《湖北省实施〈中华人民共和国文物保护法〉办法》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b8fcd4debff_1 : Rule :=
  ⟨"加强革命遗址遗迹保护", "传承和弘扬革命文化", [], (some "根据《中华人民共和国文物保护法》《湖北省实施〈中华人民共和国文物保护法〉办法》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_4b8fcd4debff_1 (e : Evidence) :
    review check_4b8fcd4debff_1 e = .allSupported ↔ aligned check_4b8fcd4debff_1 e :=
  allSupported_iff check_4b8fcd4debff_1 e
example : tests check_4b8fcd4debff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
