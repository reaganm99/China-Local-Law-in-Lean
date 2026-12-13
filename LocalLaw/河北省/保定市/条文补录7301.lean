import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第五十二条（节选）　本条例所称养犬人，是指饲养犬只的单位和个人。
定义的列明主体择一核对
-/
def check_6bfb76cfe082_52 : Rule :=
  ⟨"养犬人", "饲养犬只", "单位", ["个人"]⟩
theorem rule_6bfb76cfe082_52 (e : Evidence) :
    review check_6bfb76cfe082_52 e = .matched ↔ fits check_6bfb76cfe082_52 e :=
  matched_iff check_6bfb76cfe082_52 e
example : tests check_6bfb76cfe082_52 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第二条（节选）　本条例所称的城市园林绿化，是指在城市规划区和县城规划区范围内栽种植物，利用自然条件，运用工程技术和艺术手段，以改善城市生态、保护环境，为居民提供游憩场地和美化城市景观的活动。
定义的属类与限定语核对
-/
def check_c0c1300d0bb2_2 : Rule :=
  ⟨"城市园林绿化", "在城市规划区和县城规划区范围内栽种植物，利用自然条件，运用工程技术和艺术手段，以改善城市生态、保护环境，为居民提供游憩场地和美化城市景观", "活动", []⟩
theorem rule_c0c1300d0bb2_2 (e : Evidence) :
    review check_c0c1300d0bb2_2 e = .matched ↔ fits check_c0c1300d0bb2_2 e :=
  matched_iff check_c0c1300d0bb2_2 e
example : tests check_c0c1300d0bb2_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第三条（节选）　本条例所称保定市白洋淀上游，是指流入白洋淀的拒马河、白沟河、萍河、瀑河、漕河、府河、唐河、孝义河、潴龙河等河流流经的保定市区域。
定义的属类与限定语核对
-/
def check_78435a9a53f3_3 : Rule :=
  ⟨"保定市白洋淀上游", "流入白洋淀的拒马河、白沟河、萍河、瀑河、漕河、府河、唐河、孝义河、潴龙河等河流流经", "保定市区域", []⟩
theorem rule_78435a9a53f3_3 (e : Evidence) :
    review check_78435a9a53f3_3 e = .matched ↔ fits check_78435a9a53f3_3 e :=
  matched_iff check_78435a9a53f3_3 e
example : tests check_78435a9a53f3_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
