import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第二条（节选）　五当召保护管理及其相关资源利用，应当遵守本条例。
遵守执行核对
-/
def check_4028106d266e_2 : Rule := ⟨"五当召保护管理及其相关资源利用，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4028106d266e_2 (e : Evidence) :
    review check_4028106d266e_2 e = .unmet ↔ gap check_4028106d266e_2 e :=
  gap_iff check_4028106d266e_2 e
example : tests check_4028106d266e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第二条（节选）　在本市行政区域内从事供水、用水及相关管理活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_dd076b7da067_2 : Rule := ⟨"在本市行政区域内从事供水、用水及相关管理活动的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_dd076b7da067_2 (e : Evidence) :
    review check_dd076b7da067_2 e = .unmet ↔ gap check_dd076b7da067_2 e :=
  gap_iff check_dd076b7da067_2 e
example : tests check_dd076b7da067_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第三条（节选）　在湿地保护区域内的一切活动，应当遵守本条例。
遵守执行核对
-/
def check_f60b14a063bb_3 : Rule := ⟨"在湿地保护区域内的一切活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f60b14a063bb_3 (e : Evidence) :
    review check_f60b14a063bb_3 e = .unmet ↔ gap check_f60b14a063bb_3 e :=
  gap_iff check_f60b14a063bb_3 e
example : tests check_f60b14a063bb_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第二条（节选）　在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，应当遵守本条例。
遵守执行核对
-/
def check_4bcc27febdad_2 : Rule := ⟨"在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4bcc27febdad_2 (e : Evidence) :
    review check_4bcc27febdad_2 e = .unmet ↔ gap check_4bcc27febdad_2 e :=
  gap_iff check_4bcc27febdad_2 e
example : tests check_4bcc27febdad_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第二条（节选）　本市行政区域内的任何单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_a0e9d924ed5c_2 : Rule := ⟨"本市行政区域内的任何单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_a0e9d924ed5c_2 (e : Evidence) :
    review check_a0e9d924ed5c_2 e = .unmet ↔ gap check_a0e9d924ed5c_2 e :=
  gap_iff check_a0e9d924ed5c_2 e
example : tests check_a0e9d924ed5c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第三条（节选）　本市行政区域内的国家机关、社会团体、企业事业单位及其他组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_b020486b7c59_3 : Rule := ⟨"本市行政区域内的国家机关、社会团体、企业事业单位及其他组织和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b020486b7c59_3 (e : Evidence) :
    review check_b020486b7c59_3 e = .unmet ↔ gap check_b020486b7c59_3 e :=
  gap_iff check_b020486b7c59_3 e
example : tests check_b020486b7c59_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第二条（节选）　本市行政区域内的气象灾害防御活动，应当遵守本条例。
遵守执行核对
-/
def check_fbcaefad7311_2 : Rule := ⟨"本市行政区域内的气象灾害防御活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fbcaefad7311_2 (e : Evidence) :
    review check_fbcaefad7311_2 e = .unmet ↔ gap check_fbcaefad7311_2 e :=
  gap_iff check_fbcaefad7311_2 e
example : tests check_fbcaefad7311_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第二条（节选）　在本市行政区域内从事水土保持及其相关活动，应当遵守本条例。
遵守执行核对
-/
def check_c36a0377ffda_2 : Rule := ⟨"在本市行政区域内从事水土保持及其相关活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c36a0377ffda_2 (e : Evidence) :
    review check_c36a0377ffda_2 e = .unmet ↔ gap check_c36a0377ffda_2 e :=
  gap_iff check_c36a0377ffda_2 e
example : tests check_c36a0377ffda_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第二条（节选）　在本市行政区域内从事湿地保护、利用和管理活动，应当遵守本条例。
遵守执行核对
-/
def check_3a11f916d54c_2 : Rule := ⟨"在本市行政区域内从事湿地保护、利用和管理活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_3a11f916d54c_2 (e : Evidence) :
    review check_3a11f916d54c_2 e = .unmet ↔ gap check_3a11f916d54c_2 e :=
  gap_iff check_3a11f916d54c_2 e
example : tests check_3a11f916d54c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第二条（节选）　从事城中草原的规划、建设、保护、管理、利用、监督检查活动，应当遵守本条例。
遵守执行核对
-/
def check_36e36358ffd1_2 : Rule := ⟨"从事城中草原的规划、建设、保护、管理、利用、监督检查活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_36e36358ffd1_2 (e : Evidence) :
    review check_36e36358ffd1_2 e = .unmet ↔ gap check_36e36358ffd1_2 e :=
  gap_iff check_36e36358ffd1_2 e
example : tests check_36e36358ffd1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第二条（节选）　在本市行政区域内从事长城保护、利用活动，应当遵守本条例。
遵守执行核对
-/
def check_ba4ec63e8bdc_2 : Rule := ⟨"在本市行政区域内从事长城保护、利用活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ba4ec63e8bdc_2 (e : Evidence) :
    review check_ba4ec63e8bdc_2 e = .unmet ↔ gap check_ba4ec63e8bdc_2 e :=
  gap_iff check_ba4ec63e8bdc_2 e
example : tests check_ba4ec63e8bdc_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第二条（节选）　本市行政区域内饮用水水源的保护和管理，应当遵守本条例。
遵守执行核对
-/
def check_bf934df222ff_2 : Rule := ⟨"本市行政区域内饮用水水源的保护和管理，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_bf934df222ff_2 (e : Evidence) :
    review check_bf934df222ff_2 e = .unmet ↔ gap check_bf934df222ff_2 e :=
  gap_iff check_bf934df222ff_2 e
example : tests check_bf934df222ff_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第四条（节选）　饮用水水源保护，应当遵循预防为主、保护优先、综合治理、确保安全的原则。
原则适用核对
-/
def check_bf934df222ff_4 : Rule := ⟨"饮用水水源保护，", none, .principle, "预防为主、保护优先、综合治理、确保安全的原则",
    "预防为主、保护优先、综合治理、确保安全的原则", [], none⟩
theorem rule_bf934df222ff_4 (e : Evidence) :
    review check_bf934df222ff_4 e = .unmet ↔ gap check_bf934df222ff_4 e :=
  gap_iff check_bf934df222ff_4 e
example : tests check_bf934df222ff_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
