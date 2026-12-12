import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第五十四条（节选）　市、县（区）人民政府建立举报投诉制度，及时受理市民举报投诉，对妨害低碳发展的行为由有关部门依法查处。
依法办理主体核对
-/
def check_ee196aaff2f9_54 : Rule := ⟨"市、县（区）人民政府建立举报投诉制度，及时受理市民举报投诉，对妨害低碳发展的行为", "有关部门", .assigned, "查处"⟩
theorem rule_ee196aaff2f9_54 (e : Evidence) :
    review check_ee196aaff2f9_54 e = .confirmed ↔ verified check_ee196aaff2f9_54 e :=
  verified_iff check_ee196aaff2f9_54 e
example : tests check_ee196aaff2f9_54 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第十五条（节选）　违反本规定，侵占中小学校用地的，由市自然资源主管部门依法责令退还，限期拆除或者没收在侵占的土地上兴建的建筑物、构筑物和其他设施，并按照国家有关法规规定的最高罚款幅度对侵占土地的行为处以罚款。
依法办理主体核对
-/
def check_df496f307854_15 : Rule := ⟨"违反本规定，侵占中小学校用地的，", "市自然资源主管部门", .assigned, "责令退还，限期拆除或者没收在侵占的土地上兴建的建筑物、构筑物和其他设施，并按照国家有关法规规定的最高罚款幅度对侵占土地的行为处以罚款"⟩
theorem rule_df496f307854_15 (e : Evidence) :
    review check_df496f307854_15 e = .confirmed ↔ verified check_df496f307854_15 e :=
  verified_iff check_df496f307854_15 e
example : tests check_df496f307854_15 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第十八条（节选）　违反本规定，造成中小学校损失的，责任人应当依法承担赔偿责任。
依法履行事项核对
-/
def check_df496f307854_18 : Rule := ⟨"违反本规定，造成中小学校损失的，", "责任人", .duty, "承担赔偿责任"⟩
theorem rule_df496f307854_18 (e : Evidence) :
    review check_df496f307854_18 e = .confirmed ↔ verified check_df496f307854_18 e :=
  verified_iff check_df496f307854_18 e
example : tests check_df496f307854_18 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第四十一条（节选）　政府全额投资建设的地下综合管廊，由政府依法确定的运营单位负责运营维护；
依法办理主体核对
-/
def check_34d68d0bc6cb_41 : Rule := ⟨"政府全额投资建设的地下综合管廊，", "政府", .assigned, "确定的运营单位负责运营维护"⟩
theorem rule_34d68d0bc6cb_41 (e : Evidence) :
    review check_34d68d0bc6cb_41 e = .confirmed ↔ verified check_34d68d0bc6cb_41 e :=
  verified_iff check_34d68d0bc6cb_41 e
example : tests check_34d68d0bc6cb_41 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第十二条（节选）　实行自行管理的，房屋共有部分的日常管理责任由房屋使用安全责任人依法共同承担。
依法办理主体核对
-/
def check_b95c3b1f5bf4_12 : Rule := ⟨"实行自行管理的，房屋共有部分的日常管理责任", "房屋使用安全责任人", .assigned, "共同承担"⟩
theorem rule_b95c3b1f5bf4_12 (e : Evidence) :
    review check_b95c3b1f5bf4_12 e = .confirmed ↔ verified check_b95c3b1f5bf4_12 e :=
  verified_iff check_b95c3b1f5bf4_12 e
example : tests check_b95c3b1f5bf4_12 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
