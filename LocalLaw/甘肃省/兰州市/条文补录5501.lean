import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第四十二条（节选）　学生相互之间的行为导致发生事故且学生对事故负有责任的，由其监护人依法承担相应的赔偿责任。
依法办理主体核对
-/
def check_96a78d067c72_42 : Rule := ⟨"学生相互之间的行为导致发生事故且学生对事故负有责任的，", "其监护人", .assigned, "承担相应的赔偿责任"⟩
theorem rule_96a78d067c72_42 (e : Evidence) :
    review check_96a78d067c72_42 e = .confirmed ↔ verified check_96a78d067c72_42 e :=
  verified_iff check_96a78d067c72_42 e
example : tests check_96a78d067c72_42 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第十五条（节选）　单位和个人在义务植树工作中成绩显著，或者制止、检举揭发损坏树木、花草行为有功的，由市、县（区）绿化委员会依法给予表彰奖励。
依法办理主体核对
-/
def check_dfee331216e8_15 : Rule := ⟨"单位和个人在义务植树工作中成绩显著，或者制止、检举揭发损坏树木、花草行为有功的，", "市、县（区）绿化委员会", .assigned, "给予表彰奖励"⟩
theorem rule_dfee331216e8_15 (e : Evidence) :
    review check_dfee331216e8_15 e = .confirmed ↔ verified check_dfee331216e8_15 e :=
  verified_iff check_dfee331216e8_15 e
example : tests check_dfee331216e8_15 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第七十一条（节选）　执法机关责令违法建设当事人限期拆除或者回填，违法建设当事人逾期不拆除或者回填的，执法机关应当依法催告当事人履行义务。
依法履行事项核对
-/
def check_63e4f5ba690c_71 : Rule := ⟨"执法机关责令违法建设当事人限期拆除或者回填，违法建设当事人逾期不拆除或者回填的，", "执法机关", .duty, "催告当事人履行义务"⟩
theorem rule_63e4f5ba690c_71 (e : Evidence) :
    review check_63e4f5ba690c_71 e = .confirmed ↔ verified check_63e4f5ba690c_71 e :=
  verified_iff check_63e4f5ba690c_71 e
example : tests check_63e4f5ba690c_71 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第二十八条（节选）　经营者拒不进行无害化处理或销毁的，由市、县（区）农业行政主管部门依法代履行，所需费用由经营者承担。
依法办理主体核对
-/
def check_903d833d992e_28 : Rule := ⟨"经营者拒不进行无害化处理或销毁的，", "市、县（区）农业行政主管部门", .assigned, "代履行，所需费用由经营者承担"⟩
theorem rule_903d833d992e_28 (e : Evidence) :
    review check_903d833d992e_28 e = .confirmed ↔ verified check_903d833d992e_28 e :=
  verified_iff check_903d833d992e_28 e
example : tests check_903d833d992e_28 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第三十三条（节选）　高新区应做好环境污染防治和生态环境建设工作，进入高新区的企业应当依法进行环境影响评估。
依法履行事项核对
-/
def check_946244cafcce_33 : Rule := ⟨"高新区应做好环境污染防治和生态环境建设工作，", "进入高新区的企业", .duty, "进行环境影响评估"⟩
theorem rule_946244cafcce_33 (e : Evidence) :
    review check_946244cafcce_33 e = .confirmed ↔ verified check_946244cafcce_33 e :=
  verified_iff check_946244cafcce_33 e
example : tests check_946244cafcce_33 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
