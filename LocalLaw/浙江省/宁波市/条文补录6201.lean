import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第二十五条（节选）　开发区内的外商投资企业生产经营所需的水、电、运输条件和通讯设备，应当优先提供。
履行方式限定核对
-/
def check_aaf19dfc6b17_25 : Rule :=
  ⟨"开发区内的外商投资企业生产经营所需的水、电、运输条件和通讯设备，应当", "提供", .priority, none⟩
theorem rule_aaf19dfc6b17_25 (e : Evidence) :
    review check_aaf19dfc6b17_25 e = .met ↔ fulfilled check_aaf19dfc6b17_25 e :=
  met_iff check_aaf19dfc6b17_25 e
example : tests check_aaf19dfc6b17_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第二十八条（节选）　有关行政部门、司法机关对侵害台湾同胞投资者人身、财产合法权益的案件应当及时受理，
履行时间限定核对
-/
def check_3009c9eba3c9_28 : Rule :=
  ⟨"有关行政部门、司法机关对侵害台湾同胞投资者人身、财产合法权益的案件应当", "受理", .timely, none⟩
theorem rule_3009c9eba3c9_28 (e : Evidence) :
    review check_3009c9eba3c9_28 e = .met ↔ fulfilled check_3009c9eba3c9_28 e :=
  met_iff check_3009c9eba3c9_28 e
example : tests check_3009c9eba3c9_28 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第六十四条（节选）　综合行政执法部门行使有关职权时，需要自然资源和规划主管部门提供国土空间规划管理信息的，自然资源和规划主管部门应当及时提供。
履行时间限定核对
-/
def check_b3a1bd18e58b_64 : Rule :=
  ⟨"综合行政执法部门行使有关职权时，需要自然资源和规划主管部门提供国土空间规划管理信息的，自然资源和规划主管部门应当", "提供", .timely, none⟩
theorem rule_b3a1bd18e58b_64 (e : Evidence) :
    review check_b3a1bd18e58b_64 e = .met ↔ fulfilled check_b3a1bd18e58b_64 e :=
  met_iff check_b3a1bd18e58b_64 e
example : tests check_b3a1bd18e58b_64 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第二十三条（节选）　国家机关、国有企事业单位发生变更、撤销时，其收藏的文物应当及时移交。
履行时间限定核对
-/
def check_0620c51a80d2_23 : Rule :=
  ⟨"国家机关、国有企事业单位发生变更、撤销时，其收藏的文物应当", "移交", .timely, none⟩
theorem rule_0620c51a80d2_23 (e : Evidence) :
    review check_0620c51a80d2_23 e = .met ↔ fulfilled check_0620c51a80d2_23 e :=
  met_iff check_0620c51a80d2_23 e
example : tests check_0620c51a80d2_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
