import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第一条（节选）　为了规范绵阳市人民代表大会及其常务委员会的立法活动，提高地方立法质量，全面推进依法治市，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规，结合绵阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_72594047bd5b_1 : Rule :=
  ⟨"规范绵阳市人民代表大会及其常务委员会的立法活动", "提高地方立法质量", ["全面推进依法治市"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合绵阳市实际")⟩
theorem rule_72594047bd5b_1 (e : Evidence) :
    review check_72594047bd5b_1 e = .allSupported ↔ aligned check_72594047bd5b_1 e :=
  allSupported_iff check_72594047bd5b_1 e
example : tests check_72594047bd5b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第一条（节选）　为了改善农村人居环境，建设宜居宜业和美乡村，根据《中华人民共和国乡村振兴促进法》、《四川省乡村振兴促进条例》、《四川省城乡环境综合治理条例》等有关法律、法规，结合绵阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b618fdf92f3_1 : Rule :=
  ⟨"改善农村人居环境", "建设宜居宜业和美乡村", [], (some "根据《中华人民共和国乡村振兴促进法》、《四川省乡村振兴促进条例》、《四川省城乡环境综合治理条例》等有关法律、法规"), (some "结合绵阳市实际")⟩
theorem rule_6b618fdf92f3_1 (e : Evidence) :
    review check_6b618fdf92f3_1 e = .allSupported ↔ aligned check_6b618fdf92f3_1 e :=
  allSupported_iff check_6b618fdf92f3_1 e
example : tests check_6b618fdf92f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第一条（节选）　为了加强历史建筑和历史文化街区的保护和管理，继承和弘扬优秀历史文化，促进城乡建设与历史文化协调发展，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等相关法律、法规，结合绵阳实际，制定本条例。
并列立法目的与制定依据
-/
def check_08d775fd3901_1 : Rule :=
  ⟨"加强历史建筑和历史文化街区的保护和管理", "继承和弘扬优秀历史文化", ["促进城乡建设与历史文化协调发展"], (some "根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等相关法律、法规"), (some "结合绵阳实际")⟩
theorem rule_08d775fd3901_1 (e : Evidence) :
    review check_08d775fd3901_1 e = .allSupported ↔ aligned check_08d775fd3901_1 e :=
  allSupported_iff check_08d775fd3901_1 e
example : tests check_08d775fd3901_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第一条（节选）　为了加强历史文化遗址的保护，继承优秀历史文化遗产，弘扬优秀传统文化、革命文化和社会主义先进文化，根据《中华人民共和国文物保护法》《四川省红色资源保护传承条例》等有关法律、法规，结合绵阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2bddb678f07_1 : Rule :=
  ⟨"加强历史文化遗址的保护", "继承优秀历史文化遗产", ["弘扬优秀传统文化、革命文化和社会主义先进文化"], (some "根据《中华人民共和国文物保护法》《四川省红色资源保护传承条例》等有关法律、法规"), (some "结合绵阳市实际")⟩
theorem rule_c2bddb678f07_1 (e : Evidence) :
    review check_c2bddb678f07_1 e = .allSupported ↔ aligned check_c2bddb678f07_1 e :=
  allSupported_iff check_c2bddb678f07_1 e
example : tests check_c2bddb678f07_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明、和谐的城市环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_76429ab315e3_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明、和谐的城市环境", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_76429ab315e3_1 (e : Evidence) :
    review check_76429ab315e3_1 e = .allSupported ↔ aligned check_76429ab315e3_1 e :=
  allSupported_iff check_76429ab315e3_1 e
example : tests check_76429ab315e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第一条（节选）　为了保护和改善环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《四川省嘉陵江流域生态环境保护条例》等有关法律法规，结合绵阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_958467b713fd_1 : Rule :=
  ⟨"保护和改善环境", "防治水污染", ["保护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《四川省嘉陵江流域生态环境保护条例》等有关法律法规"), (some "结合绵阳市实际")⟩
theorem rule_958467b713fd_1 (e : Evidence) :
    review check_958467b713fd_1 e = .allSupported ↔ aligned check_958467b713fd_1 e :=
  allSupported_iff check_958467b713fd_1 e
example : tests check_958467b713fd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第一条（节选）　为了规范海绵城市建设管理，保护和改善生态环境，增强城市防洪排涝减灾能力，提高城市发展质量，促进人与自然和谐发展，根据有关法律法规，结合绵阳实际，制定本条例。
并列立法目的与制定依据
-/
def check_660871b695af_1 : Rule :=
  ⟨"规范海绵城市建设管理", "保护和改善生态环境", ["增强城市防洪排涝减灾能力", "提高城市发展质量", "促进人与自然和谐发展"], (some "根据有关法律法规"), (some "结合绵阳实际")⟩
theorem rule_660871b695af_1 (e : Evidence) :
    review check_660871b695af_1 e = .allSupported ↔ aligned check_660871b695af_1 e :=
  allSupported_iff check_660871b695af_1 e
example : tests check_660871b695af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务人等物业管理各方的合法权益，营造安全、舒适、文明、和谐的居住和工作环境，增强人民群众的获得感幸福感安全感，构建共建共治共享的基层社会治理体系，根据《中华人民共和国民法典》《物业管理条例》《四川省物业管理条例》等法律、法规，结合绵阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f64256987074_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业服务人等物业管理各方的合法权益", ["营造安全、舒适、文明、和谐的居住和工作环境", "增强人民群众的获得感幸福感安全感", "构建共建共治共享的基层社会治理体系"], (some "根据《中华人民共和国民法典》《物业管理条例》《四川省物业管理条例》等法律、法规"), (some "结合绵阳市实际")⟩
theorem rule_f64256987074_1 (e : Evidence) :
    review check_f64256987074_1 e = .allSupported ↔ aligned check_f64256987074_1 e :=
  allSupported_iff check_f64256987074_1 e
example : tests check_f64256987074_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第一条（节选）　为了提高社区治理能力和水平，促进社区治理体系和治理能力现代化，建设和谐有序、绿色文明、创新包容、共建共治共享的幸福家园，根据有关法律、法规，结合绵阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e431ec3760cc_1 : Rule :=
  ⟨"提高社区治理能力和水平", "促进社区治理体系和治理能力现代化", ["建设和谐有序、绿色文明、创新包容、共建共治共享的幸福家园"], (some "根据有关法律、法规"), (some "结合绵阳市实际")⟩
theorem rule_e431ec3760cc_1 (e : Evidence) :
    review check_e431ec3760cc_1 e = .allSupported ↔ aligned check_e431ec3760cc_1 e :=
  allSupported_iff check_e431ec3760cc_1 e
example : tests check_e431ec3760cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
