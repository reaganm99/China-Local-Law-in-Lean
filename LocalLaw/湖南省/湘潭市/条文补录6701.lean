import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第八条（节选）　市、县(市、区)人民政府应当安排保护资金，
同一记录办理事项核对
-/
def check_082a4fa46c50_8 : Rule :=
  ⟨"市、县(市、区)人民政府应当", false, .actArrange, "保护资金"⟩
theorem rule_082a4fa46c50_8 (e : Evidence) :
    review check_082a4fa46c50_8 e = .matched ↔ backed check_082a4fa46c50_8 e :=
  matched_iff check_082a4fa46c50_8 e
example : tests check_082a4fa46c50_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第三条（节选）　城市绿化应当遵循生态优先、因地制宜、建管并举、量质并重、政府主导与社会参与相结合的原则，
同一记录办理事项核对
-/
def check_5ac078019551_3 : Rule :=
  ⟨"城市绿化应当", false, .actFollow, "生态优先、因地制宜、建管并举、量质并重、政府主导与社会参与相结合的原则"⟩
theorem rule_5ac078019551_3 (e : Evidence) :
    review check_5ac078019551_3 e = .matched ↔ backed check_5ac078019551_3 e :=
  matched_iff check_5ac078019551_3 e
example : tests check_5ac078019551_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文节选
第十一条（节选）　保护区内实施特许经营的项目应当征求韶山革命纪念地管理单位意见。
同一记录办理事项核对
-/
def check_56c02e8356cb_11 : Rule :=
  ⟨"保护区内实施特许经营的项目应当", false, .actSeek, "韶山革命纪念地管理单位意见"⟩
theorem rule_56c02e8356cb_11 (e : Evidence) :
    review check_56c02e8356cb_11 e = .matched ↔ backed check_56c02e8356cb_11 e :=
  matched_iff check_56c02e8356cb_11 e
example : tests check_56c02e8356cb_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文节选
第十二条（节选）　韶山市人民政府应当制定《韶山风景名胜区经营点管理办法》，
同一记录办理事项核对
-/
def check_56c02e8356cb_12 : Rule :=
  ⟨"韶山市人民政府应当", false, .actMake, "《韶山风景名胜区经营点管理办法》"⟩
theorem rule_56c02e8356cb_12 (e : Evidence) :
    review check_56c02e8356cb_12 e = .matched ↔ backed check_56c02e8356cb_12 e :=
  matched_iff check_56c02e8356cb_12 e
example : tests check_56c02e8356cb_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第七条（节选）　国家机关、企事业单位、人民团体以及其他社会组织应当履行平安建设相关职责。
同一记录办理事项核对
-/
def check_12f1d109c61f_7 : Rule :=
  ⟨"国家机关、企事业单位、人民团体以及其他社会组织应当", false, .actFulfill, "平安建设相关职责"⟩
theorem rule_12f1d109c61f_7 (e : Evidence) :
    review check_12f1d109c61f_7 e = .matched ↔ backed check_12f1d109c61f_7 e :=
  matched_iff check_12f1d109c61f_7 e
example : tests check_12f1d109c61f_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
