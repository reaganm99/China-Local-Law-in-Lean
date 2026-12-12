import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第九条（节选）　市人民政府和传统村落所在地县（区）、乡（镇）人民政府应当组织开展传统村落保护的宣传教育活动，
组织开展活动
-/
def check_26db3c0682d0_9 : Rule := ⟨"市人民政府和传统村落所在地县（区）、乡（镇）人民政府", .organizeConduct, "传统村落保护的宣传教育活动"⟩
theorem rule_26db3c0682d0_9 (e : Evidence) :
    review check_26db3c0682d0_9 e = .missing ↔ gap check_26db3c0682d0_9 e :=
  gap_iff check_26db3c0682d0_9 e
example : tests check_26db3c0682d0_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第三十四条（节选）　市、县（区）住房和城乡建设主管部门应当加强对村（居）民住宅设计、建设的指导，
加强工作
-/
def check_26db3c0682d0_34 : Rule := ⟨"市、县（区）住房和城乡建设主管部门", .strengthen, "对村（居）民住宅设计、建设的指导"⟩
theorem rule_26db3c0682d0_34 (e : Evidence) :
    review check_26db3c0682d0_34 e = .missing ↔ gap check_26db3c0682d0_34 e :=
  gap_iff check_26db3c0682d0_34 e
example : tests check_26db3c0682d0_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第四十一条（节选）　传统村落所在地乡（镇）人民政府应当加强对传统村落保护工作的巡查，
加强工作
-/
def check_26db3c0682d0_41 : Rule := ⟨"传统村落所在地乡（镇）人民政府", .strengthen, "对传统村落保护工作的巡查"⟩
theorem rule_26db3c0682d0_41 (e : Evidence) :
    review check_26db3c0682d0_41 e = .missing ↔ gap check_26db3c0682d0_41 e :=
  gap_iff check_26db3c0682d0_41 e
example : tests check_26db3c0682d0_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第八条（节选）　市、区人民政府应当加强历史文化名城保护的宣传教育，
加强工作
-/
def check_9134ee6f3886_8 : Rule := ⟨"市、区人民政府", .strengthen, "历史文化名城保护的宣传教育"⟩
theorem rule_9134ee6f3886_8 (e : Evidence) :
    review check_9134ee6f3886_8 e = .missing ↔ gap check_9134ee6f3886_8 e :=
  gap_iff check_9134ee6f3886_8 e
example : tests check_9134ee6f3886_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第十七条（节选）　市城市绿化行政主管部门应当加强对绿化工程施工的监督、检查，
加强工作
-/
def check_ee089d6b8452_17 : Rule := ⟨"市城市绿化行政主管部门", .strengthen, "对绿化工程施工的监督、检查"⟩
theorem rule_ee089d6b8452_17 (e : Evidence) :
    review check_ee089d6b8452_17 e = .missing ↔ gap check_ee089d6b8452_17 e :=
  gap_iff check_ee089d6b8452_17 e
example : tests check_ee089d6b8452_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第十九条（节选）　市、县（区）人民政府市场监督管理部门应当加强对公用充电基础设施的计量监督管理，
加强工作
-/
def check_3d6189a46710_19 : Rule := ⟨"市、县（区）人民政府市场监督管理部门", .strengthen, "对公用充电基础设施的计量监督管理"⟩
theorem rule_3d6189a46710_19 (e : Evidence) :
    review check_3d6189a46710_19 e = .missing ↔ gap check_3d6189a46710_19 e :=
  gap_iff check_3d6189a46710_19 e
example : tests check_3d6189a46710_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第二十九条（节选）　市、县（区）人民政府及其相关部门应当加强对原材料的种植养殖、加工、贮存，
加强工作
-/
def check_5515cb2c5de3_29 : Rule := ⟨"市、县（区）人民政府及其相关部门", .strengthen, "对原材料的种植养殖、加工、贮存"⟩
theorem rule_5515cb2c5de3_29 (e : Evidence) :
    review check_5515cb2c5de3_29 e = .missing ↔ gap check_5515cb2c5de3_29 e :=
  gap_iff check_5515cb2c5de3_29 e
example : tests check_5515cb2c5de3_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第十三条（节选）　市、县（区）人民政府应当加强对柳江流域生态环境保护范围内江河湖库的岸线管理、保护和利用，
加强工作
-/
def check_ced97e37df00_13 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对柳江流域生态环境保护范围内江河湖库的岸线管理、保护和利用"⟩
theorem rule_ced97e37df00_13 (e : Evidence) :
    review check_ced97e37df00_13 e = .missing ↔ gap check_ced97e37df00_13 e :=
  gap_iff check_ced97e37df00_13 e
example : tests check_ced97e37df00_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第二十四条（节选）　市、县（区）人民政府应当组织编制本行政区域的城镇污水集中处理设施建设规划，
组织活动
-/
def check_ced97e37df00_24 : Rule := ⟨"市、县（区）人民政府", .organize, "编制本行政区域的城镇污水集中处理设施建设规划"⟩
theorem rule_ced97e37df00_24 (e : Evidence) :
    review check_ced97e37df00_24 e = .missing ↔ gap check_ced97e37df00_24 e :=
  gap_iff check_ced97e37df00_24 e
example : tests check_ced97e37df00_24 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第二十五条（节选）　市、县（区）人民政府及其有关部门应当加强对柳江流域生态环境保护范围地下水资源的保护，
加强工作
-/
def check_ced97e37df00_25 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对柳江流域生态环境保护范围地下水资源的保护"⟩
theorem rule_ced97e37df00_25 (e : Evidence) :
    review check_ced97e37df00_25 e = .missing ↔ gap check_ced97e37df00_25 e :=
  gap_iff check_ced97e37df00_25 e
example : tests check_ced97e37df00_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第三十九条（节选）　市、县（区）人民政府及其相关部门应当加强对柳江流域生态环境保护范围内野生动植物及其栖息环境的保护，
加强工作
-/
def check_ced97e37df00_39 : Rule := ⟨"市、县（区）人民政府及其相关部门", .strengthen, "对柳江流域生态环境保护范围内野生动植物及其栖息环境的保护"⟩
theorem rule_ced97e37df00_39 (e : Evidence) :
    review check_ced97e37df00_39 e = .missing ↔ gap check_ced97e37df00_39 e :=
  gap_iff check_ced97e37df00_39 e
example : tests check_ced97e37df00_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第四十条（节选）　市、县（区）人民政府及其有关部门应当加强对柳江土著鱼类和水生生物的调查研究和保护，
加强工作
-/
def check_ced97e37df00_40 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对柳江土著鱼类和水生生物的调查研究和保护"⟩
theorem rule_ced97e37df00_40 (e : Evidence) :
    review check_ced97e37df00_40 e = .missing ↔ gap check_ced97e37df00_40 e :=
  gap_iff check_ced97e37df00_40 e
example : tests check_ced97e37df00_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e2323a9586c
原文节选
第五条（节选）　充电设施运营维护企业应当加强日常安全检查，
加强工作
-/
def check_75b5ee52b50e_5 : Rule := ⟨"充电设施运营维护企业", .strengthen, "日常安全检查"⟩
theorem rule_75b5ee52b50e_5 (e : Evidence) :
    review check_75b5ee52b50e_5 e = .missing ↔ gap check_75b5ee52b50e_5 e :=
  gap_iff check_75b5ee52b50e_5 e
example : tests check_75b5ee52b50e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
