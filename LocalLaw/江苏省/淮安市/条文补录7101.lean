import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第一条（节选）　为了加强淮安国家历史文化名城保护，传承城市历史文脉，弘扬优秀传统文化，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》、《江苏省历史文化名城名镇保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_97295f9ae7d5_1 : Rule :=
  ⟨"加强淮安国家历史文化名城保护", "传承城市历史文脉", ["弘扬优秀传统文化"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》、《江苏省历史文化名城名镇保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_97295f9ae7d5_1 (e : Evidence) :
    review check_97295f9ae7d5_1 e = .allSupported ↔ aligned check_97295f9ae7d5_1 e :=
  allSupported_iff check_97295f9ae7d5_1 e
example : tests check_97295f9ae7d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第一条（节选）　为了促进乡村人居环境改善，激发乡村发展活力，建设宜居宜业和美乡村，推进乡村振兴，根据《中华人民共和国乡村振兴促进法》《江苏省乡村振兴促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cea68238e033_1 : Rule :=
  ⟨"促进乡村人居环境改善", "激发乡村发展活力", ["建设宜居宜业和美乡村", "推进乡村振兴"], (some "根据《中华人民共和国乡村振兴促进法》《江苏省乡村振兴促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_cea68238e033_1 (e : Evidence) :
    review check_cea68238e033_1 e = .allSupported ↔ aligned check_cea68238e033_1 e :=
  allSupported_iff check_cea68238e033_1 e
example : tests check_cea68238e033_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护物业管理各方的合法权益，营造良好居住环境，促进和谐文明社区建设，根据《中华人民共和国民法典》、国务院《物业管理条例》《江苏省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_103ab5ba880e_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护物业管理各方的合法权益", ["营造良好居住环境", "促进和谐文明社区建设"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》《江苏省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_103ab5ba880e_1 (e : Evidence) :
    review check_103ab5ba880e_1 e = .allSupported ↔ aligned check_103ab5ba880e_1 e :=
  allSupported_iff check_103ab5ba880e_1 e
example : tests check_103ab5ba880e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第一条（节选）　为了加强住宅电梯安全管理，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《江苏省特种设备安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff2e9311b668_1 : Rule :=
  ⟨"加强住宅电梯安全管理", "保障人身和财产安全", [], (some "根据《中华人民共和国特种设备安全法》《江苏省特种设备安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ff2e9311b668_1 (e : Evidence) :
    review check_ff2e9311b668_1 e = .allSupported ↔ aligned check_ff2e9311b668_1 e :=
  allSupported_iff check_ff2e9311b668_1 e
example : tests check_ff2e9311b668_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第一条（节选）　为了加强停车场的规划和建设，规范停车场的使用和管理，改善停车环境和道路通行状况，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_abb0fd635a27_1 : Rule :=
  ⟨"加强停车场的规划和建设", "规范停车场的使用和管理", ["改善停车环境和道路通行状况"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_abb0fd635a27_1 (e : Evidence) :
    review check_abb0fd635a27_1 e = .allSupported ↔ aligned check_abb0fd635a27_1 e :=
  allSupported_iff check_abb0fd635a27_1 e
example : tests check_abb0fd635a27_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第一条（节选）　为了加强农贸市场管理，规范农贸市场秩序，促进农贸市场健康发展，发挥农贸市场服务保障民生功能，依据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_be9b66173cfc_1 : Rule :=
  ⟨"加强农贸市场管理", "规范农贸市场秩序", ["促进农贸市场健康发展", "发挥农贸市场服务保障民生功能"], (some "依据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_be9b66173cfc_1 (e : Evidence) :
    review check_be9b66173cfc_1 e = .allSupported ↔ aligned check_be9b66173cfc_1 e :=
  allSupported_iff check_be9b66173cfc_1 e
example : tests check_be9b66173cfc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第一条（节选）　为了规范制定地方性法规活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_979ba8366144_1 : Rule :=
  ⟨"规范制定地方性法规活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_979ba8366144_1 (e : Evidence) :
    review check_979ba8366144_1 e = .allSupported ↔ aligned check_979ba8366144_1 e :=
  allSupported_iff check_979ba8366144_1 e
example : tests check_979ba8366144_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第一条（节选）　为了保护和改善古淮河生态环境，保障饮用水水源安全，促进经济社会与环境协调发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_886a0c835495_1 : Rule :=
  ⟨"保护和改善古淮河生态环境", "保障饮用水水源安全", ["促进经济社会与环境协调发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_886a0c835495_1 (e : Evidence) :
    review check_886a0c835495_1 e = .allSupported ↔ aligned check_886a0c835495_1 e :=
  allSupported_iff check_886a0c835495_1 e
example : tests check_886a0c835495_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第一条（节选）　为了规范城乡地下管线管理，合理利用地下空间资源，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》《江苏省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_519bd1f33e7f_1 : Rule :=
  ⟨"规范城乡地下管线管理", "合理利用地下空间资源", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》《江苏省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_519bd1f33e7f_1 (e : Evidence) :
    review check_519bd1f33e7f_1 e = .allSupported ↔ aligned check_519bd1f33e7f_1 e :=
  allSupported_iff check_519bd1f33e7f_1 e
example : tests check_519bd1f33e7f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
原文节选
第一条（节选）　为了加强地理标志保护，促进地理标志高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c37894ddbe51_1 : Rule :=
  ⟨"加强地理标志保护", "促进地理标志高质量发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c37894ddbe51_1 (e : Evidence) :
    review check_c37894ddbe51_1 e = .allSupported ↔ aligned check_c37894ddbe51_1 e :=
  allSupported_iff check_c37894ddbe51_1 e
example : tests check_c37894ddbe51_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第一条（节选）　为了加强市容管理，创造和维护整洁、有序、安全、优美、文明的人居环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3abed9de5f4e_1 : Rule :=
  ⟨"加强市容管理", "创造和维护整洁、有序、安全、优美、文明的人居环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3abed9de5f4e_1 (e : Evidence) :
    review check_3abed9de5f4e_1 e = .allSupported ↔ aligned check_3abed9de5f4e_1 e :=
  allSupported_iff check_3abed9de5f4e_1 e
example : tests check_3abed9de5f4e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第一条（节选）　为了加强建筑垃圾管理，促进源头减量、资源化利用和规范化处置，保护和改善生态环境，根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》和《江苏省固体废物污染环境防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_34dc7f8cd778_1 : Rule :=
  ⟨"加强建筑垃圾管理", "促进源头减量、资源化利用和规范化处置", ["保护和改善生态环境"], (some "根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》和《江苏省固体废物污染环境防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_34dc7f8cd778_1 (e : Evidence) :
    review check_34dc7f8cd778_1 e = .allSupported ↔ aligned check_34dc7f8cd778_1 e :=
  allSupported_iff check_34dc7f8cd778_1 e
example : tests check_34dc7f8cd778_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第一条（节选）　为了加强对文物的保护和管理，促进文物合理利用，传承和弘扬优秀传统文化，根据《中华人民共和国文物保护法》《江苏省文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0cf3cf18efbb_1 : Rule :=
  ⟨"加强对文物的保护和管理", "促进文物合理利用", ["传承和弘扬优秀传统文化"], (some "根据《中华人民共和国文物保护法》《江苏省文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0cf3cf18efbb_1 (e : Evidence) :
    review check_0cf3cf18efbb_1 e = .allSupported ↔ aligned check_0cf3cf18efbb_1 e :=
  allSupported_iff check_0cf3cf18efbb_1 e
example : tests check_0cf3cf18efbb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第一条（节选）　为了加强永久性绿地的保护，改善生态环境、优化生活环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9fdb08eda5ed_1 : Rule :=
  ⟨"加强永久性绿地的保护", "改善生态环境、优化生活环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9fdb08eda5ed_1 (e : Evidence) :
    review check_9fdb08eda5ed_1 e = .allSupported ↔ aligned check_9fdb08eda5ed_1 e :=
  allSupported_iff check_9fdb08eda5ed_1 e
example : tests check_9fdb08eda5ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文节选
第一条（节选）　为了加强餐厨垃圾管理，保障食品安全，维护环境卫生，根据《中华人民共和国反食品浪费法》《中华人民共和国固体废物污染环境防治法》《江苏省固体废物污染环境防治条例》《江苏省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_98ee892d7c26_1 : Rule :=
  ⟨"加强餐厨垃圾管理", "保障食品安全", ["维护环境卫生"], (some "根据《中华人民共和国反食品浪费法》《中华人民共和国固体废物污染环境防治法》《江苏省固体废物污染环境防治条例》《江苏省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_98ee892d7c26_1 (e : Evidence) :
    review check_98ee892d7c26_1 e = .allSupported ↔ aligned check_98ee892d7c26_1 e :=
  allSupported_iff check_98ee892d7c26_1 e
example : tests check_98ee892d7c26_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
