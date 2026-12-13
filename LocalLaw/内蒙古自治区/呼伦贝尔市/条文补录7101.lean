import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第一条（节选）　为了实施乡村振兴战略，推动生态文明建设，改善乡村人居环境，建设宜居宜业和美乡村，促进社会文明进步，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_23f7c63f326b_1 : Rule :=
  ⟨"实施乡村振兴战略", "推动生态文明建设", ["改善乡村人居环境", "建设宜居宜业和美乡村", "促进社会文明进步"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_23f7c63f326b_1 (e : Evidence) :
    review check_23f7c63f326b_1 e = .allSupported ↔ aligned check_23f7c63f326b_1 e :=
  allSupported_iff check_23f7c63f326b_1 e
example : tests check_23f7c63f326b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第一条（节选）　为了规范呼伦贝尔市人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_84393de6381b_1 : Rule :=
  ⟨"规范呼伦贝尔市人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_84393de6381b_1 (e : Evidence) :
    review check_84393de6381b_1 e = .allSupported ↔ aligned check_84393de6381b_1 e :=
  allSupported_iff check_84393de6381b_1 e
example : tests check_84393de6381b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第一条（节选）　为了加强对历史建筑的保护，传承弘扬中华优秀传统文化，根据国务院《历史文化名城名镇名村保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52afc730ab25_1 : Rule :=
  ⟨"加强对历史建筑的保护", "传承弘扬中华优秀传统文化", [], (some "根据国务院《历史文化名城名镇名村保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_52afc730ab25_1 (e : Evidence) :
    review check_52afc730ab25_1 e = .allSupported ↔ aligned check_52afc730ab25_1 e :=
  allSupported_iff check_52afc730ab25_1 e
example : tests check_52afc730ab25_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，增强公众文明意识，创造整洁、优美、宜居的城市工作和生活环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b3e344dd748_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "增强公众文明意识", ["创造整洁、优美、宜居的城市工作和生活环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9b3e344dd748_1 (e : Evidence) :
    review check_9b3e344dd748_1 e = .allSupported ↔ aligned check_9b3e344dd748_1 e :=
  allSupported_iff check_9b3e344dd748_1 e
example : tests check_9b3e344dd748_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第一条（节选）　为了推进生态文明建设，加强城镇绿地建设、保护和管理，提高城镇绿化水平，改善城镇人居环境，根据国务院《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_716b915a4f5e_1 : Rule :=
  ⟨"推进生态文明建设", "加强城镇绿地建设、保护和管理", ["提高城镇绿化水平", "改善城镇人居环境"], (some "根据国务院《城市绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_716b915a4f5e_1 (e : Evidence) :
    review check_716b915a4f5e_1 e = .allSupported ↔ aligned check_716b915a4f5e_1 e :=
  allSupported_iff check_716b915a4f5e_1 e
example : tests check_716b915a4f5e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第一条（节选）　为了保护生态环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_41f11edd2e60_1 : Rule :=
  ⟨"保护生态环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_41f11edd2e60_1 (e : Evidence) :
    review check_41f11edd2e60_1 e = .allSupported ↔ aligned check_41f11edd2e60_1 e :=
  allSupported_iff check_41f11edd2e60_1 e
example : tests check_41f11edd2e60_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文节选
第一条（节选）　为了保护海拉尔国家森林公园内樟子松及其生存环境，促进人与自然和谐共生，根据《中华人民共和国森林法》《内蒙古自治区珍稀林木保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4df1c9f4b6f0_1 : Rule :=
  ⟨"保护海拉尔国家森林公园内樟子松及其生存环境", "促进人与自然和谐共生", [], (some "根据《中华人民共和国森林法》《内蒙古自治区珍稀林木保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4df1c9f4b6f0_1 (e : Evidence) :
    review check_4df1c9f4b6f0_1 e = .allSupported ↔ aligned check_4df1c9f4b6f0_1 e :=
  allSupported_iff check_4df1c9f4b6f0_1 e
example : tests check_4df1c9f4b6f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第一条（节选）　为了加强电梯安全管理，预防电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》和国务院《特种设备安全监察条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cfd7fc1dd184_1 : Rule :=
  ⟨"加强电梯安全管理", "预防电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》和国务院《特种设备安全监察条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cfd7fc1dd184_1 (e : Evidence) :
    review check_cfd7fc1dd184_1 e = .allSupported ↔ aligned check_cfd7fc1dd184_1 e :=
  allSupported_iff check_cfd7fc1dd184_1 e
example : tests check_cfd7fc1dd184_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第一条（节选）　为了规范绿色矿山建设与管理，促进矿产资源开发与生态环境保护相协调，根据《中华人民共和国矿产资源法》《内蒙古自治区建设我国北方重要生态安全屏障促进条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9440267c77ff_1 : Rule :=
  ⟨"规范绿色矿山建设与管理", "促进矿产资源开发与生态环境保护相协调", [], (some "根据《中华人民共和国矿产资源法》《内蒙古自治区建设我国北方重要生态安全屏障促进条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9440267c77ff_1 (e : Evidence) :
    review check_9440267c77ff_1 e = .allSupported ↔ aligned check_9440267c77ff_1 e :=
  allSupported_iff check_9440267c77ff_1 e
example : tests check_9440267c77ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第一条（节选）　为了加强集中式饮用水水源保护，保障饮用水安全，维护公众身体健康，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e6a442b04a8_1 : Rule :=
  ⟨"加强集中式饮用水水源保护", "保障饮用水安全", ["维护公众身体健康", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0e6a442b04a8_1 (e : Evidence) :
    review check_0e6a442b04a8_1 e = .allSupported ↔ aligned check_0e6a442b04a8_1 e :=
  allSupported_iff check_0e6a442b04a8_1 e
example : tests check_0e6a442b04a8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第一条（节选）　为了促进非物质文化遗产保护传承，保障非物质文化遗产代表性传承人合法权益，加强对非物质文化遗产代表性传承人监督管理，根据《中华人民共和国非物质文化遗产法》《内蒙古自治区非物质文化遗产保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_091e3df74af0_1 : Rule :=
  ⟨"促进非物质文化遗产保护传承", "保障非物质文化遗产代表性传承人合法权益", ["加强对非物质文化遗产代表性传承人监督管理"], (some "根据《中华人民共和国非物质文化遗产法》《内蒙古自治区非物质文化遗产保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_091e3df74af0_1 (e : Evidence) :
    review check_091e3df74af0_1 e = .allSupported ↔ aligned check_091e3df74af0_1 e :=
  allSupported_iff check_091e3df74af0_1 e
example : tests check_091e3df74af0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
