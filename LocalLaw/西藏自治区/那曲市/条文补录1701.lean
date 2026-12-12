import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第十四条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构、市人民政府及其有关部门、人民团体、社会组织应当组织实施立法规划、立法计划。
组织实施事项
-/
def check_ad4a4313dbf9_14 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构、市人民政府及其有关部门、人民团体、社会组织", .organizeImplement, "立法规划、立法计划"⟩
theorem rule_ad4a4313dbf9_14 (e : Evidence) :
    review check_ad4a4313dbf9_14 e = .missing ↔ gap check_ad4a4313dbf9_14 e :=
  gap_iff check_ad4a4313dbf9_14 e
example : tests check_ad4a4313dbf9_14 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第六条（节选）　城市管理和综合执法、文化旅游、广播电视、新闻出版、卫生健康、教育等部门应当加强市容和环境卫生法律法规以及相关科学知识的宣传教育，
加强工作
-/
def check_758078a36296_6 : Rule := ⟨"城市管理和综合执法、文化旅游、广播电视、新闻出版、卫生健康、教育等部门", .strengthen, "市容和环境卫生法律法规以及相关科学知识的宣传教育"⟩
theorem rule_758078a36296_6 (e : Evidence) :
    review check_758078a36296_6 e = .missing ↔ gap check_758078a36296_6 e :=
  gap_iff check_758078a36296_6 e
example : tests check_758078a36296_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第二十一条（节选）　市容和环境卫生主管部门应当加强对流动商贩经营场地的管理。
加强工作
-/
def check_758078a36296_21 : Rule := ⟨"市容和环境卫生主管部门", .strengthen, "对流动商贩经营场地的管理"⟩
theorem rule_758078a36296_21 (e : Evidence) :
    review check_758078a36296_21 e = .missing ↔ gap check_758078a36296_21 e :=
  gap_iff check_758078a36296_21 e
example : tests check_758078a36296_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第六条（节选）　市、县（区）人民政府应当加强那曲冬虫夏草文化挖掘和推介，
加强工作
-/
def check_5972f075a288_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "那曲冬虫夏草文化挖掘和推介"⟩
theorem rule_5972f075a288_6 (e : Evidence) :
    review check_5972f075a288_6 e = .missing ↔ gap check_5972f075a288_6 e :=
  gap_iff check_5972f075a288_6 e
example : tests check_5972f075a288_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第二十八条（节选）　市、县（区）人民政府应当组织生态环境、水行政、住房城乡建设、卫生健康等部门，
组织活动
-/
def check_fad54f77c27e_28 : Rule := ⟨"市、县（区）人民政府", .organize, "生态环境、水行政、住房城乡建设、卫生健康等部门"⟩
theorem rule_fad54f77c27e_28 (e : Evidence) :
    review check_fad54f77c27e_28 e = .missing ↔ gap check_fad54f77c27e_28 e :=
  gap_iff check_fad54f77c27e_28 e
example : tests check_fad54f77c27e_28 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
