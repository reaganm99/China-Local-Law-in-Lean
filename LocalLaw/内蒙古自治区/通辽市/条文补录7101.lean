import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a8ecf7dec67f_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a8ecf7dec67f_1 (e : Evidence) :
    review check_a8ecf7dec67f_1 e = .allSupported ↔ aligned check_a8ecf7dec67f_1 e :=
  allSupported_iff check_a8ecf7dec67f_1 e
example : tests check_a8ecf7dec67f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文节选
第一条（节选）　为了加强住宅小区公共休闲场地用电安全管理，防范触电、电气火灾等安全事故，保障公民人身和财产安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e446fce4b36b_1 : Rule :=
  ⟨"加强住宅小区公共休闲场地用电安全管理", "防范触电、电气火灾等安全事故", ["保障公民人身和财产安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e446fce4b36b_1 (e : Evidence) :
    review check_e446fce4b36b_1 e = .allSupported ↔ aligned check_e446fce4b36b_1 e :=
  allSupported_iff check_e446fce4b36b_1 e
example : tests check_e446fce4b36b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通辽市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9
原文节选
第一条（节选）　为了防治农用地膜污染，推进农用地膜科学使用和废旧农用地膜回收利用，保护生态环境，促进农业绿色高质量发展，根据《中华人民共和国生态环境法典》、《内蒙古自治区农用薄膜污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_148dcd7dba67_1 : Rule :=
  ⟨"防治农用地膜污染", "推进农用地膜科学使用和废旧农用地膜回收利用", ["保护生态环境", "促进农业绿色高质量发展"], (some "根据《中华人民共和国生态环境法典》、《内蒙古自治区农用薄膜污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_148dcd7dba67_1 (e : Evidence) :
    review check_148dcd7dba67_1 e = .allSupported ↔ aligned check_148dcd7dba67_1 e :=
  allSupported_iff check_148dcd7dba67_1 e
example : tests check_148dcd7dba67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第一条（节选）　为了加强城市供水管理，保障城市生活、生产及公共服务等用水，促进城市供水高质量发展，根据《中华人民共和国水法》、国务院《城市供水条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b196dc35cd1_1 : Rule :=
  ⟨"加强城市供水管理", "保障城市生活、生产及公共服务等用水", ["促进城市供水高质量发展"], (some "根据《中华人民共和国水法》、国务院《城市供水条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4b196dc35cd1_1 (e : Evidence) :
    review check_4b196dc35cd1_1 e = .allSupported ↔ aligned check_4b196dc35cd1_1 e :=
  allSupported_iff check_4b196dc35cd1_1 e
example : tests check_4b196dc35cd1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第一条（节选）　为了加强和规范城市市容和环境卫生管理，增强公众卫生意识，创造整洁、优美、文明、宜居的城市环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a49dbf7bc2f6_1 : Rule :=
  ⟨"加强和规范城市市容和环境卫生管理", "增强公众卫生意识", ["创造整洁、优美、文明、宜居的城市环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a49dbf7bc2f6_1 (e : Evidence) :
    review check_a49dbf7bc2f6_1 e = .allSupported ↔ aligned check_a49dbf7bc2f6_1 e :=
  allSupported_iff check_a49dbf7bc2f6_1 e
example : tests check_a49dbf7bc2f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第一条（节选）　为了加强城市排水管理，保障城市排水设施安全运行，防治水污染和内涝灾害，保障公民生命、财产安全和公共安全，保护生态环境，根据《中华人民共和国生态环境法典》、国务院《城镇排水与污水处理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b81ffa0b4bf9_1 : Rule :=
  ⟨"加强城市排水管理", "保障城市排水设施安全运行", ["防治水污染和内涝灾害", "保障公民生命、财产安全和公共安全", "保护生态环境"], (some "根据《中华人民共和国生态环境法典》、国务院《城镇排水与污水处理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b81ffa0b4bf9_1 (e : Evidence) :
    review check_b81ffa0b4bf9_1 e = .allSupported ↔ aligned check_b81ffa0b4bf9_1 e :=
  allSupported_iff check_b81ffa0b4bf9_1 e
example : tests check_b81ffa0b4bf9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文节选
第一条（节选）　为了加强城市行道树管理，提升道路景观品质，改善城市生态环境，根据国务院《城市绿化条例》、《内蒙古自治区城镇绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d6cce980cd24_1 : Rule :=
  ⟨"加强城市行道树管理", "提升道路景观品质", ["改善城市生态环境"], (some "根据国务院《城市绿化条例》、《内蒙古自治区城镇绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d6cce980cd24_1 (e : Evidence) :
    review check_d6cce980cd24_1 e = .allSupported ↔ aligned check_d6cce980cd24_1 e :=
  allSupported_iff check_d6cce980cd24_1 e
example : tests check_d6cce980cd24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文节选
第一条（节选）　为了保护大气环境，防治大气污染，保障公众健康，建设生态文明，推进人与自然和谐共生，根据《中华人民共和国生态环境法典》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_85a8039595e2_1 : Rule :=
  ⟨"保护大气环境", "防治大气污染", ["保障公众健康", "建设生态文明", "推进人与自然和谐共生"], (some "根据《中华人民共和国生态环境法典》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_85a8039595e2_1 (e : Evidence) :
    review check_85a8039595e2_1 e = .allSupported ↔ aligned check_85a8039595e2_1 e :=
  allSupported_iff check_85a8039595e2_1 e
example : tests check_85a8039595e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文节选
第一条（节选）　为了加强政务服务便民热线的建设和管理，规范诉求办理活动，提升政务服务和社会治理水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fab52d7cb7af_1 : Rule :=
  ⟨"加强政务服务便民热线的建设和管理", "规范诉求办理活动", ["提升政务服务和社会治理水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fab52d7cb7af_1 (e : Evidence) :
    review check_fab52d7cb7af_1 e = .allSupported ↔ aligned check_fab52d7cb7af_1 e :=
  allSupported_iff check_fab52d7cb7af_1 e
example : tests check_fab52d7cb7af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通辽市早夜市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5
原文节选
第一条（节选）　为了规范早夜市管理，促进早夜市健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ca1e47de9c90_1 : Rule :=
  ⟨"规范早夜市管理", "促进早夜市健康发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ca1e47de9c90_1 (e : Evidence) :
    review check_ca1e47de9c90_1 e = .allSupported ↔ aligned check_ca1e47de9c90_1 e :=
  allSupported_iff check_ca1e47de9c90_1 e
example : tests check_ca1e47de9c90_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文节选
第一条（节选）　为了规范校外托管机构管理，保障中小学生（以下简称学生）身心健康和安全成长，根据《中华人民共和国未成年人保护法》、《中华人民共和国食品安全法》、《中华人民共和国消防法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_de3ca5baed3b_1 : Rule :=
  ⟨"规范校外托管机构管理", "保障中小学生（以下简称学生）身心健康和安全成长", [], (some "根据《中华人民共和国未成年人保护法》、《中华人民共和国食品安全法》、《中华人民共和国消防法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_de3ca5baed3b_1 (e : Evidence) :
    review check_de3ca5baed3b_1 e = .allSupported ↔ aligned check_de3ca5baed3b_1 e :=
  allSupported_iff check_de3ca5baed3b_1 e
example : tests check_de3ca5baed3b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华优秀传统文化，推进城乡移风易俗工作法治化，根据《中华人民共和国民法典》《内蒙古自治区文明行为促进条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb92fda25d60_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "传承和弘扬中华优秀传统文化", ["推进城乡移风易俗工作法治化"], (some "根据《中华人民共和国民法典》《内蒙古自治区文明行为促进条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bb92fda25d60_1 (e : Evidence) :
    review check_bb92fda25d60_1 e = .allSupported ↔ aligned check_bb92fda25d60_1 e :=
  allSupported_iff check_bb92fda25d60_1 e
example : tests check_bb92fda25d60_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文节选
第一条（节选）　为了规范罕山国家级自然保护区（以下简称保护区）保护、管理和建设活动，保护重要生态安全屏障，促进生态文明建设，根据《中华人民共和国自然保护区条例》和有关法律、法规，结合保护区实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b0ce4593f62_1 : Rule :=
  ⟨"规范罕山国家级自然保护区（以下简称保护区）保护、管理和建设活动", "保护重要生态安全屏障", ["促进生态文明建设"], (some "根据《中华人民共和国自然保护区条例》和有关法律、法规"), (some "结合保护区实际")⟩
theorem rule_8b0ce4593f62_1 (e : Evidence) :
    review check_8b0ce4593f62_1 e = .allSupported ↔ aligned check_8b0ce4593f62_1 e :=
  allSupported_iff check_8b0ce4593f62_1 e
example : tests check_8b0ce4593f62_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，维护公众健康，建设生态文明，促进人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《内蒙古自治区饮用水水源保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_93acefba464f_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", ["维护公众健康", "建设生态文明", "促进人与自然和谐共生"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《内蒙古自治区饮用水水源保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_93acefba464f_1 (e : Evidence) :
    review check_93acefba464f_1 e = .allSupported ↔ aligned check_93acefba464f_1 e :=
  allSupported_iff check_93acefba464f_1 e
example : tests check_93acefba464f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
