import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第四条（节选）　乡（镇）人民政府和城市街道办事处，应当配备专职人员负责本区域的妇女权益保障工作。
主语或事项与履行记录
-/
def check_efb3addc320f_4 : Rule :=
  ⟨"乡（镇）人民政府和城市街道办事处，", .subject, "应当配备专职人员负责本区域的妇女权益保障工作"⟩
theorem rule_efb3addc320f_4 (e : Evidence) :
    review check_efb3addc320f_4 e = .supports ↔ e.scope check_efb3addc320f_4.lead = .yes ∧
      e.subject check_efb3addc320f_4.lead = .yes ∧ frameMatches check_efb3addc320f_4 e = .yes ∧ e.excepted = .no ∧
      found check_efb3addc320f_4 e true = true ∧ found check_efb3addc320f_4 e false = false :=
  support_iff check_efb3addc320f_4 e
example : tests check_efb3addc320f_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第三十条（节选）　集中式饮用水水源保护区及引黄和南水北调工程沿线等环境敏感区，应当建设生态沟渠、污水净化塘、地表径流集蓄池等设施，净化农田排水及地表径流。
主语或事项与履行记录
-/
def check_2fc163dd2369_30 : Rule :=
  ⟨"集中式饮用水水源保护区及引黄和南水北调工程沿线等环境敏感区，", .subject, "应当建设生态沟渠、污水净化塘、地表径流集蓄池等设施，净化农田排水及地表径流"⟩
theorem rule_2fc163dd2369_30 (e : Evidence) :
    review check_2fc163dd2369_30 e = .supports ↔ e.scope check_2fc163dd2369_30.lead = .yes ∧
      e.subject check_2fc163dd2369_30.lead = .yes ∧ frameMatches check_2fc163dd2369_30 e = .yes ∧ e.excepted = .no ∧
      found check_2fc163dd2369_30 e true = true ∧ found check_2fc163dd2369_30 e false = false :=
  support_iff check_2fc163dd2369_30 e
example : tests check_2fc163dd2369_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第五十四条（节选）　向水体排放水污染物的企业事业单位和其他生产经营者，应当依法设置排污口。
主语或事项与履行记录
-/
def check_2fc163dd2369_54 : Rule :=
  ⟨"向水体排放水污染物的企业事业单位和其他生产经营者，", .subject, "应当依法设置排污口"⟩
theorem rule_2fc163dd2369_54 (e : Evidence) :
    review check_2fc163dd2369_54 e = .supports ↔ e.scope check_2fc163dd2369_54.lead = .yes ∧
      e.subject check_2fc163dd2369_54.lead = .yes ∧ frameMatches check_2fc163dd2369_54 e = .yes ∧ e.excepted = .no ∧
      found check_2fc163dd2369_54 e true = true ∧ found check_2fc163dd2369_54 e false = false :=
  support_iff check_2fc163dd2369_54 e
example : tests check_2fc163dd2369_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第四十一条（节选）　国家投资或者以国家投资为主的造林绿化项目和国有林业单位造林，应当根据林业草原主管部门制定的计划使用林木良种。
主语或事项与履行记录
-/
def check_072129e34398_41 : Rule :=
  ⟨"国家投资或者以国家投资为主的造林绿化项目和国有林业单位造林，", .subject, "应当根据林业草原主管部门制定的计划使用林木良种"⟩
theorem rule_072129e34398_41 (e : Evidence) :
    review check_072129e34398_41 e = .supports ↔ e.scope check_072129e34398_41.lead = .yes ∧
      e.subject check_072129e34398_41.lead = .yes ∧ frameMatches check_072129e34398_41 e = .yes ∧ e.excepted = .no ∧
      found check_072129e34398_41 e true = true ∧ found check_072129e34398_41 e false = false :=
  support_iff check_072129e34398_41 e
example : tests check_072129e34398_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第十一条（节选）　用于处理计量数据的计算机软件，应当经省计量行政主管部门进行计量功能认定。
主语或事项与履行记录
-/
def check_e319d6a5d829_11 : Rule :=
  ⟨"用于处理计量数据的计算机软件，", .subject, "应当经省计量行政主管部门进行计量功能认定"⟩
theorem rule_e319d6a5d829_11 (e : Evidence) :
    review check_e319d6a5d829_11 e = .supports ↔ e.scope check_e319d6a5d829_11.lead = .yes ∧
      e.subject check_e319d6a5d829_11.lead = .yes ∧ frameMatches check_e319d6a5d829_11 e = .yes ∧ e.excepted = .no ∧
      found check_e319d6a5d829_11 e true = true ∧ found check_e319d6a5d829_11 e false = false :=
  support_iff check_e319d6a5d829_11 e
example : tests check_e319d6a5d829_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第二十三条（节选）　计量器具的检定印、证和《计量认证合格证》及其标志的印制，必须经省级以上计量行政主管部门批准。
主语或事项与履行记录
-/
def check_e319d6a5d829_23 : Rule :=
  ⟨"计量器具的检定印、证和《计量认证合格证》及其标志的印制，", .subject, "必须经省级以上计量行政主管部门批准"⟩
theorem rule_e319d6a5d829_23 (e : Evidence) :
    review check_e319d6a5d829_23 e = .supports ↔ e.scope check_e319d6a5d829_23.lead = .yes ∧
      e.subject check_e319d6a5d829_23.lead = .yes ∧ frameMatches check_e319d6a5d829_23 e = .yes ∧ e.excepted = .no ∧
      found check_e319d6a5d829_23 e true = true ∧ found check_e319d6a5d829_23 e false = false :=
  support_iff check_e319d6a5d829_23 e
example : tests check_e319d6a5d829_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
