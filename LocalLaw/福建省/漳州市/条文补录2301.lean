import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第二十一条（节选）　提请市人民代表大会会议和常务委员会会议审议的法规案，提案人应当同时提交法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_a97c2fdcdf8b_21 : Rule := ⟨"提请市人民代表大会会议和常务委员会会议审议的法规案，提案人", "同时提交法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_a97c2fdcdf8b_21 (e : Evidence) :
    review check_a97c2fdcdf8b_21 e = .met ↔ fulfilled check_a97c2fdcdf8b_21 e :=
  met_iff check_a97c2fdcdf8b_21 e
example : tests check_a97c2fdcdf8b_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第三十九条（节选）　列入常务委员会会议议程的法规案，法制委员会等有关专门委员会和常务委员会有关工作机构应当开展调查研究和论证，广泛征求市人民代表大会代表、县（区）人民代表大会常务委员会和基层立法联系点等各方面的意见，并将有关情况予以反馈。
并列行为核对
-/
def check_a97c2fdcdf8b_39 : Rule := ⟨"列入常务委员会会议议程的法规案，法制委员会等有关专门委员会和常务委员会有关工作机构", "开展调查研究和论证，广泛征求市人民代表大会代表、县（区）人民代表大会常务委员会和基层立法联系点等各方面的意见", .none, "将有关情况予以反馈"⟩
theorem rule_a97c2fdcdf8b_39 (e : Evidence) :
    review check_a97c2fdcdf8b_39 e = .met ↔ fulfilled check_a97c2fdcdf8b_39 e :=
  met_iff check_a97c2fdcdf8b_39 e
example : tests check_a97c2fdcdf8b_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第十九条（节选）　设置人是户外广告和招牌的维护管理责任人，应当负责户外广告设施和招牌的日常检查维护，确保户外广告设施和招牌的安全并保持完好、整洁、美观。
并列行为核对
-/
def check_5385b59c8073_19 : Rule := ⟨"设置人是户外广告和招牌的维护管理责任人，", "负责户外广告设施和招牌的日常检查维护，确保户外广告设施和招牌的安全", .none, "保持完好、整洁、美观"⟩
theorem rule_5385b59c8073_19 (e : Evidence) :
    review check_5385b59c8073_19 e = .met ↔ fulfilled check_5385b59c8073_19 e :=
  met_iff check_5385b59c8073_19 e
example : tests check_5385b59c8073_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文节选
第十三条（节选）　有关政务服务机构应当参加政务服务中心管理机构依申请组织召开的联审联办会议，并出具书面意见；
并列行为核对
-/
def check_04c9c217521d_13 : Rule := ⟨"有关政务服务机构", "参加政务服务中心管理机构依申请组织召开的联审联办会议", .none, "出具书面意见"⟩
theorem rule_04c9c217521d_13 (e : Evidence) :
    review check_04c9c217521d_13 e = .met ↔ fulfilled check_04c9c217521d_13 e :=
  met_iff check_04c9c217521d_13 e
example : tests check_04c9c217521d_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第十条（节选）　市、县（区）人民政府应当结合本区域实际情况，将对排水流域影响重大的山体、城市公园绿地、雨水调蓄公园等海绵城市设施，确定为重要生态空间，并公布相应的保护范围。
并列行为核对
-/
def check_643663e2c9d1_10 : Rule := ⟨"市、县（区）人民政府", "结合本区域实际情况，将对排水流域影响重大的山体、城市公园绿地、雨水调蓄公园等海绵城市设施，确定为重要生态空间", .none, "公布相应的保护范围"⟩
theorem rule_643663e2c9d1_10 (e : Evidence) :
    review check_643663e2c9d1_10 e = .met ↔ fulfilled check_643663e2c9d1_10 e :=
  met_iff check_643663e2c9d1_10 e
example : tests check_643663e2c9d1_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第二十一条（节选）　因工程建设等需要，确需挖掘、拆除、改动、占用海绵城市设施的，建设单位应当依法办理相关手续，并承担包括恢复、改建和采取临时措施在内的全部费用。
并列行为核对
-/
def check_643663e2c9d1_21 : Rule := ⟨"因工程建设等需要，确需挖掘、拆除、改动、占用海绵城市设施的，建设单位", "依法办理相关手续", .none, "承担包括恢复、改建和采取临时措施在内的全部费用"⟩
theorem rule_643663e2c9d1_21 (e : Evidence) :
    review check_643663e2c9d1_21 e = .met ↔ fulfilled check_643663e2c9d1_21 e :=
  met_iff check_643663e2c9d1_21 e
example : tests check_643663e2c9d1_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
