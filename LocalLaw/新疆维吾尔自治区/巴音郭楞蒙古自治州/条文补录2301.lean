import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第十八条（节选）　法规案未能按年度立法计划提请审议的，提案人应当向主任会议报告并说明情况。
并列行为核对
-/
def check_995ca5643240_18 : Rule := ⟨"法规案未能按年度立法计划提请审议的，提案人", "向主任会议报告", .none, "说明情况"⟩
theorem rule_995ca5643240_18 (e : Evidence) :
    review check_995ca5643240_18 e = .met ↔ fulfilled check_995ca5643240_18 e :=
  met_iff check_995ca5643240_18 e
example : tests check_995ca5643240_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第四十二条（节选）　列入常务委员会会议议程的法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见，并将法规草案发送有关机关、组织征求意见。
并列行为核对
-/
def check_995ca5643240_42 : Rule := ⟨"列入常务委员会会议议程的法规案，法制委员会、有关的专门委员会和常务委员会工作机构", "听取各方面的意见", .none, "将法规草案发送有关机关、组织征求意见"⟩
theorem rule_995ca5643240_42 (e : Evidence) :
    review check_995ca5643240_42 e = .met ↔ fulfilled check_995ca5643240_42 e :=
  met_iff check_995ca5643240_42 e
example : tests check_995ca5643240_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第六十条（节选）　向自治州人民代表大会及其常务委员会提出法规案，应当同时提出法规草案文本及其说明，并提供与法规草案相关的法律、法规、规章及国家、自治区的政策性文件和其他省区市立法的情况等必要的参阅资料。
并列行为核对
-/
def check_995ca5643240_60 : Rule := ⟨"向自治州人民代表大会及其常务委员会提出法规案，", "同时提出法规草案文本及其说明", .none, "提供与法规草案相关的法律、法规、规章及国家、自治区的政策性文件和其他省区市立法的情况等必要的参阅资料"⟩
theorem rule_995ca5643240_60 (e : Evidence) :
    review check_995ca5643240_60 e = .met ↔ fulfilled check_995ca5643240_60 e :=
  met_iff check_995ca5643240_60 e
example : tests check_995ca5643240_60 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第三十二条（节选）　主席团交付自治州人民代表大会专门委员会审议的议案，应当于自治州人民代表大会下次会议召开前审议完毕，并向自治州人民代表大会常务委员会提出关于议案审议结果的报告，
并列行为核对
-/
def check_ff1f610a09ca_32 : Rule := ⟨"主席团交付自治州人民代表大会专门委员会审议的议案，", "于自治州人民代表大会下次会议召开前审议完毕", .none, "向自治州人民代表大会常务委员会提出关于议案审议结果的报告"⟩
theorem rule_ff1f610a09ca_32 (e : Evidence) :
    review check_ff1f610a09ca_32 e = .met ↔ fulfilled check_ff1f610a09ca_32 e :=
  met_iff check_ff1f610a09ca_32 e
example : tests check_ff1f610a09ca_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246
原文节选
第十二条（节选）　保护区内开展旅游及其他活动，应当符合国家有关保护区的管理活动，并依法缴纳有关费用。
并列依据核对
-/
def check_587681fe5ce2_12 : Rule := ⟨"保护区内开展旅游及其他活动，", "符合国家有关保护区的管理活动", .legalBasis "依法", "缴纳有关费用"⟩
theorem rule_587681fe5ce2_12 (e : Evidence) :
    review check_587681fe5ce2_12 e = .met ↔ fulfilled check_587681fe5ce2_12 e :=
  met_iff check_587681fe5ce2_12 e
example : tests check_587681fe5ce2_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
