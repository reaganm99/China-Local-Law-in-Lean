import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第一条（节选）　为了保护和改善三都澳海域环境，保护海洋资源，防治污染损害，维护生态平衡，保障人体健康，促进经济和社会可持续发展，根据《中华人民共和国生态环境法典》《福建省海洋环境保护条例》等法律、法规，结合三都澳海域环境的实际，制定本条例。
并列立法目的与制定依据
-/
def check_a22f20a4fa58_1 : Rule :=
  ⟨"保护和改善三都澳海域环境", "保护海洋资源", ["防治污染损害", "维护生态平衡", "保障人体健康", "促进经济和社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《福建省海洋环境保护条例》等法律、法规"), (some "结合三都澳海域环境的实际")⟩
theorem rule_a22f20a4fa58_1 (e : Evidence) :
    review check_a22f20a4fa58_1 e = .allSupported ↔ aligned check_a22f20a4fa58_1 e :=
  allSupported_iff check_a22f20a4fa58_1 e
example : tests check_a22f20a4fa58_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量和效率，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《福建省人民代表大会及其常务委员会立法条例》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_be098a8d2e5b_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量和效率", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《福建省人民代表大会及其常务委员会立法条例》的规定"), (some "结合本市实际")⟩
theorem rule_be098a8d2e5b_1 (e : Evidence) :
    review check_be098a8d2e5b_1 e = .allSupported ↔ aligned check_be098a8d2e5b_1 e :=
  allSupported_iff check_be098a8d2e5b_1 e
example : tests check_be098a8d2e5b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第一条（节选）　为了防治噪声污染，保障公众健康和生态环境权益，保护和改善生活环境，维护社会和谐，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b1ed619d3fc4_1 : Rule :=
  ⟨"防治噪声污染", "保障公众健康和生态环境权益", ["保护和改善生活环境", "维护社会和谐", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b1ed619d3fc4_1 (e : Evidence) :
    review check_b1ed619d3fc4_1 e = .allSupported ↔ aligned check_b1ed619d3fc4_1 e :=
  allSupported_iff check_b1ed619d3fc4_1 e
example : tests check_b1ed619d3fc4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第一条（节选）　为了规范停车场的规划、建设、使用和管理，改善停车状况，提升城市交通管理水平，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9fa9361329b2_1 : Rule :=
  ⟨"规范停车场的规划、建设、使用和管理", "改善停车状况", ["提升城市交通管理水平"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_9fa9361329b2_1 (e : Evidence) :
    review check_9fa9361329b2_1 e = .allSupported ↔ aligned check_9fa9361329b2_1 e :=
  allSupported_iff check_9fa9361329b2_1 e
example : tests check_9fa9361329b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第一条（节选）　为了加强我市幼儿园规划建设，促进学前教育事业健康发展，根据《中华人民共和国教育法》《中华人民共和国城乡规划法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa29410bbfca_1 : Rule :=
  ⟨"加强我市幼儿园规划建设", "促进学前教育事业健康发展", [], (some "根据《中华人民共和国教育法》《中华人民共和国城乡规划法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_aa29410bbfca_1 (e : Evidence) :
    review check_aa29410bbfca_1 e = .allSupported ↔ aligned check_aa29410bbfca_1 e :=
  allSupported_iff check_aa29410bbfca_1 e
example : tests check_aa29410bbfca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第一条（节选）　为了规范户外广告和招牌的规划、设置与管理，科学合理利用城市空间资源，提升城市品质，根据《中华人民共和国城乡规划法》《中华人民共和国广告法》、国务院《城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8469af3207e6_1 : Rule :=
  ⟨"规范户外广告和招牌的规划、设置与管理", "科学合理利用城市空间资源", ["提升城市品质"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国广告法》、国务院《城市市容和环境卫生管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_8469af3207e6_1 (e : Evidence) :
    review check_8469af3207e6_1 e = .allSupported ↔ aligned check_8469af3207e6_1 e :=
  allSupported_iff check_8469af3207e6_1 e
example : tests check_8469af3207e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第一条（节选）　为了加强对宁德市木拱廊桥的保护与管理，促进木拱桥传统营造技艺的传承和发展，弘扬中华优秀传统文化，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》和《福建省文物保护管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f7454a102f4_1 : Rule :=
  ⟨"加强对宁德市木拱廊桥的保护与管理", "促进木拱桥传统营造技艺的传承和发展", ["弘扬中华优秀传统文化"], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》和《福建省文物保护管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1f7454a102f4_1 (e : Evidence) :
    review check_1f7454a102f4_1 e = .allSupported ↔ aligned check_1f7454a102f4_1 e :=
  allSupported_iff check_1f7454a102f4_1 e
example : tests check_1f7454a102f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，预防、减少交通事故和火灾事故，保障人民生命财产安全，根据《中华人民共和国道路交通安全法》《福建省实施〈中华人民共和国道路交通安全法〉办法》等法律法规的规定，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1663955cf742_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["预防、减少交通事故和火灾事故", "保障人民生命财产安全"], (some "根据《中华人民共和国道路交通安全法》《福建省实施〈中华人民共和国道路交通安全法〉办法》等法律法规的规定"), (some "结合我市实际")⟩
theorem rule_1663955cf742_1 (e : Evidence) :
    review check_1663955cf742_1 e = .allSupported ↔ aligned check_1663955cf742_1 e :=
  allSupported_iff check_1663955cf742_1 e
example : tests check_1663955cf742_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第一条（节选）　为了继承和弘扬中华优秀传统文化，加强畲族文化的保护、传承和发展，促进民族团结与进步，根据《中华人民共和国非物质文化遗产法》、《福建省民族民间文化保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d8a11a7b0d59_1 : Rule :=
  ⟨"继承和弘扬中华优秀传统文化", "加强畲族文化的保护、传承和发展", ["促进民族团结与进步"], (some "根据《中华人民共和国非物质文化遗产法》、《福建省民族民间文化保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d8a11a7b0d59_1 (e : Evidence) :
    review check_d8a11a7b0d59_1 e = .allSupported ↔ aligned check_d8a11a7b0d59_1 e :=
  allSupported_iff check_d8a11a7b0d59_1 e
example : tests check_d8a11a7b0d59_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第一条（节选）　为了规范和促进矛盾纠纷多元化解工作，保障人民群众合法权益，推进社会治理体系和治理能力现代化，维护社会和谐稳定，根据《中华人民共和国人民调解法》、《福建省平安建设条例》、《福建省多元化解纠纷条例》及相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc412dd96e5b_1 : Rule :=
  ⟨"规范和促进矛盾纠纷多元化解工作", "保障人民群众合法权益", ["推进社会治理体系和治理能力现代化", "维护社会和谐稳定"], (some "根据《中华人民共和国人民调解法》、《福建省平安建设条例》、《福建省多元化解纠纷条例》及相关法律、法规"), (some "结合本市实际")⟩
theorem rule_cc412dd96e5b_1 (e : Evidence) :
    review check_cc412dd96e5b_1 e = .allSupported ↔ aligned check_cc412dd96e5b_1 e :=
  allSupported_iff check_cc412dd96e5b_1 e
example : tests check_cc412dd96e5b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第一条（节选）　为了加强霍童溪流域生态环境保护，促进流域内生态文明建设和经济社会全面协调可持续发展，根据《中华人民共和国生态环境法典》《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7d4f54d272e5_1 : Rule :=
  ⟨"加强霍童溪流域生态环境保护", "促进流域内生态文明建设和经济社会全面协调可持续发展", [], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7d4f54d272e5_1 (e : Evidence) :
    review check_7d4f54d272e5_1 e = .allSupported ↔ aligned check_7d4f54d272e5_1 e :=
  allSupported_iff check_7d4f54d272e5_1 e
example : tests check_7d4f54d272e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水安全和城乡居民身体健康，根据《中华人民共和国生态环境法典》《中华人民共和国水法》《福建省水污染防治条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d7fa16089cf9_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障饮用水安全和城乡居民身体健康", [], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》《福建省水污染防治条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_d7fa16089cf9_1 (e : Evidence) :
    review check_d7fa16089cf9_1 e = .allSupported ↔ aligned check_d7fa16089cf9_1 e :=
  allSupported_iff check_d7fa16089cf9_1 e
example : tests check_d7fa16089cf9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
