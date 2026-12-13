import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第一条（节选）　为了规范我市地方立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_465b776b4f52_1 : Rule :=
  ⟨"规范我市地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的有关规定"), (some "结合本市实际")⟩
theorem rule_465b776b4f52_1 (e : Evidence) :
    review check_465b776b4f52_1 e = .allSupported ↔ aligned check_465b776b4f52_1 e :=
  allSupported_iff check_465b776b4f52_1 e
example : tests check_465b776b4f52_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湘潭市促进科技成果转化若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324bf3fb96bbc
原文节选
第一条（节选）　为了充分发挥本市科教资源优势和科研优势，促进科技成果转化为现实生产力，提高科技成果转化和产业化水平，发展新质生产力，根据《中华人民共和国促进科技成果转化法》《湖南省实施〈中华人民共和国促进科技成果转化法〉办法》《湖南省科学技术进步条例》和有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_a38f84906b29_1 : Rule :=
  ⟨"充分发挥本市科教资源优势和科研优势", "促进科技成果转化为现实生产力", ["提高科技成果转化和产业化水平", "发展新质生产力"], (some "根据《中华人民共和国促进科技成果转化法》《湖南省实施〈中华人民共和国促进科技成果转化法〉办法》《湖南省科学技术进步条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_a38f84906b29_1 (e : Evidence) :
    review check_a38f84906b29_1 e = .allSupported ↔ aligned check_a38f84906b29_1 e :=
  allSupported_iff check_a38f84906b29_1 e
example : tests check_a38f84906b29_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第一条（节选）　为了加强对本市历史建筑和历史文化街区的保护和管理，传承和弘扬湘潭优秀历史文化，促进城乡建设与社会文化协调发展，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_082a4fa46c50_1 : Rule :=
  ⟨"加强对本市历史建筑和历史文化街区的保护和管理", "传承和弘扬湘潭优秀历史文化", ["促进城乡建设与社会文化协调发展"], (some "根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_082a4fa46c50_1 (e : Evidence) :
    review check_082a4fa46c50_1 e = .allSupported ↔ aligned check_082a4fa46c50_1 e :=
  allSupported_iff check_082a4fa46c50_1 e
example : tests check_082a4fa46c50_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第一条（节选）　为了促进城市绿化事业的发展，保护和改善城市生态环境，建设绿色、宜居、美丽湘潭，根据国务院《城市绿化条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ac078019551_1 : Rule :=
  ⟨"促进城市绿化事业的发展", "保护和改善城市生态环境", ["建设绿色、宜居、美丽湘潭"], (some "根据国务院《城市绿化条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5ac078019551_1 (e : Evidence) :
    review check_5ac078019551_1 e = .allSupported ↔ aligned check_5ac078019551_1 e :=
  allSupported_iff check_5ac078019551_1 e
example : tests check_5ac078019551_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，提高公民文明素养和社会文明程度，根据相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d06fbeb054ee_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "提高公民文明素养和社会文明程度", [], (some "根据相关法律法规"), (some "结合本市实际")⟩
theorem rule_d06fbeb054ee_1 (e : Evidence) :
    review check_d06fbeb054ee_1 e = .allSupported ↔ aligned check_d06fbeb054ee_1 e :=
  allSupported_iff check_d06fbeb054ee_1 e
example : tests check_d06fbeb054ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第一条（节选）　为了加强本市村庄规划和建设管理，保护耕地，维护村民合法权益，促进乡村振兴，建设生态宜居美丽乡村，根据相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff5879871bbb_1 : Rule :=
  ⟨"加强本市村庄规划和建设管理", "保护耕地", ["维护村民合法权益", "促进乡村振兴", "建设生态宜居美丽乡村"], (some "根据相关法律法规"), (some "结合本市实际")⟩
theorem rule_ff5879871bbb_1 (e : Evidence) :
    review check_ff5879871bbb_1 e = .allSupported ↔ aligned check_ff5879871bbb_1 e :=
  allSupported_iff check_ff5879871bbb_1 e
example : tests check_ff5879871bbb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第一条（节选）　为了加强爱国卫生工作，促进城乡卫生环境持续改善，提高人民群众健康水平和生活品质，推进健康、幸福、美丽湘潭建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5665a8b31a23_1 : Rule :=
  ⟨"加强爱国卫生工作", "促进城乡卫生环境持续改善", ["提高人民群众健康水平和生活品质", "推进健康、幸福、美丽湘潭建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5665a8b31a23_1 (e : Evidence) :
    review check_5665a8b31a23_1 e = .allSupported ↔ aligned check_5665a8b31a23_1 e :=
  allSupported_iff check_5665a8b31a23_1 e
example : tests check_5665a8b31a23_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第一条（节选）　为了加强韶山灌区工程的管理和保护，合理配置和高效利用水资源，弘扬韶灌精神，促进乡村振兴，根据有关法律法规，结合灌区实际，制定本条例。
并列立法目的与制定依据
-/
def check_21aae30947d7_1 : Rule :=
  ⟨"加强韶山灌区工程的管理和保护", "合理配置和高效利用水资源", ["弘扬韶灌精神", "促进乡村振兴"], (some "根据有关法律法规"), (some "结合灌区实际")⟩
theorem rule_21aae30947d7_1 (e : Evidence) :
    review check_21aae30947d7_1 e = .allSupported ↔ aligned check_21aae30947d7_1 e :=
  allSupported_iff check_21aae30947d7_1 e
example : tests check_21aae30947d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
