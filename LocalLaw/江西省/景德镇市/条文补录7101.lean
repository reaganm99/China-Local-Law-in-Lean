import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第一条（节选）　为了加强城市山体保护，建设人与自然和谐、彰显瓷都山水人文特色的山水园林城市，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》《中华人民共和国森林法》《中华人民共和国环境保护法》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_01a0ac92ed24_1 : Rule :=
  ⟨"加强城市山体保护", "建设人与自然和谐、彰显瓷都山水人文特色的山水园林城市", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》《中华人民共和国森林法》《中华人民共和国环境保护法》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_01a0ac92ed24_1 (e : Evidence) :
    review check_01a0ac92ed24_1 e = .allSupported ↔ aligned check_01a0ac92ed24_1 e :=
  allSupported_iff check_01a0ac92ed24_1 e
example : tests check_01a0ac92ed24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明、有序、宜居的生活和工作环境，根据国务院《城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b059d200837b_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明、有序、宜居的生活和工作环境", [], (some "根据国务院《城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b059d200837b_1 (e : Evidence) :
    review check_b059d200837b_1 e = .allSupported ↔ aligned check_b059d200837b_1 e :=
  allSupported_iff check_b059d200837b_1 e
example : tests check_b059d200837b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第一条（节选）　为了加强对御窑厂遗址的保护管理，继承和弘扬优秀历史文化，发挥文化遗产在经济社会发展中的作用，根据《中华人民共和国文物保护法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8e12f0863989_1 : Rule :=
  ⟨"加强对御窑厂遗址的保护管理", "继承和弘扬优秀历史文化", ["发挥文化遗产在经济社会发展中的作用"], (some "根据《中华人民共和国文物保护法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8e12f0863989_1 (e : Evidence) :
    review check_8e12f0863989_1 e = .allSupported ↔ aligned check_8e12f0863989_1 e :=
  allSupported_iff check_8e12f0863989_1 e
example : tests check_8e12f0863989_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》以及《江西省立法条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f5c889cb55a4_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》以及《江西省立法条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_f5c889cb55a4_1 (e : Evidence) :
    review check_f5c889cb55a4_1 e = .allSupported ↔ aligned check_f5c889cb55a4_1 e :=
  allSupported_iff check_f5c889cb55a4_1 e
example : tests check_f5c889cb55a4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第一条（节选）　为了维护道路交通秩序，预防和减少交通事故，保护人身安全，保护公民、法人和其他组织的财产安全及其他合法权益，提高道路通行效率，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《江西省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_25e421d70eb8_1 : Rule :=
  ⟨"维护道路交通秩序", "预防和减少交通事故", ["保护人身安全", "保护公民、法人和其他组织的财产安全及其他合法权益", "提高道路通行效率"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《江西省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_25e421d70eb8_1 (e : Evidence) :
    review check_25e421d70eb8_1 e = .allSupported ↔ aligned check_25e421d70eb8_1 e :=
  allSupported_iff check_25e421d70eb8_1 e
example : tests check_25e421d70eb8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第一条（节选）　为了推进景德镇国家陶瓷文化传承创新试验区建设，促进景德镇市陶瓷文化的保护、传承、创新和发展，根据《中华人民共和国非物质文化遗产法》《中华人民共和国文物保护法》《江西省非物质文化遗产条例》《江西省文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b8a3df69929_1 : Rule :=
  ⟨"推进景德镇国家陶瓷文化传承创新试验区建设", "促进景德镇市陶瓷文化的保护、传承、创新和发展", [], (some "根据《中华人民共和国非物质文化遗产法》《中华人民共和国文物保护法》《江西省非物质文化遗产条例》《江西省文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1b8a3df69929_1 (e : Evidence) :
    review check_1b8a3df69929_1 e = .allSupported ↔ aligned check_1b8a3df69929_1 e :=
  allSupported_iff check_1b8a3df69929_1 e
example : tests check_1b8a3df69929_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第一条（节选）　为了加强对景德镇市高岭-瑶里风景名胜区（以下简称风景名胜区）的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》《历史文化名城名镇名村保护条例》和其他有关法律、法规的规定，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_c261f9d6802e_1 : Rule :=
  ⟨"加强对景德镇市高岭-瑶里风景名胜区（以下简称风景名胜区）的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》《历史文化名城名镇名村保护条例》和其他有关法律、法规的规定"), (some "结合实际")⟩
theorem rule_c261f9d6802e_1 (e : Evidence) :
    review check_c261f9d6802e_1 e = .allSupported ↔ aligned check_c261f9d6802e_1 e :=
  allSupported_iff check_c261f9d6802e_1 e
example : tests check_c261f9d6802e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
