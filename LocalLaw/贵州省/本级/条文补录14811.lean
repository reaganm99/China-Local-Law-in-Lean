import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第五十六条（节选）　公路经营者、公路使用者和其他有关单位及个人，应当接受公路监督检查人员依法实施的监督检查，并为其提供方便。
义务中的两项关联记录
-/
def check_fe13ece2359a_56 : Rule :=
  ⟨"公路经营者、公路使用者和其他有关单位及个人，应当接受公路监督检查人员依法实施的监督检查，并为其提供方便。", .duty, "接受公路监督检查人员依法实施的监督检查", "为其提供方便"⟩
theorem rule_fe13ece2359a_56 (e : Evidence)
    (hs : e.scope check_fe13ece2359a_56.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_fe13ece2359a_56 e = .both ↔
      e.recorded check_fe13ece2359a_56.first = .yes ∧ e.recorded check_fe13ece2359a_56.second = .yes :=
  complete_iff check_fe13ece2359a_56 e hs hm
example : tests check_fe13ece2359a_56 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第二十九条（节选）　采用先建后补方式实施的造林项目使用的林木种苗，应当来源清楚、质量合格，并具有相应的档案材料。
义务中的两项关联记录
-/
def check_bf9b91065aed_29 : Rule :=
  ⟨"采用先建后补方式实施的造林项目使用的林木种苗，应当来源清楚、质量合格，并具有相应的档案材料。", .duty, "来源清楚、质量合格", "具有相应的档案材料"⟩
theorem rule_bf9b91065aed_29 (e : Evidence)
    (hs : e.scope check_bf9b91065aed_29.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_bf9b91065aed_29 e = .both ↔
      e.recorded check_bf9b91065aed_29.first = .yes ∧ e.recorded check_bf9b91065aed_29.second = .yes :=
  complete_iff check_bf9b91065aed_29 e hs hm
example : tests check_bf9b91065aed_29 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
