import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第三条（节选）　本条例所称户外广告设施是指利用各类户外场所、空间和设施等设置（安装、悬挂、张贴、绘制、放送、投影等）的各种形式的广告设施。
定义的属类与限定语核对
-/
def check_95b86cd61084_3 : Rule :=
  ⟨"户外广告设施", "利用各类户外场所、空间和设施等设置（安装、悬挂、张贴、绘制、放送、投影等）的各种形式", "广告设施", []⟩
theorem rule_95b86cd61084_3 (e : Evidence) :
    review check_95b86cd61084_3 e = .matched ↔ fits check_95b86cd61084_3 e :=
  matched_iff check_95b86cd61084_3 e
example : tests check_95b86cd61084_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第三条（节选）　本条例所称汶阳田，是指位于本市行政区域内、大汶河干支流两岸，有机质高、保肥能力强，灌排条件良好，具有历史文化价值和农业遗产属性的优质耕地。
定义的属类与限定语核对
-/
def check_cc68abffa4dd_3 : Rule :=
  ⟨"汶阳田", "位于本市行政区域内、大汶河干支流两岸，有机质高、保肥能力强，灌排条件良好，具有历史文化价值和农业遗产属性", "优质耕地", []⟩
theorem rule_cc68abffa4dd_3 (e : Evidence) :
    review check_cc68abffa4dd_3 e = .matched ↔ fits check_cc68abffa4dd_3 e :=
  matched_iff check_cc68abffa4dd_3 e
example : tests check_cc68abffa4dd_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
