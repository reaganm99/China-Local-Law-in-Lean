import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《辽宁省人民代表大会及其常务委员会立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d22049e413e_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《辽宁省人民代表大会及其常务委员会立法条例》"), (some "结合本市实际")⟩
theorem rule_5d22049e413e_1 (e : Evidence) :
    review check_5d22049e413e_1 e = .allSupported ↔ aligned check_5d22049e413e_1 e :=
  allSupported_iff check_5d22049e413e_1 e
example : tests check_5d22049e413e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第一条（节选）　为了加强城市供热（以下简称供热）管理，提高供热质量，维护热用户（以下简称用户）、供热单位和热源单位的合法权益，保护环境，节约能源，根据《辽宁省城市供热条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f36863c622a0_1 : Rule :=
  ⟨"加强城市供热（以下简称供热）管理", "提高供热质量", ["维护热用户（以下简称用户）、供热单位和热源单位的合法权益", "保护环境", "节约能源"], (some "根据《辽宁省城市供热条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f36863c622a0_1 (e : Evidence) :
    review check_f36863c622a0_1 e = .allSupported ↔ aligned check_f36863c622a0_1 e :=
  allSupported_iff check_f36863c622a0_1 e
example : tests check_f36863c622a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明、宜居的城市环境，根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_91534527b6ac_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明、宜居的城市环境", [], (some "根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_91534527b6ac_1 (e : Evidence) :
    review check_91534527b6ac_1 e = .allSupported ↔ aligned check_91534527b6ac_1 e :=
  allSupported_iff check_91534527b6ac_1 e
example : tests check_91534527b6ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，促进社会主义精神文明和生态文明建设，依据国务院《殡葬管理条例》及有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2973d5493536_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["促进社会主义精神文明和生态文明建设"], (some "依据国务院《殡葬管理条例》及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2973d5493536_1 (e : Evidence) :
    review check_2973d5493536_1 e = .allSupported ↔ aligned check_2973d5493536_1 e :=
  allSupported_iff check_2973d5493536_1 e
example : tests check_2973d5493536_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第一条（节选）　为了规范海绵城市建设和管理，增强城市防涝能力，保护和改善城市生态环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a7647e004743_1 : Rule :=
  ⟨"规范海绵城市建设和管理", "增强城市防涝能力", ["保护和改善城市生态环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a7647e004743_1 (e : Evidence) :
    review check_a7647e004743_1 e = .allSupported ↔ aligned check_a7647e004743_1 e :=
  allSupported_iff check_a7647e004743_1 e
example : tests check_a7647e004743_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第一条（节选）　为了加强渔港和海洋渔业船舶管理，发挥渔港功能，保护渔港和海洋渔业船舶所有者、经营者、从业人员的合法权益，保障海洋渔业生产安全，促进海洋渔业可持续发展，根据《中华人民共和国渔业法》《中华人民共和国海上交通安全法》《中华人民共和国安全生产法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2a5e490a7b2b_1 : Rule :=
  ⟨"加强渔港和海洋渔业船舶管理", "发挥渔港功能", ["保护渔港和海洋渔业船舶所有者、经营者、从业人员的合法权益", "保障海洋渔业生产安全", "促进海洋渔业可持续发展"], (some "根据《中华人民共和国渔业法》《中华人民共和国海上交通安全法》《中华人民共和国安全生产法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2a5e490a7b2b_1 (e : Evidence) :
    review check_2a5e490a7b2b_1 e = .allSupported ↔ aligned check_2a5e490a7b2b_1 e :=
  allSupported_iff check_2a5e490a7b2b_1 e
example : tests check_2a5e490a7b2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第一条（节选）　为了加强生活垃圾分类管理，保护和改善人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9309fe406a6e_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "保护和改善人居环境", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9309fe406a6e_1 (e : Evidence) :
    review check_9309fe406a6e_1 e = .allSupported ↔ aligned check_9309fe406a6e_1 e :=
  allSupported_iff check_9309fe406a6e_1 e
example : tests check_9309fe406a6e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，引导文明出行，预防和减少道路交通事故，保障公民人身和财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国道路交通安全法实施条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e10219e9434_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["引导文明出行", "预防和减少道路交通事故", "保障公民人身和财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国道路交通安全法实施条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0e10219e9434_1 (e : Evidence) :
    review check_0e10219e9434_1 e = .allSupported ↔ aligned check_0e10219e9434_1 e :=
  allSupported_iff check_0e10219e9434_1 e
example : tests check_0e10219e9434_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第一条（节选）　为了防治畜禽养殖污染，推进畜禽养殖废弃物的综合利用和无害化处理，保护和改善生态环境，促进畜禽养殖业转型升级和持续健康发展，根据《中华人民共和国生态环境法典》、《畜禽规模养殖污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52fbd9d273eb_1 : Rule :=
  ⟨"防治畜禽养殖污染", "推进畜禽养殖废弃物的综合利用和无害化处理", ["保护和改善生态环境", "促进畜禽养殖业转型升级和持续健康发展"], (some "根据《中华人民共和国生态环境法典》、《畜禽规模养殖污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_52fbd9d273eb_1 (e : Evidence) :
    review check_52fbd9d273eb_1 e = .allSupported ↔ aligned check_52fbd9d273eb_1 e :=
  allSupported_iff check_52fbd9d273eb_1 e
example : tests check_52fbd9d273eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《葫芦岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3e37ffb
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水水源安全，根据《中华人民共和国生态环境法典》、《辽宁省水污染防治条例》等有关法律、法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b237cb2ebe48_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水水源安全", [], (some "根据《中华人民共和国生态环境法典》、《辽宁省水污染防治条例》等有关法律、法规"), (some "结合我市实际")⟩
theorem rule_b237cb2ebe48_1 (e : Evidence) :
    review check_b237cb2ebe48_1 e = .allSupported ↔ aligned check_b237cb2ebe48_1 e :=
  allSupported_iff check_b237cb2ebe48_1 e
example : tests check_b237cb2ebe48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
