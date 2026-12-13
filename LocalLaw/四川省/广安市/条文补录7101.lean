import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第一条（节选）　为了规范广安市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规的规定，结合广安市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a86f31bf00d7_1 : Rule :=
  ⟨"规范广安市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规的规定"), (some "结合广安市实际")⟩
theorem rule_a86f31bf00d7_1 (e : Evidence) :
    review check_a86f31bf00d7_1 e = .allSupported ↔ aligned check_a86f31bf00d7_1 e :=
  allSupported_iff check_a86f31bf00d7_1 e
example : tests check_a86f31bf00d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第一条（节选）　为了加强城乡污水处理，防治水污染，保护水生态，根据《中华人民共和国水污染防治法》、国务院《城镇排水与污水处理条例》、《四川省城镇排水与污水处理条例》、《四川省嘉陵江流域生态环境保护条例》等法律法规，结合广安市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a56283a42de_1 : Rule :=
  ⟨"加强城乡污水处理", "防治水污染", ["保护水生态"], (some "根据《中华人民共和国水污染防治法》、国务院《城镇排水与污水处理条例》、《四川省城镇排水与污水处理条例》、《四川省嘉陵江流域生态环境保护条例》等法律法规"), (some "结合广安市实际")⟩
theorem rule_7a56283a42de_1 (e : Evidence) :
    review check_7a56283a42de_1 e = .allSupported ↔ aligned check_7a56283a42de_1 e :=
  allSupported_iff check_7a56283a42de_1 e
example : tests check_7a56283a42de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广安市城市公共汽车客运安全规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7988f1c82422
原文节选
第一条（节选）　为了规范城市公共汽车客运秩序，倡导文明乘车，保障运行安全，保护乘车人、驾驶人人身财产安全，根据有关法律法规，结合广安市实际，制定本规定。
并列立法目的与制定依据
-/
def check_8c036ffcaf24_1 : Rule :=
  ⟨"规范城市公共汽车客运秩序", "倡导文明乘车", ["保障运行安全", "保护乘车人、驾驶人人身财产安全"], (some "根据有关法律法规"), (some "结合广安市实际")⟩
theorem rule_8c036ffcaf24_1 (e : Evidence) :
    review check_8c036ffcaf24_1 e = .allSupported ↔ aligned check_8c036ffcaf24_1 e :=
  allSupported_iff check_8c036ffcaf24_1 e
example : tests check_8c036ffcaf24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第一条（节选）　为了促进城市绿化事业，建设公园城市，保护和改善生态环境，根据《中华人民共和国城乡规划法》《四川省城市园林绿化条例》等法律法规，结合广安市实际，制定本条例。
并列立法目的与制定依据
-/
def check_95a3f9332520_1 : Rule :=
  ⟨"促进城市绿化事业", "建设公园城市", ["保护和改善生态环境"], (some "根据《中华人民共和国城乡规划法》《四川省城市园林绿化条例》等法律法规"), (some "结合广安市实际")⟩
theorem rule_95a3f9332520_1 (e : Evidence) :
    review check_95a3f9332520_1 e = .allSupported ↔ aligned check_95a3f9332520_1 e :=
  allSupported_iff check_95a3f9332520_1 e
example : tests check_95a3f9332520_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第一条（节选）　为了加强市容环境卫生工作，建设整洁优美文明、宜居宜业宜游城市，根据有关法律法规的规定，结合广安市实际，制定本条例。
并列立法目的与制定依据
-/
def check_74345f4028a3_1 : Rule :=
  ⟨"加强市容环境卫生工作", "建设整洁优美文明、宜居宜业宜游城市", [], (some "根据有关法律法规的规定"), (some "结合广安市实际")⟩
theorem rule_74345f4028a3_1 (e : Evidence) :
    review check_74345f4028a3_1 e = .allSupported ↔ aligned check_74345f4028a3_1 e :=
  allSupported_iff check_74345f4028a3_1 e
example : tests check_74345f4028a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第一条（节选）　为了保护和改善城市生态环境，增强城市防洪排涝减灾能力，推进海绵城市建设，规范海绵城市建设管理，根据有关法律法规，结合广安市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5e4999fb96d6_1 : Rule :=
  ⟨"保护和改善城市生态环境", "增强城市防洪排涝减灾能力", ["推进海绵城市建设", "规范海绵城市建设管理"], (some "根据有关法律法规"), (some "结合广安市实际")⟩
theorem rule_5e4999fb96d6_1 (e : Evidence) :
    review check_5e4999fb96d6_1 e = .allSupported ↔ aligned check_5e4999fb96d6_1 e :=
  allSupported_iff check_5e4999fb96d6_1 e
example : tests check_5e4999fb96d6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第一条（节选）　为了加强红色资源保护利用，传承红色基因，弘扬红色文化，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》、《中华人民共和国英雄烈士保护法》、《四川省红色资源保护传承条例》等法律、法规，结合广安市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9e301db3516_1 : Rule :=
  ⟨"加强红色资源保护利用", "传承红色基因", ["弘扬红色文化", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国英雄烈士保护法》、《四川省红色资源保护传承条例》等法律、法规"), (some "结合广安市实际")⟩
theorem rule_f9e301db3516_1 (e : Evidence) :
    review check_f9e301db3516_1 e = .allSupported ↔ aligned check_f9e301db3516_1 e :=
  allSupported_iff check_f9e301db3516_1 e
example : tests check_f9e301db3516_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第一条（节选）　为了加强西溪河岸线保护，优化生态环境，合理利用岸线资源，提升城市功能，促进人与自然和谐共生，根据《中华人民共和国长江保护法》《中华人民共和国水法》《中华人民共和国河道管理条例》等法律法规，结合广安市实际，制定本条例。
并列立法目的与制定依据
-/
def check_35c5acb87b53_1 : Rule :=
  ⟨"加强西溪河岸线保护", "优化生态环境", ["合理利用岸线资源", "提升城市功能", "促进人与自然和谐共生"], (some "根据《中华人民共和国长江保护法》《中华人民共和国水法》《中华人民共和国河道管理条例》等法律法规"), (some "结合广安市实际")⟩
theorem rule_35c5acb87b53_1 (e : Evidence) :
    review check_35c5acb87b53_1 e = .allSupported ↔ aligned check_35c5acb87b53_1 e :=
  allSupported_iff check_35c5acb87b53_1 e
example : tests check_35c5acb87b53_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第一条（节选）　为了保障广安市集中式饮用水安全，维护公众生命安全和身体健康，明确供水企业及其他社会主体的权利义务，根据有关法律法规，结合广安市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d672fd32cbf_1 : Rule :=
  ⟨"保障广安市集中式饮用水安全", "维护公众生命安全和身体健康", ["明确供水企业及其他社会主体的权利义务"], (some "根据有关法律法规"), (some "结合广安市实际")⟩
theorem rule_6d672fd32cbf_1 (e : Evidence) :
    review check_6d672fd32cbf_1 e = .allSupported ↔ aligned check_6d672fd32cbf_1 e :=
  allSupported_iff check_6d672fd32cbf_1 e
example : tests check_6d672fd32cbf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
