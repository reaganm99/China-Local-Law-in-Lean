import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9585e9b28bbf_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定"), (some "结合本市实际")⟩
theorem rule_9585e9b28bbf_1 (e : Evidence) :
    review check_9585e9b28bbf_1 e = .allSupported ↔ aligned check_9585e9b28bbf_1 e :=
  allSupported_iff check_9585e9b28bbf_1 e
example : tests check_9585e9b28bbf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第一条（节选）　为了改善农村人居环境，建设宜居宜业和美乡村，推进乡村振兴战略实施，根据《中华人民共和国乡村振兴促进法》、《云南省乡村振兴促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d4b794c1475_1 : Rule :=
  ⟨"改善农村人居环境", "建设宜居宜业和美乡村", ["推进乡村振兴战略实施"], (some "根据《中华人民共和国乡村振兴促进法》、《云南省乡村振兴促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2d4b794c1475_1 (e : Evidence) :
    review check_2d4b794c1475_1 e = .allSupported ↔ aligned check_2d4b794c1475_1 e :=
  allSupported_iff check_2d4b794c1475_1 e
example : tests check_2d4b794c1475_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第一条（节选）　为了推动和规范城市更新，优化城市空间布局，完善城市功能，改善人居环境，保护和传承历史文化，提升城市品质，促进城市高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf961083adc0_1 : Rule :=
  ⟨"推动和规范城市更新", "优化城市空间布局", ["完善城市功能", "改善人居环境", "保护和传承历史文化", "提升城市品质", "促进城市高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bf961083adc0_1 (e : Evidence) :
    review check_bf961083adc0_1 e = .allSupported ↔ aligned check_bf961083adc0_1 e :=
  allSupported_iff check_bf961083adc0_1 e
example : tests check_bf961083adc0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉溪市易门铜矿国家工业遗产保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
原文节选
第一条（节选）　为了加强易门铜矿国家工业遗产的保护和利用，传承和展示工业文化，弘扬工业精神，培育和践行社会主义核心价值观，结合实际，制定本条例。
并列立法目的及地方背景
-/
def check_b6de7b4ee791_1 : Rule :=
  ⟨"加强易门铜矿国家工业遗产的保护和利用", "传承和展示工业文化", ["弘扬工业精神", "培育和践行社会主义核心价值观"], none, (some "结合实际")⟩
theorem rule_b6de7b4ee791_1 (e : Evidence) :
    review check_b6de7b4ee791_1 e = .allSupported ↔ aligned check_b6de7b4ee791_1 e :=
  allSupported_iff check_b6de7b4ee791_1 e
example : tests check_b6de7b4ee791_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第一条（节选）　为了加强泉域水资源保护，改善泉域水生态环境，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》和国务院《地下水管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa6ea792ce09_1 : Rule :=
  ⟨"加强泉域水资源保护", "改善泉域水生态环境", ["推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》和国务院《地下水管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_aa6ea792ce09_1 (e : Evidence) :
    review check_aa6ea792ce09_1 e = .allSupported ↔ aligned check_aa6ea792ce09_1 e :=
  allSupported_iff check_aa6ea792ce09_1 e
example : tests check_aa6ea792ce09_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第一条（节选）　为了加强通海县历史文化名城（以下简称名城）保护，传承和弘扬优秀历史文化，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b0a80e7f27c_1 : Rule :=
  ⟨"加强通海县历史文化名城（以下简称名城）保护", "传承和弘扬优秀历史文化", [], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合实际")⟩
theorem rule_6b0a80e7f27c_1 (e : Evidence) :
    review check_6b0a80e7f27c_1 e = .allSupported ↔ aligned check_6b0a80e7f27c_1 e :=
  allSupported_iff check_6b0a80e7f27c_1 e
example : tests check_6b0a80e7f27c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第一条（节选）　为了加强集中式饮用水水源地保护，保障饮用水安全，维护公众健康，根据《中华人民共和国生态环境法典》《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_db6e3f0fe175_1 : Rule :=
  ⟨"加强集中式饮用水水源地保护", "保障饮用水安全", ["维护公众健康"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_db6e3f0fe175_1 (e : Evidence) :
    review check_db6e3f0fe175_1 e = .allSupported ↔ aligned check_db6e3f0fe175_1 e :=
  allSupported_iff check_db6e3f0fe175_1 e
example : tests check_db6e3f0fe175_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第一条（节选）　为了加强革命遗址的保护，发挥革命遗址的爱国主义和革命传统教育作用，弘扬革命精神，传承红色文化，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_5db6512e4cd0_1 : Rule :=
  ⟨"加强革命遗址的保护", "发挥革命遗址的爱国主义和革命传统教育作用", ["弘扬革命精神", "传承红色文化", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等有关法律、法规"), (some "结合实际")⟩
theorem rule_5db6512e4cd0_1 (e : Evidence) :
    review check_5db6512e4cd0_1 e = .allSupported ↔ aligned check_5db6512e4cd0_1 e :=
  allSupported_iff check_5db6512e4cd0_1 e
example : tests check_5db6512e4cd0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
