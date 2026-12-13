import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第八条（节选）　投资额在100万元以上或者建筑面积在1000平方米以上的建筑工程，建设单位应当依法申请领取施工许可证，未取得施工许可证的不得开工建设。
同句分段核对义务与禁止
-/
def check_cb872867fa85_8 : Rule :=
  ⟨⟨"投资额在100万元以上或者建筑面积在1000平方米以上的建筑工程，建设单位", .duty, "依法申请领取施工许可证"⟩, ⟨"未取得施工许可证的", .ban, "开工建设"⟩⟩
theorem rule_cb872867fa85_8 (a b : Evidence) :
    review check_cb872867fa85_8 a b =
      (interpret check_cb872867fa85_8.first.mode .yes, interpret check_cb872867fa85_8.second.mode .yes) ↔
      (a.applies check_cb872867fa85_8.first = .yes ∧ a.occurrence check_cb872867fa85_8.first = .yes) ∧
      (b.applies check_cb872867fa85_8.second = .yes ∧ b.occurrence check_cb872867fa85_8.second = .yes) :=
  review_iff check_cb872867fa85_8 a b
example : tests check_cb872867fa85_8 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
