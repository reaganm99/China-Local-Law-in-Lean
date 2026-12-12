import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第二十一条（节选）　机动车、非机动车停车场地应当设置明显标志，
同一记录办理事项核对
-/
def check_9c84fe52b9f0_21 : Rule :=
  ⟨"机动车、非机动车停车场地应当", false, .actSetUp, "明显标志"⟩
theorem rule_9c84fe52b9f0_21 (e : Evidence) :
    review check_9c84fe52b9f0_21 e = .matched ↔ backed check_9c84fe52b9f0_21 e :=
  matched_iff check_9c84fe52b9f0_21 e
example : tests check_9c84fe52b9f0_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第二十二条（节选）　当事人不到场的，应当邀请无利害关系的见证人到场，
同一记录办理事项核对
-/
def check_075d1a84ec31_22 : Rule :=
  ⟨"当事人不到场的，应当", false, .actInvite, "无利害关系的见证人到场"⟩
theorem rule_075d1a84ec31_22 (e : Evidence) :
    review check_075d1a84ec31_22 e = .matched ↔ backed check_075d1a84ec31_22 e :=
  matched_iff check_075d1a84ec31_22 e
example : tests check_075d1a84ec31_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第三十条（节选）　对重大、复杂案件，在作出行政处罚决定前，城管执法部门可以听取人大代表、政协委员及专家学者意见。
同一记录可选事项核对
-/
def check_075d1a84ec31_30 : Rule :=
  ⟨"对重大、复杂案件，在作出行政处罚决定前，城管执法部门可以", true, .actHear, "人大代表、政协委员及专家学者意见"⟩
theorem rule_075d1a84ec31_30 (e : Evidence) :
    review check_075d1a84ec31_30 e = .matched ↔ backed check_075d1a84ec31_30 e :=
  matched_iff check_075d1a84ec31_30 e
example : tests check_075d1a84ec31_30 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第三十四条（节选）　园林绿化行政主管部门应当建立城市园林绿化监管体系和信用体系，
同一记录办理事项核对
-/
def check_8fc54c951ed8_34 : Rule :=
  ⟨"园林绿化行政主管部门应当", false, .actBuild, "城市园林绿化监管体系和信用体系"⟩
theorem rule_8fc54c951ed8_34 (e : Evidence) :
    review check_8fc54c951ed8_34 e = .matched ↔ backed check_8fc54c951ed8_34 e :=
  matched_iff check_8fc54c951ed8_34 e
example : tests check_8fc54c951ed8_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第二十二条（节选）　煤化工、重点有机化工等企业应当建立泄漏检测与修复体系，
同一记录办理事项核对
-/
def check_69e1f0ff1adc_22 : Rule :=
  ⟨"煤化工、重点有机化工等企业应当", false, .actBuild, "泄漏检测与修复体系"⟩
theorem rule_69e1f0ff1adc_22 (e : Evidence) :
    review check_69e1f0ff1adc_22 e = .matched ↔ backed check_69e1f0ff1adc_22 e :=
  matched_iff check_69e1f0ff1adc_22 e
example : tests check_69e1f0ff1adc_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第三十四条（节选）　对畜禽养殖密集区域，县（市、区）人民政府应当制定综合整治方案，
同一记录办理事项核对
-/
def check_69e1f0ff1adc_34 : Rule :=
  ⟨"对畜禽养殖密集区域，县（市、区）人民政府应当", false, .actMake, "综合整治方案"⟩
theorem rule_69e1f0ff1adc_34 (e : Evidence) :
    review check_69e1f0ff1adc_34 e = .matched ↔ backed check_69e1f0ff1adc_34 e :=
  matched_iff check_69e1f0ff1adc_34 e
example : tests check_69e1f0ff1adc_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第十三条（节选）　林州市人民政府在红旗渠保护范围和建设控制地带应当设置保护标志和界桩。
同一记录办理事项核对
-/
def check_b7491f1d1ecf_13 : Rule :=
  ⟨"林州市人民政府在红旗渠保护范围和建设控制地带应当", false, .actSetUp, "保护标志和界桩"⟩
theorem rule_b7491f1d1ecf_13 (e : Evidence) :
    review check_b7491f1d1ecf_13 e = .matched ↔ backed check_b7491f1d1ecf_13 e :=
  matched_iff check_b7491f1d1ecf_13 e
example : tests check_b7491f1d1ecf_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第十九条（节选）　开展社会稳定风险评估应当听取公众意见，
同一记录办理事项核对
-/
def check_04113739a785_19 : Rule :=
  ⟨"开展社会稳定风险评估应当", false, .actHear, "公众意见"⟩
theorem rule_04113739a785_19 (e : Evidence) :
    review check_04113739a785_19 e = .matched ↔ backed check_04113739a785_19 e :=
  matched_iff check_04113739a785_19 e
example : tests check_04113739a785_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
