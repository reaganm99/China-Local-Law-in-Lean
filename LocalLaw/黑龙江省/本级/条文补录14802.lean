import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第十八条（节选）　对考核合格者，由教育行政部门颁发资格证书。
明列经办方与办理记录
-/
def check_32b7abce4e02_18 : Rule :=
  ⟨"对考核合格者，", "教育行政部门", .listed, "颁发资格证书"⟩
theorem rule_32b7abce4e02_18 (e : Evidence) :
    recorded check_32b7abce4e02_18 e = true ↔ e.inScope check_32b7abce4e02_18.context = true ∧
      e.sameMatter = true ∧ required check_32b7abce4e02_18 e :=
  recorded_iff check_32b7abce4e02_18 e
example : tests check_32b7abce4e02_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第十三条（节选）　居民委员会组成人员因故出缺时，由居民委员会提名候选人并召集居民会议按选举程序进行补选，报街道办事处备案。
明列经办方与办理记录
-/
def check_caba268d0afc_13 : Rule :=
  ⟨"居民委员会组成人员因故出缺时，", "居民委员会", .listed, "提名候选人并召集居民会议按选举程序进行补选，报街道办事处备案"⟩
theorem rule_caba268d0afc_13 (e : Evidence) :
    recorded check_caba268d0afc_13 e = true ↔ e.inScope check_caba268d0afc_13.context = true ∧
      e.sameMatter = true ∧ required check_caba268d0afc_13 e :=
  recorded_iff check_caba268d0afc_13 e
example : tests check_caba268d0afc_13 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第十六条（节选）　撤换居民委员会成员的职务，由居民委员会提请居民会议表决，报街道办事处备案。
明列经办方与办理记录
-/
def check_caba268d0afc_16 : Rule :=
  ⟨"撤换居民委员会成员的职务，", "居民委员会", .listed, "提请居民会议表决，报街道办事处备案"⟩
theorem rule_caba268d0afc_16 (e : Evidence) :
    recorded check_caba268d0afc_16 e = true ↔ e.inScope check_caba268d0afc_16.context = true ∧
      e.sameMatter = true ∧ required check_caba268d0afc_16 e :=
  recorded_iff check_caba268d0afc_16 e
example : tests check_caba268d0afc_16 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第九条（节选）　省级以下文物保护单位的保护范围和建筑控制地带由本级人民政府划定并公布。
明列经办方与办理记录
-/
def check_68dcd8146f67_9 : Rule :=
  ⟨"省级以下文物保护单位的保护范围和建筑控制地带", "本级人民政府", .listed, "划定并公布"⟩
theorem rule_68dcd8146f67_9 (e : Evidence) :
    recorded check_68dcd8146f67_9 e = true ↔ e.inScope check_68dcd8146f67_9.context = true ∧
      e.sameMatter = true ∧ required check_68dcd8146f67_9 e :=
  recorded_iff check_68dcd8146f67_9 e
example : tests check_68dcd8146f67_9 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
