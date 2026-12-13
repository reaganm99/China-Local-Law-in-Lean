import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第八条（节选）　（二）通过公开征集、买断移植等方式扶持新编原创和整理改编优秀闽剧剧本；
列明手段与对应事项核对
-/
def check_1087593c9d7e_8 : Rule :=
  ⟨"（二）通过", ["公开征集", "买断移植"], "方式", "扶持新编原创和整理改编优秀闽剧剧本"⟩
theorem rule_1087593c9d7e_8 (e : Evidence) :
    review check_1087593c9d7e_8 e = .listed ↔ matched check_1087593c9d7e_8 e :=
  listed_iff check_1087593c9d7e_8 e
example : tests check_1087593c9d7e_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第二十一条（节选）　（五）通过捐赠、资助项目、赞助活动、建立专项基金、志愿服务等方式参与闽剧保护传承。
列明手段与对应事项核对
-/
def check_1087593c9d7e_21 : Rule :=
  ⟨"（五）通过", ["捐赠", "资助项目", "赞助活动", "建立专项基金", "志愿服务"], "方式", "参与闽剧保护传承"⟩
theorem rule_1087593c9d7e_21 (e : Evidence) :
    review check_1087593c9d7e_21 e = .listed ↔ matched check_1087593c9d7e_21 e :=
  listed_iff check_1087593c9d7e_21 e
example : tests check_1087593c9d7e_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第十五条（节选）　（二）支持有条件的学校通过开发代表性项目校本教材、建立非物质文化遗产传承示范学校、邀请代表性传承人进校园等方式，开展非物质文化遗产知识宣传和代表性项目传承、传播活动；
列明手段与对应事项核对
-/
def check_f3a21e21da68_15 : Rule :=
  ⟨"（二）支持有条件的学校通过", ["开发代表性项目校本教材", "建立非物质文化遗产传承示范学校", "邀请代表性传承人进校园"], "方式", "开展非物质文化遗产知识宣传和代表性项目传承、传播活动"⟩
theorem rule_f3a21e21da68_15 (e : Evidence) :
    review check_f3a21e21da68_15 e = .listed ↔ matched check_f3a21e21da68_15 e :=
  listed_iff check_f3a21e21da68_15 e
example : tests check_f3a21e21da68_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
