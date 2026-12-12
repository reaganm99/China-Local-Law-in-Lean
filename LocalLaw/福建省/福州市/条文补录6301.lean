import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第四条（节选）　具有一定规模、科技含量较高的现代农业项目，可以按有关规定减征企业所得税。
可选办理依据核对
-/
def check_5c8eb3e0c3f6_4 : Rule :=
  ⟨"具有一定规模、科技含量较高的现代农业项目，可以", true, "按有关规定", "减征企业所得税", .rules, false⟩
theorem rule_5c8eb3e0c3f6_4 (e : Evidence) :
    review check_5c8eb3e0c3f6_4 e = .met ↔ observed check_5c8eb3e0c3f6_4 e :=
  met_iff check_5c8eb3e0c3f6_4 e
example : tests check_5c8eb3e0c3f6_4 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第十一条（节选）　台湾同胞投资者及投资企业聘用的台湾员工的子女可以按规定在福州市属各级各类学校就学，
可选办理依据核对
-/
def check_5c8eb3e0c3f6_11 : Rule :=
  ⟨"台湾同胞投资者及投资企业聘用的台湾员工的子女可以", true, "按规定", "在福州市属各级各类学校就学", .rules, false⟩
theorem rule_5c8eb3e0c3f6_11 (e : Evidence) :
    review check_5c8eb3e0c3f6_11 e = .met ↔ observed check_5c8eb3e0c3f6_11 e :=
  met_iff check_5c8eb3e0c3f6_11 e
example : tests check_5c8eb3e0c3f6_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第十四条（节选）　在城市内河管理范围内，新设、改设或者扩大排污口，应当按照规定报生态环境行政主管部门同意。
明示办理依据核对
-/
def check_4b6be2c98b9b_14 : Rule :=
  ⟨"在城市内河管理范围内，新设、改设或者扩大排污口，应当", false, "按照规定", "报生态环境行政主管部门同意", .rules, false⟩
theorem rule_4b6be2c98b9b_14 (e : Evidence) :
    review check_4b6be2c98b9b_14 e = .met ↔ observed check_4b6be2c98b9b_14 e :=
  met_iff check_4b6be2c98b9b_14 e
example : tests check_4b6be2c98b9b_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第三十五条（节选）　船舶、海上设施沉没并危及海上交通安全的，其所有人、经营人或者管理人应当按照规定设置警示标志，
明示办理依据核对
-/
def check_229fb5a4feb6_35 : Rule :=
  ⟨"船舶、海上设施沉没并危及海上交通安全的，其所有人、经营人或者管理人应当", false, "按照规定", "设置警示标志", .rules, false⟩
theorem rule_229fb5a4feb6_35 (e : Evidence) :
    review check_229fb5a4feb6_35 e = .met ↔ observed check_229fb5a4feb6_35 e :=
  met_iff check_229fb5a4feb6_35 e
example : tests check_229fb5a4feb6_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第十四条（节选）　符合自营进出口条件的生产性私营企业，可以按规定向外经贸主管部门申请自营进出口权，
可选办理依据核对
-/
def check_25865606be1a_14 : Rule :=
  ⟨"符合自营进出口条件的生产性私营企业，可以", true, "按规定", "向外经贸主管部门申请自营进出口权", .rules, false⟩
theorem rule_25865606be1a_14 (e : Evidence) :
    review check_25865606be1a_14 e = .met ↔ observed check_25865606be1a_14 e :=
  met_iff check_25865606be1a_14 e
example : tests check_25865606be1a_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第三十六条（节选）　华侨、港澳台同胞在开发区内投资兴办企业或公益事业，其亲属的户口可以按规定迁入开发区。
可选办理依据核对
-/
def check_30687452a989_36 : Rule :=
  ⟨"华侨、港澳台同胞在开发区内投资兴办企业或公益事业，其亲属的户口可以", true, "按规定", "迁入开发区", .rules, false⟩
theorem rule_30687452a989_36 (e : Evidence) :
    review check_30687452a989_36 e = .met ↔ observed check_30687452a989_36 e :=
  met_iff check_30687452a989_36 e
example : tests check_30687452a989_36 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
