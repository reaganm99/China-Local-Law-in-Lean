import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第一条（节选）　为了加强农村供水管理，维护供水用水双方合法权益，保障农村供水用水安全，促进乡村全面振兴，根据《中华人民共和国水法》《陕西省城乡供水用水条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_30ee02ec2b22_1 : Rule :=
  ⟨"加强农村供水管理", "维护供水用水双方合法权益", ["保障农村供水用水安全", "促进乡村全面振兴"], (some "根据《中华人民共和国水法》《陕西省城乡供水用水条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_30ee02ec2b22_1 (e : Evidence) :
    review check_30ee02ec2b22_1 e = .allSupported ↔ aligned check_30ee02ec2b22_1 e :=
  allSupported_iff check_30ee02ec2b22_1 e
example : tests check_30ee02ec2b22_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境质量，推进绿色循环、生态宜居、美丽汉中建设，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dec71b6852e1_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境质量", ["推进绿色循环、生态宜居、美丽汉中建设"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_dec71b6852e1_1 (e : Evidence) :
    review check_dec71b6852e1_1 e = .allSupported ↔ aligned check_dec71b6852e1_1 e :=
  allSupported_iff check_dec71b6852e1_1 e
example : tests check_dec71b6852e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文节选
第一条（节选）　为了加强对张骞墓的保护与管理，传承弘扬历史文化，根据《中华人民共和国文物保护法》《陕西省文物保护条例》等法律法规，结合张骞墓保护工作实际，制定本条例。
并列立法目的与制定依据
-/
def check_cdf153830a86_1 : Rule :=
  ⟨"加强对张骞墓的保护与管理", "传承弘扬历史文化", [], (some "根据《中华人民共和国文物保护法》《陕西省文物保护条例》等法律法规"), (some "结合张骞墓保护工作实际")⟩
theorem rule_cdf153830a86_1 (e : Evidence) :
    review check_cdf153830a86_1 e = .allSupported ↔ aligned check_cdf153830a86_1 e :=
  allSupported_iff check_cdf153830a86_1 e
example : tests check_cdf153830a86_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第一条（节选）　为了保护汉江流域水质，防治水污染，保障国家南水北调中线工程和本省引汉济渭工程水源水质安全，促进汉江流域协同发展，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_119ab8d99c60_1 : Rule :=
  ⟨"保护汉江流域水质", "防治水污染", ["保障国家南水北调中线工程和本省引汉济渭工程水源水质安全", "促进汉江流域协同发展", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等相关法律法规"), (some "结合本市实际")⟩
theorem rule_119ab8d99c60_1 (e : Evidence) :
    review check_119ab8d99c60_1 e = .allSupported ↔ aligned check_119ab8d99c60_1 e :=
  allSupported_iff check_119ab8d99c60_1 e
example : tests check_119ab8d99c60_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第一条（节选）　为了加强青木川中国历史文化名镇的保护利用与管理，传承、弘扬和发展优秀历史文化遗产，依据《历史文化名城名镇名村保护条例》、《陕西省历史文化名城名镇名村保护条例》等有关法律法规，结合青木川名镇实际，制定本条例。
并列立法目的与制定依据
-/
def check_eba5f5834ae0_1 : Rule :=
  ⟨"加强青木川中国历史文化名镇的保护利用与管理", "传承、弘扬和发展优秀历史文化遗产", [], (some "依据《历史文化名城名镇名村保护条例》、《陕西省历史文化名城名镇名村保护条例》等有关法律法规"), (some "结合青木川名镇实际")⟩
theorem rule_eba5f5834ae0_1 (e : Evidence) :
    review check_eba5f5834ae0_1 e = .allSupported ↔ aligned check_eba5f5834ae0_1 e :=
  allSupported_iff check_eba5f5834ae0_1 e
example : tests check_eba5f5834ae0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
