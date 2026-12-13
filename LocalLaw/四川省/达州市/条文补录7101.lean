import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第一条（节选）　为了规范达州市人民代表大会及其常务委员会的立法活动，健全地方立法制度，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规，结合达州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ff67212623f_1 : Rule :=
  ⟨"规范达州市人民代表大会及其常务委员会的立法活动", "健全地方立法制度", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合达州市实际")⟩
theorem rule_3ff67212623f_1 (e : Evidence) :
    review check_3ff67212623f_1 e = .allSupported ↔ aligned check_3ff67212623f_1 e :=
  allSupported_iff check_3ff67212623f_1 e
example : tests check_3ff67212623f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场主体活力，推动经济高质量发展，根据国务院《优化营商环境条例》、《四川省优化营商环境条例》等有关法律、法规，结合达州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3940ffaaecd4_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场主体活力", "推动经济高质量发展"], (some "根据国务院《优化营商环境条例》、《四川省优化营商环境条例》等有关法律、法规"), (some "结合达州市实际")⟩
theorem rule_3940ffaaecd4_1 (e : Evidence) :
    review check_3940ffaaecd4_1 e = .allSupported ↔ aligned check_3940ffaaecd4_1 e :=
  allSupported_iff check_3940ffaaecd4_1 e
example : tests check_3940ffaaecd4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第一条（节选）　为了加强传统村落的保护与利用，维护传统村落风貌，继承优秀历史文化遗产，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》、《四川省城乡规划条例》、《四川省传统村落保护条例》等有关法律、法规的规定，结合达州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d2db3588535e_1 : Rule :=
  ⟨"加强传统村落的保护与利用", "维护传统村落风貌", ["继承优秀历史文化遗产"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》、《四川省城乡规划条例》、《四川省传统村落保护条例》等有关法律、法规的规定"), (some "结合达州市实际")⟩
theorem rule_d2db3588535e_1 (e : Evidence) :
    review check_d2db3588535e_1 e = .allSupported ↔ aligned check_d2db3588535e_1 e :=
  allSupported_iff check_d2db3588535e_1 e
example : tests check_d2db3588535e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第一条（节选）　为了规范农贸市场规划、建设和管理，维护农贸市场经营秩序，促进农贸市场健康发展，根据有关法律、法规，结合达州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f239a5ad7142_1 : Rule :=
  ⟨"规范农贸市场规划、建设和管理", "维护农贸市场经营秩序", ["促进农贸市场健康发展"], (some "根据有关法律、法规"), (some "结合达州市实际")⟩
theorem rule_f239a5ad7142_1 (e : Evidence) :
    review check_f239a5ad7142_1 e = .allSupported ↔ aligned check_f239a5ad7142_1 e :=
  allSupported_iff check_f239a5ad7142_1 e
example : tests check_f239a5ad7142_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第一条（节选）　为了规范城市公共汽车客运活动，保障运营安全，提高服务质量，保护乘客和运营企业合法权益，促进城市公共汽车客运事业健康有序发展，根据有关法律、法规的规定，结合达州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a1349aab887a_1 : Rule :=
  ⟨"规范城市公共汽车客运活动", "保障运营安全", ["提高服务质量", "保护乘客和运营企业合法权益", "促进城市公共汽车客运事业健康有序发展"], (some "根据有关法律、法规的规定"), (some "结合达州市实际")⟩
theorem rule_a1349aab887a_1 (e : Evidence) :
    review check_a1349aab887a_1 e = .allSupported ↔ aligned check_a1349aab887a_1 e :=
  allSupported_iff check_a1349aab887a_1 e
example : tests check_a1349aab887a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第一条（节选）　为了加强对达州市巴遗址遗迹的保护利用，传承和弘扬中华优秀传统文化，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《四川省〈中华人民共和国文物保护法〉实施办法》等法律、法规，结合达州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0938bb995836_1 : Rule :=
  ⟨"加强对达州市巴遗址遗迹的保护利用", "传承和弘扬中华优秀传统文化", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《四川省〈中华人民共和国文物保护法〉实施办法》等法律、法规"), (some "结合达州市实际")⟩
theorem rule_0938bb995836_1 (e : Evidence) :
    review check_0938bb995836_1 e = .allSupported ↔ aligned check_0938bb995836_1 e :=
  allSupported_iff check_0938bb995836_1 e
example : tests check_0938bb995836_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、优美、文明、宜居环境，建设幸福美丽达州，根据有关法律、法规，结合达州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_efa1d446a626_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、优美、文明、宜居环境", ["建设幸福美丽达州"], (some "根据有关法律、法规"), (some "结合达州市实际")⟩
theorem rule_efa1d446a626_1 (e : Evidence) :
    review check_efa1d446a626_1 e = .allSupported ↔ aligned check_efa1d446a626_1 e :=
  allSupported_iff check_efa1d446a626_1 e
example : tests check_efa1d446a626_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造幸福宜居环境，促进社会和谐，根据《中华人民共和国民法典》、国务院《物业管理条例》、《四川省物业管理条例》等法律、法规，结合达州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_098003c0081d_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造幸福宜居环境", "促进社会和谐"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》、《四川省物业管理条例》等法律、法规"), (some "结合达州市实际")⟩
theorem rule_098003c0081d_1 (e : Evidence) :
    review check_098003c0081d_1 e = .allSupported ↔ aligned check_098003c0081d_1 e :=
  allSupported_iff check_098003c0081d_1 e
example : tests check_098003c0081d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第一条（节选）　为了加强对红色文化遗存的保护利用，传承红色基因，弘扬红色文化，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《四川省红色资源保护传承条例》等法律、法规，结合达州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_79bd50ab3973_1 : Rule :=
  ⟨"加强对红色文化遗存的保护利用", "传承红色基因", ["弘扬红色文化", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《四川省红色资源保护传承条例》等法律、法规"), (some "结合达州市实际")⟩
theorem rule_79bd50ab3973_1 (e : Evidence) :
    review check_79bd50ab3973_1 e = .allSupported ↔ aligned check_79bd50ab3973_1 e :=
  allSupported_iff check_79bd50ab3973_1 e
example : tests check_79bd50ab3973_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第一条（节选）　为了加强达州市集中式饮用水水源保护，保障饮用水安全，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《四川省饮用水水源保护管理条例》等法律、法规的规定，结合达州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e4ec1da35e5_1 : Rule :=
  ⟨"加强达州市集中式饮用水水源保护", "保障饮用水安全", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《四川省饮用水水源保护管理条例》等法律、法规的规定"), (some "结合达州市实际")⟩
theorem rule_2e4ec1da35e5_1 (e : Evidence) :
    review check_2e4ec1da35e5_1 e = .allSupported ↔ aligned check_2e4ec1da35e5_1 e :=
  allSupported_iff check_2e4ec1da35e5_1 e
example : tests check_2e4ec1da35e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
