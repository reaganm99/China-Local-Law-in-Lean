import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第一条（节选）　为了加强不可移动文物的保护，传承中华民族优秀历史文化遗产，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d45f46b5e009_1 : Rule :=
  ⟨"加强不可移动文物的保护", "传承中华民族优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d45f46b5e009_1 (e : Evidence) :
    review check_d45f46b5e009_1 e = .allSupported ↔ aligned check_d45f46b5e009_1 e :=
  allSupported_iff check_d45f46b5e009_1 e
example : tests check_d45f46b5e009_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第一条（节选）　为了加强中小学校、幼儿园规划和建设工作，促进教育事业优质均衡发展，根据《中华人民共和国教育法》、《中华人民共和国义务教育法》、《中华人民共和国城乡规划法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b76a7efce8a9_1 : Rule :=
  ⟨"加强中小学校、幼儿园规划和建设工作", "促进教育事业优质均衡发展", [], (some "根据《中华人民共和国教育法》、《中华人民共和国义务教育法》、《中华人民共和国城乡规划法》等法律法规"), (some "结合本市实际")⟩
theorem rule_b76a7efce8a9_1 (e : Evidence) :
    review check_b76a7efce8a9_1 e = .allSupported ↔ aligned check_b76a7efce8a9_1 e :=
  allSupported_iff check_b76a7efce8a9_1 e
example : tests check_b76a7efce8a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a8ce6c14dde_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_9a8ce6c14dde_1 (e : Evidence) :
    review check_9a8ce6c14dde_1 e = .allSupported ↔ aligned check_9a8ce6c14dde_1 e :=
  allSupported_iff check_9a8ce6c14dde_1 e
example : tests check_9a8ce6c14dde_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第一条（节选）　为了加强停车场的规划和建设，规范停车场的使用和管理，改善停车环境，引导公众绿色出行，促进城市交通协调发展，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_445459cded0a_1 : Rule :=
  ⟨"加强停车场的规划和建设", "规范停车场的使用和管理", ["改善停车环境", "引导公众绿色出行", "促进城市交通协调发展"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_445459cded0a_1 (e : Evidence) :
    review check_445459cded0a_1 e = .allSupported ↔ aligned check_445459cded0a_1 e :=
  allSupported_iff check_445459cded0a_1 e
example : tests check_445459cded0a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第一条（节选）　为了推进乡村振兴战略实施，改善农村牧区人居环境，建设美丽宜居乡村，促进经济可持续发展和社会文明进步，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a31f5ffe9b1_1 : Rule :=
  ⟨"推进乡村振兴战略实施", "改善农村牧区人居环境", ["建设美丽宜居乡村", "促进经济可持续发展和社会文明进步"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1a31f5ffe9b1_1 (e : Evidence) :
    review check_1a31f5ffe9b1_1 e = .allSupported ↔ aligned check_1a31f5ffe9b1_1 e :=
  allSupported_iff check_1a31f5ffe9b1_1 e
example : tests check_1a31f5ffe9b1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第一条（节选）　为了加强城市园林绿化的建设和管理，保护和改善生态环境，建设宜居、生态园林城市，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》、《内蒙古自治区城镇绿化条例》等有关法律、法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e45be31b32d_1 : Rule :=
  ⟨"加强城市园林绿化的建设和管理", "保护和改善生态环境", ["建设宜居、生态园林城市"], (some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》、《内蒙古自治区城镇绿化条例》等有关法律、法规"), (some "结合我市实际")⟩
theorem rule_0e45be31b32d_1 (e : Evidence) :
    review check_0e45be31b32d_1 e = .allSupported ↔ aligned check_0e45be31b32d_1 e :=
  allSupported_iff check_0e45be31b32d_1 e
example : tests check_0e45be31b32d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第一条（节选）　为了保护大气环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b092dfed780c_1 : Rule :=
  ⟨"保护大气环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b092dfed780c_1 (e : Evidence) :
    review check_b092dfed780c_1 e = .allSupported ↔ aligned check_b092dfed780c_1 e :=
  allSupported_iff check_b092dfed780c_1 e
example : tests check_b092dfed780c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第一条（节选）　为了加强天然气开发生态环境保护，防止环境污染和生态破坏，推进生态文明建设，促进经济社会可持续发展，贯彻落实黄河流域生态保护和高质量发展战略，根据《中华人民共和国生态环境法典》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f22cbfba19cb_1 : Rule :=
  ⟨"加强天然气开发生态环境保护", "防止环境污染和生态破坏", ["推进生态文明建设", "促进经济社会可持续发展", "贯彻落实黄河流域生态保护和高质量发展战略"], (some "根据《中华人民共和国生态环境法典》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f22cbfba19cb_1 (e : Evidence) :
    review check_f22cbfba19cb_1 e = .allSupported ↔ aligned check_f22cbfba19cb_1 e :=
  allSupported_iff check_f22cbfba19cb_1 e
example : tests check_f22cbfba19cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第一条（节选）　为了规范居民住宅区消防安全管理，预防火灾和减少火灾危害，提升居民消防安全意识，保护人身和财产安全，维护公共安全，根据《中华人民共和国消防法》、《内蒙古自治区消防条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_15495d608bd7_1 : Rule :=
  ⟨"规范居民住宅区消防安全管理", "预防火灾和减少火灾危害", ["提升居民消防安全意识", "保护人身和财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《内蒙古自治区消防条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_15495d608bd7_1 (e : Evidence) :
    review check_15495d608bd7_1 e = .allSupported ↔ aligned check_15495d608bd7_1 e :=
  allSupported_iff check_15495d608bd7_1 e
example : tests check_15495d608bd7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第一条（节选）　为了建设高水平的平安鄂尔多斯，构建共建共治共享社会治理格局，推进社会治理体系和治理能力现代化，维护社会长治久安，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d709e33ad1e_1 : Rule :=
  ⟨"建设高水平的平安鄂尔多斯", "构建共建共治共享社会治理格局", ["推进社会治理体系和治理能力现代化", "维护社会长治久安"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3d709e33ad1e_1 (e : Evidence) :
    review check_3d709e33ad1e_1 e = .allSupported ↔ aligned check_3d709e33ad1e_1 e :=
  allSupported_iff check_3d709e33ad1e_1 e
example : tests check_3d709e33ad1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第一条（节选）　为了规范政务服务，提高行政效能，优化营商环境，推进法治政府、服务型政府建设，根据国务院《优化营商环境条例》《国务院关于在线政务服务的若干规定》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6e673c210492_1 : Rule :=
  ⟨"规范政务服务", "提高行政效能", ["优化营商环境", "推进法治政府、服务型政府建设"], (some "根据国务院《优化营商环境条例》《国务院关于在线政务服务的若干规定》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6e673c210492_1 (e : Evidence) :
    review check_6e673c210492_1 e = .allSupported ↔ aligned check_6e673c210492_1 e :=
  allSupported_iff check_6e673c210492_1 e
example : tests check_6e673c210492_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第一条（节选）　为了优化民营经济发展环境，维护民营经济组织合法权益，激发民营经济活力和创造力，促进民营经济高质量发展，根据《中华人民共和国中小企业促进法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_031a5ec38e46_1 : Rule :=
  ⟨"优化民营经济发展环境", "维护民营经济组织合法权益", ["激发民营经济活力和创造力", "促进民营经济高质量发展"], (some "根据《中华人民共和国中小企业促进法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_031a5ec38e46_1 (e : Evidence) :
    review check_031a5ec38e46_1 e = .allSupported ↔ aligned check_031a5ec38e46_1 e :=
  allSupported_iff check_031a5ec38e46_1 e
example : tests check_031a5ec38e46_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第一条（节选）　为了合理开发、利用、节约、保护和管理水资源，发挥水资源的综合效益，实现水资源的可持续利用，根据《中华人民共和国水法》《中华人民共和国黄河保护法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_50b22565abb8_1 : Rule :=
  ⟨"合理开发、利用、节约、保护和管理水资源", "发挥水资源的综合效益", ["实现水资源的可持续利用"], (some "根据《中华人民共和国水法》《中华人民共和国黄河保护法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_50b22565abb8_1 (e : Evidence) :
    review check_50b22565abb8_1 e = .allSupported ↔ aligned check_50b22565abb8_1 e :=
  allSupported_iff check_50b22565abb8_1 e
example : tests check_50b22565abb8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第一条（节选）　为了保护生态环境，防治污染和其他公害，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，推进我国北方重要生态安全屏障建设，根据《中华人民共和国生态环境法典》、《内蒙古自治区生态环境保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_acf0f3999ed2_1 : Rule :=
  ⟨"保护生态环境", "防治污染和其他公害", ["保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "建设生态文明", "推进我国北方重要生态安全屏障建设"], (some "根据《中华人民共和国生态环境法典》、《内蒙古自治区生态环境保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_acf0f3999ed2_1 (e : Evidence) :
    review check_acf0f3999ed2_1 e = .allSupported ↔ aligned check_acf0f3999ed2_1 e :=
  allSupported_iff check_acf0f3999ed2_1 e
example : tests check_acf0f3999ed2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障公民人身和财产安全，根据《中华人民共和国特种设备安全法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7071c553e9c2_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障公民人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7071c553e9c2_1 (e : Evidence) :
    review check_7071c553e9c2_1 e = .allSupported ↔ aligned check_7071c553e9c2_1 e :=
  allSupported_iff check_7071c553e9c2_1 e
example : tests check_7071c553e9c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第一条（节选）　为了规范绿色矿山建设与管理，促进矿业绿色、健康、持续发展，根据《中华人民共和国矿产资源法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a2dd4f781f3_1 : Rule :=
  ⟨"规范绿色矿山建设与管理", "促进矿业绿色、健康、持续发展", [], (some "根据《中华人民共和国矿产资源法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4a2dd4f781f3_1 (e : Evidence) :
    review check_4a2dd4f781f3_1 e = .allSupported ↔ aligned check_4a2dd4f781f3_1 e :=
  allSupported_iff check_4a2dd4f781f3_1 e
example : tests check_4a2dd4f781f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第一条（节选）　为了加强集中式饮用水水源保护，保障饮用水安全，维护公众身体健康，根据《中华人民共和国生态环境法典》、《内蒙古自治区饮用水水源保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_97982fe04933_1 : Rule :=
  ⟨"加强集中式饮用水水源保护", "保障饮用水安全", ["维护公众身体健康"], (some "根据《中华人民共和国生态环境法典》、《内蒙古自治区饮用水水源保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_97982fe04933_1 (e : Evidence) :
    review check_97982fe04933_1 e = .allSupported ↔ aligned check_97982fe04933_1 e :=
  allSupported_iff check_97982fe04933_1 e
example : tests check_97982fe04933_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第一条（节选）　为了加强黄河河道管理，保障防洪防凌安全，保护和改善河道生态环境，发挥河道综合功能，推动黄河流域高质量发展，根据《中华人民共和国黄河保护法》、《中华人民共和国水法》、《中华人民共和国河道管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_149fc2916d13_1 : Rule :=
  ⟨"加强黄河河道管理", "保障防洪防凌安全", ["保护和改善河道生态环境", "发挥河道综合功能", "推动黄河流域高质量发展"], (some "根据《中华人民共和国黄河保护法》、《中华人民共和国水法》、《中华人民共和国河道管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_149fc2916d13_1 (e : Evidence) :
    review check_149fc2916d13_1 e = .allSupported ↔ aligned check_149fc2916d13_1 e :=
  allSupported_iff check_149fc2916d13_1 e
example : tests check_149fc2916d13_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
