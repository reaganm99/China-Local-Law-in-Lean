import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第二十一条（节选）　县乡公路由县级林业行政主管部门编制绿化、美化规划，报县（市、区）人民政府批准后组织实施。
报批后单项程序核对
-/
def check_488d2070ba75_21 : Rule := ⟨"县乡公路由县级林业行政主管部门编制绿化、美化规划，", "报", "县（市、区）人民政府", .approval, .organize, none⟩
theorem rule_488d2070ba75_21 (e : Evidence) : review check_488d2070ba75_21 e = .met ↔ inOrder check_488d2070ba75_21 e :=
  ordered_iff check_488d2070ba75_21 e
example : tests check_488d2070ba75_21 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文节选
第五条（节选）　市城乡规划行政主管部门会同市城市绿化行政主管部门依据本市总体规划，共同组织编制城市绿地系统规划，报市人民政府批准后实施，
报批后单项程序核对
-/
def check_5c446d6390f4_5 : Rule := ⟨"市城乡规划行政主管部门会同市城市绿化行政主管部门依据本市总体规划，共同组织编制城市绿地系统规划，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_5c446d6390f4_5 (e : Evidence) : review check_5c446d6390f4_5 e = .met ↔ inOrder check_5c446d6390f4_5 e :=
  ordered_iff check_5c446d6390f4_5 e
example : tests check_5c446d6390f4_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第四十三条（节选）　采用政府投资建设运营的城市轨道交通线路，需要实行运营补贴的，补贴方案由城市轨道交通经营单位提出，经市交通运输主管部门会同市发展和改革、财政、审计、国资监管等部门审核，报市人民政府批准后执行。
报批后单项程序核对
-/
def check_cbeff2c52096_43 : Rule := ⟨"采用政府投资建设运营的城市轨道交通线路，需要实行运营补贴的，补贴方案由城市轨道交通经营单位提出，经市交通运输主管部门会同市发展和改革、财政、审计、国资监管等部门审核，", "报", "市人民政府", .approval, .execute, none⟩
theorem rule_cbeff2c52096_43 (e : Evidence) : review check_cbeff2c52096_43 e = .met ↔ inOrder check_cbeff2c52096_43 e :=
  ordered_iff check_cbeff2c52096_43 e
example : tests check_cbeff2c52096_43 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第十五条（节选）　建立市、县级湿地自然公园的，由申报单位组织编制湿地自然公园总体规划，经林业主管部门或者其他湿地保护管理部门提出审查意见，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_feaebb307d06_15 : Rule := ⟨"建立市、县级湿地自然公园的，由申报单位组织编制湿地自然公园总体规划，经林业主管部门或者其他湿地保护管理部门提出审查意见，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_feaebb307d06_15 (e : Evidence) : review check_feaebb307d06_15 e = .met ↔ inOrder check_feaebb307d06_15 e :=
  ordered_iff check_feaebb307d06_15 e
example : tests check_feaebb307d06_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第九条（节选）　市、县（市）水行政主管部门会同有关部门根据经济社会发展总体规划和水中长期供求规划，编制本行政区域的节约用水规划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_e0e9044255aa_9 : Rule := ⟨"市、县（市）水行政主管部门会同有关部门根据经济社会发展总体规划和水中长期供求规划，编制本行政区域的节约用水规划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_e0e9044255aa_9 (e : Evidence) : review check_e0e9044255aa_9 e = .met ↔ inOrder check_e0e9044255aa_9 e :=
  ordered_iff check_e0e9044255aa_9 e
example : tests check_e0e9044255aa_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
