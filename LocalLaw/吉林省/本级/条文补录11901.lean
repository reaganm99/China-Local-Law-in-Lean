import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第四十九条（节选）　拟报请批准的地方性法规，应当在本级人民代表大会及其常务委员会会议表决前，将法规草案修改稿及其合法性说明送省人民代表大会常务委员会法制工作机构征求意见，并附立法依据对照表等参阅资料。
义务中的两项关联记录
-/
def check_cd18224d19e5_49 : Rule :=
  ⟨"拟报请批准的地方性法规，应当在本级人民代表大会及其常务委员会会议表决前，将法规草案修改稿及其合法性说明送省人民代表大会常务委员会法制工作机构征求意见，并附立法依据对照表等参阅资料。", .duty, "在本级人民代表大会及其常务委员会会议表决前，将法规草案修改稿及其合法性说明送省人民代表大会常务委员会法制工作机构征求意见", "附立法依据对照表等参阅资料"⟩
theorem rule_cd18224d19e5_49 (e : Evidence)
    (hs : e.scope check_cd18224d19e5_49.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_cd18224d19e5_49 e = .both ↔
      e.recorded check_cd18224d19e5_49.first = .yes ∧ e.recorded check_cd18224d19e5_49.second = .yes :=
  complete_iff check_cd18224d19e5_49 e hs hm
example : tests check_cd18224d19e5_49 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第四十条（节选）　采伐林木必须申请采伐许可证，并按许可证规定进行采伐。
义务中的两项关联记录
-/
def check_686679d1da66_40 : Rule :=
  ⟨"采伐林木必须申请采伐许可证，并按许可证规定进行采伐。", .duty, "申请采伐许可证", "按许可证规定进行采伐"⟩
theorem rule_686679d1da66_40 (e : Evidence)
    (hs : e.scope check_686679d1da66_40.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_686679d1da66_40 e = .both ↔
      e.recorded check_686679d1da66_40.first = .yes ∧ e.recorded check_686679d1da66_40.second = .yes :=
  complete_iff check_686679d1da66_40 e hs hm
example : tests check_686679d1da66_40 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
