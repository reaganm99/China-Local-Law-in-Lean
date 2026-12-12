import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第五十七条（节选）　提案人提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_41f2a22450c3_57 : Rule := ⟨"提案人提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_41f2a22450c3_57 (e : Evidence) :
    review check_41f2a22450c3_57 e = .met ↔ fulfilled check_41f2a22450c3_57 e :=
  met_iff check_41f2a22450c3_57 e
example : tests check_41f2a22450c3_57 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第三条（节选）　物业管理相关活动应当遵循党建引领、政府组织、属地管理、业主自治、专业服务原则，维护享受物业服务并依法付费的市场秩序，
并列依据核对
-/
def check_c3302dcfc62a_3 : Rule := ⟨"物业管理相关活动", "遵循党建引领、政府组织、属地管理、业主自治、专业服务原则，维护享受物业服务", .legalBasis "依法", "付费的市场秩序"⟩
theorem rule_c3302dcfc62a_3 (e : Evidence) :
    review check_c3302dcfc62a_3 e = .met ↔ fulfilled check_c3302dcfc62a_3 e :=
  met_iff check_c3302dcfc62a_3 e
example : tests check_c3302dcfc62a_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第八条（节选）　地下水超采区所在地区人民政府应当编制《地下水超采区治理方案》并予以实施。
并列行为核对
-/
def check_219fd1f3191a_8 : Rule := ⟨"地下水超采区所在地区人民政府", "编制《地下水超采区治理方案》", .none, "予以实施"⟩
theorem rule_219fd1f3191a_8 (e : Evidence) :
    review check_219fd1f3191a_8 e = .met ↔ fulfilled check_219fd1f3191a_8 e :=
  met_iff check_219fd1f3191a_8 e
example : tests check_219fd1f3191a_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第十四条（节选）　各工业园区应当按要求建设地下水水质监测井，按照国家监测技术规范要求进行水质监测，并保证监测数据真实、准确和及时传输，
并列行为核对
-/
def check_219fd1f3191a_14 : Rule := ⟨"各工业园区", "按要求建设地下水水质监测井，按照国家监测技术规范要求进行水质监测", .none, "保证监测数据真实、准确和及时传输"⟩
theorem rule_219fd1f3191a_14 (e : Evidence) :
    review check_219fd1f3191a_14 e = .met ↔ fulfilled check_219fd1f3191a_14 e :=
  met_iff check_219fd1f3191a_14 e
example : tests check_219fd1f3191a_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第十条（节选）　编制海勃湾生态涵养区保护规划、建设控制规划和专项规划，应当组织开展环境影响评价和水资源论证，并通过论证会、听证会等形式，
并列行为核对
-/
def check_c28a15f0abe8_10 : Rule := ⟨"编制海勃湾生态涵养区保护规划、建设控制规划和专项规划，", "组织开展环境影响评价和水资源论证", .none, "通过论证会、听证会等形式"⟩
theorem rule_c28a15f0abe8_10 (e : Evidence) :
    review check_c28a15f0abe8_10 e = .met ↔ fulfilled check_c28a15f0abe8_10 e :=
  met_iff check_c28a15f0abe8_10 e
example : tests check_c28a15f0abe8_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
