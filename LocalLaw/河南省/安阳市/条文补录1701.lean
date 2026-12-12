import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第二十七条（节选）　市、县人民政府应当加强城镇污水收集和处理设施建设，
加强工作
-/
def check_47cf90c40795_27 : Rule := ⟨"市、县人民政府", .strengthen, "城镇污水收集和处理设施建设"⟩
theorem rule_47cf90c40795_27 (e : Evidence) :
    review check_47cf90c40795_27 e = .missing ↔ gap check_47cf90c40795_27 e :=
  gap_iff check_47cf90c40795_27 e
example : tests check_47cf90c40795_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第二十八条（节选）　市、县人民政府应当加强农村污水处理设施及配套管网建设，
加强工作
-/
def check_47cf90c40795_28 : Rule := ⟨"市、县人民政府", .strengthen, "农村污水处理设施及配套管网建设"⟩
theorem rule_47cf90c40795_28 (e : Evidence) :
    review check_47cf90c40795_28 e = .missing ↔ gap check_47cf90c40795_28 e :=
  gap_iff check_47cf90c40795_28 e
example : tests check_47cf90c40795_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第三十三条（节选）　市、县人民政府及其有关部门应当加强卫河水生植物、鱼类和其他水生动物保护，
加强工作
-/
def check_47cf90c40795_33 : Rule := ⟨"市、县人民政府及其有关部门", .strengthen, "卫河水生植物、鱼类和其他水生动物保护"⟩
theorem rule_47cf90c40795_33 (e : Evidence) :
    review check_47cf90c40795_33 e = .missing ↔ gap check_47cf90c40795_33 e :=
  gap_iff check_47cf90c40795_33 e
example : tests check_47cf90c40795_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对城市市容和环境卫生工作的领导，
加强工作
-/
def check_9c84fe52b9f0_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对城市市容和环境卫生工作的领导"⟩
theorem rule_9c84fe52b9f0_4 (e : Evidence) :
    review check_9c84fe52b9f0_4 e = .missing ↔ gap check_9c84fe52b9f0_4 e :=
  gap_iff check_9c84fe52b9f0_4 e
example : tests check_9c84fe52b9f0_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第七条（节选）　机关、团体、公用企业事业单位、居（村）民委员会应当加强对市容和环境卫生法律法规和相关知识的宣传，
加强工作
-/
def check_9c84fe52b9f0_7 : Rule := ⟨"机关、团体、公用企业事业单位、居（村）民委员会", .strengthen, "对市容和环境卫生法律法规和相关知识的宣传"⟩
theorem rule_9c84fe52b9f0_7 (e : Evidence) :
    review check_9c84fe52b9f0_7 e = .missing ↔ gap check_9c84fe52b9f0_7 e :=
  gap_iff check_9c84fe52b9f0_7 e
example : tests check_9c84fe52b9f0_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第二十三条（节选）　市、县（市）、区人民政府应当加强对共享交通工具的经营服务管理。
加强工作
-/
def check_9c84fe52b9f0_23 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对共享交通工具的经营服务管理"⟩
theorem rule_9c84fe52b9f0_23 (e : Evidence) :
    review check_9c84fe52b9f0_23 e = .missing ↔ gap check_9c84fe52b9f0_23 e :=
  gap_iff check_9c84fe52b9f0_23 e
example : tests check_9c84fe52b9f0_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第九条（节选）　县（市）人民政府应当组织编制城市更新专项规划。
组织活动
-/
def check_5c2b80da91fe_9 : Rule := ⟨"县（市）人民政府", .organize, "编制城市更新专项规划"⟩
theorem rule_5c2b80da91fe_9 (e : Evidence) :
    review check_5c2b80da91fe_9 e = .missing ↔ gap check_5c2b80da91fe_9 e :=
  gap_iff check_5c2b80da91fe_9 e
example : tests check_5c2b80da91fe_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对城市管理综合执法工作的领导。
加强工作
-/
def check_075d1a84ec31_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市管理综合执法工作的领导"⟩
theorem rule_075d1a84ec31_5 (e : Evidence) :
    review check_075d1a84ec31_5 e = .missing ↔ gap check_075d1a84ec31_5 e :=
  gap_iff check_075d1a84ec31_5 e
example : tests check_075d1a84ec31_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第四条（节选）　市、区人民政府应当加强对本行政区域内城市园林绿化工作的领导，
加强工作
-/
def check_8fc54c951ed8_4 : Rule := ⟨"市、区人民政府", .strengthen, "对本行政区域内城市园林绿化工作的领导"⟩
theorem rule_8fc54c951ed8_4 (e : Evidence) :
    review check_8fc54c951ed8_4 e = .missing ↔ gap check_8fc54c951ed8_4 e :=
  gap_iff check_8fc54c951ed8_4 e
example : tests check_8fc54c951ed8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当加强城镇道路、广场、停车场和其他公共场所的清扫保洁管理，
加强工作
-/
def check_69e1f0ff1adc_24 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城镇道路、广场、停车场和其他公共场所的清扫保洁管理"⟩
theorem rule_69e1f0ff1adc_24 (e : Evidence) :
    review check_69e1f0ff1adc_24 e = .missing ↔ gap check_69e1f0ff1adc_24 e :=
  gap_iff check_69e1f0ff1adc_24 e
example : tests check_69e1f0ff1adc_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当组织建立秸秆收集、贮存、运输和综合利用服务体系，
组织活动
-/
def check_69e1f0ff1adc_32 : Rule := ⟨"市、县（市、区）人民政府", .organize, "建立秸秆收集、贮存、运输和综合利用服务体系"⟩
theorem rule_69e1f0ff1adc_32 (e : Evidence) :
    review check_69e1f0ff1adc_32 e = .missing ↔ gap check_69e1f0ff1adc_32 e :=
  gap_iff check_69e1f0ff1adc_32 e
example : tests check_69e1f0ff1adc_32 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对本行政区域内政务服务工作的领导，
加强工作
-/
def check_d835a1b409e5_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内政务服务工作的领导"⟩
theorem rule_d835a1b409e5_5 (e : Evidence) :
    review check_d835a1b409e5_5 e = .missing ↔ gap check_d835a1b409e5_5 e :=
  gap_iff check_d835a1b409e5_5 e
example : tests check_d835a1b409e5_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第四十三条（节选）　市、县（市、区）人民政府及其有关部门应当加强电子签名、电子印章、电子证照和电子档案在政务服务领域的互信互认和推广应用。
加强工作
-/
def check_d835a1b409e5_43 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "电子签名、电子印章、电子证照和电子档案在政务服务领域的互信互认和推广应用"⟩
theorem rule_d835a1b409e5_43 (e : Evidence) :
    review check_d835a1b409e5_43 e = .missing ↔ gap check_d835a1b409e5_43 e :=
  gap_iff check_d835a1b409e5_43 e
example : tests check_d835a1b409e5_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对海绵城市建设管理工作的领导，
加强工作
-/
def check_91f45789c93e_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对海绵城市建设管理工作的领导"⟩
theorem rule_91f45789c93e_4 (e : Evidence) :
    review check_91f45789c93e_4 e = .missing ↔ gap check_91f45789c93e_4 e :=
  gap_iff check_91f45789c93e_4 e
example : tests check_91f45789c93e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文节选
第七条（节选）　市、县（市）、区人民政府及相关部门应当加强餐厨垃圾管理法律、法规以及相关知识的宣传。
加强工作
-/
def check_e2ec6d5a174b_7 : Rule := ⟨"市、县（市）、区人民政府及相关部门", .strengthen, "餐厨垃圾管理法律、法规以及相关知识的宣传"⟩
theorem rule_e2ec6d5a174b_7 (e : Evidence) :
    review check_e2ec6d5a174b_7 e = .missing ↔ gap check_e2ec6d5a174b_7 e :=
  gap_iff check_e2ec6d5a174b_7 e
example : tests check_e2ec6d5a174b_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
