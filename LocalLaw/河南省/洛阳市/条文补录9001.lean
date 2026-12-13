import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第十七条（节选）　业主委员会会议应当在会议召开七日前，在物业管理区域的公示栏或者互联网平台公示会议内容和议程，并通过发放问卷、入户走访、召开座谈会等方式征求业主和居（村）民委员会的意见、建议，
列明手段与对应事项核对
-/
def check_f5f9713e0230_17 : Rule :=
  ⟨"业主委员会会议应当在会议召开七日前，在物业管理区域的公示栏或者互联网平台公示会议内容和议程，并通过", ["发放问卷", "入户走访", "召开座谈会"], "方式", "征求业主和居（村）民委员会的意见、建议"⟩
theorem rule_f5f9713e0230_17 (e : Evidence) :
    review check_f5f9713e0230_17 e = .listed ↔ matched check_f5f9713e0230_17 e :=
  listed_iff check_f5f9713e0230_17 e
example : tests check_f5f9713e0230_17 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第十二条（节选）　对于受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，文化主管部门可以采取认定代表性传承人、培养后继人才、扶持传承基地等方式，实行传承性保护。
可选手段及所属事项核对
-/
def check_aef6dd94e169_12 : Rule :=
  ⟨"对于受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，文化主管部门可以采取", ["认定代表性传承人", "培养后继人才", "扶持传承基地"], "方式", "实行传承性保护"⟩
theorem rule_aef6dd94e169_12 (e : Evidence) :
    review check_aef6dd94e169_12 e = .listed ↔ matched check_aef6dd94e169_12 e :=
  listed_iff check_aef6dd94e169_12 e
example : tests check_aef6dd94e169_12 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
