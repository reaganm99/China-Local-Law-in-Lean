import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文节选
第十七条（节选）　城市绿地养护管理责任人应当按照国家、省、市绿化养护管理技术标准和规范，以及与绿化相关的通讯、电力、交通安全、无障碍等技术标准，对城市绿地及绿化设施进行养护管理，并接受城市绿化主管部门的技术指导。
应为事项正反记录核对
-/
def check_f39c8fc309c3_17 : Rule :=
  ⟨"城市绿地养护管理责任人", .duty, "按照国家、省、市绿化养护管理技术标准和规范，以及与绿化相关的通讯、电力、交通安全、无障碍等技术标准，对城市绿地及绿化设施进行养护管理，并接受城市绿化主管部门的技术指导"⟩
theorem rule_f39c8fc309c3_17 (e : Evidence) :
    (review check_f39c8fc309c3_17 e = present check_f39c8fc309c3_17.mode ↔ eligible check_f39c8fc309c3_17 e ∧
      e.confirms check_f39c8fc309c3_17.conduct = .yes ∧ e.refutes check_f39c8fc309c3_17.conduct = .no) ∧
    (review check_f39c8fc309c3_17 e = absent check_f39c8fc309c3_17.mode ↔ eligible check_f39c8fc309c3_17 e ∧
      e.confirms check_f39c8fc309c3_17.conduct = .no ∧ e.refutes check_f39c8fc309c3_17.conduct = .yes) ∧
    (review check_f39c8fc309c3_17 e = .conflict ↔ eligible check_f39c8fc309c3_17 e ∧
      e.confirms check_f39c8fc309c3_17.conduct = .yes ∧ e.refutes check_f39c8fc309c3_17.conduct = .yes) :=
  outcomes check_f39c8fc309c3_17 e
example : tests check_f39c8fc309c3_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第十七条（节选）　水行政主管部门应当设置禁行标志。
应为事项正反记录核对
-/
def check_100dfc0d8cc8_17 : Rule :=
  ⟨"水行政主管部门", .duty, "设置禁行标志"⟩
theorem rule_100dfc0d8cc8_17 (e : Evidence) :
    (review check_100dfc0d8cc8_17 e = present check_100dfc0d8cc8_17.mode ↔ eligible check_100dfc0d8cc8_17 e ∧
      e.confirms check_100dfc0d8cc8_17.conduct = .yes ∧ e.refutes check_100dfc0d8cc8_17.conduct = .no) ∧
    (review check_100dfc0d8cc8_17 e = absent check_100dfc0d8cc8_17.mode ↔ eligible check_100dfc0d8cc8_17 e ∧
      e.confirms check_100dfc0d8cc8_17.conduct = .no ∧ e.refutes check_100dfc0d8cc8_17.conduct = .yes) ∧
    (review check_100dfc0d8cc8_17 e = .conflict ↔ eligible check_100dfc0d8cc8_17 e ∧
      e.confirms check_100dfc0d8cc8_17.conduct = .yes ∧ e.refutes check_100dfc0d8cc8_17.conduct = .yes) :=
  outcomes check_100dfc0d8cc8_17 e
example : tests check_100dfc0d8cc8_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第三条（节选）　物业管理应当坚持党建引领、政府主导、业主自治、多方参与、专业化服务的工作格局。
应为事项正反记录核对
-/
def check_5bcb7bb5ae93_3 : Rule :=
  ⟨"物业管理", .duty, "坚持党建引领、政府主导、业主自治、多方参与、专业化服务的工作格局"⟩
theorem rule_5bcb7bb5ae93_3 (e : Evidence) :
    (review check_5bcb7bb5ae93_3 e = present check_5bcb7bb5ae93_3.mode ↔ eligible check_5bcb7bb5ae93_3 e ∧
      e.confirms check_5bcb7bb5ae93_3.conduct = .yes ∧ e.refutes check_5bcb7bb5ae93_3.conduct = .no) ∧
    (review check_5bcb7bb5ae93_3 e = absent check_5bcb7bb5ae93_3.mode ↔ eligible check_5bcb7bb5ae93_3 e ∧
      e.confirms check_5bcb7bb5ae93_3.conduct = .no ∧ e.refutes check_5bcb7bb5ae93_3.conduct = .yes) ∧
    (review check_5bcb7bb5ae93_3 e = .conflict ↔ eligible check_5bcb7bb5ae93_3 e ∧
      e.confirms check_5bcb7bb5ae93_3.conduct = .yes ∧ e.refutes check_5bcb7bb5ae93_3.conduct = .yes) :=
  outcomes check_5bcb7bb5ae93_3 e
example : tests check_5bcb7bb5ae93_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第三十九条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和市人民代表大会常务委员会工作机构应当听取各方面的意见。
应为事项正反记录核对
-/
def check_ea03e2b1a720_39 : Rule :=
  ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和市人民代表大会常务委员会工作机构", .duty, "听取各方面的意见"⟩
theorem rule_ea03e2b1a720_39 (e : Evidence) :
    (review check_ea03e2b1a720_39 e = present check_ea03e2b1a720_39.mode ↔ eligible check_ea03e2b1a720_39 e ∧
      e.confirms check_ea03e2b1a720_39.conduct = .yes ∧ e.refutes check_ea03e2b1a720_39.conduct = .no) ∧
    (review check_ea03e2b1a720_39 e = absent check_ea03e2b1a720_39.mode ↔ eligible check_ea03e2b1a720_39 e ∧
      e.confirms check_ea03e2b1a720_39.conduct = .no ∧ e.refutes check_ea03e2b1a720_39.conduct = .yes) ∧
    (review check_ea03e2b1a720_39 e = .conflict ↔ eligible check_ea03e2b1a720_39 e ∧
      e.confirms check_ea03e2b1a720_39.conduct = .yes ∧ e.refutes check_ea03e2b1a720_39.conduct = .yes) :=
  outcomes check_ea03e2b1a720_39 e
example : tests check_ea03e2b1a720_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第四十六条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_ea03e2b1a720_46 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_ea03e2b1a720_46 (e : Evidence) :
    (review check_ea03e2b1a720_46 e = present check_ea03e2b1a720_46.mode ↔ eligible check_ea03e2b1a720_46 e ∧
      e.confirms check_ea03e2b1a720_46.conduct = .yes ∧ e.refutes check_ea03e2b1a720_46.conduct = .no) ∧
    (review check_ea03e2b1a720_46 e = absent check_ea03e2b1a720_46.mode ↔ eligible check_ea03e2b1a720_46 e ∧
      e.confirms check_ea03e2b1a720_46.conduct = .no ∧ e.refutes check_ea03e2b1a720_46.conduct = .yes) ∧
    (review check_ea03e2b1a720_46 e = .conflict ↔ eligible check_ea03e2b1a720_46 e ∧
      e.confirms check_ea03e2b1a720_46.conduct = .yes ∧ e.refutes check_ea03e2b1a720_46.conduct = .yes) :=
  outcomes check_ea03e2b1a720_46 e
example : tests check_ea03e2b1a720_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
