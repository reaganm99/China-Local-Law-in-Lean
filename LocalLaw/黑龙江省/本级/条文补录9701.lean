import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第十二条（节选）　有关部门应当给予支持，并做好相关保障工作。
应为事项正反记录核对
-/
def check_113d7b3ae463_12 : Rule :=
  ⟨"有关部门", .duty, "给予支持，并做好相关保障工作"⟩
theorem rule_113d7b3ae463_12 (e : Evidence) :
    (review check_113d7b3ae463_12 e = present check_113d7b3ae463_12.mode ↔ eligible check_113d7b3ae463_12 e ∧
      e.confirms check_113d7b3ae463_12.conduct = .yes ∧ e.refutes check_113d7b3ae463_12.conduct = .no) ∧
    (review check_113d7b3ae463_12 e = absent check_113d7b3ae463_12.mode ↔ eligible check_113d7b3ae463_12 e ∧
      e.confirms check_113d7b3ae463_12.conduct = .no ∧ e.refutes check_113d7b3ae463_12.conduct = .yes) ∧
    (review check_113d7b3ae463_12 e = .conflict ↔ eligible check_113d7b3ae463_12 e ∧
      e.confirms check_113d7b3ae463_12.conduct = .yes ∧ e.refutes check_113d7b3ae463_12.conduct = .yes) :=
  outcomes check_113d7b3ae463_12 e
example : tests check_113d7b3ae463_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第二十条（节选）　专利侵权纠纷立案后，被请求人提出无效宣告请求并收到专利复审委员会受理通知书的，可以向受理专利纠纷案件的专利管理部门书面申请中止处理程序。
可选事项正反记录核对
-/
def check_5798946539f6_20 : Rule :=
  ⟨"专利侵权纠纷立案后，被请求人提出无效宣告请求并收到专利复审委员会受理通知书的，", .choice, "向受理专利纠纷案件的专利管理部门书面申请中止处理程序"⟩
theorem rule_5798946539f6_20 (e : Evidence) :
    (review check_5798946539f6_20 e = present check_5798946539f6_20.mode ↔ eligible check_5798946539f6_20 e ∧
      e.confirms check_5798946539f6_20.conduct = .yes ∧ e.refutes check_5798946539f6_20.conduct = .no) ∧
    (review check_5798946539f6_20 e = absent check_5798946539f6_20.mode ↔ eligible check_5798946539f6_20 e ∧
      e.confirms check_5798946539f6_20.conduct = .no ∧ e.refutes check_5798946539f6_20.conduct = .yes) ∧
    (review check_5798946539f6_20 e = .conflict ↔ eligible check_5798946539f6_20 e ∧
      e.confirms check_5798946539f6_20.conduct = .yes ∧ e.refutes check_5798946539f6_20.conduct = .yes) :=
  outcomes check_5798946539f6_20 e
example : tests check_5798946539f6_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第六条（节选）　地方立法应当从本省实际需要出发，适应经济社会发展和全面深化改革的要求，突出地方特色。
应为事项正反记录核对
-/
def check_56ec4f7d4708_6 : Rule :=
  ⟨"地方立法", .duty, "从本省实际需要出发，适应经济社会发展和全面深化改革的要求，突出地方特色"⟩
theorem rule_56ec4f7d4708_6 (e : Evidence) :
    (review check_56ec4f7d4708_6 e = present check_56ec4f7d4708_6.mode ↔ eligible check_56ec4f7d4708_6 e ∧
      e.confirms check_56ec4f7d4708_6.conduct = .yes ∧ e.refutes check_56ec4f7d4708_6.conduct = .no) ∧
    (review check_56ec4f7d4708_6 e = absent check_56ec4f7d4708_6.mode ↔ eligible check_56ec4f7d4708_6 e ∧
      e.confirms check_56ec4f7d4708_6.conduct = .no ∧ e.refutes check_56ec4f7d4708_6.conduct = .yes) ∧
    (review check_56ec4f7d4708_6 e = .conflict ↔ eligible check_56ec4f7d4708_6 e ∧
      e.confirms check_56ec4f7d4708_6.conduct = .yes ∧ e.refutes check_56ec4f7d4708_6.conduct = .yes) :=
  outcomes check_56ec4f7d4708_6 e
example : tests check_56ec4f7d4708_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_56ec4f7d4708_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_56ec4f7d4708_8 (e : Evidence) :
    (review check_56ec4f7d4708_8 e = present check_56ec4f7d4708_8.mode ↔ eligible check_56ec4f7d4708_8 e ∧
      e.confirms check_56ec4f7d4708_8.conduct = .yes ∧ e.refutes check_56ec4f7d4708_8.conduct = .no) ∧
    (review check_56ec4f7d4708_8 e = absent check_56ec4f7d4708_8.mode ↔ eligible check_56ec4f7d4708_8 e ∧
      e.confirms check_56ec4f7d4708_8.conduct = .no ∧ e.refutes check_56ec4f7d4708_8.conduct = .yes) ∧
    (review check_56ec4f7d4708_8 e = .conflict ↔ eligible check_56ec4f7d4708_8 e ∧
      e.confirms check_56ec4f7d4708_8.conduct = .yes ∧ e.refutes check_56ec4f7d4708_8.conduct = .yes) :=
  outcomes check_56ec4f7d4708_8 e
example : tests check_56ec4f7d4708_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第七十七条（节选）　法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_56ec4f7d4708_77 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_56ec4f7d4708_77 (e : Evidence) :
    (review check_56ec4f7d4708_77 e = present check_56ec4f7d4708_77.mode ↔ eligible check_56ec4f7d4708_77 e ∧
      e.confirms check_56ec4f7d4708_77.conduct = .yes ∧ e.refutes check_56ec4f7d4708_77.conduct = .no) ∧
    (review check_56ec4f7d4708_77 e = absent check_56ec4f7d4708_77.mode ↔ eligible check_56ec4f7d4708_77 e ∧
      e.confirms check_56ec4f7d4708_77.conduct = .no ∧ e.refutes check_56ec4f7d4708_77.conduct = .yes) ∧
    (review check_56ec4f7d4708_77 e = .conflict ↔ eligible check_56ec4f7d4708_77 e ∧
      e.confirms check_56ec4f7d4708_77.conduct = .yes ∧ e.refutes check_56ec4f7d4708_77.conduct = .yes) :=
  outcomes check_56ec4f7d4708_77 e
example : tests check_56ec4f7d4708_77 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第八十九条（节选）　地方性法规适用中，如果同国务院部门规章规定不一致，常务委员会可以向国务院提出意见。
可选事项正反记录核对
-/
def check_56ec4f7d4708_89 : Rule :=
  ⟨"地方性法规适用中，如果同国务院部门规章规定不一致，常务委员会", .choice, "向国务院提出意见"⟩
theorem rule_56ec4f7d4708_89 (e : Evidence) :
    (review check_56ec4f7d4708_89 e = present check_56ec4f7d4708_89.mode ↔ eligible check_56ec4f7d4708_89 e ∧
      e.confirms check_56ec4f7d4708_89.conduct = .yes ∧ e.refutes check_56ec4f7d4708_89.conduct = .no) ∧
    (review check_56ec4f7d4708_89 e = absent check_56ec4f7d4708_89.mode ↔ eligible check_56ec4f7d4708_89 e ∧
      e.confirms check_56ec4f7d4708_89.conduct = .no ∧ e.refutes check_56ec4f7d4708_89.conduct = .yes) ∧
    (review check_56ec4f7d4708_89 e = .conflict ↔ eligible check_56ec4f7d4708_89 e ∧
      e.confirms check_56ec4f7d4708_89.conduct = .yes ∧ e.refutes check_56ec4f7d4708_89.conduct = .yes) :=
  outcomes check_56ec4f7d4708_89 e
example : tests check_56ec4f7d4708_89 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第三条（节选）　省人大常委会任免国家机关工作人员，必须坚持中国共产党的领导，坚持信念坚定、为民服务、勤政务实、敢于担当、清正廉洁的新时期好干部标准，实行民主集中制原则，严格依法行使职权。
应为事项正反记录核对
-/
def check_95416d903dba_3 : Rule :=
  ⟨"省人大常委会任免国家机关工作人员，", .duty, "坚持中国共产党的领导，坚持信念坚定、为民服务、勤政务实、敢于担当、清正廉洁的新时期好干部标准，实行民主集中制原则，严格依法行使职权"⟩
theorem rule_95416d903dba_3 (e : Evidence) :
    (review check_95416d903dba_3 e = present check_95416d903dba_3.mode ↔ eligible check_95416d903dba_3 e ∧
      e.confirms check_95416d903dba_3.conduct = .yes ∧ e.refutes check_95416d903dba_3.conduct = .no) ∧
    (review check_95416d903dba_3 e = absent check_95416d903dba_3.mode ↔ eligible check_95416d903dba_3 e ∧
      e.confirms check_95416d903dba_3.conduct = .no ∧ e.refutes check_95416d903dba_3.conduct = .yes) ∧
    (review check_95416d903dba_3 e = .conflict ↔ eligible check_95416d903dba_3 e ∧
      e.confirms check_95416d903dba_3.conduct = .yes ∧ e.refutes check_95416d903dba_3.conduct = .yes) :=
  outcomes check_95416d903dba_3 e
example : tests check_95416d903dba_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第十八条（节选）　省人大常委会分组审议时，提请机关应当派人到会听取意见、回答询问。
应为事项正反记录核对
-/
def check_95416d903dba_18 : Rule :=
  ⟨"省人大常委会分组审议时，提请机关", .duty, "派人到会听取意见、回答询问"⟩
theorem rule_95416d903dba_18 (e : Evidence) :
    (review check_95416d903dba_18 e = present check_95416d903dba_18.mode ↔ eligible check_95416d903dba_18 e ∧
      e.confirms check_95416d903dba_18.conduct = .yes ∧ e.refutes check_95416d903dba_18.conduct = .no) ∧
    (review check_95416d903dba_18 e = absent check_95416d903dba_18.mode ↔ eligible check_95416d903dba_18 e ∧
      e.confirms check_95416d903dba_18.conduct = .no ∧ e.refutes check_95416d903dba_18.conduct = .yes) ∧
    (review check_95416d903dba_18 e = .conflict ↔ eligible check_95416d903dba_18 e ∧
      e.confirms check_95416d903dba_18.conduct = .yes ∧ e.refutes check_95416d903dba_18.conduct = .yes) :=
  outcomes check_95416d903dba_18 e
example : tests check_95416d903dba_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494540f772ba
原文节选
第十二条（节选）　常务委员会组成人员应当出席常务委员会会议。
应为事项正反记录核对
-/
def check_f951edc41cab_12 : Rule :=
  ⟨"常务委员会组成人员", .duty, "出席常务委员会会议"⟩
theorem rule_f951edc41cab_12 (e : Evidence) :
    (review check_f951edc41cab_12 e = present check_f951edc41cab_12.mode ↔ eligible check_f951edc41cab_12 e ∧
      e.confirms check_f951edc41cab_12.conduct = .yes ∧ e.refutes check_f951edc41cab_12.conduct = .no) ∧
    (review check_f951edc41cab_12 e = absent check_f951edc41cab_12.mode ↔ eligible check_f951edc41cab_12 e ∧
      e.confirms check_f951edc41cab_12.conduct = .no ∧ e.refutes check_f951edc41cab_12.conduct = .yes) ∧
    (review check_f951edc41cab_12 e = .conflict ↔ eligible check_f951edc41cab_12 e ∧
      e.confirms check_f951edc41cab_12.conduct = .yes ∧ e.refutes check_f951edc41cab_12.conduct = .yes) :=
  outcomes check_f951edc41cab_12 e
example : tests check_f951edc41cab_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第十条（节选）　主席团成员中普通职工和中层以下管理人员代表应当超过半数。
应为事项正反记录核对
-/
def check_6093593b1cdf_10 : Rule :=
  ⟨"主席团成员中普通职工和中层以下管理人员代表", .duty, "超过半数"⟩
theorem rule_6093593b1cdf_10 (e : Evidence) :
    (review check_6093593b1cdf_10 e = present check_6093593b1cdf_10.mode ↔ eligible check_6093593b1cdf_10 e ∧
      e.confirms check_6093593b1cdf_10.conduct = .yes ∧ e.refutes check_6093593b1cdf_10.conduct = .no) ∧
    (review check_6093593b1cdf_10 e = absent check_6093593b1cdf_10.mode ↔ eligible check_6093593b1cdf_10 e ∧
      e.confirms check_6093593b1cdf_10.conduct = .no ∧ e.refutes check_6093593b1cdf_10.conduct = .yes) ∧
    (review check_6093593b1cdf_10 e = .conflict ↔ eligible check_6093593b1cdf_10 e ∧
      e.confirms check_6093593b1cdf_10.conduct = .yes ∧ e.refutes check_6093593b1cdf_10.conduct = .yes) :=
  outcomes check_6093593b1cdf_10 e
example : tests check_6093593b1cdf_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第十一条（节选）　市场主体应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、生态环境保护、劳动者权益保护、消费者权益保护等方面的法定义务，在国际经贸活动中遵循国际通行规则。
应为事项正反记录核对
-/
def check_d525f3e32ae3_11 : Rule :=
  ⟨"市场主体", .duty, "遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、生态环境保护、劳动者权益保护、消费者权益保护等方面的法定义务，在国际经贸活动中遵循国际通行规则"⟩
theorem rule_d525f3e32ae3_11 (e : Evidence) :
    (review check_d525f3e32ae3_11 e = present check_d525f3e32ae3_11.mode ↔ eligible check_d525f3e32ae3_11 e ∧
      e.confirms check_d525f3e32ae3_11.conduct = .yes ∧ e.refutes check_d525f3e32ae3_11.conduct = .no) ∧
    (review check_d525f3e32ae3_11 e = absent check_d525f3e32ae3_11.mode ↔ eligible check_d525f3e32ae3_11 e ∧
      e.confirms check_d525f3e32ae3_11.conduct = .no ∧ e.refutes check_d525f3e32ae3_11.conduct = .yes) ∧
    (review check_d525f3e32ae3_11 e = .conflict ↔ eligible check_d525f3e32ae3_11 e ∧
      e.confirms check_d525f3e32ae3_11.conduct = .yes ∧ e.refutes check_d525f3e32ae3_11.conduct = .yes) :=
  outcomes check_d525f3e32ae3_11 e
example : tests check_d525f3e32ae3_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第六十二条（节选）　省公共资源交易管理部门应当制定公共资源交易管理办法、交易规则和进场交易目录，明确交易机构的职责，并向社会公开。
应为事项正反记录核对
-/
def check_d525f3e32ae3_62 : Rule :=
  ⟨"省公共资源交易管理部门", .duty, "制定公共资源交易管理办法、交易规则和进场交易目录，明确交易机构的职责，并向社会公开"⟩
theorem rule_d525f3e32ae3_62 (e : Evidence) :
    (review check_d525f3e32ae3_62 e = present check_d525f3e32ae3_62.mode ↔ eligible check_d525f3e32ae3_62 e ∧
      e.confirms check_d525f3e32ae3_62.conduct = .yes ∧ e.refutes check_d525f3e32ae3_62.conduct = .no) ∧
    (review check_d525f3e32ae3_62 e = absent check_d525f3e32ae3_62.mode ↔ eligible check_d525f3e32ae3_62 e ∧
      e.confirms check_d525f3e32ae3_62.conduct = .no ∧ e.refutes check_d525f3e32ae3_62.conduct = .yes) ∧
    (review check_d525f3e32ae3_62 e = .conflict ↔ eligible check_d525f3e32ae3_62 e ∧
      e.confirms check_d525f3e32ae3_62.conduct = .yes ∧ e.refutes check_d525f3e32ae3_62.conduct = .yes) :=
  outcomes check_d525f3e32ae3_62 e
example : tests check_d525f3e32ae3_62 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第三十八条（节选）　投标人不足三个或者住宅规模较小的，可以协议选聘物业服务人。
可选事项正反记录核对
-/
def check_e2ed5c52b1e0_38 : Rule :=
  ⟨"投标人不足三个或者住宅规模较小的，", .choice, "协议选聘物业服务人"⟩
theorem rule_e2ed5c52b1e0_38 (e : Evidence) :
    (review check_e2ed5c52b1e0_38 e = present check_e2ed5c52b1e0_38.mode ↔ eligible check_e2ed5c52b1e0_38 e ∧
      e.confirms check_e2ed5c52b1e0_38.conduct = .yes ∧ e.refutes check_e2ed5c52b1e0_38.conduct = .no) ∧
    (review check_e2ed5c52b1e0_38 e = absent check_e2ed5c52b1e0_38.mode ↔ eligible check_e2ed5c52b1e0_38 e ∧
      e.confirms check_e2ed5c52b1e0_38.conduct = .no ∧ e.refutes check_e2ed5c52b1e0_38.conduct = .yes) ∧
    (review check_e2ed5c52b1e0_38 e = .conflict ↔ eligible check_e2ed5c52b1e0_38 e ∧
      e.confirms check_e2ed5c52b1e0_38.conduct = .yes ∧ e.refutes check_e2ed5c52b1e0_38.conduct = .yes) :=
  outcomes check_e2ed5c52b1e0_38 e
example : tests check_e2ed5c52b1e0_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第六十五条（节选）　已投入使用的物业管理区域内分户终端计量装置或者入户端口以外的专业经营设施设备及相关管线，专业经营单位应当承担维护管理责任。
应为事项正反记录核对
-/
def check_e2ed5c52b1e0_65 : Rule :=
  ⟨"已投入使用的物业管理区域内分户终端计量装置或者入户端口以外的专业经营设施设备及相关管线，专业经营单位", .duty, "承担维护管理责任"⟩
theorem rule_e2ed5c52b1e0_65 (e : Evidence) :
    (review check_e2ed5c52b1e0_65 e = present check_e2ed5c52b1e0_65.mode ↔ eligible check_e2ed5c52b1e0_65 e ∧
      e.confirms check_e2ed5c52b1e0_65.conduct = .yes ∧ e.refutes check_e2ed5c52b1e0_65.conduct = .no) ∧
    (review check_e2ed5c52b1e0_65 e = absent check_e2ed5c52b1e0_65.mode ↔ eligible check_e2ed5c52b1e0_65 e ∧
      e.confirms check_e2ed5c52b1e0_65.conduct = .no ∧ e.refutes check_e2ed5c52b1e0_65.conduct = .yes) ∧
    (review check_e2ed5c52b1e0_65 e = .conflict ↔ eligible check_e2ed5c52b1e0_65 e ∧
      e.confirms check_e2ed5c52b1e0_65.conduct = .yes ∧ e.refutes check_e2ed5c52b1e0_65.conduct = .yes) :=
  outcomes check_e2ed5c52b1e0_65 e
example : tests check_e2ed5c52b1e0_65 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第六十六条（节选）　供水、供气、供热、供电、通信、有线电视等专业经营单位应当在物业管理区域显著位置，公示服务范围和联系方式。
应为事项正反记录核对
-/
def check_e2ed5c52b1e0_66 : Rule :=
  ⟨"供水、供气、供热、供电、通信、有线电视等专业经营单位", .duty, "在物业管理区域显著位置，公示服务范围和联系方式"⟩
theorem rule_e2ed5c52b1e0_66 (e : Evidence) :
    (review check_e2ed5c52b1e0_66 e = present check_e2ed5c52b1e0_66.mode ↔ eligible check_e2ed5c52b1e0_66 e ∧
      e.confirms check_e2ed5c52b1e0_66.conduct = .yes ∧ e.refutes check_e2ed5c52b1e0_66.conduct = .no) ∧
    (review check_e2ed5c52b1e0_66 e = absent check_e2ed5c52b1e0_66.mode ↔ eligible check_e2ed5c52b1e0_66 e ∧
      e.confirms check_e2ed5c52b1e0_66.conduct = .no ∧ e.refutes check_e2ed5c52b1e0_66.conduct = .yes) ∧
    (review check_e2ed5c52b1e0_66 e = .conflict ↔ eligible check_e2ed5c52b1e0_66 e ∧
      e.confirms check_e2ed5c52b1e0_66.conduct = .yes ∧ e.refutes check_e2ed5c52b1e0_66.conduct = .yes) :=
  outcomes check_e2ed5c52b1e0_66 e
example : tests check_e2ed5c52b1e0_66 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第三条（节选）　本省促进中小企业发展应当坚持各类企业权利平等、机会平等、规则平等的原则，实行积极扶持、加强引导、完善服务、依法规范、保障权益的工作方针，创造保障中小企业健康发展的有利环境。
应为事项正反记录核对
-/
def check_579466a734db_3 : Rule :=
  ⟨"本省促进中小企业发展", .duty, "坚持各类企业权利平等、机会平等、规则平等的原则，实行积极扶持、加强引导、完善服务、依法规范、保障权益的工作方针，创造保障中小企业健康发展的有利环境"⟩
theorem rule_579466a734db_3 (e : Evidence) :
    (review check_579466a734db_3 e = present check_579466a734db_3.mode ↔ eligible check_579466a734db_3 e ∧
      e.confirms check_579466a734db_3.conduct = .yes ∧ e.refutes check_579466a734db_3.conduct = .no) ∧
    (review check_579466a734db_3 e = absent check_579466a734db_3.mode ↔ eligible check_579466a734db_3 e ∧
      e.confirms check_579466a734db_3.conduct = .no ∧ e.refutes check_579466a734db_3.conduct = .yes) ∧
    (review check_579466a734db_3 e = .conflict ↔ eligible check_579466a734db_3 e ∧
      e.confirms check_579466a734db_3.conduct = .yes ∧ e.refutes check_579466a734db_3.conduct = .yes) :=
  outcomes check_579466a734db_3 e
example : tests check_579466a734db_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第二十一条（节选）　审判机关应当依法公正审理涉及中小企业的各类案件，平等保护中小企业的诉讼权利和实体权益，提高审判和执行效率，防止因诉讼拖延影响企业生产经营。
应为事项正反记录核对
-/
def check_579466a734db_21 : Rule :=
  ⟨"审判机关", .duty, "依法公正审理涉及中小企业的各类案件，平等保护中小企业的诉讼权利和实体权益，提高审判和执行效率，防止因诉讼拖延影响企业生产经营"⟩
theorem rule_579466a734db_21 (e : Evidence) :
    (review check_579466a734db_21 e = present check_579466a734db_21.mode ↔ eligible check_579466a734db_21 e ∧
      e.confirms check_579466a734db_21.conduct = .yes ∧ e.refutes check_579466a734db_21.conduct = .no) ∧
    (review check_579466a734db_21 e = absent check_579466a734db_21.mode ↔ eligible check_579466a734db_21 e ∧
      e.confirms check_579466a734db_21.conduct = .no ∧ e.refutes check_579466a734db_21.conduct = .yes) ∧
    (review check_579466a734db_21 e = .conflict ↔ eligible check_579466a734db_21 e ∧
      e.confirms check_579466a734db_21.conduct = .yes ∧ e.refutes check_579466a734db_21.conduct = .yes) :=
  outcomes check_579466a734db_21 e
example : tests check_579466a734db_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第十九条（节选）　省政务数据主管部门应当协调、监督本省内的跨层级、跨地域、跨系统、跨部门、跨业务公共数据共享工作。
应为事项正反记录核对
-/
def check_c60da1b0126d_19 : Rule :=
  ⟨"省政务数据主管部门", .duty, "协调、监督本省内的跨层级、跨地域、跨系统、跨部门、跨业务公共数据共享工作"⟩
theorem rule_c60da1b0126d_19 (e : Evidence) :
    (review check_c60da1b0126d_19 e = present check_c60da1b0126d_19.mode ↔ eligible check_c60da1b0126d_19 e ∧
      e.confirms check_c60da1b0126d_19.conduct = .yes ∧ e.refutes check_c60da1b0126d_19.conduct = .no) ∧
    (review check_c60da1b0126d_19 e = absent check_c60da1b0126d_19.mode ↔ eligible check_c60da1b0126d_19 e ∧
      e.confirms check_c60da1b0126d_19.conduct = .no ∧ e.refutes check_c60da1b0126d_19.conduct = .yes) ∧
    (review check_c60da1b0126d_19 e = .conflict ↔ eligible check_c60da1b0126d_19 e ∧
      e.confirms check_c60da1b0126d_19.conduct = .yes ∧ e.refutes check_c60da1b0126d_19.conduct = .yes) :=
  outcomes check_c60da1b0126d_19 e
example : tests check_c60da1b0126d_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第二十八条（节选）　内部审计报告可以作为审计机关、有关部门或者社会审计组织进行相关工作的参考依据。
可选事项正反记录核对
-/
def check_b8a8b0246b34_28 : Rule :=
  ⟨"内部审计报告", .choice, "作为审计机关、有关部门或者社会审计组织进行相关工作的参考依据"⟩
theorem rule_b8a8b0246b34_28 (e : Evidence) :
    (review check_b8a8b0246b34_28 e = present check_b8a8b0246b34_28.mode ↔ eligible check_b8a8b0246b34_28 e ∧
      e.confirms check_b8a8b0246b34_28.conduct = .yes ∧ e.refutes check_b8a8b0246b34_28.conduct = .no) ∧
    (review check_b8a8b0246b34_28 e = absent check_b8a8b0246b34_28.mode ↔ eligible check_b8a8b0246b34_28 e ∧
      e.confirms check_b8a8b0246b34_28.conduct = .no ∧ e.refutes check_b8a8b0246b34_28.conduct = .yes) ∧
    (review check_b8a8b0246b34_28 e = .conflict ↔ eligible check_b8a8b0246b34_28 e ∧
      e.confirms check_b8a8b0246b34_28.conduct = .yes ∧ e.refutes check_b8a8b0246b34_28.conduct = .yes) :=
  outcomes check_b8a8b0246b34_28 e
example : tests check_b8a8b0246b34_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第三十四条（节选）　本条例第三条规定范围以外的单位开展内部审计工作可以参照本条例执行。
可选事项正反记录核对
-/
def check_b8a8b0246b34_34 : Rule :=
  ⟨"本条例第三条规定范围以外的单位开展内部审计工作", .choice, "参照本条例执行"⟩
theorem rule_b8a8b0246b34_34 (e : Evidence) :
    (review check_b8a8b0246b34_34 e = present check_b8a8b0246b34_34.mode ↔ eligible check_b8a8b0246b34_34 e ∧
      e.confirms check_b8a8b0246b34_34.conduct = .yes ∧ e.refutes check_b8a8b0246b34_34.conduct = .no) ∧
    (review check_b8a8b0246b34_34 e = absent check_b8a8b0246b34_34.mode ↔ eligible check_b8a8b0246b34_34 e ∧
      e.confirms check_b8a8b0246b34_34.conduct = .no ∧ e.refutes check_b8a8b0246b34_34.conduct = .yes) ∧
    (review check_b8a8b0246b34_34 e = .conflict ↔ eligible check_b8a8b0246b34_34 e ∧
      e.confirms check_b8a8b0246b34_34.conduct = .yes ∧ e.refutes check_b8a8b0246b34_34.conduct = .yes) :=
  outcomes check_b8a8b0246b34_34 e
example : tests check_b8a8b0246b34_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文节选
第十八条（节选）　具备条件的，应当折股量化。
应为事项正反记录核对
-/
def check_3fe91283670b_18 : Rule :=
  ⟨"具备条件的，", .duty, "折股量化"⟩
theorem rule_3fe91283670b_18 (e : Evidence) :
    (review check_3fe91283670b_18 e = present check_3fe91283670b_18.mode ↔ eligible check_3fe91283670b_18 e ∧
      e.confirms check_3fe91283670b_18.conduct = .yes ∧ e.refutes check_3fe91283670b_18.conduct = .no) ∧
    (review check_3fe91283670b_18 e = absent check_3fe91283670b_18.mode ↔ eligible check_3fe91283670b_18 e ∧
      e.confirms check_3fe91283670b_18.conduct = .no ∧ e.refutes check_3fe91283670b_18.conduct = .yes) ∧
    (review check_3fe91283670b_18 e = .conflict ↔ eligible check_3fe91283670b_18 e ∧
      e.confirms check_3fe91283670b_18.conduct = .yes ∧ e.refutes check_3fe91283670b_18.conduct = .yes) :=
  outcomes check_3fe91283670b_18 e
example : tests check_3fe91283670b_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第六条（节选）　农民在土地承包期内未改变土地用途的，可以用其土地承包经营权的预期收益作价出资加入农民专业合作社。
可选事项正反记录核对
-/
def check_6d6745983cbc_6 : Rule :=
  ⟨"农民在土地承包期内未改变土地用途的，", .choice, "用其土地承包经营权的预期收益作价出资加入农民专业合作社"⟩
theorem rule_6d6745983cbc_6 (e : Evidence) :
    (review check_6d6745983cbc_6 e = present check_6d6745983cbc_6.mode ↔ eligible check_6d6745983cbc_6 e ∧
      e.confirms check_6d6745983cbc_6.conduct = .yes ∧ e.refutes check_6d6745983cbc_6.conduct = .no) ∧
    (review check_6d6745983cbc_6 e = absent check_6d6745983cbc_6.mode ↔ eligible check_6d6745983cbc_6 e ∧
      e.confirms check_6d6745983cbc_6.conduct = .no ∧ e.refutes check_6d6745983cbc_6.conduct = .yes) ∧
    (review check_6d6745983cbc_6 e = .conflict ↔ eligible check_6d6745983cbc_6 e ∧
      e.confirms check_6d6745983cbc_6.conduct = .yes ∧ e.refutes check_6d6745983cbc_6.conduct = .yes) :=
  outcomes check_6d6745983cbc_6 e
example : tests check_6d6745983cbc_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第十五条（节选）　直接从江河、湖泊或者地下取水用于农田水利的，应当依法申请取水许可证，并履行建设项目水资源论证程序。
应为事项正反记录核对
-/
def check_342de8a767b8_15 : Rule :=
  ⟨"直接从江河、湖泊或者地下取水用于农田水利的，", .duty, "依法申请取水许可证，并履行建设项目水资源论证程序"⟩
theorem rule_342de8a767b8_15 (e : Evidence) :
    (review check_342de8a767b8_15 e = present check_342de8a767b8_15.mode ↔ eligible check_342de8a767b8_15 e ∧
      e.confirms check_342de8a767b8_15.conduct = .yes ∧ e.refutes check_342de8a767b8_15.conduct = .no) ∧
    (review check_342de8a767b8_15 e = absent check_342de8a767b8_15.mode ↔ eligible check_342de8a767b8_15 e ∧
      e.confirms check_342de8a767b8_15.conduct = .no ∧ e.refutes check_342de8a767b8_15.conduct = .yes) ∧
    (review check_342de8a767b8_15 e = .conflict ↔ eligible check_342de8a767b8_15 e ∧
      e.confirms check_342de8a767b8_15.conduct = .yes ∧ e.refutes check_342de8a767b8_15.conduct = .yes) :=
  outcomes check_342de8a767b8_15 e
example : tests check_342de8a767b8_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第十条（节选）　用人单位招用从事国家规定实行就业准入职业的劳动者，应当从取得相应职业资格证书的人员中录取。
应为事项正反记录核对
-/
def check_84da2867285b_10 : Rule :=
  ⟨"用人单位招用从事国家规定实行就业准入职业的劳动者，", .duty, "从取得相应职业资格证书的人员中录取"⟩
theorem rule_84da2867285b_10 (e : Evidence) :
    (review check_84da2867285b_10 e = present check_84da2867285b_10.mode ↔ eligible check_84da2867285b_10 e ∧
      e.confirms check_84da2867285b_10.conduct = .yes ∧ e.refutes check_84da2867285b_10.conduct = .no) ∧
    (review check_84da2867285b_10 e = absent check_84da2867285b_10.mode ↔ eligible check_84da2867285b_10 e ∧
      e.confirms check_84da2867285b_10.conduct = .no ∧ e.refutes check_84da2867285b_10.conduct = .yes) ∧
    (review check_84da2867285b_10 e = .conflict ↔ eligible check_84da2867285b_10 e ∧
      e.confirms check_84da2867285b_10.conduct = .yes ∧ e.refutes check_84da2867285b_10.conduct = .yes) :=
  outcomes check_84da2867285b_10 e
example : tests check_84da2867285b_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第八条（节选）　城市、县文物和城乡规划主管部门应当严格依法履行职责，对历史文化建筑的保护和使用情况进行日常巡查，及时制止、依法处理危害历史文化建筑的行为，督促、指导历史文化建筑保护责任人履行保护义务。
应为事项正反记录核对
-/
def check_6a7768162515_8 : Rule :=
  ⟨"城市、县文物和城乡规划主管部门", .duty, "严格依法履行职责，对历史文化建筑的保护和使用情况进行日常巡查，及时制止、依法处理危害历史文化建筑的行为，督促、指导历史文化建筑保护责任人履行保护义务"⟩
theorem rule_6a7768162515_8 (e : Evidence) :
    (review check_6a7768162515_8 e = present check_6a7768162515_8.mode ↔ eligible check_6a7768162515_8 e ∧
      e.confirms check_6a7768162515_8.conduct = .yes ∧ e.refutes check_6a7768162515_8.conduct = .no) ∧
    (review check_6a7768162515_8 e = absent check_6a7768162515_8.mode ↔ eligible check_6a7768162515_8 e ∧
      e.confirms check_6a7768162515_8.conduct = .no ∧ e.refutes check_6a7768162515_8.conduct = .yes) ∧
    (review check_6a7768162515_8 e = .conflict ↔ eligible check_6a7768162515_8 e ∧
      e.confirms check_6a7768162515_8.conduct = .yes ∧ e.refutes check_6a7768162515_8.conduct = .yes) :=
  outcomes check_6a7768162515_8 e
example : tests check_6a7768162515_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第十六条（节选）　历史文化建筑保护责任人应当履行保护历史文化建筑的义务。
应为事项正反记录核对
-/
def check_6a7768162515_16 : Rule :=
  ⟨"历史文化建筑保护责任人", .duty, "履行保护历史文化建筑的义务"⟩
theorem rule_6a7768162515_16 (e : Evidence) :
    (review check_6a7768162515_16 e = present check_6a7768162515_16.mode ↔ eligible check_6a7768162515_16 e ∧
      e.confirms check_6a7768162515_16.conduct = .yes ∧ e.refutes check_6a7768162515_16.conduct = .no) ∧
    (review check_6a7768162515_16 e = absent check_6a7768162515_16.mode ↔ eligible check_6a7768162515_16 e ∧
      e.confirms check_6a7768162515_16.conduct = .no ∧ e.refutes check_6a7768162515_16.conduct = .yes) ∧
    (review check_6a7768162515_16 e = .conflict ↔ eligible check_6a7768162515_16 e ∧
      e.confirms check_6a7768162515_16.conduct = .yes ∧ e.refutes check_6a7768162515_16.conduct = .yes) :=
  outcomes check_6a7768162515_16 e
example : tests check_6a7768162515_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第三十一条（节选）　选民登记应当做到不错、不重、不漏，使有选举权利的人都能依法行使选举权利。
应为事项正反记录核对
-/
def check_187968d4aeae_31 : Rule :=
  ⟨"选民登记", .duty, "做到不错、不重、不漏，使有选举权利的人都能依法行使选举权利"⟩
theorem rule_187968d4aeae_31 (e : Evidence) :
    (review check_187968d4aeae_31 e = present check_187968d4aeae_31.mode ↔ eligible check_187968d4aeae_31 e ∧
      e.confirms check_187968d4aeae_31.conduct = .yes ∧ e.refutes check_187968d4aeae_31.conduct = .no) ∧
    (review check_187968d4aeae_31 e = absent check_187968d4aeae_31.mode ↔ eligible check_187968d4aeae_31 e ∧
      e.confirms check_187968d4aeae_31.conduct = .no ∧ e.refutes check_187968d4aeae_31.conduct = .yes) ∧
    (review check_187968d4aeae_31 e = .conflict ↔ eligible check_187968d4aeae_31 e ∧
      e.confirms check_187968d4aeae_31.conduct = .yes ∧ e.refutes check_187968d4aeae_31.conduct = .yes) :=
  outcomes check_187968d4aeae_31 e
example : tests check_187968d4aeae_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第四十二条（节选）　正式代表候选人确定以后，选举委员会应当向选民介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_187968d4aeae_42 : Rule :=
  ⟨"正式代表候选人确定以后，选举委员会", .duty, "向选民介绍代表候选人的情况"⟩
theorem rule_187968d4aeae_42 (e : Evidence) :
    (review check_187968d4aeae_42 e = present check_187968d4aeae_42.mode ↔ eligible check_187968d4aeae_42 e ∧
      e.confirms check_187968d4aeae_42.conduct = .yes ∧ e.refutes check_187968d4aeae_42.conduct = .no) ∧
    (review check_187968d4aeae_42 e = absent check_187968d4aeae_42.mode ↔ eligible check_187968d4aeae_42 e ∧
      e.confirms check_187968d4aeae_42.conduct = .no ∧ e.refutes check_187968d4aeae_42.conduct = .yes) ∧
    (review check_187968d4aeae_42 e = .conflict ↔ eligible check_187968d4aeae_42 e ∧
      e.confirms check_187968d4aeae_42.conduct = .yes ∧ e.refutes check_187968d4aeae_42.conduct = .yes) :=
  outcomes check_187968d4aeae_42 e
example : tests check_187968d4aeae_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第四十八条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_187968d4aeae_48 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_187968d4aeae_48 (e : Evidence) :
    (review check_187968d4aeae_48 e = present check_187968d4aeae_48.mode ↔ eligible check_187968d4aeae_48 e ∧
      e.confirms check_187968d4aeae_48.conduct = .yes ∧ e.refutes check_187968d4aeae_48.conduct = .no) ∧
    (review check_187968d4aeae_48 e = absent check_187968d4aeae_48.mode ↔ eligible check_187968d4aeae_48 e ∧
      e.confirms check_187968d4aeae_48.conduct = .no ∧ e.refutes check_187968d4aeae_48.conduct = .yes) ∧
    (review check_187968d4aeae_48 e = .conflict ↔ eligible check_187968d4aeae_48 e ∧
      e.confirms check_187968d4aeae_48.conduct = .yes ∧ e.refutes check_187968d4aeae_48.conduct = .yes) :=
  outcomes check_187968d4aeae_48 e
example : tests check_187968d4aeae_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第六条（节选）　电力行政管理部门、供电企业应当向用电户宣传正确使用和节约电能的重要意义、方法，有关法律、法规、规章以及窃电的危害性，运用典型案例进行反窃电教育。
应为事项正反记录核对
-/
def check_ad98c66443ab_6 : Rule :=
  ⟨"电力行政管理部门、供电企业", .duty, "向用电户宣传正确使用和节约电能的重要意义、方法，有关法律、法规、规章以及窃电的危害性，运用典型案例进行反窃电教育"⟩
theorem rule_ad98c66443ab_6 (e : Evidence) :
    (review check_ad98c66443ab_6 e = present check_ad98c66443ab_6.mode ↔ eligible check_ad98c66443ab_6 e ∧
      e.confirms check_ad98c66443ab_6.conduct = .yes ∧ e.refutes check_ad98c66443ab_6.conduct = .no) ∧
    (review check_ad98c66443ab_6 e = absent check_ad98c66443ab_6.mode ↔ eligible check_ad98c66443ab_6 e ∧
      e.confirms check_ad98c66443ab_6.conduct = .no ∧ e.refutes check_ad98c66443ab_6.conduct = .yes) ∧
    (review check_ad98c66443ab_6 e = .conflict ↔ eligible check_ad98c66443ab_6 e ∧
      e.confirms check_ad98c66443ab_6.conduct = .yes ∧ e.refutes check_ad98c66443ab_6.conduct = .yes) :=
  outcomes check_ad98c66443ab_6 e
example : tests check_ad98c66443ab_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第二十三条（节选）　人大常委会应当运用执法检查、听取和审议专项工作报告、专题询问以及专题调研等形式，对人民政府、监察委员会、人民法院、人民检察院执行决定决议情况实施监督。
应为事项正反记录核对
-/
def check_bfd7338bf585_23 : Rule :=
  ⟨"人大常委会", .duty, "运用执法检查、听取和审议专项工作报告、专题询问以及专题调研等形式，对人民政府、监察委员会、人民法院、人民检察院执行决定决议情况实施监督"⟩
theorem rule_bfd7338bf585_23 (e : Evidence) :
    (review check_bfd7338bf585_23 e = present check_bfd7338bf585_23.mode ↔ eligible check_bfd7338bf585_23 e ∧
      e.confirms check_bfd7338bf585_23.conduct = .yes ∧ e.refutes check_bfd7338bf585_23.conduct = .no) ∧
    (review check_bfd7338bf585_23 e = absent check_bfd7338bf585_23.mode ↔ eligible check_bfd7338bf585_23 e ∧
      e.confirms check_bfd7338bf585_23.conduct = .no ∧ e.refutes check_bfd7338bf585_23.conduct = .yes) ∧
    (review check_bfd7338bf585_23 e = .conflict ↔ eligible check_bfd7338bf585_23 e ∧
      e.confirms check_bfd7338bf585_23.conduct = .yes ∧ e.refutes check_bfd7338bf585_23.conduct = .yes) :=
  outcomes check_bfd7338bf585_23 e
example : tests check_bfd7338bf585_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第七条（节选）　新区管委会机构应当按照精简高效的原则设置。
应为事项正反记录核对
-/
def check_f25e31399f35_7 : Rule :=
  ⟨"新区管委会机构", .duty, "按照精简高效的原则设置"⟩
theorem rule_f25e31399f35_7 (e : Evidence) :
    (review check_f25e31399f35_7 e = present check_f25e31399f35_7.mode ↔ eligible check_f25e31399f35_7 e ∧
      e.confirms check_f25e31399f35_7.conduct = .yes ∧ e.refutes check_f25e31399f35_7.conduct = .no) ∧
    (review check_f25e31399f35_7 e = absent check_f25e31399f35_7.mode ↔ eligible check_f25e31399f35_7 e ∧
      e.confirms check_f25e31399f35_7.conduct = .no ∧ e.refutes check_f25e31399f35_7.conduct = .yes) ∧
    (review check_f25e31399f35_7 e = .conflict ↔ eligible check_f25e31399f35_7 e ∧
      e.confirms check_f25e31399f35_7.conduct = .yes ∧ e.refutes check_f25e31399f35_7.conduct = .yes) :=
  outcomes check_f25e31399f35_7 e
example : tests check_f25e31399f35_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第三十九条（节选）　政务服务机构办理的行政许可事项，加盖政务服务机构印章后具有法律效力，其他部门不得重复审批。
禁止事项正反记录核对
-/
def check_f25e31399f35_39 : Rule :=
  ⟨"政务服务机构办理的行政许可事项，加盖政务服务机构印章后具有法律效力，其他部门", .ban, "重复审批"⟩
theorem rule_f25e31399f35_39 (e : Evidence) :
    (review check_f25e31399f35_39 e = present check_f25e31399f35_39.mode ↔ eligible check_f25e31399f35_39 e ∧
      e.confirms check_f25e31399f35_39.conduct = .yes ∧ e.refutes check_f25e31399f35_39.conduct = .no) ∧
    (review check_f25e31399f35_39 e = absent check_f25e31399f35_39.mode ↔ eligible check_f25e31399f35_39 e ∧
      e.confirms check_f25e31399f35_39.conduct = .no ∧ e.refutes check_f25e31399f35_39.conduct = .yes) ∧
    (review check_f25e31399f35_39 e = .conflict ↔ eligible check_f25e31399f35_39 e ∧
      e.confirms check_f25e31399f35_39.conduct = .yes ∧ e.refutes check_f25e31399f35_39.conduct = .yes) :=
  outcomes check_f25e31399f35_39 e
example : tests check_f25e31399f35_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第二十七条（节选）　图书馆、博物馆、文化馆、纪念馆、展览馆、美术馆、体育馆、工人文化宫、青少年宫、妇女儿童活动中心、老年人活动中心、音乐厅、剧院等公共文化体育服务单位应当结合各自职能，通过举办哲学社会科学普及讲座、展演，创作、播放哲学社会科学普及节目和宣传片，借阅、赠阅哲学社会科学普及读物和宣传品等形式，开展哲学社会科学普及活动。
应为事项正反记录核对
-/
def check_0f36afe8b8b3_27 : Rule :=
  ⟨"图书馆、博物馆、文化馆、纪念馆、展览馆、美术馆、体育馆、工人文化宫、青少年宫、妇女儿童活动中心、老年人活动中心、音乐厅、剧院等公共文化体育服务单位", .duty, "结合各自职能，通过举办哲学社会科学普及讲座、展演，创作、播放哲学社会科学普及节目和宣传片，借阅、赠阅哲学社会科学普及读物和宣传品等形式，开展哲学社会科学普及活动"⟩
theorem rule_0f36afe8b8b3_27 (e : Evidence) :
    (review check_0f36afe8b8b3_27 e = present check_0f36afe8b8b3_27.mode ↔ eligible check_0f36afe8b8b3_27 e ∧
      e.confirms check_0f36afe8b8b3_27.conduct = .yes ∧ e.refutes check_0f36afe8b8b3_27.conduct = .no) ∧
    (review check_0f36afe8b8b3_27 e = absent check_0f36afe8b8b3_27.mode ↔ eligible check_0f36afe8b8b3_27 e ∧
      e.confirms check_0f36afe8b8b3_27.conduct = .no ∧ e.refutes check_0f36afe8b8b3_27.conduct = .yes) ∧
    (review check_0f36afe8b8b3_27 e = .conflict ↔ eligible check_0f36afe8b8b3_27 e ∧
      e.confirms check_0f36afe8b8b3_27.conduct = .yes ∧ e.refutes check_0f36afe8b8b3_27.conduct = .yes) :=
  outcomes check_0f36afe8b8b3_27 e
example : tests check_0f36afe8b8b3_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第二十八条（节选）　被约见的有关国家机关负责人或者由他委托的负责人员应当听取代表的建议、批评和意见。
应为事项正反记录核对
-/
def check_84ad85b43a94_28 : Rule :=
  ⟨"被约见的有关国家机关负责人或者由他委托的负责人员", .duty, "听取代表的建议、批评和意见"⟩
theorem rule_84ad85b43a94_28 (e : Evidence) :
    (review check_84ad85b43a94_28 e = present check_84ad85b43a94_28.mode ↔ eligible check_84ad85b43a94_28 e ∧
      e.confirms check_84ad85b43a94_28.conduct = .yes ∧ e.refutes check_84ad85b43a94_28.conduct = .no) ∧
    (review check_84ad85b43a94_28 e = absent check_84ad85b43a94_28.mode ↔ eligible check_84ad85b43a94_28 e ∧
      e.confirms check_84ad85b43a94_28.conduct = .no ∧ e.refutes check_84ad85b43a94_28.conduct = .yes) ∧
    (review check_84ad85b43a94_28 e = .conflict ↔ eligible check_84ad85b43a94_28 e ∧
      e.confirms check_84ad85b43a94_28.conduct = .yes ∧ e.refutes check_84ad85b43a94_28.conduct = .yes) :=
  outcomes check_84ad85b43a94_28 e
example : tests check_84ad85b43a94_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第四十八条（节选）　为了便于代表执行代表职务，地方各级人民代表大会应当为本级人民代表大会代表制发代表证。
应为事项正反记录核对
-/
def check_84ad85b43a94_48 : Rule :=
  ⟨"为了便于代表执行代表职务，地方各级人民代表大会", .duty, "为本级人民代表大会代表制发代表证"⟩
theorem rule_84ad85b43a94_48 (e : Evidence) :
    (review check_84ad85b43a94_48 e = present check_84ad85b43a94_48.mode ↔ eligible check_84ad85b43a94_48 e ∧
      e.confirms check_84ad85b43a94_48.conduct = .yes ∧ e.refutes check_84ad85b43a94_48.conduct = .no) ∧
    (review check_84ad85b43a94_48 e = absent check_84ad85b43a94_48.mode ↔ eligible check_84ad85b43a94_48 e ∧
      e.confirms check_84ad85b43a94_48.conduct = .no ∧ e.refutes check_84ad85b43a94_48.conduct = .yes) ∧
    (review check_84ad85b43a94_48 e = .conflict ↔ eligible check_84ad85b43a94_48 e ∧
      e.confirms check_84ad85b43a94_48.conduct = .yes ∧ e.refutes check_84ad85b43a94_48.conduct = .yes) :=
  outcomes check_84ad85b43a94_48 e
example : tests check_84ad85b43a94_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第四十条（节选）　采取日照分析方法确定建设间距的，应当由具备城乡规划编制资质的单位，采用国家认定的日照分析工具编制日照分析报告。
应为事项正反记录核对
-/
def check_2f5df1a2147b_40 : Rule :=
  ⟨"采取日照分析方法确定建设间距的，", .duty, "由具备城乡规划编制资质的单位，采用国家认定的日照分析工具编制日照分析报告"⟩
theorem rule_2f5df1a2147b_40 (e : Evidence) :
    (review check_2f5df1a2147b_40 e = present check_2f5df1a2147b_40.mode ↔ eligible check_2f5df1a2147b_40 e ∧
      e.confirms check_2f5df1a2147b_40.conduct = .yes ∧ e.refutes check_2f5df1a2147b_40.conduct = .no) ∧
    (review check_2f5df1a2147b_40 e = absent check_2f5df1a2147b_40.mode ↔ eligible check_2f5df1a2147b_40 e ∧
      e.confirms check_2f5df1a2147b_40.conduct = .no ∧ e.refutes check_2f5df1a2147b_40.conduct = .yes) ∧
    (review check_2f5df1a2147b_40 e = .conflict ↔ eligible check_2f5df1a2147b_40 e ∧
      e.confirms check_2f5df1a2147b_40.conduct = .yes ∧ e.refutes check_2f5df1a2147b_40.conduct = .yes) :=
  outcomes check_2f5df1a2147b_40 e
example : tests check_2f5df1a2147b_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第三十四条（节选）　供热主管部门应当自用户投诉之时起24小时内采取现场免费测量的方式，确定室内温度。
应为事项正反记录核对
-/
def check_4e963ceef32e_34 : Rule :=
  ⟨"供热主管部门", .duty, "自用户投诉之时起24小时内采取现场免费测量的方式，确定室内温度"⟩
theorem rule_4e963ceef32e_34 (e : Evidence) :
    (review check_4e963ceef32e_34 e = present check_4e963ceef32e_34.mode ↔ eligible check_4e963ceef32e_34 e ∧
      e.confirms check_4e963ceef32e_34.conduct = .yes ∧ e.refutes check_4e963ceef32e_34.conduct = .no) ∧
    (review check_4e963ceef32e_34 e = absent check_4e963ceef32e_34.mode ↔ eligible check_4e963ceef32e_34 e ∧
      e.confirms check_4e963ceef32e_34.conduct = .no ∧ e.refutes check_4e963ceef32e_34.conduct = .yes) ∧
    (review check_4e963ceef32e_34 e = .conflict ↔ eligible check_4e963ceef32e_34 e ∧
      e.confirms check_4e963ceef32e_34.conduct = .yes ∧ e.refutes check_4e963ceef32e_34.conduct = .yes) :=
  outcomes check_4e963ceef32e_34 e
example : tests check_4e963ceef32e_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第十八条（节选）　任何单位在执行国家退休制度时，不得损害妇女的合法利益。
禁止事项正反记录核对
-/
def check_2e9ac0e0265f_18 : Rule :=
  ⟨"任何单位在执行国家退休制度时，", .ban, "损害妇女的合法利益"⟩
theorem rule_2e9ac0e0265f_18 (e : Evidence) :
    (review check_2e9ac0e0265f_18 e = present check_2e9ac0e0265f_18.mode ↔ eligible check_2e9ac0e0265f_18 e ∧
      e.confirms check_2e9ac0e0265f_18.conduct = .yes ∧ e.refutes check_2e9ac0e0265f_18.conduct = .no) ∧
    (review check_2e9ac0e0265f_18 e = absent check_2e9ac0e0265f_18.mode ↔ eligible check_2e9ac0e0265f_18 e ∧
      e.confirms check_2e9ac0e0265f_18.conduct = .no ∧ e.refutes check_2e9ac0e0265f_18.conduct = .yes) ∧
    (review check_2e9ac0e0265f_18 e = .conflict ↔ eligible check_2e9ac0e0265f_18 e ∧
      e.confirms check_2e9ac0e0265f_18.conduct = .yes ∧ e.refutes check_2e9ac0e0265f_18.conduct = .yes) :=
  outcomes check_2e9ac0e0265f_18 e
example : tests check_2e9ac0e0265f_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第十一条（节选）　国家建设依法征用土地，需要拆迁归侨、侨眷私有房屋的，拆迁单位应当于动迁前将批准拆迁通知书送达被拆迁房屋产权人或代管人，并商定补偿安置办法。
应为事项正反记录核对
-/
def check_4a7fc570db0b_11 : Rule :=
  ⟨"国家建设依法征用土地，需要拆迁归侨、侨眷私有房屋的，拆迁单位", .duty, "于动迁前将批准拆迁通知书送达被拆迁房屋产权人或代管人，并商定补偿安置办法"⟩
theorem rule_4a7fc570db0b_11 (e : Evidence) :
    (review check_4a7fc570db0b_11 e = present check_4a7fc570db0b_11.mode ↔ eligible check_4a7fc570db0b_11 e ∧
      e.confirms check_4a7fc570db0b_11.conduct = .yes ∧ e.refutes check_4a7fc570db0b_11.conduct = .no) ∧
    (review check_4a7fc570db0b_11 e = absent check_4a7fc570db0b_11.mode ↔ eligible check_4a7fc570db0b_11 e ∧
      e.confirms check_4a7fc570db0b_11.conduct = .no ∧ e.refutes check_4a7fc570db0b_11.conduct = .yes) ∧
    (review check_4a7fc570db0b_11 e = .conflict ↔ eligible check_4a7fc570db0b_11 e ∧
      e.confirms check_4a7fc570db0b_11.conduct = .yes ∧ e.refutes check_4a7fc570db0b_11.conduct = .yes) :=
  outcomes check_4a7fc570db0b_11 e
example : tests check_4a7fc570db0b_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第十二条（节选）　气象仪器、设备、标志和通信线路、信道等气象设施受法律保护，任何单位或者个人不得侵占、损毁或者擅自移动。
禁止事项正反记录核对
-/
def check_7e0b5c96dda3_12 : Rule :=
  ⟨"气象仪器、设备、标志和通信线路、信道等气象设施受法律保护，任何单位或者个人", .ban, "侵占、损毁或者擅自移动"⟩
theorem rule_7e0b5c96dda3_12 (e : Evidence) :
    (review check_7e0b5c96dda3_12 e = present check_7e0b5c96dda3_12.mode ↔ eligible check_7e0b5c96dda3_12 e ∧
      e.confirms check_7e0b5c96dda3_12.conduct = .yes ∧ e.refutes check_7e0b5c96dda3_12.conduct = .no) ∧
    (review check_7e0b5c96dda3_12 e = absent check_7e0b5c96dda3_12.mode ↔ eligible check_7e0b5c96dda3_12 e ∧
      e.confirms check_7e0b5c96dda3_12.conduct = .no ∧ e.refutes check_7e0b5c96dda3_12.conduct = .yes) ∧
    (review check_7e0b5c96dda3_12 e = .conflict ↔ eligible check_7e0b5c96dda3_12 e ∧
      e.confirms check_7e0b5c96dda3_12.conduct = .yes ∧ e.refutes check_7e0b5c96dda3_12.conduct = .yes) :=
  outcomes check_7e0b5c96dda3_12 e
example : tests check_7e0b5c96dda3_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第二十条（节选）　取得取水许可证开采地下水的单位或者个人，应当按照批准的井点布局、取水层位开凿取水井。
应为事项正反记录核对
-/
def check_abb45b412ec9_20 : Rule :=
  ⟨"取得取水许可证开采地下水的单位或者个人，", .duty, "按照批准的井点布局、取水层位开凿取水井"⟩
theorem rule_abb45b412ec9_20 (e : Evidence) :
    (review check_abb45b412ec9_20 e = present check_abb45b412ec9_20.mode ↔ eligible check_abb45b412ec9_20 e ∧
      e.confirms check_abb45b412ec9_20.conduct = .yes ∧ e.refutes check_abb45b412ec9_20.conduct = .no) ∧
    (review check_abb45b412ec9_20 e = absent check_abb45b412ec9_20.mode ↔ eligible check_abb45b412ec9_20 e ∧
      e.confirms check_abb45b412ec9_20.conduct = .no ∧ e.refutes check_abb45b412ec9_20.conduct = .yes) ∧
    (review check_abb45b412ec9_20 e = .conflict ↔ eligible check_abb45b412ec9_20 e ∧
      e.confirms check_abb45b412ec9_20.conduct = .yes ∧ e.refutes check_abb45b412ec9_20.conduct = .yes) :=
  outcomes check_abb45b412ec9_20 e
example : tests check_abb45b412ec9_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第十五条（节选）　地方审计机关负责人依照法定程序任免时，应当事先征求上一级审计机关的意见。
应为事项正反记录核对
-/
def check_b8b5bce993c6_15 : Rule :=
  ⟨"地方审计机关负责人依照法定程序任免时，", .duty, "事先征求上一级审计机关的意见"⟩
theorem rule_b8b5bce993c6_15 (e : Evidence) :
    (review check_b8b5bce993c6_15 e = present check_b8b5bce993c6_15.mode ↔ eligible check_b8b5bce993c6_15 e ∧
      e.confirms check_b8b5bce993c6_15.conduct = .yes ∧ e.refutes check_b8b5bce993c6_15.conduct = .no) ∧
    (review check_b8b5bce993c6_15 e = absent check_b8b5bce993c6_15.mode ↔ eligible check_b8b5bce993c6_15 e ∧
      e.confirms check_b8b5bce993c6_15.conduct = .no ∧ e.refutes check_b8b5bce993c6_15.conduct = .yes) ∧
    (review check_b8b5bce993c6_15 e = .conflict ↔ eligible check_b8b5bce993c6_15 e ∧
      e.confirms check_b8b5bce993c6_15.conduct = .yes ∧ e.refutes check_b8b5bce993c6_15.conduct = .yes) :=
  outcomes check_b8b5bce993c6_15 e
example : tests check_b8b5bce993c6_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第十二条（节选）　勘察、设计注册执业人员和施工图审查人员及其他专业技术人员应当按照国家和省规定的学时和内容，定期接受所在单位或者法律、法规规定的其他专业部门组织的继续教育。
应为事项正反记录核对
-/
def check_c2c080fa5a85_12 : Rule :=
  ⟨"勘察、设计注册执业人员和施工图审查人员及其他专业技术人员", .duty, "按照国家和省规定的学时和内容，定期接受所在单位或者法律、法规规定的其他专业部门组织的继续教育"⟩
theorem rule_c2c080fa5a85_12 (e : Evidence) :
    (review check_c2c080fa5a85_12 e = present check_c2c080fa5a85_12.mode ↔ eligible check_c2c080fa5a85_12 e ∧
      e.confirms check_c2c080fa5a85_12.conduct = .yes ∧ e.refutes check_c2c080fa5a85_12.conduct = .no) ∧
    (review check_c2c080fa5a85_12 e = absent check_c2c080fa5a85_12.mode ↔ eligible check_c2c080fa5a85_12 e ∧
      e.confirms check_c2c080fa5a85_12.conduct = .no ∧ e.refutes check_c2c080fa5a85_12.conduct = .yes) ∧
    (review check_c2c080fa5a85_12 e = .conflict ↔ eligible check_c2c080fa5a85_12 e ∧
      e.confirms check_c2c080fa5a85_12.conduct = .yes ∧ e.refutes check_c2c080fa5a85_12.conduct = .yes) :=
  outcomes check_c2c080fa5a85_12 e
example : tests check_c2c080fa5a85_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第十七条（节选）　建设单位应当将建设项目的勘察、设计业务发包给一个勘察、设计单位。
应为事项正反记录核对
-/
def check_c2c080fa5a85_17 : Rule :=
  ⟨"建设单位", .duty, "将建设项目的勘察、设计业务发包给一个勘察、设计单位"⟩
theorem rule_c2c080fa5a85_17 (e : Evidence) :
    (review check_c2c080fa5a85_17 e = present check_c2c080fa5a85_17.mode ↔ eligible check_c2c080fa5a85_17 e ∧
      e.confirms check_c2c080fa5a85_17.conduct = .yes ∧ e.refutes check_c2c080fa5a85_17.conduct = .no) ∧
    (review check_c2c080fa5a85_17 e = absent check_c2c080fa5a85_17.mode ↔ eligible check_c2c080fa5a85_17 e ∧
      e.confirms check_c2c080fa5a85_17.conduct = .no ∧ e.refutes check_c2c080fa5a85_17.conduct = .yes) ∧
    (review check_c2c080fa5a85_17 e = .conflict ↔ eligible check_c2c080fa5a85_17 e ∧
      e.confirms check_c2c080fa5a85_17.conduct = .yes ∧ e.refutes check_c2c080fa5a85_17.conduct = .yes) :=
  outcomes check_c2c080fa5a85_17 e
example : tests check_c2c080fa5a85_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第二十条（节选）　设区的市级、县级人民政府应当组建项目服务专班，协调有关单位对接保障供地、供水、供电、供气、供热、通讯、排水、道路、用工、物流、金融、环保等需求，督促有关单位按照规定流程和承诺时限办理行政许可事项和公共服务事项。
应为事项正反记录核对
-/
def check_bd7007b3b854_20 : Rule :=
  ⟨"设区的市级、县级人民政府", .duty, "组建项目服务专班，协调有关单位对接保障供地、供水、供电、供气、供热、通讯、排水、道路、用工、物流、金融、环保等需求，督促有关单位按照规定流程和承诺时限办理行政许可事项和公共服务事项"⟩
theorem rule_bd7007b3b854_20 (e : Evidence) :
    (review check_bd7007b3b854_20 e = present check_bd7007b3b854_20.mode ↔ eligible check_bd7007b3b854_20 e ∧
      e.confirms check_bd7007b3b854_20.conduct = .yes ∧ e.refutes check_bd7007b3b854_20.conduct = .no) ∧
    (review check_bd7007b3b854_20 e = absent check_bd7007b3b854_20.mode ↔ eligible check_bd7007b3b854_20 e ∧
      e.confirms check_bd7007b3b854_20.conduct = .no ∧ e.refutes check_bd7007b3b854_20.conduct = .yes) ∧
    (review check_bd7007b3b854_20 e = .conflict ↔ eligible check_bd7007b3b854_20 e ∧
      e.confirms check_bd7007b3b854_20.conduct = .yes ∧ e.refutes check_bd7007b3b854_20.conduct = .yes) :=
  outcomes check_bd7007b3b854_20 e
example : tests check_bd7007b3b854_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第二十九条（节选）　文明单位的职工奖励资金应当按照职工月平均工资的一倍至三倍发放。
应为事项正反记录核对
-/
def check_199f3cada03f_29 : Rule :=
  ⟨"文明单位的职工奖励资金", .duty, "按照职工月平均工资的一倍至三倍发放"⟩
theorem rule_199f3cada03f_29 (e : Evidence) :
    (review check_199f3cada03f_29 e = present check_199f3cada03f_29.mode ↔ eligible check_199f3cada03f_29 e ∧
      e.confirms check_199f3cada03f_29.conduct = .yes ∧ e.refutes check_199f3cada03f_29.conduct = .no) ∧
    (review check_199f3cada03f_29 e = absent check_199f3cada03f_29.mode ↔ eligible check_199f3cada03f_29 e ∧
      e.confirms check_199f3cada03f_29.conduct = .no ∧ e.refutes check_199f3cada03f_29.conduct = .yes) ∧
    (review check_199f3cada03f_29 e = .conflict ↔ eligible check_199f3cada03f_29 e ∧
      e.confirms check_199f3cada03f_29.conduct = .yes ∧ e.refutes check_199f3cada03f_29.conduct = .yes) :=
  outcomes check_199f3cada03f_29 e
example : tests check_199f3cada03f_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第三十五条（节选）　省精神文明建设指导委员会可以根据本条例制定实施办法。
可选事项正反记录核对
-/
def check_199f3cada03f_35 : Rule :=
  ⟨"省精神文明建设指导委员会", .choice, "根据本条例制定实施办法"⟩
theorem rule_199f3cada03f_35 (e : Evidence) :
    (review check_199f3cada03f_35 e = present check_199f3cada03f_35.mode ↔ eligible check_199f3cada03f_35 e ∧
      e.confirms check_199f3cada03f_35.conduct = .yes ∧ e.refutes check_199f3cada03f_35.conduct = .no) ∧
    (review check_199f3cada03f_35 e = absent check_199f3cada03f_35.mode ↔ eligible check_199f3cada03f_35 e ∧
      e.confirms check_199f3cada03f_35.conduct = .no ∧ e.refutes check_199f3cada03f_35.conduct = .yes) ∧
    (review check_199f3cada03f_35 e = .conflict ↔ eligible check_199f3cada03f_35 e ∧
      e.confirms check_199f3cada03f_35.conduct = .yes ∧ e.refutes check_199f3cada03f_35.conduct = .yes) :=
  outcomes check_199f3cada03f_35 e
example : tests check_199f3cada03f_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第二十六条（节选）　学校和教师应当允许未成年女学生在经期内不进行剧烈的体育活动。
应为事项正反记录核对
-/
def check_8e306630cda0_26 : Rule :=
  ⟨"学校和教师", .duty, "允许未成年女学生在经期内不进行剧烈的体育活动"⟩
theorem rule_8e306630cda0_26 (e : Evidence) :
    (review check_8e306630cda0_26 e = present check_8e306630cda0_26.mode ↔ eligible check_8e306630cda0_26 e ∧
      e.confirms check_8e306630cda0_26.conduct = .yes ∧ e.refutes check_8e306630cda0_26.conduct = .no) ∧
    (review check_8e306630cda0_26 e = absent check_8e306630cda0_26.mode ↔ eligible check_8e306630cda0_26 e ∧
      e.confirms check_8e306630cda0_26.conduct = .no ∧ e.refutes check_8e306630cda0_26.conduct = .yes) ∧
    (review check_8e306630cda0_26 e = .conflict ↔ eligible check_8e306630cda0_26 e ∧
      e.confirms check_8e306630cda0_26.conduct = .yes ∧ e.refutes check_8e306630cda0_26.conduct = .yes) :=
  outcomes check_8e306630cda0_26 e
example : tests check_8e306630cda0_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省森林植物园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce
原文节选
第八条（节选）　编制和调整植物园建设发展规划应当本着保护第一、引繁并重、布局合理、长短结合、持续发展的原则。
应为事项正反记录核对
-/
def check_8ee4c4ac4371_8 : Rule :=
  ⟨"编制和调整植物园建设发展规划", .duty, "本着保护第一、引繁并重、布局合理、长短结合、持续发展的原则"⟩
theorem rule_8ee4c4ac4371_8 (e : Evidence) :
    (review check_8ee4c4ac4371_8 e = present check_8ee4c4ac4371_8.mode ↔ eligible check_8ee4c4ac4371_8 e ∧
      e.confirms check_8ee4c4ac4371_8.conduct = .yes ∧ e.refutes check_8ee4c4ac4371_8.conduct = .no) ∧
    (review check_8ee4c4ac4371_8 e = absent check_8ee4c4ac4371_8.mode ↔ eligible check_8ee4c4ac4371_8 e ∧
      e.confirms check_8ee4c4ac4371_8.conduct = .no ∧ e.refutes check_8ee4c4ac4371_8.conduct = .yes) ∧
    (review check_8ee4c4ac4371_8 e = .conflict ↔ eligible check_8ee4c4ac4371_8 e ∧
      e.confirms check_8ee4c4ac4371_8.conduct = .yes ∧ e.refutes check_8ee4c4ac4371_8.conduct = .yes) :=
  outcomes check_8ee4c4ac4371_8 e
example : tests check_8ee4c4ac4371_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第九条（节选）　设立民办学校应当符合本省教育发展的需求，具备法律、法规规定的条件。
应为事项正反记录核对
-/
def check_22f965fc617c_9 : Rule :=
  ⟨"设立民办学校", .duty, "符合本省教育发展的需求，具备法律、法规规定的条件"⟩
theorem rule_22f965fc617c_9 (e : Evidence) :
    (review check_22f965fc617c_9 e = present check_22f965fc617c_9.mode ↔ eligible check_22f965fc617c_9 e ∧
      e.confirms check_22f965fc617c_9.conduct = .yes ∧ e.refutes check_22f965fc617c_9.conduct = .no) ∧
    (review check_22f965fc617c_9 e = absent check_22f965fc617c_9.mode ↔ eligible check_22f965fc617c_9 e ∧
      e.confirms check_22f965fc617c_9.conduct = .no ∧ e.refutes check_22f965fc617c_9.conduct = .yes) ∧
    (review check_22f965fc617c_9 e = .conflict ↔ eligible check_22f965fc617c_9 e ∧
      e.confirms check_22f965fc617c_9.conduct = .yes ∧ e.refutes check_22f965fc617c_9.conduct = .yes) :=
  outcomes check_22f965fc617c_9 e
example : tests check_22f965fc617c_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第四十二条（节选）　省人力资源和社会保障部门应当落实相关规定，畅通民营经济组织职称评审渠道，按照有关规定赋予专业技术人才密集、技术实力较强、内部管理规范的规模以上民营经济组织职称评审权限，并加强事中事后监管。
应为事项正反记录核对
-/
def check_ed5cd00fb3b2_42 : Rule :=
  ⟨"省人力资源和社会保障部门", .duty, "落实相关规定，畅通民营经济组织职称评审渠道，按照有关规定赋予专业技术人才密集、技术实力较强、内部管理规范的规模以上民营经济组织职称评审权限，并加强事中事后监管"⟩
theorem rule_ed5cd00fb3b2_42 (e : Evidence) :
    (review check_ed5cd00fb3b2_42 e = present check_ed5cd00fb3b2_42.mode ↔ eligible check_ed5cd00fb3b2_42 e ∧
      e.confirms check_ed5cd00fb3b2_42.conduct = .yes ∧ e.refutes check_ed5cd00fb3b2_42.conduct = .no) ∧
    (review check_ed5cd00fb3b2_42 e = absent check_ed5cd00fb3b2_42.mode ↔ eligible check_ed5cd00fb3b2_42 e ∧
      e.confirms check_ed5cd00fb3b2_42.conduct = .no ∧ e.refutes check_ed5cd00fb3b2_42.conduct = .yes) ∧
    (review check_ed5cd00fb3b2_42 e = .conflict ↔ eligible check_ed5cd00fb3b2_42 e ∧
      e.confirms check_ed5cd00fb3b2_42.conduct = .yes ∧ e.refutes check_ed5cd00fb3b2_42.conduct = .yes) :=
  outcomes check_ed5cd00fb3b2_42 e
example : tests check_ed5cd00fb3b2_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第九条（节选）　水土保持规划应当在水土流失调查结果及水土流失重点预防区和重点治理区划定的基础上编制。
应为事项正反记录核对
-/
def check_6a7349b3b443_9 : Rule :=
  ⟨"水土保持规划", .duty, "在水土流失调查结果及水土流失重点预防区和重点治理区划定的基础上编制"⟩
theorem rule_6a7349b3b443_9 (e : Evidence) :
    (review check_6a7349b3b443_9 e = present check_6a7349b3b443_9.mode ↔ eligible check_6a7349b3b443_9 e ∧
      e.confirms check_6a7349b3b443_9.conduct = .yes ∧ e.refutes check_6a7349b3b443_9.conduct = .no) ∧
    (review check_6a7349b3b443_9 e = absent check_6a7349b3b443_9.mode ↔ eligible check_6a7349b3b443_9 e ∧
      e.confirms check_6a7349b3b443_9.conduct = .no ∧ e.refutes check_6a7349b3b443_9.conduct = .yes) ∧
    (review check_6a7349b3b443_9 e = .conflict ↔ eligible check_6a7349b3b443_9 e ∧
      e.confirms check_6a7349b3b443_9.conduct = .yes ∧ e.refutes check_6a7349b3b443_9.conduct = .yes) :=
  outcomes check_6a7349b3b443_9 e
example : tests check_6a7349b3b443_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第三十八条（节选）　任何组织和个人不得擅自公布本省行政区域内重要地理信息数据。
禁止事项正反记录核对
-/
def check_e6885318f8d5_38 : Rule :=
  ⟨"任何组织和个人", .ban, "擅自公布本省行政区域内重要地理信息数据"⟩
theorem rule_e6885318f8d5_38 (e : Evidence) :
    (review check_e6885318f8d5_38 e = present check_e6885318f8d5_38.mode ↔ eligible check_e6885318f8d5_38 e ∧
      e.confirms check_e6885318f8d5_38.conduct = .yes ∧ e.refutes check_e6885318f8d5_38.conduct = .no) ∧
    (review check_e6885318f8d5_38 e = absent check_e6885318f8d5_38.mode ↔ eligible check_e6885318f8d5_38 e ∧
      e.confirms check_e6885318f8d5_38.conduct = .no ∧ e.refutes check_e6885318f8d5_38.conduct = .yes) ∧
    (review check_e6885318f8d5_38 e = .conflict ↔ eligible check_e6885318f8d5_38 e ∧
      e.confirms check_e6885318f8d5_38.conduct = .yes ∧ e.refutes check_e6885318f8d5_38.conduct = .yes) :=
  outcomes check_e6885318f8d5_38 e
example : tests check_e6885318f8d5_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第四十八条（节选）　县级以上人民政府和企业事业组织应当对有突出贡献的科学技术人员给予优厚待遇。
应为事项正反记录核对
-/
def check_93e5f2919bfa_48 : Rule :=
  ⟨"县级以上人民政府和企业事业组织", .duty, "对有突出贡献的科学技术人员给予优厚待遇"⟩
theorem rule_93e5f2919bfa_48 (e : Evidence) :
    (review check_93e5f2919bfa_48 e = present check_93e5f2919bfa_48.mode ↔ eligible check_93e5f2919bfa_48 e ∧
      e.confirms check_93e5f2919bfa_48.conduct = .yes ∧ e.refutes check_93e5f2919bfa_48.conduct = .no) ∧
    (review check_93e5f2919bfa_48 e = absent check_93e5f2919bfa_48.mode ↔ eligible check_93e5f2919bfa_48 e ∧
      e.confirms check_93e5f2919bfa_48.conduct = .no ∧ e.refutes check_93e5f2919bfa_48.conduct = .yes) ∧
    (review check_93e5f2919bfa_48 e = .conflict ↔ eligible check_93e5f2919bfa_48 e ∧
      e.confirms check_93e5f2919bfa_48.conduct = .yes ∧ e.refutes check_93e5f2919bfa_48.conduct = .yes) :=
  outcomes check_93e5f2919bfa_48 e
example : tests check_93e5f2919bfa_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第二十条（节选）　封冻期内，在通航河流冰面上堆积、遗弃的各种物品，有关单位和个人应当在流冰前全部清除。
应为事项正反记录核对
-/
def check_05babb19b552_20 : Rule :=
  ⟨"封冻期内，在通航河流冰面上堆积、遗弃的各种物品，有关单位和个人", .duty, "在流冰前全部清除"⟩
theorem rule_05babb19b552_20 (e : Evidence) :
    (review check_05babb19b552_20 e = present check_05babb19b552_20.mode ↔ eligible check_05babb19b552_20 e ∧
      e.confirms check_05babb19b552_20.conduct = .yes ∧ e.refutes check_05babb19b552_20.conduct = .no) ∧
    (review check_05babb19b552_20 e = absent check_05babb19b552_20.mode ↔ eligible check_05babb19b552_20 e ∧
      e.confirms check_05babb19b552_20.conduct = .no ∧ e.refutes check_05babb19b552_20.conduct = .yes) ∧
    (review check_05babb19b552_20 e = .conflict ↔ eligible check_05babb19b552_20 e ∧
      e.confirms check_05babb19b552_20.conduct = .yes ∧ e.refutes check_05babb19b552_20.conduct = .yes) :=
  outcomes check_05babb19b552_20 e
example : tests check_05babb19b552_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第二十六条（节选）　县级以上人大常委会应当选择本行政区域内若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，制定年度监督工作计划，采取执法检查、听取专项报告、专题询问和质询等方式实施监督，促进依法行政。
应为事项正反记录核对
-/
def check_ab04127999c6_26 : Rule :=
  ⟨"县级以上人大常委会", .duty, "选择本行政区域内若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，制定年度监督工作计划，采取执法检查、听取专项报告、专题询问和质询等方式实施监督，促进依法行政"⟩
theorem rule_ab04127999c6_26 (e : Evidence) :
    (review check_ab04127999c6_26 e = present check_ab04127999c6_26.mode ↔ eligible check_ab04127999c6_26 e ∧
      e.confirms check_ab04127999c6_26.conduct = .yes ∧ e.refutes check_ab04127999c6_26.conduct = .no) ∧
    (review check_ab04127999c6_26 e = absent check_ab04127999c6_26.mode ↔ eligible check_ab04127999c6_26 e ∧
      e.confirms check_ab04127999c6_26.conduct = .no ∧ e.refutes check_ab04127999c6_26.conduct = .yes) ∧
    (review check_ab04127999c6_26 e = .conflict ↔ eligible check_ab04127999c6_26 e ∧
      e.confirms check_ab04127999c6_26.conduct = .yes ∧ e.refutes check_ab04127999c6_26.conduct = .yes) :=
  outcomes check_ab04127999c6_26 e
example : tests check_ab04127999c6_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第六十二条（节选）　具有行政调解职责的行政机关、行业性专业性调解组织或者其行业主管部门，应当每季度末向同级司法行政部门报送相关统计数据。
应为事项正反记录核对
-/
def check_018ffe94b876_62 : Rule :=
  ⟨"具有行政调解职责的行政机关、行业性专业性调解组织或者其行业主管部门，", .duty, "每季度末向同级司法行政部门报送相关统计数据"⟩
theorem rule_018ffe94b876_62 (e : Evidence) :
    (review check_018ffe94b876_62 e = present check_018ffe94b876_62.mode ↔ eligible check_018ffe94b876_62 e ∧
      e.confirms check_018ffe94b876_62.conduct = .yes ∧ e.refutes check_018ffe94b876_62.conduct = .no) ∧
    (review check_018ffe94b876_62 e = absent check_018ffe94b876_62.mode ↔ eligible check_018ffe94b876_62 e ∧
      e.confirms check_018ffe94b876_62.conduct = .no ∧ e.refutes check_018ffe94b876_62.conduct = .yes) ∧
    (review check_018ffe94b876_62 e = .conflict ↔ eligible check_018ffe94b876_62 e ∧
      e.confirms check_018ffe94b876_62.conduct = .yes ∧ e.refutes check_018ffe94b876_62.conduct = .yes) :=
  outcomes check_018ffe94b876_62 e
example : tests check_018ffe94b876_62 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第二十九条（节选）　省人民政府和边境所在地设区的市级、县级人民政府应当增加边境地区公共教育资源配置，推动优质教育资源向边境地区流动，支持在边境地区建设高等教育平台和职业教育平台，在边境城市设立分校或者开展其他形式的合作办学。
应为事项正反记录核对
-/
def check_745591c921d2_29 : Rule :=
  ⟨"省人民政府和边境所在地设区的市级、县级人民政府", .duty, "增加边境地区公共教育资源配置，推动优质教育资源向边境地区流动，支持在边境地区建设高等教育平台和职业教育平台，在边境城市设立分校或者开展其他形式的合作办学"⟩
theorem rule_745591c921d2_29 (e : Evidence) :
    (review check_745591c921d2_29 e = present check_745591c921d2_29.mode ↔ eligible check_745591c921d2_29 e ∧
      e.confirms check_745591c921d2_29.conduct = .yes ∧ e.refutes check_745591c921d2_29.conduct = .no) ∧
    (review check_745591c921d2_29 e = absent check_745591c921d2_29.mode ↔ eligible check_745591c921d2_29 e ∧
      e.confirms check_745591c921d2_29.conduct = .no ∧ e.refutes check_745591c921d2_29.conduct = .yes) ∧
    (review check_745591c921d2_29 e = .conflict ↔ eligible check_745591c921d2_29 e ∧
      e.confirms check_745591c921d2_29.conduct = .yes ∧ e.refutes check_745591c921d2_29.conduct = .yes) :=
  outcomes check_745591c921d2_29 e
example : tests check_745591c921d2_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百条（节选）　进行施工、维修、养护等作业的单位，应当在批准的时间、地点、范围内进行。
应为事项正反记录核对
-/
def check_d3f68cd1e21b_100 : Rule :=
  ⟨"进行施工、维修、养护等作业的单位，", .duty, "在批准的时间、地点、范围内进行"⟩
theorem rule_d3f68cd1e21b_100 (e : Evidence) :
    (review check_d3f68cd1e21b_100 e = present check_d3f68cd1e21b_100.mode ↔ eligible check_d3f68cd1e21b_100 e ∧
      e.confirms check_d3f68cd1e21b_100.conduct = .yes ∧ e.refutes check_d3f68cd1e21b_100.conduct = .no) ∧
    (review check_d3f68cd1e21b_100 e = absent check_d3f68cd1e21b_100.mode ↔ eligible check_d3f68cd1e21b_100 e ∧
      e.confirms check_d3f68cd1e21b_100.conduct = .no ∧ e.refutes check_d3f68cd1e21b_100.conduct = .yes) ∧
    (review check_d3f68cd1e21b_100 e = .conflict ↔ eligible check_d3f68cd1e21b_100 e ∧
      e.confirms check_d3f68cd1e21b_100.conduct = .yes ∧ e.refutes check_d3f68cd1e21b_100.conduct = .yes) :=
  outcomes check_d3f68cd1e21b_100 e
example : tests check_d3f68cd1e21b_100 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第三十八条（节选）　在口岸设立的国际道路运输管理机构应当与对外经济贸易主管部门和国际货物运输代理企业建立运力、货源信息共享机制，及时发布车辆和货源信息，为国际道路运输提供服务。
应为事项正反记录核对
-/
def check_12453068b92d_38 : Rule :=
  ⟨"在口岸设立的国际道路运输管理机构", .duty, "与对外经济贸易主管部门和国际货物运输代理企业建立运力、货源信息共享机制，及时发布车辆和货源信息，为国际道路运输提供服务"⟩
theorem rule_12453068b92d_38 (e : Evidence) :
    (review check_12453068b92d_38 e = present check_12453068b92d_38.mode ↔ eligible check_12453068b92d_38 e ∧
      e.confirms check_12453068b92d_38.conduct = .yes ∧ e.refutes check_12453068b92d_38.conduct = .no) ∧
    (review check_12453068b92d_38 e = absent check_12453068b92d_38.mode ↔ eligible check_12453068b92d_38 e ∧
      e.confirms check_12453068b92d_38.conduct = .no ∧ e.refutes check_12453068b92d_38.conduct = .yes) ∧
    (review check_12453068b92d_38 e = .conflict ↔ eligible check_12453068b92d_38 e ∧
      e.confirms check_12453068b92d_38.conduct = .yes ∧ e.refutes check_12453068b92d_38.conduct = .yes) :=
  outcomes check_12453068b92d_38 e
example : tests check_12453068b92d_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第十六条（节选）　封禁保护区所在地人民政府应当在明显位置设立标牌，明示封禁保护区的范围、界限和保护措施。
应为事项正反记录核对
-/
def check_f772b2d3d01d_16 : Rule :=
  ⟨"封禁保护区所在地人民政府", .duty, "在明显位置设立标牌，明示封禁保护区的范围、界限和保护措施"⟩
theorem rule_f772b2d3d01d_16 (e : Evidence) :
    (review check_f772b2d3d01d_16 e = present check_f772b2d3d01d_16.mode ↔ eligible check_f772b2d3d01d_16 e ∧
      e.confirms check_f772b2d3d01d_16.conduct = .yes ∧ e.refutes check_f772b2d3d01d_16.conduct = .no) ∧
    (review check_f772b2d3d01d_16 e = absent check_f772b2d3d01d_16.mode ↔ eligible check_f772b2d3d01d_16 e ∧
      e.confirms check_f772b2d3d01d_16.conduct = .no ∧ e.refutes check_f772b2d3d01d_16.conduct = .yes) ∧
    (review check_f772b2d3d01d_16 e = .conflict ↔ eligible check_f772b2d3d01d_16 e ∧
      e.confirms check_f772b2d3d01d_16.conduct = .yes ∧ e.refutes check_f772b2d3d01d_16.conduct = .yes) :=
  outcomes check_f772b2d3d01d_16 e
example : tests check_f772b2d3d01d_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第三十三条（节选）　金融部门应当给予信贷支持。
应为事项正反记录核对
-/
def check_f772b2d3d01d_33 : Rule :=
  ⟨"金融部门", .duty, "给予信贷支持"⟩
theorem rule_f772b2d3d01d_33 (e : Evidence) :
    (review check_f772b2d3d01d_33 e = present check_f772b2d3d01d_33.mode ↔ eligible check_f772b2d3d01d_33 e ∧
      e.confirms check_f772b2d3d01d_33.conduct = .yes ∧ e.refutes check_f772b2d3d01d_33.conduct = .no) ∧
    (review check_f772b2d3d01d_33 e = absent check_f772b2d3d01d_33.mode ↔ eligible check_f772b2d3d01d_33 e ∧
      e.confirms check_f772b2d3d01d_33.conduct = .no ∧ e.refutes check_f772b2d3d01d_33.conduct = .yes) ∧
    (review check_f772b2d3d01d_33 e = .conflict ↔ eligible check_f772b2d3d01d_33 e ∧
      e.confirms check_f772b2d3d01d_33.conduct = .yes ∧ e.refutes check_f772b2d3d01d_33.conduct = .yes) :=
  outcomes check_f772b2d3d01d_33 e
example : tests check_f772b2d3d01d_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第九条（节选）　用人单位协商代表由法定代表人或者由其指定的负责人确定，首席代表应当由用人单位法定代表人或者其书面委托的本方协商代表担任。
应为事项正反记录核对
-/
def check_13379cd1c1cf_9 : Rule :=
  ⟨"用人单位协商代表由法定代表人或者由其指定的负责人确定，首席代表", .duty, "由用人单位法定代表人或者其书面委托的本方协商代表担任"⟩
theorem rule_13379cd1c1cf_9 (e : Evidence) :
    (review check_13379cd1c1cf_9 e = present check_13379cd1c1cf_9.mode ↔ eligible check_13379cd1c1cf_9 e ∧
      e.confirms check_13379cd1c1cf_9.conduct = .yes ∧ e.refutes check_13379cd1c1cf_9.conduct = .no) ∧
    (review check_13379cd1c1cf_9 e = absent check_13379cd1c1cf_9.mode ↔ eligible check_13379cd1c1cf_9 e ∧
      e.confirms check_13379cd1c1cf_9.conduct = .no ∧ e.refutes check_13379cd1c1cf_9.conduct = .yes) ∧
    (review check_13379cd1c1cf_9 e = .conflict ↔ eligible check_13379cd1c1cf_9 e ∧
      e.confirms check_13379cd1c1cf_9.conduct = .yes ∧ e.refutes check_13379cd1c1cf_9.conduct = .yes) :=
  outcomes check_13379cd1c1cf_9 e
example : tests check_13379cd1c1cf_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第四条（节选）　开展预算审查监督工作应当坚持以人民为中心，依法审查监督，聚焦重点，注重实效，保障宪法、法律、法规贯彻实施。
应为事项正反记录核对
-/
def check_8cc466d56f62_4 : Rule :=
  ⟨"开展预算审查监督工作", .duty, "坚持以人民为中心，依法审查监督，聚焦重点，注重实效，保障宪法、法律、法规贯彻实施"⟩
theorem rule_8cc466d56f62_4 (e : Evidence) :
    (review check_8cc466d56f62_4 e = present check_8cc466d56f62_4.mode ↔ eligible check_8cc466d56f62_4 e ∧
      e.confirms check_8cc466d56f62_4.conduct = .yes ∧ e.refutes check_8cc466d56f62_4.conduct = .no) ∧
    (review check_8cc466d56f62_4 e = absent check_8cc466d56f62_4.mode ↔ eligible check_8cc466d56f62_4 e ∧
      e.confirms check_8cc466d56f62_4.conduct = .no ∧ e.refutes check_8cc466d56f62_4.conduct = .yes) ∧
    (review check_8cc466d56f62_4 e = .conflict ↔ eligible check_8cc466d56f62_4 e ∧
      e.confirms check_8cc466d56f62_4.conduct = .yes ∧ e.refutes check_8cc466d56f62_4.conduct = .yes) :=
  outcomes check_8cc466d56f62_4 e
example : tests check_8cc466d56f62_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第五十二条（节选）　从事网络订餐配送的，应当遵守本条例第四十六条第二款的规定。
应为事项正反记录核对
-/
def check_0060519ef94d_52 : Rule :=
  ⟨"从事网络订餐配送的，", .duty, "遵守本条例第四十六条第二款的规定"⟩
theorem rule_0060519ef94d_52 (e : Evidence) :
    (review check_0060519ef94d_52 e = present check_0060519ef94d_52.mode ↔ eligible check_0060519ef94d_52 e ∧
      e.confirms check_0060519ef94d_52.conduct = .yes ∧ e.refutes check_0060519ef94d_52.conduct = .no) ∧
    (review check_0060519ef94d_52 e = absent check_0060519ef94d_52.mode ↔ eligible check_0060519ef94d_52 e ∧
      e.confirms check_0060519ef94d_52.conduct = .no ∧ e.refutes check_0060519ef94d_52.conduct = .yes) ∧
    (review check_0060519ef94d_52 e = .conflict ↔ eligible check_0060519ef94d_52 e ∧
      e.confirms check_0060519ef94d_52.conduct = .yes ∧ e.refutes check_0060519ef94d_52.conduct = .yes) :=
  outcomes check_0060519ef94d_52 e
example : tests check_0060519ef94d_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
