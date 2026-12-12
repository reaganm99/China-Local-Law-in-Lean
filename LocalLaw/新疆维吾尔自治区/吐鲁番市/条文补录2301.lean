import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第三十二条（节选）　主席团交付市人民代表大会专门委员会审议的议案，应当于市人民代表大会下次会议召开前审议完毕，并向市人民代表大会常务委员会提出关于议案审议结果的报告，
并列行为核对
-/
def check_e0cec71978f7_32 : Rule := ⟨"主席团交付市人民代表大会专门委员会审议的议案，", "于市人民代表大会下次会议召开前审议完毕", .none, "向市人民代表大会常务委员会提出关于议案审议结果的报告"⟩
theorem rule_e0cec71978f7_32 (e : Evidence) :
    review check_e0cec71978f7_32 e = .met ↔ fulfilled check_e0cec71978f7_32 e :=
  met_iff check_e0cec71978f7_32 e
example : tests check_e0cec71978f7_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第四十七条（节选）　常务委员会会议表决地方性法规草案，应当将表决稿印发常务委员会组成人员，并在全体会议上听取法制委员会关于地方性法规草案修改稿修改情况的报告。
并列行为核对
-/
def check_6a70113aa015_47 : Rule := ⟨"常务委员会会议表决地方性法规草案，", "将表决稿印发常务委员会组成人员", .none, "在全体会议上听取法制委员会关于地方性法规草案修改稿修改情况的报告"⟩
theorem rule_6a70113aa015_47 (e : Evidence) :
    review check_6a70113aa015_47 e = .met ↔ fulfilled check_6a70113aa015_47 e :=
  met_iff check_6a70113aa015_47 e
example : tests check_6a70113aa015_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第十六条（节选）　机电井取用水户应当安装符合国家标准的取水计量设施，并保证计量设施正常运行和使用，
并列行为核对
-/
def check_ae5f29ab3957_16 : Rule := ⟨"机电井取用水户", "安装符合国家标准的取水计量设施", .none, "保证计量设施正常运行和使用"⟩
theorem rule_ae5f29ab3957_16 (e : Evidence) :
    review check_ae5f29ab3957_16 e = .met ↔ fulfilled check_ae5f29ab3957_16 e :=
  met_iff check_ae5f29ab3957_16 e
example : tests check_ae5f29ab3957_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市大风灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed
原文节选
第六条（节选）　市、区（县）人民政府应当根据大风分布情况、致灾因子及风险点，划定大风灾害风险区域，并将三十里风区、百里风区、葡萄沟景区、交河故城及其他重点文物保护区、葡萄和红枣等特色林果及西甜瓜种植区，
并列行为核对
-/
def check_afc1b4cfc2f7_6 : Rule := ⟨"市、区（县）人民政府", "根据大风分布情况、致灾因子及风险点，划定大风灾害风险区域", .none, "将三十里风区、百里风区、葡萄沟景区、交河故城及其他重点文物保护区、葡萄和红枣等特色林果及西甜瓜种植区"⟩
theorem rule_afc1b4cfc2f7_6 (e : Evidence) :
    review check_afc1b4cfc2f7_6 e = .met ↔ fulfilled check_afc1b4cfc2f7_6 e :=
  met_iff check_afc1b4cfc2f7_6 e
example : tests check_afc1b4cfc2f7_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
