import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第五十一条（节选）　担任职工董事、职工监事应当符合公司法规定的任职条件。
符合要求核对
-/
def check_441b8cf717e2_51 : Rule := ⟨"担任职工董事、职工监事", none, .matchRule, "公司法规定的任职条件",
    "公司法规定的任职条件", [], none⟩
theorem rule_441b8cf717e2_51 (e : Evidence) :
    review check_441b8cf717e2_51 e = .unmet ↔ gap check_441b8cf717e2_51 e :=
  gap_iff check_441b8cf717e2_51 e
example : tests check_441b8cf717e2_51 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第二条（节选）　在本市行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，应当遵守本条例。
遵守执行核对
-/
def check_e171b07aa5df_2 : Rule := ⟨"在本市行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e171b07aa5df_2 (e : Evidence) :
    review check_e171b07aa5df_2 e = .unmet ↔ gap check_e171b07aa5df_2 e :=
  gap_iff check_e171b07aa5df_2 e
example : tests check_e171b07aa5df_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第二十五条（节选）　城市供水水源水质应当符合国家《地表水环境质量标准》《地下水质量标准》。
符合要求核对
-/
def check_9af1d8333214_25 : Rule := ⟨"城市供水水源水质", none, .matchRule, "国家《地表水环境质量标准》《地下水质量标准》",
    "国家《地表水环境质量标准》《地下水质量标准》", [], none⟩
theorem rule_9af1d8333214_25 (e : Evidence) :
    review check_9af1d8333214_25 e = .unmet ↔ gap check_9af1d8333214_25 e :=
  gap_iff check_9af1d8333214_25 e
example : tests check_9af1d8333214_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第二条（节选）　本市行政区域内的国家机关、社会团体、企业事业单位、城乡基层群众性自治组织以及其他组织和个人，应当遵守本规定。
遵守执行核对
-/
def check_579dbfe4c4c3_2 : Rule := ⟨"本市行政区域内的国家机关、社会团体、企业事业单位、城乡基层群众性自治组织以及其他组织和个人，", some "本市行政区域内", .observe, "本规定",
    "本规定", [], none⟩
theorem rule_579dbfe4c4c3_2 (e : Evidence) :
    review check_579dbfe4c4c3_2 e = .unmet ↔ gap check_579dbfe4c4c3_2 e :=
  gap_iff check_579dbfe4c4c3_2 e
example : tests check_579dbfe4c4c3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第三条（节选）　市政设施管理应当遵循统一规划、优先发展、统筹协调和建设、维护、管理并重的原则。
原则适用核对
-/
def check_1d68ba7b3e30_3 : Rule := ⟨"市政设施管理", none, .principle, "统一规划、优先发展、统筹协调和建设、维护、管理并重的原则",
    "统一规划、优先发展、统筹协调和建设、维护、管理并重的原则", [], none⟩
theorem rule_1d68ba7b3e30_3 (e : Evidence) :
    review check_1d68ba7b3e30_3 e = .unmet ↔ gap check_1d68ba7b3e30_3 e :=
  gap_iff check_1d68ba7b3e30_3 e
example : tests check_1d68ba7b3e30_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第二条（节选）　凡在本市行政区域内从事自然资源开发、生产建设及其他可能造成水土流失活动的单位和个人，必须遵守本办法。
遵守执行核对
-/
def check_6dd2040e348e_2 : Rule := ⟨"凡在本市行政区域内从事自然资源开发、生产建设及其他可能造成水土流失活动的单位和个人，", some "本市行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_6dd2040e348e_2 (e : Evidence) :
    review check_6dd2040e348e_2 e = .unmet ↔ gap check_6dd2040e348e_2 e :=
  gap_iff check_6dd2040e348e_2 e
example : tests check_6dd2040e348e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第三条（节选）　河道管理保护工作应当坚持统一规划、系统治理、管护并举、合理利用的原则。
原则适用核对
-/
def check_6699a2a37f4b_3 : Rule := ⟨"河道管理保护工作", none, .principle, "统一规划、系统治理、管护并举、合理利用的原则",
    "统一规划、系统治理、管护并举、合理利用的原则", [], none⟩
theorem rule_6699a2a37f4b_3 (e : Evidence) :
    review check_6699a2a37f4b_3 e = .unmet ↔ gap check_6699a2a37f4b_3 e :=
  gap_iff check_6699a2a37f4b_3 e
example : tests check_6699a2a37f4b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第二条（节选）　本市行政区域内的机关、团体、企业事业单位及其他组织和公民，都应当遵守本条例。
遵守执行核对
-/
def check_fae13ab59e26_2 : Rule := ⟨"本市行政区域内的机关、团体、企业事业单位及其他组织和公民，都", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fae13ab59e26_2 (e : Evidence) :
    review check_fae13ab59e26_2 e = .unmet ↔ gap check_fae13ab59e26_2 e :=
  gap_iff check_fae13ab59e26_2 e
example : tests check_fae13ab59e26_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第二条（节选）　本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_4e3e1f2a03cc_2 : Rule := ⟨"本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4e3e1f2a03cc_2 (e : Evidence) :
    review check_4e3e1f2a03cc_2 e = .unmet ↔ gap check_4e3e1f2a03cc_2 e :=
  gap_iff check_4e3e1f2a03cc_2 e
example : tests check_4e3e1f2a03cc_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
