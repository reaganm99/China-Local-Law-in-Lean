import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《珠海市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd94ce60d3355
原文节选
第十三条（节选）　鼓励和支持本市科研单位、高等院校、企业等与中山市、江门市有关单位开展联合攻关，研究开发固体废物源头减量、综合利用、集中处置等新技术。
两项政策用词核对
-/
def check_03ce6f31901d_13 : Rule :=
  ⟨"", "本市科研单位、高等院校、企业等与中山市、江门市有关单位开展联合攻关，研究开发固体废物源头减量、综合利用、集中处置等新技术", .encourage, (some .support)⟩
theorem rule_03ce6f31901d_13 (e : Evidence) (t : Term) :
    review check_03ce6f31901d_13 e t = .stated ↔
    e.applies check_03ce6f31901d_13 = .yes ∧ e.matchesTopic check_03ce6f31901d_13 = .yes ∧
    (t = check_03ce6f31901d_13.main ∨ check_03ce6f31901d_13.paired = some t) :=
  stated_iff check_03ce6f31901d_13 e t
example : tests check_03ce6f31901d_13 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第七条（节选）　提倡管线建设单位和施工单位采用新技术、新材料和新工艺。
单项政策用词核对
-/
def check_e5f1db6603dc_7 : Rule :=
  ⟨"", "管线建设单位和施工单位采用新技术、新材料和新工艺", .promote, none⟩
theorem rule_e5f1db6603dc_7 (e : Evidence) (t : Term) :
    review check_e5f1db6603dc_7 e t = .stated ↔
    e.applies check_e5f1db6603dc_7 = .yes ∧ e.matchesTopic check_e5f1db6603dc_7 = .yes ∧
    (t = check_e5f1db6603dc_7.main ∨ check_e5f1db6603dc_7.paired = some t) :=
  stated_iff check_e5f1db6603dc_7 e t
example : tests check_e5f1db6603dc_7 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
