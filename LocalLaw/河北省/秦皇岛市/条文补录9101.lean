import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第四十八条（节选）　市、县（区）人民政府和有关机构应当加强与国际体育组织、知名跨国公司合作，积极承办国际体育赛事，办好秦皇岛马拉松、北戴河轮滑节、中式台球国际大师赛、世界徒步大会、秦皇岛帆船赛、京津冀赛车节等品牌体育赛事。
义务履行逐份记录核对
-/
def check_c2c9a1e27bee_48 : Rule :=
  ⟨"市、县（区）人民政府和有关机构", .duty, "加强与国际体育组织、知名跨国公司合作，积极承办国际体育赛事，办好秦皇岛马拉松、北戴河轮滑节、中式台球国际大师赛、世界徒步大会、秦皇岛帆船赛、京津冀赛车节等品牌体育赛事"⟩
theorem rule_c2c9a1e27bee_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_c2c9a1e27bee_48 s allSeen xs = positive check_c2c9a1e27bee_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c2c9a1e27bee_48 x) ∧
    (review check_c2c9a1e27bee_48 s allSeen xs = negative check_c2c9a1e27bee_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c2c9a1e27bee_48 xs = .no) :=
  ⟨positive_iff check_c2c9a1e27bee_48 s allSeen xs, negative_iff check_c2c9a1e27bee_48 s allSeen xs⟩
example : tests check_c2c9a1e27bee_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第十三条（节选）　旅游主管部门应当指导、推动旅游行业协会制定本市团队旅游线路等旅游产品诚信指导价，定期向社会公布，加强行业自律并供旅游者参考。
义务履行逐份记录核对
-/
def check_c815a808ddc9_13 : Rule :=
  ⟨"旅游主管部门", .duty, "指导、推动旅游行业协会制定本市团队旅游线路等旅游产品诚信指导价，定期向社会公布，加强行业自律并供旅游者参考"⟩
theorem rule_c815a808ddc9_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_c815a808ddc9_13 s allSeen xs = positive check_c815a808ddc9_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c815a808ddc9_13 x) ∧
    (review check_c815a808ddc9_13 s allSeen xs = negative check_c815a808ddc9_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c815a808ddc9_13 xs = .no) :=
  ⟨positive_iff check_c815a808ddc9_13 s allSeen xs, negative_iff check_c815a808ddc9_13 s allSeen xs⟩
example : tests check_c815a808ddc9_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第四十一条（节选）　市人民政府可以依据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_89e5066661fc_41 : Rule :=
  ⟨"市人民政府", .permission, "依据本条例制定实施细则"⟩
theorem rule_89e5066661fc_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_89e5066661fc_41 s allSeen xs = positive check_89e5066661fc_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_89e5066661fc_41 x) ∧
    (review check_89e5066661fc_41 s allSeen xs = negative check_89e5066661fc_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_89e5066661fc_41 xs = .no) :=
  ⟨positive_iff check_89e5066661fc_41 s allSeen xs, negative_iff check_89e5066661fc_41 s allSeen xs⟩
example : tests check_89e5066661fc_41 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
