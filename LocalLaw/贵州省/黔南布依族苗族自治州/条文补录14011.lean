import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第三条（节选）　主要包括：（一）水书文字及其手抄、刻印的水书典籍，水书文化档案资料、口传记忆资料及相关水书出版物等；（二）水族语言；（三）具有代表性的碑文、印文、石刻、摩崖、木刻、竹刻、青铜器、玉器、陶器、钱币、楹联、字画、音乐、舞蹈、服饰、饰品、绣品等介质和实物载体；（四）水书先生以及水书文化代表性项目的传承人传承表现形式及传承技艺；（五）反映水族生产生活的端节、卯节、敬霞节、额节及祭祀先祖、造房建屋、婚丧嫁娶等民俗节日和习俗活动；（六）水族传统村落、墓葬建筑、传习基地、习俗活动场所和展示展演场馆，实物收藏地及其展示区域；（七）其他水书文化表现形式。
列举事项的分项归属
-/
def check_73beec086c2f_3 : Rule :=
  ⟨"主要包括：", .candidate, ["水书文字及其手抄、刻印的水书典籍，水书文化档案资料、口传记忆资料及相关水书出版物等", "水族语言", "具有代表性的碑文、印文、石刻、摩崖、木刻、竹刻、青铜器、玉器、陶器、钱币、楹联、字画、音乐、舞蹈、服饰、饰品、绣品等介质和实物载体", "水书先生以及水书文化代表性项目的传承人传承表现形式及传承技艺", "反映水族生产生活的端节、卯节、敬霞节、额节及祭祀先祖、造房建屋、婚丧嫁娶等民俗节日和习俗活动", "水族传统村落、墓葬建筑、传习基地、习俗活动场所和展示展演场馆，实物收藏地及其展示区域", "其他水书文化表现形式"]⟩
theorem rule_73beec086c2f_3 (e : Evidence) :
    confirmed check_73beec086c2f_3 e = true ↔ e.sameCase = true ∧ e.common check_73beec086c2f_3.head = .yes ∧
      (∃ s ∈ check_73beec086c2f_3.items, matched check_73beec086c2f_3 e s = true) ∧
      (requiresAll check_73beec086c2f_3.mode = true → ∀ s ∈ check_73beec086c2f_3.items, accounted check_73beec086c2f_3 e s = true) :=
  confirmed_iff check_73beec086c2f_3 e
set_option maxRecDepth 4096 in
example : tests check_73beec086c2f_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
