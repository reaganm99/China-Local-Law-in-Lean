import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第二十一条（节选）　对乘车秩序混乱的线路和车次，交通行政主管部门和经营者应当及时治理。
履行时间限定核对
-/
def check_84ff438e164a_21 : Rule :=
  ⟨"对乘车秩序混乱的线路和车次，交通行政主管部门和经营者应当", "治理", .timely, none⟩
theorem rule_84ff438e164a_21 (e : Evidence) :
    review check_84ff438e164a_21 e = .met ↔ fulfilled check_84ff438e164a_21 e :=
  met_iff check_84ff438e164a_21 e
example : tests check_84ff438e164a_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第四十二条（节选）　受理投诉举报实行首问负责制，有关部门接到投诉举报后应当及时处理，
履行时间限定核对
-/
def check_6b7c0005acd7_42 : Rule :=
  ⟨"受理投诉举报实行首问负责制，有关部门接到投诉举报后应当", "处理", .timely, none⟩
theorem rule_6b7c0005acd7_42 (e : Evidence) :
    review check_6b7c0005acd7_42 e = .met ↔ fulfilled check_6b7c0005acd7_42 e :=
  met_iff check_6b7c0005acd7_42 e
example : tests check_6b7c0005acd7_42 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第三十八条（节选）　在交通流量较大、地下管线密集的城市道路、轨道交通、地下综合体等地段，城市高强度开发区、重要公共空间、主要道路交叉口、道路与铁路或者河流的交叉处，以及道路宽度难以单独敷设多种管线的路段，应当优先建设地下综合管廊。
履行方式限定核对
-/
def check_c7fd25d443ef_38 : Rule :=
  ⟨"在交通流量较大、地下管线密集的城市道路、轨道交通、地下综合体等地段，城市高强度开发区、重要公共空间、主要道路交叉口、道路与铁路或者河流的交叉处，以及道路宽度难以单独敷设多种管线的路段，应当", "建设地下综合管廊", .priority, none⟩
theorem rule_c7fd25d443ef_38 (e : Evidence) :
    review check_c7fd25d443ef_38 e = .met ↔ fulfilled check_c7fd25d443ef_38 e :=
  met_iff check_c7fd25d443ef_38 e
example : tests check_c7fd25d443ef_38 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第十三条（节选）　在绿化街道、整修行道树时遗留的枝叶和渣土，管理单位、个人或者作业者应当及时清除，
履行时间限定核对
-/
def check_a8d377d02356_13 : Rule :=
  ⟨"在绿化街道、整修行道树时遗留的枝叶和渣土，管理单位、个人或者作业者应当", "清除", .timely, none⟩
theorem rule_a8d377d02356_13 (e : Evidence) :
    review check_a8d377d02356_13 e = .met ↔ fulfilled check_a8d377d02356_13 e :=
  met_iff check_a8d377d02356_13 e
example : tests check_a8d377d02356_13 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第二十八条（节选）　开标过程应当如实记录。
履行方式限定核对
-/
def check_c4f65ec0abb4_28 : Rule :=
  ⟨"开标过程应当", "记录", .truthful, none⟩
theorem rule_c4f65ec0abb4_28 (e : Evidence) :
    review check_c4f65ec0abb4_28 e = .met ↔ fulfilled check_c4f65ec0abb4_28 e :=
  met_iff check_c4f65ec0abb4_28 e
example : tests check_c4f65ec0abb4_28 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第二十五条（节选）　实施既有民用建筑节能改造，应当优先采用遮阳、改善通风等低成本改造措施。
履行方式限定核对
-/
def check_9dc7230bb69a_25 : Rule :=
  ⟨"实施既有民用建筑节能改造，应当", "采用遮阳、改善通风等低成本改造措施", .priority, none⟩
theorem rule_9dc7230bb69a_25 (e : Evidence) :
    review check_9dc7230bb69a_25 e = .met ↔ fulfilled check_9dc7230bb69a_25 e :=
  met_iff check_9dc7230bb69a_25 e
example : tests check_9dc7230bb69a_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第十一条（节选）　物业交付后，车位、车库尚未出售、附赠或者出租的，建设单位应当公开数量和位置，
履行方式限定核对
-/
def check_a19fcb1ab656_11 : Rule :=
  ⟨"物业交付后，车位、车库尚未出售、附赠或者出租的，建设单位应当", "数量和位置", .publicly, none⟩
theorem rule_a19fcb1ab656_11 (e : Evidence) :
    review check_a19fcb1ab656_11 e = .met ↔ fulfilled check_a19fcb1ab656_11 e :=
  met_iff check_a19fcb1ab656_11 e
example : tests check_a19fcb1ab656_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第三十二条（节选）　电梯维护保养单位发现电梯存在事故隐患，应当及时提出处理建议，
履行时间限定核对
-/
def check_67190466cbb5_32 : Rule :=
  ⟨"电梯维护保养单位发现电梯存在事故隐患，应当", "提出处理建议", .timely, none⟩
theorem rule_67190466cbb5_32 (e : Evidence) :
    review check_67190466cbb5_32 e = .met ↔ fulfilled check_67190466cbb5_32 e :=
  met_iff check_67190466cbb5_32 e
example : tests check_67190466cbb5_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
