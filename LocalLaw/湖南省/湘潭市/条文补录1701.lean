import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第三十三条（节选）　市、县(市、区)人民政府应当加强对城市绿地系统规划、城市绿线的控制和实施情况的监督检查。
加强工作
-/
def check_5ac078019551_33 : Rule := ⟨"市、县(市、区)人民政府", .strengthen, "对城市绿地系统规划、城市绿线的控制和实施情况的监督检查"⟩
theorem rule_5ac078019551_33 (e : Evidence) :
    review check_5ac078019551_33 e = .missing ↔ gap check_5ac078019551_33 e :=
  gap_iff check_5ac078019551_33 e
example : tests check_5ac078019551_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文节选
第七条（节选）　民政部门应当加强对专业评估组织的监督管理。
加强工作
-/
def check_1dd55f92e894_7 : Rule := ⟨"民政部门", .strengthen, "对专业评估组织的监督管理"⟩
theorem rule_1dd55f92e894_7 (e : Evidence) :
    review check_1dd55f92e894_7 e = .missing ↔ gap check_1dd55f92e894_7 e :=
  gap_iff check_1dd55f92e894_7 e
example : tests check_1dd55f92e894_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第十六条（节选）　司法行政、公安、卫生健康、民政、教育等有关主管部门应当加强对刑满释放人员、社区矫正对象、吸毒人员、严重精神障碍患者、不良行为青少年等重点人群的服务与管理。
加强工作
-/
def check_12f1d109c61f_16 : Rule := ⟨"司法行政、公安、卫生健康、民政、教育等有关主管部门", .strengthen, "对刑满释放人员、社区矫正对象、吸毒人员、严重精神障碍患者、不良行为青少年等重点人群的服务与管理"⟩
theorem rule_12f1d109c61f_16 (e : Evidence) :
    review check_12f1d109c61f_16 e = .missing ↔ gap check_12f1d109c61f_16 e :=
  gap_iff check_12f1d109c61f_16 e
example : tests check_12f1d109c61f_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第二十条（节选）　公安、交通运输等主管部门应当加强对交通事故多发地段和存在交通安全隐患的路段进行排查整治，
加强工作
-/
def check_12f1d109c61f_20 : Rule := ⟨"公安、交通运输等主管部门", .strengthen, "对交通事故多发地段和存在交通安全隐患的路段进行排查整治"⟩
theorem rule_12f1d109c61f_20 (e : Evidence) :
    review check_12f1d109c61f_20 e = .missing ↔ gap check_12f1d109c61f_20 e :=
  gap_iff check_12f1d109c61f_20 e
example : tests check_12f1d109c61f_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第三十一条（节选）　司法行政部门应当加强普法教育，
加强工作
-/
def check_12f1d109c61f_31 : Rule := ⟨"司法行政部门", .strengthen, "普法教育"⟩
theorem rule_12f1d109c61f_31 (e : Evidence) :
    review check_12f1d109c61f_31 e = .missing ↔ gap check_12f1d109c61f_31 e :=
  gap_iff check_12f1d109c61f_31 e
example : tests check_12f1d109c61f_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第二十五条（节选）　市、县（市、区）卫生健康主管部门应当组织全社会采取以环境治理为主的病媒生物综合预防控制措施，
组织活动
-/
def check_5665a8b31a23_25 : Rule := ⟨"市、县（市、区）卫生健康主管部门", .organize, "全社会采取以环境治理为主的病媒生物综合预防控制措施"⟩
theorem rule_5665a8b31a23_25 (e : Evidence) :
    review check_5665a8b31a23_25 e = .missing ↔ gap check_5665a8b31a23_25 e :=
  gap_iff check_5665a8b31a23_25 e
example : tests check_5665a8b31a23_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
