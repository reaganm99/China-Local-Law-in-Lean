import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第二十九条（节选）　直接从江河、湖泊（含塌陷区，下同）、地下取用水资源（包括地热水、矿泉水）的单位和个人，应当依法申请领取取水许可证，并依法办理相关手续。
义务中的两项关联记录
-/
def check_d947b7882b46_29 : Rule :=
  ⟨"直接从江河、湖泊（含塌陷区，下同）、地下取用水资源（包括地热水、矿泉水）的单位和个人，应当依法申请领取取水许可证，并依法办理相关手续。", .duty, "依法申请领取取水许可证", "依法办理相关手续"⟩
theorem rule_d947b7882b46_29 (e : Evidence)
    (hs : e.scope check_d947b7882b46_29.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_d947b7882b46_29 e = .both ↔
      e.recorded check_d947b7882b46_29.first = .yes ∧ e.recorded check_d947b7882b46_29.second = .yes :=
  complete_iff check_d947b7882b46_29 e hs hm
example : tests check_d947b7882b46_29 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
