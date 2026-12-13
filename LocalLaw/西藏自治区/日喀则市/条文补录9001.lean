import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第九条（节选）　市、县（区）人民政府鼓励单位和个人以提供资金、场所、技术、人力资源、智力成果、媒介资源等方式支持文明行为促进活动。
列明手段与对应事项核对
-/
def check_70d7f58dc077_9 : Rule :=
  ⟨"市、县（区）人民政府鼓励单位和个人以", ["提供资金", "场所", "技术", "人力资源", "智力成果", "媒介资源"], "方式", "支持文明行为促进活动"⟩
theorem rule_70d7f58dc077_9 (e : Evidence) :
    review check_70d7f58dc077_9 e = .listed ↔ matched check_70d7f58dc077_9 e :=
  listed_iff check_70d7f58dc077_9 e
example : tests check_70d7f58dc077_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第二十条（节选）　对于受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，文化主管部门可以采取认定代表性传承人、培养后继人才、扶持传承基地等方式，实行传承性保护。
可选手段及所属事项核对
-/
def check_42c965811658_20 : Rule :=
  ⟨"对于受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，文化主管部门可以采取", ["认定代表性传承人", "培养后继人才", "扶持传承基地"], "方式", "实行传承性保护"⟩
theorem rule_42c965811658_20 (e : Evidence) :
    review check_42c965811658_20 e = .listed ↔ matched check_42c965811658_20 e :=
  listed_iff check_42c965811658_20 e
example : tests check_42c965811658_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
