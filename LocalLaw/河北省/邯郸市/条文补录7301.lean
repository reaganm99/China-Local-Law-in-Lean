import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第四十八条（节选）　本条例所称历史文化街区，是指经省人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域。
定义的属类与限定语核对
-/
def check_35a9ae37604f_48 : Rule :=
  ⟨"历史文化街区", "经省人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模", "区域", []⟩
theorem rule_35a9ae37604f_48 (e : Evidence) :
    review check_35a9ae37604f_48 e = .matched ↔ fits check_35a9ae37604f_48 e :=
  matched_iff check_35a9ae37604f_48 e
example : tests check_35a9ae37604f_48 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第三条（节选）　本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
定义的属类与限定语核对
-/
def check_b4b6f1ff7d0c_3 : Rule :=
  ⟨"志愿服务", "志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供", "公益服务", []⟩
theorem rule_b4b6f1ff7d0c_3 (e : Evidence) :
    review check_b4b6f1ff7d0c_3 e = .matched ↔ fits check_b4b6f1ff7d0c_3 e :=
  matched_iff check_b4b6f1ff7d0c_3 e
example : tests check_b4b6f1ff7d0c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第二条（节选）　本条例所称见义勇为人员，是指在法定职责、法定义务或者约定义务之外，为了保护国家利益、社会公共利益和他人的人身、财产安全，不顾个人安危，挺身而出的行为人。
定义的属类与限定语核对
-/
def check_4c1e339b97ca_2 : Rule :=
  ⟨"见义勇为人员", "在法定职责、法定义务或者约定义务之外，为了保护国家利益、社会公共利益和他人的人身、财产安全，不顾个人安危，挺身而出", "行为人", []⟩
theorem rule_4c1e339b97ca_2 (e : Evidence) :
    review check_4c1e339b97ca_2 e = .matched ↔ fits check_4c1e339b97ca_2 e :=
  matched_iff check_4c1e339b97ca_2 e
example : tests check_4c1e339b97ca_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
