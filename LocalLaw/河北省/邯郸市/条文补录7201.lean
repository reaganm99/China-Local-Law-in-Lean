import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第九条（节选）　历史文化名城、名镇、名村和传统村落保护实行保护名录制度。
制度运行与推行核对
-/
def check_35a9ae37604f_9 : Rule :=
  ⟨"历史文化名城、名镇、名村和传统村落保护", .stated, "", .operate, none, "保护名录制度"⟩
theorem rule_35a9ae37604f_9 (e : Evidence) :
    review check_35a9ae37604f_9 e = .matched ↔ confirmed check_35a9ae37604f_9 e :=
  matched_iff check_35a9ae37604f_9 e
example : tests check_35a9ae37604f_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第十一条（节选）　市容和环境卫生实行责任区制度。
制度运行与推行核对
-/
def check_2b7615f24642_11 : Rule :=
  ⟨"市容和环境卫生", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_2b7615f24642_11 (e : Evidence) :
    review check_2b7615f24642_11 e = .matched ↔ confirmed check_2b7615f24642_11 e :=
  matched_iff check_2b7615f24642_11 e
example : tests check_2b7615f24642_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第五十四条（节选）　城市垃圾处理实行收费制度。
制度运行与推行核对
-/
def check_2b7615f24642_54 : Rule :=
  ⟨"城市垃圾处理", .stated, "", .operate, none, "收费制度"⟩
theorem rule_2b7615f24642_54 (e : Evidence) :
    review check_2b7615f24642_54 e = .matched ↔ confirmed check_2b7615f24642_54 e :=
  matched_iff check_2b7615f24642_54 e
example : tests check_2b7615f24642_54 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第三十条（节选）　水网内实行主要水污染物浓度控制制度。
制度运行与推行核对
-/
def check_f6018a5a9fe2_30 : Rule :=
  ⟨"水网内", .stated, "", .operate, none, "主要水污染物浓度控制制度"⟩
theorem rule_f6018a5a9fe2_30 (e : Evidence) :
    review check_f6018a5a9fe2_30 e = .matched ↔ confirmed check_f6018a5a9fe2_30 e :=
  matched_iff check_f6018a5a9fe2_30 e
example : tests check_f6018a5a9fe2_30 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第三十五条（节选）　水网的行政性收费和罚没性收入实行收支两条线管理。
制度运行与推行核对
-/
def check_f6018a5a9fe2_35 : Rule :=
  ⟨"水网的行政性收费和罚没性收入", .stated, "", .operate, none, "收支两条线管理"⟩
theorem rule_f6018a5a9fe2_35 (e : Evidence) :
    review check_f6018a5a9fe2_35 e = .matched ↔ confirmed check_f6018a5a9fe2_35 e :=
  matched_iff check_f6018a5a9fe2_35 e
example : tests check_f6018a5a9fe2_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
