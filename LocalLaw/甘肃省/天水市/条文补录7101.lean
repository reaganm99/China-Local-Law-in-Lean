import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第一条（节选）　为了规范立法活动，完善立法程序，推进科学立法、民主立法、依法立法，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff11cf0aafc1_1 : Rule :=
  ⟨"规范立法活动", "完善立法程序", ["推进科学立法、民主立法、依法立法", "提高立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ff11cf0aafc1_1 (e : Evidence) :
    review check_ff11cf0aafc1_1 e = .allSupported ↔ aligned check_ff11cf0aafc1_1 e :=
  allSupported_iff check_ff11cf0aafc1_1 e
example : tests check_ff11cf0aafc1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第一条（节选）　为了加强伏羲文化保护利用和传承发展，弘扬中华优秀传统文化，培育和践行社会主义核心价值观，促进文化和旅游深度融合，推动经济社会高质量发展，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ca3df2e419b8_1 : Rule :=
  ⟨"加强伏羲文化保护利用和传承发展", "弘扬中华优秀传统文化", ["培育和践行社会主义核心价值观", "促进文化和旅游深度融合", "推动经济社会高质量发展"], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ca3df2e419b8_1 (e : Evidence) :
    review check_ca3df2e419b8_1 e = .allSupported ↔ aligned check_ca3df2e419b8_1 e :=
  allSupported_iff check_ca3df2e419b8_1 e
example : tests check_ca3df2e419b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第一条（节选）　为了加强古树名木保护，维护天水历史文化名城风貌，促进生态文明建设，根据《中华人民共和国森林法》《城市绿化条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_218e73942c8d_1 : Rule :=
  ⟨"加强古树名木保护", "维护天水历史文化名城风貌", ["促进生态文明建设"], (some "根据《中华人民共和国森林法》《城市绿化条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_218e73942c8d_1 (e : Evidence) :
    review check_218e73942c8d_1 e = .allSupported ↔ aligned check_218e73942c8d_1 e :=
  allSupported_iff check_218e73942c8d_1 e
example : tests check_218e73942c8d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天水市城区引洮供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83
原文节选
第一条（节选）　为了加强天水市城区引洮供水工程设施保护，确保城市供水安全，促进经济社会协调发展，根据《中华人民共和国水法》《甘肃省实施〈中华人民共和国水法〉办法》《甘肃省水利工程设施管理保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_404384988d46_1 : Rule :=
  ⟨"加强天水市城区引洮供水工程设施保护", "确保城市供水安全", ["促进经济社会协调发展"], (some "根据《中华人民共和国水法》《甘肃省实施〈中华人民共和国水法〉办法》《甘肃省水利工程设施管理保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_404384988d46_1 (e : Evidence) :
    review check_404384988d46_1 e = .allSupported ↔ aligned check_404384988d46_1 e :=
  allSupported_iff check_404384988d46_1 e
example : tests check_404384988d46_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第一条（节选）　为了加强大地湾遗址保护，传承中华民族优秀历史文化遗产，促进科学研究和合理利用，根据《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a1631e0166f2_1 : Rule :=
  ⟨"加强大地湾遗址保护", "传承中华民族优秀历史文化遗产", ["促进科学研究和合理利用"], (some "根据《中华人民共和国文物保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a1631e0166f2_1 (e : Evidence) :
    review check_a1631e0166f2_1 e = .allSupported ↔ aligned check_a1631e0166f2_1 e :=
  allSupported_iff check_a1631e0166f2_1 e
example : tests check_a1631e0166f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文节选
第一条（节选）　为了加强武山旋鼓舞保护传承工作，弘扬中华优秀传统文化，培育和践行社会主义核心价值观，促进文化和旅游深度融合，推动经济社会高质量发展，根据《中华人民共和国非物质文化遗产法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d69c52f8a0f0_1 : Rule :=
  ⟨"加强武山旋鼓舞保护传承工作", "弘扬中华优秀传统文化", ["培育和践行社会主义核心价值观", "促进文化和旅游深度融合", "推动经济社会高质量发展"], (some "根据《中华人民共和国非物质文化遗产法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d69c52f8a0f0_1 (e : Evidence) :
    review check_d69c52f8a0f0_1 e = .allSupported ↔ aligned check_d69c52f8a0f0_1 e :=
  allSupported_iff check_d69c52f8a0f0_1 e
example : tests check_d69c52f8a0f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第一条（节选）　为了规范海绵城市建设管理，保护和改善城市水生态、涵养水资源，增强城市防涝能力，提高新型城镇化质量，促进人与自然和谐发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3391d8373615_1 : Rule :=
  ⟨"规范海绵城市建设管理", "保护和改善城市水生态、涵养水资源", ["增强城市防涝能力", "提高新型城镇化质量", "促进人与自然和谐发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_3391d8373615_1 (e : Evidence) :
    review check_3391d8373615_1 e = .allSupported ↔ aligned check_3391d8373615_1 e :=
  allSupported_iff check_3391d8373615_1 e
example : tests check_3391d8373615_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第一条（节选）　为了加强渭河流域生态环境保护，推进水资源节约集约利用，推动高质量发展，实现人与自然和谐共生，根据《中华人民共和国黄河保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0deb042d1e21_1 : Rule :=
  ⟨"加强渭河流域生态环境保护", "推进水资源节约集约利用", ["推动高质量发展", "实现人与自然和谐共生"], (some "根据《中华人民共和国黄河保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0deb042d1e21_1 (e : Evidence) :
    review check_0deb042d1e21_1 e = .allSupported ↔ aligned check_0deb042d1e21_1 e :=
  allSupported_iff check_0deb042d1e21_1 e
example : tests check_0deb042d1e21_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
