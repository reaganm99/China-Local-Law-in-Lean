import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第十条（节选）　决定代理检察长的，应当报省人民检察院和省人民代表大会常务委员会备案。
应为事项正反记录核对
-/
def check_35651e14deb9_10 : Rule :=
  ⟨"决定代理检察长的，", .duty, "报省人民检察院和省人民代表大会常务委员会备案"⟩
theorem rule_35651e14deb9_10 (e : Evidence) :
    (review check_35651e14deb9_10 e = present check_35651e14deb9_10.mode ↔ eligible check_35651e14deb9_10 e ∧
      e.confirms check_35651e14deb9_10.conduct = .yes ∧ e.refutes check_35651e14deb9_10.conduct = .no) ∧
    (review check_35651e14deb9_10 e = absent check_35651e14deb9_10.mode ↔ eligible check_35651e14deb9_10 e ∧
      e.confirms check_35651e14deb9_10.conduct = .no ∧ e.refutes check_35651e14deb9_10.conduct = .yes) ∧
    (review check_35651e14deb9_10 e = .conflict ↔ eligible check_35651e14deb9_10 e ∧
      e.confirms check_35651e14deb9_10.conduct = .yes ∧ e.refutes check_35651e14deb9_10.conduct = .yes) :=
  outcomes check_35651e14deb9_10 e
example : tests check_35651e14deb9_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第十五条（节选）　提请任命的国家机关工作人员，应当在市人大常委会会议举行前参加并通过常委会任免工作机构组织的宪法和法律考试,考试成绩书面报告市人大常委会。
应为事项正反记录核对
-/
def check_35651e14deb9_15 : Rule :=
  ⟨"提请任命的国家机关工作人员，", .duty, "在市人大常委会会议举行前参加并通过常委会任免工作机构组织的宪法和法律考试,考试成绩书面报告市人大常委会"⟩
theorem rule_35651e14deb9_15 (e : Evidence) :
    (review check_35651e14deb9_15 e = present check_35651e14deb9_15.mode ↔ eligible check_35651e14deb9_15 e ∧
      e.confirms check_35651e14deb9_15.conduct = .yes ∧ e.refutes check_35651e14deb9_15.conduct = .no) ∧
    (review check_35651e14deb9_15 e = absent check_35651e14deb9_15.mode ↔ eligible check_35651e14deb9_15 e ∧
      e.confirms check_35651e14deb9_15.conduct = .no ∧ e.refutes check_35651e14deb9_15.conduct = .yes) ∧
    (review check_35651e14deb9_15 e = .conflict ↔ eligible check_35651e14deb9_15 e ∧
      e.confirms check_35651e14deb9_15.conduct = .yes ∧ e.refutes check_35651e14deb9_15.conduct = .yes) :=
  outcomes check_35651e14deb9_15 e
example : tests check_35651e14deb9_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
原文节选
第三条（节选）　代表议案办理工作应当科学计划，精心组织，切合实际，讲求实效。
应为事项正反记录核对
-/
def check_058c7ceaaf3c_3 : Rule :=
  ⟨"代表议案办理工作", .duty, "科学计划，精心组织，切合实际，讲求实效"⟩
theorem rule_058c7ceaaf3c_3 (e : Evidence) :
    (review check_058c7ceaaf3c_3 e = present check_058c7ceaaf3c_3.mode ↔ eligible check_058c7ceaaf3c_3 e ∧
      e.confirms check_058c7ceaaf3c_3.conduct = .yes ∧ e.refutes check_058c7ceaaf3c_3.conduct = .no) ∧
    (review check_058c7ceaaf3c_3 e = absent check_058c7ceaaf3c_3.mode ↔ eligible check_058c7ceaaf3c_3 e ∧
      e.confirms check_058c7ceaaf3c_3.conduct = .no ∧ e.refutes check_058c7ceaaf3c_3.conduct = .yes) ∧
    (review check_058c7ceaaf3c_3 e = .conflict ↔ eligible check_058c7ceaaf3c_3 e ∧
      e.confirms check_058c7ceaaf3c_3.conduct = .yes ∧ e.refutes check_058c7ceaaf3c_3.conduct = .yes) :=
  outcomes check_058c7ceaaf3c_3 e
example : tests check_058c7ceaaf3c_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第二十八条（节选）　陈述人发言和辩论结束后，经主持人许可，旁听人员可以就听证事项发言。
可选事项正反记录核对
-/
def check_4c4d338f2d56_28 : Rule :=
  ⟨"陈述人发言和辩论结束后，经主持人许可，旁听人员", .choice, "就听证事项发言"⟩
theorem rule_4c4d338f2d56_28 (e : Evidence) :
    (review check_4c4d338f2d56_28 e = present check_4c4d338f2d56_28.mode ↔ eligible check_4c4d338f2d56_28 e ∧
      e.confirms check_4c4d338f2d56_28.conduct = .yes ∧ e.refutes check_4c4d338f2d56_28.conduct = .no) ∧
    (review check_4c4d338f2d56_28 e = absent check_4c4d338f2d56_28.mode ↔ eligible check_4c4d338f2d56_28 e ∧
      e.confirms check_4c4d338f2d56_28.conduct = .no ∧ e.refutes check_4c4d338f2d56_28.conduct = .yes) ∧
    (review check_4c4d338f2d56_28 e = .conflict ↔ eligible check_4c4d338f2d56_28 e ∧
      e.confirms check_4c4d338f2d56_28.conduct = .yes ∧ e.refutes check_4c4d338f2d56_28.conduct = .yes) :=
  outcomes check_4c4d338f2d56_28 e
example : tests check_4c4d338f2d56_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第二十九条（节选）　经营者应当允许其他经营者按照规划要求连接其投资建设或者经营管理的公用设施。
应为事项正反记录核对
-/
def check_0549520b35d8_29 : Rule :=
  ⟨"经营者", .duty, "允许其他经营者按照规划要求连接其投资建设或者经营管理的公用设施"⟩
theorem rule_0549520b35d8_29 (e : Evidence) :
    (review check_0549520b35d8_29 e = present check_0549520b35d8_29.mode ↔ eligible check_0549520b35d8_29 e ∧
      e.confirms check_0549520b35d8_29.conduct = .yes ∧ e.refutes check_0549520b35d8_29.conduct = .no) ∧
    (review check_0549520b35d8_29 e = absent check_0549520b35d8_29.mode ↔ eligible check_0549520b35d8_29 e ∧
      e.confirms check_0549520b35d8_29.conduct = .no ∧ e.refutes check_0549520b35d8_29.conduct = .yes) ∧
    (review check_0549520b35d8_29 e = .conflict ↔ eligible check_0549520b35d8_29 e ∧
      e.confirms check_0549520b35d8_29.conduct = .yes ∧ e.refutes check_0549520b35d8_29.conduct = .yes) :=
  outcomes check_0549520b35d8_29 e
example : tests check_0549520b35d8_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第三十五条（节选）　特许经营期限届满或者特许经营权被撤销后，原经营者应当在监管部门规定的时间内，将维持特许经营业务正常运作所必需的资产及档案，在正常运行情况下移交监管部门指定的单位。
应为事项正反记录核对
-/
def check_0549520b35d8_35 : Rule :=
  ⟨"特许经营期限届满或者特许经营权被撤销后，原经营者", .duty, "在监管部门规定的时间内，将维持特许经营业务正常运作所必需的资产及档案，在正常运行情况下移交监管部门指定的单位"⟩
theorem rule_0549520b35d8_35 (e : Evidence) :
    (review check_0549520b35d8_35 e = present check_0549520b35d8_35.mode ↔ eligible check_0549520b35d8_35 e ∧
      e.confirms check_0549520b35d8_35.conduct = .yes ∧ e.refutes check_0549520b35d8_35.conduct = .no) ∧
    (review check_0549520b35d8_35 e = absent check_0549520b35d8_35.mode ↔ eligible check_0549520b35d8_35 e ∧
      e.confirms check_0549520b35d8_35.conduct = .no ∧ e.refutes check_0549520b35d8_35.conduct = .yes) ∧
    (review check_0549520b35d8_35 e = .conflict ↔ eligible check_0549520b35d8_35 e ∧
      e.confirms check_0549520b35d8_35.conduct = .yes ∧ e.refutes check_0549520b35d8_35.conduct = .yes) :=
  outcomes check_0549520b35d8_35 e
example : tests check_0549520b35d8_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第十六条（节选）　用人单位应当将工资支付给员工本人。
应为事项正反记录核对
-/
def check_6ddc9235b69d_16 : Rule :=
  ⟨"用人单位", .duty, "将工资支付给员工本人"⟩
theorem rule_6ddc9235b69d_16 (e : Evidence) :
    (review check_6ddc9235b69d_16 e = present check_6ddc9235b69d_16.mode ↔ eligible check_6ddc9235b69d_16 e ∧
      e.confirms check_6ddc9235b69d_16.conduct = .yes ∧ e.refutes check_6ddc9235b69d_16.conduct = .no) ∧
    (review check_6ddc9235b69d_16 e = absent check_6ddc9235b69d_16.mode ↔ eligible check_6ddc9235b69d_16 e ∧
      e.confirms check_6ddc9235b69d_16.conduct = .no ∧ e.refutes check_6ddc9235b69d_16.conduct = .yes) ∧
    (review check_6ddc9235b69d_16 e = .conflict ↔ eligible check_6ddc9235b69d_16 e ∧
      e.confirms check_6ddc9235b69d_16.conduct = .yes ∧ e.refutes check_6ddc9235b69d_16.conduct = .yes) :=
  outcomes check_6ddc9235b69d_16 e
example : tests check_6ddc9235b69d_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第十四条（节选）　学校举办者对学校安全管理费用应当予以保障。
应为事项正反记录核对
-/
def check_63f3a9233628_14 : Rule :=
  ⟨"学校举办者对学校安全管理费用", .duty, "予以保障"⟩
theorem rule_63f3a9233628_14 (e : Evidence) :
    (review check_63f3a9233628_14 e = present check_63f3a9233628_14.mode ↔ eligible check_63f3a9233628_14 e ∧
      e.confirms check_63f3a9233628_14.conduct = .yes ∧ e.refutes check_63f3a9233628_14.conduct = .no) ∧
    (review check_63f3a9233628_14 e = absent check_63f3a9233628_14.mode ↔ eligible check_63f3a9233628_14 e ∧
      e.confirms check_63f3a9233628_14.conduct = .no ∧ e.refutes check_63f3a9233628_14.conduct = .yes) ∧
    (review check_63f3a9233628_14 e = .conflict ↔ eligible check_63f3a9233628_14 e ∧
      e.confirms check_63f3a9233628_14.conduct = .yes ∧ e.refutes check_63f3a9233628_14.conduct = .yes) :=
  outcomes check_63f3a9233628_14 e
example : tests check_63f3a9233628_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第四十五条（节选）　受委托单位或者共同组织的单位应当按照法律、法规和规章的规定以及约定，采取有效措施，提供安全保障。
应为事项正反记录核对
-/
def check_63f3a9233628_45 : Rule :=
  ⟨"受委托单位或者共同组织的单位", .duty, "按照法律、法规和规章的规定以及约定，采取有效措施，提供安全保障"⟩
theorem rule_63f3a9233628_45 (e : Evidence) :
    (review check_63f3a9233628_45 e = present check_63f3a9233628_45.mode ↔ eligible check_63f3a9233628_45 e ∧
      e.confirms check_63f3a9233628_45.conduct = .yes ∧ e.refutes check_63f3a9233628_45.conduct = .no) ∧
    (review check_63f3a9233628_45 e = absent check_63f3a9233628_45.mode ↔ eligible check_63f3a9233628_45 e ∧
      e.confirms check_63f3a9233628_45.conduct = .no ∧ e.refutes check_63f3a9233628_45.conduct = .yes) ∧
    (review check_63f3a9233628_45 e = .conflict ↔ eligible check_63f3a9233628_45 e ∧
      e.confirms check_63f3a9233628_45.conduct = .yes ∧ e.refutes check_63f3a9233628_45.conduct = .yes) :=
  outcomes check_63f3a9233628_45 e
example : tests check_63f3a9233628_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第三条（节选）　安全管理工作应当以人为本，贯彻安全第一，预防为主、综合治理的方针，建立政府统一领导、部门依法监管、单位各负其责、公众参与监督、社会广泛支持的工作机制。
应为事项正反记录核对
-/
def check_622b7411ad0a_3 : Rule :=
  ⟨"安全管理工作", .duty, "以人为本，贯彻安全第一，预防为主、综合治理的方针，建立政府统一领导、部门依法监管、单位各负其责、公众参与监督、社会广泛支持的工作机制"⟩
theorem rule_622b7411ad0a_3 (e : Evidence) :
    (review check_622b7411ad0a_3 e = present check_622b7411ad0a_3.mode ↔ eligible check_622b7411ad0a_3 e ∧
      e.confirms check_622b7411ad0a_3.conduct = .yes ∧ e.refutes check_622b7411ad0a_3.conduct = .no) ∧
    (review check_622b7411ad0a_3 e = absent check_622b7411ad0a_3.mode ↔ eligible check_622b7411ad0a_3 e ∧
      e.confirms check_622b7411ad0a_3.conduct = .no ∧ e.refutes check_622b7411ad0a_3.conduct = .yes) ∧
    (review check_622b7411ad0a_3 e = .conflict ↔ eligible check_622b7411ad0a_3 e ∧
      e.confirms check_622b7411ad0a_3.conduct = .yes ∧ e.refutes check_622b7411ad0a_3.conduct = .yes) :=
  outcomes check_622b7411ad0a_3 e
example : tests check_622b7411ad0a_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第六十二条（节选）　本条例规定由市人民政府另行制定具体办法的，市人民政府应当在本条例施行之日起六个月内制定。
应为事项正反记录核对
-/
def check_622b7411ad0a_62 : Rule :=
  ⟨"本条例规定由市人民政府另行制定具体办法的，市人民政府", .duty, "在本条例施行之日起六个月内制定"⟩
theorem rule_622b7411ad0a_62 (e : Evidence) :
    (review check_622b7411ad0a_62 e = present check_622b7411ad0a_62.mode ↔ eligible check_622b7411ad0a_62 e ∧
      e.confirms check_622b7411ad0a_62.conduct = .yes ∧ e.refutes check_622b7411ad0a_62.conduct = .no) ∧
    (review check_622b7411ad0a_62 e = absent check_622b7411ad0a_62.mode ↔ eligible check_622b7411ad0a_62 e ∧
      e.confirms check_622b7411ad0a_62.conduct = .no ∧ e.refutes check_622b7411ad0a_62.conduct = .yes) ∧
    (review check_622b7411ad0a_62 e = .conflict ↔ eligible check_622b7411ad0a_62 e ∧
      e.confirms check_622b7411ad0a_62.conduct = .yes ∧ e.refutes check_622b7411ad0a_62.conduct = .yes) :=
  outcomes check_622b7411ad0a_62 e
example : tests check_622b7411ad0a_62 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第三十一条（节选）　企业、事业单位以及其他经济组织发生停工、怠工事件时，工会应当代表职工同企业、事业单位以及其他经济组织或者有关方面进行谈判。
应为事项正反记录核对
-/
def check_9e380eab44db_31 : Rule :=
  ⟨"企业、事业单位以及其他经济组织发生停工、怠工事件时，工会", .duty, "代表职工同企业、事业单位以及其他经济组织或者有关方面进行谈判"⟩
theorem rule_9e380eab44db_31 (e : Evidence) :
    (review check_9e380eab44db_31 e = present check_9e380eab44db_31.mode ↔ eligible check_9e380eab44db_31 e ∧
      e.confirms check_9e380eab44db_31.conduct = .yes ∧ e.refutes check_9e380eab44db_31.conduct = .no) ∧
    (review check_9e380eab44db_31 e = absent check_9e380eab44db_31.mode ↔ eligible check_9e380eab44db_31 e ∧
      e.confirms check_9e380eab44db_31.conduct = .no ∧ e.refutes check_9e380eab44db_31.conduct = .yes) ∧
    (review check_9e380eab44db_31 e = .conflict ↔ eligible check_9e380eab44db_31 e ∧
      e.confirms check_9e380eab44db_31.conduct = .yes ∧ e.refutes check_9e380eab44db_31.conduct = .yes) :=
  outcomes check_9e380eab44db_31 e
example : tests check_9e380eab44db_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第三十八条（节选）　市、区总工会或者产业工会应当采用集中授课或者其他便捷方式组织用人单位法定代表人、总经理、副总经理以及同类职务人员和人事部门负责人学习工会法知识。
应为事项正反记录核对
-/
def check_9e380eab44db_38 : Rule :=
  ⟨"市、区总工会或者产业工会", .duty, "采用集中授课或者其他便捷方式组织用人单位法定代表人、总经理、副总经理以及同类职务人员和人事部门负责人学习工会法知识"⟩
theorem rule_9e380eab44db_38 (e : Evidence) :
    (review check_9e380eab44db_38 e = present check_9e380eab44db_38.mode ↔ eligible check_9e380eab44db_38 e ∧
      e.confirms check_9e380eab44db_38.conduct = .yes ∧ e.refutes check_9e380eab44db_38.conduct = .no) ∧
    (review check_9e380eab44db_38 e = absent check_9e380eab44db_38.mode ↔ eligible check_9e380eab44db_38 e ∧
      e.confirms check_9e380eab44db_38.conduct = .no ∧ e.refutes check_9e380eab44db_38.conduct = .yes) ∧
    (review check_9e380eab44db_38 e = .conflict ↔ eligible check_9e380eab44db_38 e ∧
      e.confirms check_9e380eab44db_38.conduct = .yes ∧ e.refutes check_9e380eab44db_38.conduct = .yes) :=
  outcomes check_9e380eab44db_38 e
example : tests check_9e380eab44db_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第四十四条（节选）　职工一方集体谈判代表履行谈判代表职责期间，非经本人同意，用人单位不得调整其工作岗位。
禁止事项正反记录核对
-/
def check_9e380eab44db_44 : Rule :=
  ⟨"职工一方集体谈判代表履行谈判代表职责期间，非经本人同意，用人单位", .ban, "调整其工作岗位"⟩
theorem rule_9e380eab44db_44 (e : Evidence) :
    (review check_9e380eab44db_44 e = present check_9e380eab44db_44.mode ↔ eligible check_9e380eab44db_44 e ∧
      e.confirms check_9e380eab44db_44.conduct = .yes ∧ e.refutes check_9e380eab44db_44.conduct = .no) ∧
    (review check_9e380eab44db_44 e = absent check_9e380eab44db_44.mode ↔ eligible check_9e380eab44db_44 e ∧
      e.confirms check_9e380eab44db_44.conduct = .no ∧ e.refutes check_9e380eab44db_44.conduct = .yes) ∧
    (review check_9e380eab44db_44 e = .conflict ↔ eligible check_9e380eab44db_44 e ∧
      e.confirms check_9e380eab44db_44.conduct = .yes ∧ e.refutes check_9e380eab44db_44.conduct = .yes) :=
  outcomes check_9e380eab44db_44 e
example : tests check_9e380eab44db_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第四十九条（节选）　下级工会的决议和决定应当自作出之日起一个月内向上一级工会备案。
应为事项正反记录核对
-/
def check_9e380eab44db_49 : Rule :=
  ⟨"下级工会的决议和决定", .duty, "自作出之日起一个月内向上一级工会备案"⟩
theorem rule_9e380eab44db_49 (e : Evidence) :
    (review check_9e380eab44db_49 e = present check_9e380eab44db_49.mode ↔ eligible check_9e380eab44db_49 e ∧
      e.confirms check_9e380eab44db_49.conduct = .yes ∧ e.refutes check_9e380eab44db_49.conduct = .no) ∧
    (review check_9e380eab44db_49 e = absent check_9e380eab44db_49.mode ↔ eligible check_9e380eab44db_49 e ∧
      e.confirms check_9e380eab44db_49.conduct = .no ∧ e.refutes check_9e380eab44db_49.conduct = .yes) ∧
    (review check_9e380eab44db_49 e = .conflict ↔ eligible check_9e380eab44db_49 e ∧
      e.confirms check_9e380eab44db_49.conduct = .yes ∧ e.refutes check_9e380eab44db_49.conduct = .yes) :=
  outcomes check_9e380eab44db_49 e
example : tests check_9e380eab44db_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第三十八条（节选）　本条例规定另行制定的具体办法、强制淘汰目录、设计指引、收费标准等，有关部门应当自本条例施行之日起六个月内制定。
应为事项正反记录核对
-/
def check_520bbccb31f3_38 : Rule :=
  ⟨"本条例规定另行制定的具体办法、强制淘汰目录、设计指引、收费标准等，有关部门", .duty, "自本条例施行之日起六个月内制定"⟩
theorem rule_520bbccb31f3_38 (e : Evidence) :
    (review check_520bbccb31f3_38 e = present check_520bbccb31f3_38.mode ↔ eligible check_520bbccb31f3_38 e ∧
      e.confirms check_520bbccb31f3_38.conduct = .yes ∧ e.refutes check_520bbccb31f3_38.conduct = .no) ∧
    (review check_520bbccb31f3_38 e = absent check_520bbccb31f3_38.mode ↔ eligible check_520bbccb31f3_38 e ∧
      e.confirms check_520bbccb31f3_38.conduct = .no ∧ e.refutes check_520bbccb31f3_38.conduct = .yes) ∧
    (review check_520bbccb31f3_38 e = .conflict ↔ eligible check_520bbccb31f3_38 e ∧
      e.confirms check_520bbccb31f3_38.conduct = .yes ∧ e.refutes check_520bbccb31f3_38.conduct = .yes) :=
  outcomes check_520bbccb31f3_38 e
example : tests check_520bbccb31f3_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第二十条（节选）　设计、施工单位对上述明示或者暗示行为应当予以抵制。
应为事项正反记录核对
-/
def check_0fff5969e256_20 : Rule :=
  ⟨"设计、施工单位对上述明示或者暗示行为", .duty, "予以抵制"⟩
theorem rule_0fff5969e256_20 (e : Evidence) :
    (review check_0fff5969e256_20 e = present check_0fff5969e256_20.mode ↔ eligible check_0fff5969e256_20 e ∧
      e.confirms check_0fff5969e256_20.conduct = .yes ∧ e.refutes check_0fff5969e256_20.conduct = .no) ∧
    (review check_0fff5969e256_20 e = absent check_0fff5969e256_20.mode ↔ eligible check_0fff5969e256_20 e ∧
      e.confirms check_0fff5969e256_20.conduct = .no ∧ e.refutes check_0fff5969e256_20.conduct = .yes) ∧
    (review check_0fff5969e256_20 e = .conflict ↔ eligible check_0fff5969e256_20 e ∧
      e.confirms check_0fff5969e256_20.conduct = .yes ∧ e.refutes check_0fff5969e256_20.conduct = .yes) :=
  outcomes check_0fff5969e256_20 e
example : tests check_0fff5969e256_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第二十一条（节选）　勘察、设计单位应当根据工程建设强制性标准，按照建设用地和规划许可证以及建设工程勘察、设计深度要求等进行勘察、设计，并对其勘察、设计的质量负责。
应为事项正反记录核对
-/
def check_0fff5969e256_21 : Rule :=
  ⟨"勘察、设计单位", .duty, "根据工程建设强制性标准，按照建设用地和规划许可证以及建设工程勘察、设计深度要求等进行勘察、设计，并对其勘察、设计的质量负责"⟩
theorem rule_0fff5969e256_21 (e : Evidence) :
    (review check_0fff5969e256_21 e = present check_0fff5969e256_21.mode ↔ eligible check_0fff5969e256_21 e ∧
      e.confirms check_0fff5969e256_21.conduct = .yes ∧ e.refutes check_0fff5969e256_21.conduct = .no) ∧
    (review check_0fff5969e256_21 e = absent check_0fff5969e256_21.mode ↔ eligible check_0fff5969e256_21 e ∧
      e.confirms check_0fff5969e256_21.conduct = .no ∧ e.refutes check_0fff5969e256_21.conduct = .yes) ∧
    (review check_0fff5969e256_21 e = .conflict ↔ eligible check_0fff5969e256_21 e ∧
      e.confirms check_0fff5969e256_21.conduct = .yes ∧ e.refutes check_0fff5969e256_21.conduct = .yes) :=
  outcomes check_0fff5969e256_21 e
example : tests check_0fff5969e256_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第五十一条（节选）　工程项目经理是建设项目施工质量的直接责任人，应当根据企业法定代表人的授权，对施工项目实施全过程管理。
应为事项正反记录核对
-/
def check_0fff5969e256_51 : Rule :=
  ⟨"工程项目经理是建设项目施工质量的直接责任人，", .duty, "根据企业法定代表人的授权，对施工项目实施全过程管理"⟩
theorem rule_0fff5969e256_51 (e : Evidence) :
    (review check_0fff5969e256_51 e = present check_0fff5969e256_51.mode ↔ eligible check_0fff5969e256_51 e ∧
      e.confirms check_0fff5969e256_51.conduct = .yes ∧ e.refutes check_0fff5969e256_51.conduct = .no) ∧
    (review check_0fff5969e256_51 e = absent check_0fff5969e256_51.mode ↔ eligible check_0fff5969e256_51 e ∧
      e.confirms check_0fff5969e256_51.conduct = .no ∧ e.refutes check_0fff5969e256_51.conduct = .yes) ∧
    (review check_0fff5969e256_51 e = .conflict ↔ eligible check_0fff5969e256_51 e ∧
      e.confirms check_0fff5969e256_51.conduct = .yes ∧ e.refutes check_0fff5969e256_51.conduct = .yes) :=
  outcomes check_0fff5969e256_51 e
example : tests check_0fff5969e256_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第六十七条（节选）　对被鉴定为结构可靠性不能满足安全使用标准的建设工程，有关部门应当分别不同情况作出观察使用、处理使用、停止使用、整体拆除的处理决定。
应为事项正反记录核对
-/
def check_0fff5969e256_67 : Rule :=
  ⟨"对被鉴定为结构可靠性不能满足安全使用标准的建设工程，有关部门", .duty, "分别不同情况作出观察使用、处理使用、停止使用、整体拆除的处理决定"⟩
theorem rule_0fff5969e256_67 (e : Evidence) :
    (review check_0fff5969e256_67 e = present check_0fff5969e256_67.mode ↔ eligible check_0fff5969e256_67 e ∧
      e.confirms check_0fff5969e256_67.conduct = .yes ∧ e.refutes check_0fff5969e256_67.conduct = .no) ∧
    (review check_0fff5969e256_67 e = absent check_0fff5969e256_67.mode ↔ eligible check_0fff5969e256_67 e ∧
      e.confirms check_0fff5969e256_67.conduct = .no ∧ e.refutes check_0fff5969e256_67.conduct = .yes) ∧
    (review check_0fff5969e256_67 e = .conflict ↔ eligible check_0fff5969e256_67 e ∧
      e.confirms check_0fff5969e256_67.conduct = .yes ∧ e.refutes check_0fff5969e256_67.conduct = .yes) :=
  outcomes check_0fff5969e256_67 e
example : tests check_0fff5969e256_67 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第四十一条（节选）　休闲船舶靠泊、上下客的码头或者浮动设施应当经交通运输部门验收合格。
应为事项正反记录核对
-/
def check_160e86615b3c_41 : Rule :=
  ⟨"休闲船舶靠泊、上下客的码头或者浮动设施", .duty, "经交通运输部门验收合格"⟩
theorem rule_160e86615b3c_41 (e : Evidence) :
    (review check_160e86615b3c_41 e = present check_160e86615b3c_41.mode ↔ eligible check_160e86615b3c_41 e ∧
      e.confirms check_160e86615b3c_41.conduct = .yes ∧ e.refutes check_160e86615b3c_41.conduct = .no) ∧
    (review check_160e86615b3c_41 e = absent check_160e86615b3c_41.mode ↔ eligible check_160e86615b3c_41 e ∧
      e.confirms check_160e86615b3c_41.conduct = .no ∧ e.refutes check_160e86615b3c_41.conduct = .yes) ∧
    (review check_160e86615b3c_41 e = .conflict ↔ eligible check_160e86615b3c_41 e ∧
      e.confirms check_160e86615b3c_41.conduct = .yes ∧ e.refutes check_160e86615b3c_41.conduct = .yes) :=
  outcomes check_160e86615b3c_41 e
example : tests check_160e86615b3c_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第十四条（节选）　宝安区、光明区人民政府及其有关部门应当加强与东莞市相关镇人民政府的沟通，定期组织开展跨界河段联合巡河，对巡河发现的问题协同组织整改。
应为事项正反记录核对
-/
def check_2a2904070819_14 : Rule :=
  ⟨"宝安区、光明区人民政府及其有关部门", .duty, "加强与东莞市相关镇人民政府的沟通，定期组织开展跨界河段联合巡河，对巡河发现的问题协同组织整改"⟩
theorem rule_2a2904070819_14 (e : Evidence) :
    (review check_2a2904070819_14 e = present check_2a2904070819_14.mode ↔ eligible check_2a2904070819_14 e ∧
      e.confirms check_2a2904070819_14.conduct = .yes ∧ e.refutes check_2a2904070819_14.conduct = .no) ∧
    (review check_2a2904070819_14 e = absent check_2a2904070819_14.mode ↔ eligible check_2a2904070819_14 e ∧
      e.confirms check_2a2904070819_14.conduct = .no ∧ e.refutes check_2a2904070819_14.conduct = .yes) ∧
    (review check_2a2904070819_14 e = .conflict ↔ eligible check_2a2904070819_14 e ∧
      e.confirms check_2a2904070819_14.conduct = .yes ∧ e.refutes check_2a2904070819_14.conduct = .yes) :=
  outcomes check_2a2904070819_14 e
example : tests check_2a2904070819_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第十六条（节选）　市人民政府有关部门、宝安区和光明区人民政府及其有关部门应当会同东莞市人民政府有关部门、相关镇人民政府共同提升滨水空间服务功能与智慧化水平，合理布局流域周边产业，推动流域产业绿色升级与创新发展。
应为事项正反记录核对
-/
def check_2a2904070819_16 : Rule :=
  ⟨"市人民政府有关部门、宝安区和光明区人民政府及其有关部门", .duty, "会同东莞市人民政府有关部门、相关镇人民政府共同提升滨水空间服务功能与智慧化水平，合理布局流域周边产业，推动流域产业绿色升级与创新发展"⟩
theorem rule_2a2904070819_16 (e : Evidence) :
    (review check_2a2904070819_16 e = present check_2a2904070819_16.mode ↔ eligible check_2a2904070819_16 e ∧
      e.confirms check_2a2904070819_16.conduct = .yes ∧ e.refutes check_2a2904070819_16.conduct = .no) ∧
    (review check_2a2904070819_16 e = absent check_2a2904070819_16.mode ↔ eligible check_2a2904070819_16 e ∧
      e.confirms check_2a2904070819_16.conduct = .no ∧ e.refutes check_2a2904070819_16.conduct = .yes) ∧
    (review check_2a2904070819_16 e = .conflict ↔ eligible check_2a2904070819_16 e ∧
      e.confirms check_2a2904070819_16.conduct = .yes ∧ e.refutes check_2a2904070819_16.conduct = .yes) :=
  outcomes check_2a2904070819_16 e
example : tests check_2a2904070819_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第三十一条（节选）　本条例规定由市政府制定具体办法的，市政府应当自本条例施行之日起十八个月内制定。
应为事项正反记录核对
-/
def check_cff8faa8eba1_31 : Rule :=
  ⟨"本条例规定由市政府制定具体办法的，市政府", .duty, "自本条例施行之日起十八个月内制定"⟩
theorem rule_cff8faa8eba1_31 (e : Evidence) :
    (review check_cff8faa8eba1_31 e = present check_cff8faa8eba1_31.mode ↔ eligible check_cff8faa8eba1_31 e ∧
      e.confirms check_cff8faa8eba1_31.conduct = .yes ∧ e.refutes check_cff8faa8eba1_31.conduct = .no) ∧
    (review check_cff8faa8eba1_31 e = absent check_cff8faa8eba1_31.mode ↔ eligible check_cff8faa8eba1_31 e ∧
      e.confirms check_cff8faa8eba1_31.conduct = .no ∧ e.refutes check_cff8faa8eba1_31.conduct = .yes) ∧
    (review check_cff8faa8eba1_31 e = .conflict ↔ eligible check_cff8faa8eba1_31 e ∧
      e.confirms check_cff8faa8eba1_31.conduct = .yes ∧ e.refutes check_cff8faa8eba1_31.conduct = .yes) :=
  outcomes check_cff8faa8eba1_31 e
example : tests check_cff8faa8eba1_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
