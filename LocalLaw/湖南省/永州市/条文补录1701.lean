import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第二十八条（节选）　市、县（区）人民政府应当组织建立历史文化名城、名镇、名村保护信息管理系统和保护名录档案，
组织活动
-/
def check_a45f5beba1f6_28 : Rule := ⟨"市、县（区）人民政府", .organize, "建立历史文化名城、名镇、名村保护信息管理系统和保护名录档案"⟩
theorem rule_a45f5beba1f6_28 (e : Evidence) :
    review check_a45f5beba1f6_28 e = .missing ↔ gap check_a45f5beba1f6_28 e :=
  gap_iff check_a45f5beba1f6_28 e
example : tests check_a45f5beba1f6_28 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第四条（节选）　市、县（区）人民政府应当加强对市容和环境卫生工作的领导，
加强工作
-/
def check_4d364b380e72_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对市容和环境卫生工作的领导"⟩
theorem rule_4d364b380e72_4 (e : Evidence) :
    review check_4d364b380e72_4 e = .missing ↔ gap check_4d364b380e72_4 e :=
  gap_iff check_4d364b380e72_4 e
example : tests check_4d364b380e72_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《永州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190821d70ec401d
原文节选
第四条（节选）　市、县级文物行政主管部门应当加强摩崖石刻传统工艺的保护、传承和发展，
加强工作
-/
def check_3ba2dc92127c_4 : Rule := ⟨"市、县级文物行政主管部门", .strengthen, "摩崖石刻传统工艺的保护、传承和发展"⟩
theorem rule_3ba2dc92127c_4 (e : Evidence) :
    review check_3ba2dc92127c_4 e = .missing ↔ gap check_3ba2dc92127c_4 e :=
  gap_iff check_3ba2dc92127c_4 e
example : tests check_3ba2dc92127c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《永州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190821d70ec401d
原文节选
第五条（节选）　市、县级人民政府应当加强摩崖石刻历史、艺术、科学、社会、文化等价值的研究和传播，
加强工作
-/
def check_3ba2dc92127c_5 : Rule := ⟨"市、县级人民政府", .strengthen, "摩崖石刻历史、艺术、科学、社会、文化等价值的研究和传播"⟩
theorem rule_3ba2dc92127c_5 (e : Evidence) :
    review check_3ba2dc92127c_5 e = .missing ↔ gap check_3ba2dc92127c_5 e :=
  gap_iff check_3ba2dc92127c_5 e
example : tests check_3ba2dc92127c_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
