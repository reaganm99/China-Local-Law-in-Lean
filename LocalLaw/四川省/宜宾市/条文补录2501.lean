import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第二十一条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_6debdb6cee23_21 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_6debdb6cee23_21 (e : Evidence) :
    review check_6debdb6cee23_21 e = .met ↔ fulfilled check_6debdb6cee23_21 e :=
  met_iff check_6debdb6cee23_21 e
example : tests check_6debdb6cee23_21 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第九条（节选）　市人民政府、南广河流域县级人民政府应当依法落实长江流域规划体系，
行动合法性核对
-/
def check_3e0cae0666fa_9 : Rule := ⟨"市人民政府、南广河流域县级人民政府", .lawful, "依法", "落实长江流域规划体系"⟩
theorem rule_3e0cae0666fa_9 (e : Evidence) :
    review check_3e0cae0666fa_9 e = .met ↔ fulfilled check_3e0cae0666fa_9 e :=
  met_iff check_3e0cae0666fa_9 e
example : tests check_3e0cae0666fa_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第十八条（节选）　南广河流域水资源保护与利用，应当优先满足城乡居民生活用水，
行动优先性核对
-/
def check_3e0cae0666fa_18 : Rule := ⟨"南广河流域水资源保护与利用，", .priority, "优先", "满足城乡居民生活用水"⟩
theorem rule_3e0cae0666fa_18 (e : Evidence) :
    review check_3e0cae0666fa_18 e = .met ↔ fulfilled check_3e0cae0666fa_18 e :=
  met_iff check_3e0cae0666fa_18 e
example : tests check_3e0cae0666fa_18 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第七条（节选）　机关、社会团体、企业事业单位、其他组织和个人应当积极参与文明行为促进工作。
办理程度核对
-/
def check_614c6c0a2801_7 : Rule := ⟨"机关、社会团体、企业事业单位、其他组织和个人", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_614c6c0a2801_7 (e : Evidence) :
    review check_614c6c0a2801_7 e = .met ↔ fulfilled check_614c6c0a2801_7 e :=
  met_iff check_614c6c0a2801_7 e
example : tests check_614c6c0a2801_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第三十条（节选）　村（居）民委员会、业主委员会、行业协会应当依法制定村规民约、居民公约、业主规约、行业规范等，
行动合法性核对
-/
def check_614c6c0a2801_30 : Rule := ⟨"村（居）民委员会、业主委员会、行业协会", .lawful, "依法", "制定村规民约、居民公约、业主规约、行业规范等"⟩
theorem rule_614c6c0a2801_30 (e : Evidence) :
    review check_614c6c0a2801_30 e = .met ↔ fulfilled check_614c6c0a2801_30 e :=
  met_iff check_614c6c0a2801_30 e
example : tests check_614c6c0a2801_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第三十七条（节选）　市、县级精神文明建设工作指导机构应当依法建立健全文明行为记录制度，
行动合法性核对
-/
def check_614c6c0a2801_37 : Rule := ⟨"市、县级精神文明建设工作指导机构", .lawful, "依法", "建立健全文明行为记录制度"⟩
theorem rule_614c6c0a2801_37 (e : Evidence) :
    review check_614c6c0a2801_37 e = .met ↔ fulfilled check_614c6c0a2801_37 e :=
  met_iff check_614c6c0a2801_37 e
example : tests check_614c6c0a2801_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第二十二条（节选）　机动车停车应当按照规定缴纳停车费。
行动与明示依据核对
-/
def check_2cebf5a3fb07_22 : Rule := ⟨"机动车停车", .reference, "按照规定", "缴纳停车费"⟩
theorem rule_2cebf5a3fb07_22 (e : Evidence) :
    review check_2cebf5a3fb07_22 e = .met ↔ fulfilled check_2cebf5a3fb07_22 e :=
  met_iff check_2cebf5a3fb07_22 e
example : tests check_2cebf5a3fb07_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第二十四条（节选）　李庄古镇保护范围内的供排水管线、雨污分流管道、电力线路、燃气管道、有线电视及通讯网络等管网应当逐步采取地下敷设方式。
办理程度核对
-/
def check_d25f127fa427_24 : Rule := ⟨"李庄古镇保护范围内的供排水管线、雨污分流管道、电力线路、燃气管道、有线电视及通讯网络等管网", .quality, "逐步", "采取地下敷设方式"⟩
theorem rule_d25f127fa427_24 (e : Evidence) :
    review check_d25f127fa427_24 e = .met ↔ fulfilled check_d25f127fa427_24 e :=
  met_iff check_d25f127fa427_24 e
example : tests check_d25f127fa427_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第十二条（节选）　建设项目应当严格遵守海绵城市建设专项规划，
办理程度核对
-/
def check_bc812ecb41d5_12 : Rule := ⟨"建设项目", .quality, "严格", "遵守海绵城市建设专项规划"⟩
theorem rule_bc812ecb41d5_12 (e : Evidence) :
    review check_bc812ecb41d5_12 e = .met ↔ fulfilled check_bc812ecb41d5_12 e :=
  met_iff check_bc812ecb41d5_12 e
example : tests check_bc812ecb41d5_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第七条（节选）　市、县级人民政府应当充分利用新闻发布等制度，
办理程度核对
-/
def check_dbf9364c4ded_7 : Rule := ⟨"市、县级人民政府", .quality, "充分", "利用新闻发布等制度"⟩
theorem rule_dbf9364c4ded_7 (e : Evidence) :
    review check_dbf9364c4ded_7 e = .met ↔ fulfilled check_dbf9364c4ded_7 e :=
  met_iff check_dbf9364c4ded_7 e
example : tests check_dbf9364c4ded_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第十条（节选）　市、县级人民政府自然资源主管部门应当依法审查建设工程设计方案，
行动合法性核对
-/
def check_dbf9364c4ded_10 : Rule := ⟨"市、县级人民政府自然资源主管部门", .lawful, "依法", "审查建设工程设计方案"⟩
theorem rule_dbf9364c4ded_10 (e : Evidence) :
    review check_dbf9364c4ded_10 e = .met ↔ fulfilled check_dbf9364c4ded_10 e :=
  met_iff check_dbf9364c4ded_10 e
example : tests check_dbf9364c4ded_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
