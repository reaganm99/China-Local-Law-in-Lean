import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对停车管理工作的统一领导，
加强工作
-/
def check_7604100afbcc_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对停车管理工作的统一领导"⟩
theorem rule_7604100afbcc_4 (e : Evidence) :
    review check_7604100afbcc_4 e = .missing ↔ gap check_7604100afbcc_4 e :=
  gap_iff check_7604100afbcc_4 e
example : tests check_7604100afbcc_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第二十七条（节选）　住房城乡建设、城市管理、交通运输等部门应当加强对道路扬尘的监督管理，
加强工作
-/
def check_0e8a7e200f7a_27 : Rule := ⟨"住房城乡建设、城市管理、交通运输等部门", .strengthen, "对道路扬尘的监督管理"⟩
theorem rule_0e8a7e200f7a_27 (e : Evidence) :
    review check_0e8a7e200f7a_27 e = .missing ↔ gap check_0e8a7e200f7a_27 e :=
  gap_iff check_0e8a7e200f7a_27 e
example : tests check_0e8a7e200f7a_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对大汶口文化遗址保护工作的领导，
加强工作
-/
def check_99aad82d84eb_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对大汶口文化遗址保护工作的领导"⟩
theorem rule_99aad82d84eb_5 (e : Evidence) :
    review check_99aad82d84eb_5 e = .missing ↔ gap check_99aad82d84eb_5 e :=
  gap_iff check_99aad82d84eb_5 e
example : tests check_99aad82d84eb_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第二十六条（节选）　市、大运河沿线县（区）人民政府有关主管部门应当加强大运河文献资料的整理和研究，
加强工作
-/
def check_ac8b46ac042b_26 : Rule := ⟨"市、大运河沿线县（区）人民政府有关主管部门", .strengthen, "大运河文献资料的整理和研究"⟩
theorem rule_ac8b46ac042b_26 (e : Evidence) :
    review check_ac8b46ac042b_26 e = .missing ↔ gap check_ac8b46ac042b_26 e :=
  gap_iff check_ac8b46ac042b_26 e
example : tests check_ac8b46ac042b_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第六条（节选）　广告协会、商会等行业组织应当加强行业自律，
加强工作
-/
def check_95b86cd61084_6 : Rule := ⟨"广告协会、商会等行业组织", .strengthen, "行业自律"⟩
theorem rule_95b86cd61084_6 (e : Evidence) :
    review check_95b86cd61084_6 e = .missing ↔ gap check_95b86cd61084_6 e :=
  gap_iff check_95b86cd61084_6 e
example : tests check_95b86cd61084_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第九条（节选）　市人民政府应当组织工业和信息化、发展和改革、自然资源和规划等部门，
组织活动
-/
def check_54774c10cd03_9 : Rule := ⟨"市人民政府", .organize, "工业和信息化、发展和改革、自然资源和规划等部门"⟩
theorem rule_54774c10cd03_9 (e : Evidence) :
    review check_54774c10cd03_9 e = .missing ↔ gap check_54774c10cd03_9 e :=
  gap_iff check_54774c10cd03_9 e
example : tests check_54774c10cd03_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强水资源执法能力建设，
加强工作
-/
def check_f8bb4b746ed3_26 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "水资源执法能力建设"⟩
theorem rule_f8bb4b746ed3_26 (e : Evidence) :
    review check_f8bb4b746ed3_26 e = .missing ↔ gap check_f8bb4b746ed3_26 e :=
  gap_iff check_f8bb4b746ed3_26 e
example : tests check_f8bb4b746ed3_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第二十条（节选）　市、县（市、区）人民政府有关部门应当加强对汶阳田生物多样性的保护，
加强工作
-/
def check_cc68abffa4dd_20 : Rule := ⟨"市、县（市、区）人民政府有关部门", .strengthen, "对汶阳田生物多样性的保护"⟩
theorem rule_cc68abffa4dd_20 (e : Evidence) :
    review check_cc68abffa4dd_20 e = .missing ↔ gap check_cc68abffa4dd_20 e :=
  gap_iff check_cc68abffa4dd_20 e
example : tests check_cc68abffa4dd_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee
原文节选
第十四条（节选）　公安机关应当加强对危险等级较高的焰火晚会以及其他大型焰火燃放活动的监督检查。
加强工作
-/
def check_c8210db2d647_14 : Rule := ⟨"公安机关", .strengthen, "对危险等级较高的焰火晚会以及其他大型焰火燃放活动的监督检查"⟩
theorem rule_c8210db2d647_14 (e : Evidence) :
    review check_c8210db2d647_14 e = .missing ↔ gap check_c8210db2d647_14 e :=
  gap_iff check_c8210db2d647_14 e
example : tests check_c8210db2d647_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对本行政区域内的献血工作的领导，
加强工作
-/
def check_9d554cd35a04_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内的献血工作的领导"⟩
theorem rule_9d554cd35a04_5 (e : Evidence) :
    review check_9d554cd35a04_5 e = .missing ↔ gap check_9d554cd35a04_5 e :=
  gap_iff check_9d554cd35a04_5 e
example : tests check_9d554cd35a04_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
