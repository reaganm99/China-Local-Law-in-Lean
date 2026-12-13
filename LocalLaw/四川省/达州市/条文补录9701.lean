import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第八条（节选）　地方立法应当坚持科学立法，适应经济社会发展和全面深化改革的要求，坚持问题导向，体现地方特色，依法科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_3ff67212623f_8 : Rule :=
  ⟨"地方立法", .duty, "坚持科学立法，适应经济社会发展和全面深化改革的要求，坚持问题导向，体现地方特色，依法科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_3ff67212623f_8 (e : Evidence) :
    (review check_3ff67212623f_8 e = present check_3ff67212623f_8.mode ↔ eligible check_3ff67212623f_8 e ∧
      e.confirms check_3ff67212623f_8.conduct = .yes ∧ e.refutes check_3ff67212623f_8.conduct = .no) ∧
    (review check_3ff67212623f_8 e = absent check_3ff67212623f_8.mode ↔ eligible check_3ff67212623f_8 e ∧
      e.confirms check_3ff67212623f_8.conduct = .no ∧ e.refutes check_3ff67212623f_8.conduct = .yes) ∧
    (review check_3ff67212623f_8 e = .conflict ↔ eligible check_3ff67212623f_8 e ∧
      e.confirms check_3ff67212623f_8.conduct = .yes ∧ e.refutes check_3ff67212623f_8.conduct = .yes) :=
  outcomes check_3ff67212623f_8 e
example : tests check_3ff67212623f_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第九条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_3ff67212623f_9 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_3ff67212623f_9 (e : Evidence) :
    (review check_3ff67212623f_9 e = present check_3ff67212623f_9.mode ↔ eligible check_3ff67212623f_9 e ∧
      e.confirms check_3ff67212623f_9.conduct = .yes ∧ e.refutes check_3ff67212623f_9.conduct = .no) ∧
    (review check_3ff67212623f_9 e = absent check_3ff67212623f_9.mode ↔ eligible check_3ff67212623f_9 e ∧
      e.confirms check_3ff67212623f_9.conduct = .no ∧ e.refutes check_3ff67212623f_9.conduct = .yes) ∧
    (review check_3ff67212623f_9 e = .conflict ↔ eligible check_3ff67212623f_9 e ∧
      e.confirms check_3ff67212623f_9.conduct = .yes ∧ e.refutes check_3ff67212623f_9.conduct = .yes) :=
  outcomes check_3ff67212623f_9 e
example : tests check_3ff67212623f_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第三十二条（节选）　市、县级人民政府应当加强对各个部门监管工作的统筹协调，减少对市场主体生产经营活动的影响。
应为事项正反记录核对
-/
def check_3940ffaaecd4_32 : Rule :=
  ⟨"市、县级人民政府", .duty, "加强对各个部门监管工作的统筹协调，减少对市场主体生产经营活动的影响"⟩
theorem rule_3940ffaaecd4_32 (e : Evidence) :
    (review check_3940ffaaecd4_32 e = present check_3940ffaaecd4_32.mode ↔ eligible check_3940ffaaecd4_32 e ∧
      e.confirms check_3940ffaaecd4_32.conduct = .yes ∧ e.refutes check_3940ffaaecd4_32.conduct = .no) ∧
    (review check_3940ffaaecd4_32 e = absent check_3940ffaaecd4_32.mode ↔ eligible check_3940ffaaecd4_32 e ∧
      e.confirms check_3940ffaaecd4_32.conduct = .no ∧ e.refutes check_3940ffaaecd4_32.conduct = .yes) ∧
    (review check_3940ffaaecd4_32 e = .conflict ↔ eligible check_3940ffaaecd4_32 e ∧
      e.confirms check_3940ffaaecd4_32.conduct = .yes ∧ e.refutes check_3940ffaaecd4_32.conduct = .yes) :=
  outcomes check_3940ffaaecd4_32 e
example : tests check_3940ffaaecd4_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第三十二条（节选）　重大节假日、重大活动结束后，应当立即自行撤除并恢复原貌。
应为事项正反记录核对
-/
def check_845971afebf1_32 : Rule :=
  ⟨"重大节假日、重大活动结束后，", .duty, "立即自行撤除并恢复原貌"⟩
theorem rule_845971afebf1_32 (e : Evidence) :
    (review check_845971afebf1_32 e = present check_845971afebf1_32.mode ↔ eligible check_845971afebf1_32 e ∧
      e.confirms check_845971afebf1_32.conduct = .yes ∧ e.refutes check_845971afebf1_32.conduct = .no) ∧
    (review check_845971afebf1_32 e = absent check_845971afebf1_32.mode ↔ eligible check_845971afebf1_32 e ∧
      e.confirms check_845971afebf1_32.conduct = .no ∧ e.refutes check_845971afebf1_32.conduct = .yes) ∧
    (review check_845971afebf1_32 e = .conflict ↔ eligible check_845971afebf1_32 e ∧
      e.confirms check_845971afebf1_32.conduct = .yes ∧ e.refutes check_845971afebf1_32.conduct = .yes) :=
  outcomes check_845971afebf1_32 e
example : tests check_845971afebf1_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第十七条（节选）　因特殊情况需要挖掘的，应当举行听证并经市、县级人民政府批准。
应为事项正反记录核对
-/
def check_efa1d446a626_17 : Rule :=
  ⟨"因特殊情况需要挖掘的，", .duty, "举行听证并经市、县级人民政府批准"⟩
theorem rule_efa1d446a626_17 (e : Evidence) :
    (review check_efa1d446a626_17 e = present check_efa1d446a626_17.mode ↔ eligible check_efa1d446a626_17 e ∧
      e.confirms check_efa1d446a626_17.conduct = .yes ∧ e.refutes check_efa1d446a626_17.conduct = .no) ∧
    (review check_efa1d446a626_17 e = absent check_efa1d446a626_17.mode ↔ eligible check_efa1d446a626_17 e ∧
      e.confirms check_efa1d446a626_17.conduct = .no ∧ e.refutes check_efa1d446a626_17.conduct = .yes) ∧
    (review check_efa1d446a626_17 e = .conflict ↔ eligible check_efa1d446a626_17 e ∧
      e.confirms check_efa1d446a626_17.conduct = .yes ∧ e.refutes check_efa1d446a626_17.conduct = .yes) :=
  outcomes check_efa1d446a626_17 e
example : tests check_efa1d446a626_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第三十九条（节选）　从事环境卫生作业服务的企业应当合法经营，文明服务，遵守市容和环境卫生作业规范及作业服务合同，按照城市容貌标准和环境卫生质量标准在规定时间内完成道路清扫、冲洗除尘和生活垃圾收运等作业，避免在交通高峰时段从事影响交通的环卫作业。
应为事项正反记录核对
-/
def check_efa1d446a626_39 : Rule :=
  ⟨"从事环境卫生作业服务的企业", .duty, "合法经营，文明服务，遵守市容和环境卫生作业规范及作业服务合同，按照城市容貌标准和环境卫生质量标准在规定时间内完成道路清扫、冲洗除尘和生活垃圾收运等作业，避免在交通高峰时段从事影响交通的环卫作业"⟩
theorem rule_efa1d446a626_39 (e : Evidence) :
    (review check_efa1d446a626_39 e = present check_efa1d446a626_39.mode ↔ eligible check_efa1d446a626_39 e ∧
      e.confirms check_efa1d446a626_39.conduct = .yes ∧ e.refutes check_efa1d446a626_39.conduct = .no) ∧
    (review check_efa1d446a626_39 e = absent check_efa1d446a626_39.mode ↔ eligible check_efa1d446a626_39 e ∧
      e.confirms check_efa1d446a626_39.conduct = .no ∧ e.refutes check_efa1d446a626_39.conduct = .yes) ∧
    (review check_efa1d446a626_39 e = .conflict ↔ eligible check_efa1d446a626_39 e ∧
      e.confirms check_efa1d446a626_39.conduct = .yes ∧ e.refutes check_efa1d446a626_39.conduct = .yes) :=
  outcomes check_efa1d446a626_39 e
example : tests check_efa1d446a626_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第四条（节选）　物业管理应当坚持依法管理、业主自治、市场竞争、政府引导、行业自律，着力提升物业管理专业化、标准化、信息化、智能化水平。
应为事项正反记录核对
-/
def check_098003c0081d_4 : Rule :=
  ⟨"物业管理", .duty, "坚持依法管理、业主自治、市场竞争、政府引导、行业自律，着力提升物业管理专业化、标准化、信息化、智能化水平"⟩
theorem rule_098003c0081d_4 (e : Evidence) :
    (review check_098003c0081d_4 e = present check_098003c0081d_4.mode ↔ eligible check_098003c0081d_4 e ∧
      e.confirms check_098003c0081d_4.conduct = .yes ∧ e.refutes check_098003c0081d_4.conduct = .no) ∧
    (review check_098003c0081d_4 e = absent check_098003c0081d_4.mode ↔ eligible check_098003c0081d_4 e ∧
      e.confirms check_098003c0081d_4.conduct = .no ∧ e.refutes check_098003c0081d_4.conduct = .yes) ∧
    (review check_098003c0081d_4 e = .conflict ↔ eligible check_098003c0081d_4 e ∧
      e.confirms check_098003c0081d_4.conduct = .yes ∧ e.refutes check_098003c0081d_4.conduct = .yes) :=
  outcomes check_098003c0081d_4 e
example : tests check_098003c0081d_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第十五条（节选）　首次业主大会会议应当对管理规约、业主大会议事规则的草案进行表决。
应为事项正反记录核对
-/
def check_098003c0081d_15 : Rule :=
  ⟨"首次业主大会会议", .duty, "对管理规约、业主大会议事规则的草案进行表决"⟩
theorem rule_098003c0081d_15 (e : Evidence) :
    (review check_098003c0081d_15 e = present check_098003c0081d_15.mode ↔ eligible check_098003c0081d_15 e ∧
      e.confirms check_098003c0081d_15.conduct = .yes ∧ e.refutes check_098003c0081d_15.conduct = .no) ∧
    (review check_098003c0081d_15 e = absent check_098003c0081d_15.mode ↔ eligible check_098003c0081d_15 e ∧
      e.confirms check_098003c0081d_15.conduct = .no ∧ e.refutes check_098003c0081d_15.conduct = .yes) ∧
    (review check_098003c0081d_15 e = .conflict ↔ eligible check_098003c0081d_15 e ∧
      e.confirms check_098003c0081d_15.conduct = .yes ∧ e.refutes check_098003c0081d_15.conduct = .yes) :=
  outcomes check_098003c0081d_15 e
example : tests check_098003c0081d_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
