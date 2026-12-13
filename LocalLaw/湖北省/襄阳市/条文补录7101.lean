import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第一条（节选）　为了加强襄阳古城的保护、管理和利用，传承优秀历史文化，促进可持续发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_afa446c5bbe6_1 : Rule :=
  ⟨"加强襄阳古城的保护、管理和利用", "传承优秀历史文化", ["促进可持续发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_afa446c5bbe6_1 (e : Evidence) :
    review check_afa446c5bbe6_1 e = .allSupported ↔ aligned check_afa446c5bbe6_1 e :=
  allSupported_iff check_afa446c5bbe6_1 e
example : tests check_afa446c5bbe6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文节选
第一条（节选）　为了加强襄阳古城墙保护，规范古城墙合理利用，传承优秀历史文化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7613adcc27f1_1 : Rule :=
  ⟨"加强襄阳古城墙保护", "规范古城墙合理利用", ["传承优秀历史文化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7613adcc27f1_1 (e : Evidence) :
    review check_7613adcc27f1_1 e = .allSupported ↔ aligned check_7613adcc27f1_1 e :=
  allSupported_iff check_7613adcc27f1_1 e
example : tests check_7613adcc27f1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，建立和完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进法治襄阳建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《湖北省人民代表大会及其常务委员会立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4fa823215d34_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "建立和完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进法治襄阳建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《湖北省人民代表大会及其常务委员会立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_4fa823215d34_1 (e : Evidence) :
    review check_4fa823215d34_1 e = .allSupported ↔ aligned check_4fa823215d34_1 e :=
  allSupported_iff check_4fa823215d34_1 e
example : tests check_4fa823215d34_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第一条（节选）　为了加强和规范农村生活垃圾治理，改善农村人居环境，促进美丽乡村建设，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b262f58a21a_1 : Rule :=
  ⟨"加强和规范农村生活垃圾治理", "改善农村人居环境", ["促进美丽乡村建设"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_3b262f58a21a_1 (e : Evidence) :
    review check_3b262f58a21a_1 e = .allSupported ↔ aligned check_3b262f58a21a_1 e :=
  allSupported_iff check_3b262f58a21a_1 e
example : tests check_3b262f58a21a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第一条（节选）　为了加强古山寨保护，传承和弘扬优秀历史文化，根据《中华人民共和国文物保护法》《湖北省实施〈中华人民共和国文物保护法〉办法》等有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_16098b8f2cf0_1 : Rule :=
  ⟨"加强古山寨保护", "传承和弘扬优秀历史文化", [], (some "根据《中华人民共和国文物保护法》《湖北省实施〈中华人民共和国文物保护法〉办法》等有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_16098b8f2cf0_1 (e : Evidence) :
    review check_16098b8f2cf0_1 e = .allSupported ↔ aligned check_16098b8f2cf0_1 e :=
  allSupported_iff check_16098b8f2cf0_1 e
example : tests check_16098b8f2cf0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第一条（节选）　为了防治建筑垃圾污染环境，维护城市市容环境卫生，推进生态文明建设和经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_98cb4917326c_1 : Rule :=
  ⟨"防治建筑垃圾污染环境", "维护城市市容环境卫生", ["推进生态文明建设和经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_98cb4917326c_1 (e : Evidence) :
    review check_98cb4917326c_1 e = .allSupported ↔ aligned check_98cb4917326c_1 e :=
  allSupported_iff check_98cb4917326c_1 e
example : tests check_98cb4917326c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第一条（节选）　为了加强城市生活垃圾治理，推进生活垃圾减量化、资源化、无害化，促进生态文明建设，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》、《湖北省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c79171b821f6_1 : Rule :=
  ⟨"加强城市生活垃圾治理", "推进生活垃圾减量化、资源化、无害化", ["促进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》、《湖北省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c79171b821f6_1 (e : Evidence) :
    review check_c79171b821f6_1 e = .allSupported ↔ aligned check_c79171b821f6_1 e :=
  allSupported_iff check_c79171b821f6_1 e
example : tests check_c79171b821f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第一条（节选）　为了保护和改善本市汉江流域水环境，防治水污染，保障水生态安全，促进生态文明建设和经济社会可持续发展，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2abe3c5e78cf_1 : Rule :=
  ⟨"保护和改善本市汉江流域水环境", "防治水污染", ["保障水生态安全", "促进生态文明建设和经济社会可持续发展"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_2abe3c5e78cf_1 (e : Evidence) :
    review check_2abe3c5e78cf_1 e = .allSupported ↔ aligned check_2abe3c5e78cf_1 e :=
  allSupported_iff check_2abe3c5e78cf_1 e
example : tests check_2abe3c5e78cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第一条（节选）　为了保护和改善沮漳河流域生态环境，推进流域综合治理和统筹发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_44290cc1c61a_1 : Rule :=
  ⟨"保护和改善沮漳河流域生态环境", "推进流域综合治理和统筹发展", ["实现人与自然和谐共生"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_44290cc1c61a_1 (e : Evidence) :
    review check_44290cc1c61a_1 e = .allSupported ↔ aligned check_44290cc1c61a_1 e :=
  allSupported_iff check_44290cc1c61a_1 e
example : tests check_44290cc1c61a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第一条（节选）　为了加强和规范海绵城市建设管理，增强城市防洪排涝能力，构建生态、安全、可持续的水循环系统，保护和改善城市生态环境，促进人与自然和谐发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc82e1c760da_1 : Rule :=
  ⟨"加强和规范海绵城市建设管理", "增强城市防洪排涝能力", ["构建生态、安全、可持续的水循环系统", "保护和改善城市生态环境", "促进人与自然和谐发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bc82e1c760da_1 (e : Evidence) :
    review check_bc82e1c760da_1 e = .allSupported ↔ aligned check_bc82e1c760da_1 e :=
  allSupported_iff check_bc82e1c760da_1 e
example : tests check_bc82e1c760da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第一条（节选）　为了规范电动自行车管理，维护道路交通秩序，引导文明出行，预防和减少道路交通事故，保障人民人身和财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《湖北省实施〈中华人民共和国道路交通安全法〉办法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_21b60e3b6c96_1 : Rule :=
  ⟨"规范电动自行车管理", "维护道路交通秩序", ["引导文明出行", "预防和减少道路交通事故", "保障人民人身和财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《湖北省实施〈中华人民共和国道路交通安全法〉办法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_21b60e3b6c96_1 (e : Evidence) :
    review check_21b60e3b6c96_1 e = .allSupported ↔ aligned check_21b60e3b6c96_1 e :=
  allSupported_iff check_21b60e3b6c96_1 e
example : tests check_21b60e3b6c96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第一条（节选）　为了加强长渠世界灌溉工程遗产（以下简称长渠遗产）的保护、传承和利用，发挥其灌溉功能和历史文化价值，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_43be02072cd9_1 : Rule :=
  ⟨"加强长渠世界灌溉工程遗产（以下简称长渠遗产）的保护、传承和利用", "发挥其灌溉功能和历史文化价值", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_43be02072cd9_1 (e : Evidence) :
    review check_43be02072cd9_1 e = .allSupported ↔ aligned check_43be02072cd9_1 e :=
  allSupported_iff check_43be02072cd9_1 e
example : tests check_43be02072cd9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强非物质文化遗产保护，根据《中华人民共和国非物质文化遗产法》《湖北省非物质文化遗产条例》等有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0211900403ca_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强非物质文化遗产保护", [], (some "根据《中华人民共和国非物质文化遗产法》《湖北省非物质文化遗产条例》等有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_0211900403ca_1 (e : Evidence) :
    review check_0211900403ca_1 e = .allSupported ↔ aligned check_0211900403ca_1 e :=
  allSupported_iff check_0211900403ca_1 e
example : tests check_0211900403ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《襄阳市鱼梁洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3a6efd4de5
原文节选
第一条（节选）　为了加强鱼梁洲生态保护，发挥城市绿心的生态屏障和生态服务功能，优化城市空间结构，推进生态文明建设，促进经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_af7edc5a3775_1 : Rule :=
  ⟨"加强鱼梁洲生态保护", "发挥城市绿心的生态屏障和生态服务功能", ["优化城市空间结构", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_af7edc5a3775_1 (e : Evidence) :
    review check_af7edc5a3775_1 e = .allSupported ↔ aligned check_af7edc5a3775_1 e :=
  allSupported_iff check_af7edc5a3775_1 e
example : tests check_af7edc5a3775_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
