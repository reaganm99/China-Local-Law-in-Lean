import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第十九条（节选）　县城乡规划主管部门应当组织编制县人民政府所在地镇的重要地块的修建性详细规划；
组织活动
-/
def check_f83da281729f_19 : Rule := ⟨"县城乡规划主管部门", .organize, "编制县人民政府所在地镇的重要地块的修建性详细规划"⟩
theorem rule_f83da281729f_19 (e : Evidence) :
    review check_f83da281729f_19 e = .missing ↔ gap check_f83da281729f_19 e :=
  gap_iff check_f83da281729f_19 e
example : tests check_f83da281729f_19 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《鹤岗市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
原文节选
第五条（节选）　市、县（区）、乡（镇）人民政府应当加强文明祭祀宣传教育，
加强工作
-/
def check_c876273e193c_5 : Rule := ⟨"市、县（区）、乡（镇）人民政府", .strengthen, "文明祭祀宣传教育"⟩
theorem rule_c876273e193c_5 (e : Evidence) :
    review check_c876273e193c_5 e = .missing ↔ gap check_c876273e193c_5 e :=
  gap_iff check_c876273e193c_5 e
example : tests check_c876273e193c_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第四条（节选）　市、县（区）人民政府应当加强对本行政区域内河道管理工作的统一领导，
加强工作
-/
def check_b1c99735ff53_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域内河道管理工作的统一领导"⟩
theorem rule_b1c99735ff53_4 (e : Evidence) :
    review check_b1c99735ff53_4 e = .missing ↔ gap check_b1c99735ff53_4 e :=
  gap_iff check_b1c99735ff53_4 e
example : tests check_b1c99735ff53_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第十五条（节选）　市、县（区）人民政府应当组织开展水污染防治，
组织开展活动
-/
def check_b1c99735ff53_15 : Rule := ⟨"市、县（区）人民政府", .organizeConduct, "水污染防治"⟩
theorem rule_b1c99735ff53_15 (e : Evidence) :
    review check_b1c99735ff53_15 e = .missing ↔ gap check_b1c99735ff53_15 e :=
  gap_iff check_b1c99735ff53_15 e
example : tests check_b1c99735ff53_15 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文节选
第十六条（节选）　供水单位应当加强饮用水水源取水口的监测和管理，
加强工作
-/
def check_3fd96715f185_16 : Rule := ⟨"供水单位", .strengthen, "饮用水水源取水口的监测和管理"⟩
theorem rule_3fd96715f185_16 (e : Evidence) :
    review check_3fd96715f185_16 e = .missing ↔ gap check_3fd96715f185_16 e :=
  gap_iff check_3fd96715f185_16 e
example : tests check_3fd96715f185_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
