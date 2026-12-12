import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第五条（节选）　对产品质量管理先进和产品质量达到国际国内先进水平、成绩显著的单位和个人，由县级以上人民政府按照规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_23e5babcda3f_5 : Rule :=
  ⟨"对", "产品质量管理先进和产品质量达到国际国内先进水平、成绩显著的", true, true, "，由县级以上人民政府按照规定给予", .listed⟩
theorem rule_23e5babcda3f_5 (e : Evidence) :
    review check_23e5babcda3f_5 e = .listed ↔ ready check_23e5babcda3f_5 e :=
  ready_iff check_23e5babcda3f_5 e
example : tests check_23e5babcda3f_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第九条（节选）　对在农村生活垃圾管理工作中做出显著成绩的单位和个人，按照国家有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_fb350007d8fa_9 : Rule :=
  ⟨"对", "在农村生活垃圾管理工作中做出显著成绩的", true, true, "，按照国家有关规定给予", .combined⟩
theorem rule_fb350007d8fa_9 (e : Evidence) :
    review check_fb350007d8fa_9 e = .combined ↔ ready check_fb350007d8fa_9 e :=
  ready_iff check_fb350007d8fa_9 e
example : tests check_fb350007d8fa_9 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第十条（节选）　各级人民政府对在农村能源开发、利用、节约工作中有显著成绩的单位和个人，按照国家有关规定予以表彰奖励。
表彰奖励适用对象核对
-/
def check_81a17cc5c82d_10 : Rule :=
  ⟨"各级人民政府对", "在农村能源开发、利用、节约工作中有显著成绩的", true, true, "，按照国家有关规定予以", .combined⟩
theorem rule_81a17cc5c82d_10 (e : Evidence) :
    review check_81a17cc5c82d_10 e = .combined ↔ ready check_81a17cc5c82d_10 e :=
  ready_iff check_81a17cc5c82d_10 e
example : tests check_81a17cc5c82d_10 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第十条（节选）　对在档案收集、整理、保护、利用等方面做出突出贡献的单位和个人，按照国家有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_bc9a48e43f00_10 : Rule :=
  ⟨"对", "在档案收集、整理、保护、利用等方面做出突出贡献的", true, true, "，按照国家有关规定给予", .listed⟩
theorem rule_bc9a48e43f00_10 (e : Evidence) :
    review check_bc9a48e43f00_10 e = .listed ↔ ready check_bc9a48e43f00_10 e :=
  ready_iff check_bc9a48e43f00_10 e
example : tests check_bc9a48e43f00_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《甘肃省法治宣传教育若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161ed2da92e2b
原文节选
第七条（节选）　省人民政府对在法治宣传教育工作中做出显著成绩的单位和个人，按照国家有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_6c35e2814077_7 : Rule :=
  ⟨"省人民政府对", "在法治宣传教育工作中做出显著成绩的", true, true, "，按照国家有关规定给予", .listed⟩
theorem rule_6c35e2814077_7 (e : Evidence) :
    review check_6c35e2814077_7 e = .listed ↔ ready check_6c35e2814077_7 e :=
  ready_iff check_6c35e2814077_7 e
example : tests check_6c35e2814077_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第七条（节选）　对在知识产权促进和保护工作中作出突出贡献的单位和个人，按照国家和本省有关规定，给予表彰奖励。
表彰奖励适用对象核对
-/
def check_564b468649c5_7 : Rule :=
  ⟨"对", "在知识产权促进和保护工作中作出突出贡献的", true, true, "，按照国家和本省有关规定，给予", .combined⟩
theorem rule_564b468649c5_7 (e : Evidence) :
    review check_564b468649c5_7 e = .combined ↔ ready check_564b468649c5_7 e :=
  ready_iff check_564b468649c5_7 e
example : tests check_564b468649c5_7 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第十二条（节选）　对在红色资源保护和传承工作中做出突出贡献的单位和个人，按照国家和本省有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_746700117999_12 : Rule :=
  ⟨"对", "在红色资源保护和传承工作中做出突出贡献的", true, true, "，按照国家和本省有关规定给予", .combined⟩
theorem rule_746700117999_12 (e : Evidence) :
    review check_746700117999_12 e = .combined ↔ ready check_746700117999_12 e :=
  ready_iff check_746700117999_12 e
example : tests check_746700117999_12 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第五条（节选）　对行政执法监督工作中成绩突出的单位和个人，应当给予表彰奖励。
表彰奖励适用对象核对
-/
def check_36cd3de60d74_5 : Rule :=
  ⟨"对", "行政执法监督工作中成绩突出的", true, true, "，应当给予", .combined⟩
theorem rule_36cd3de60d74_5 (e : Evidence) :
    review check_36cd3de60d74_5 e = .combined ↔ ready check_36cd3de60d74_5 e :=
  ready_iff check_36cd3de60d74_5 e
example : tests check_36cd3de60d74_5 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第九条（节选）　对在高标准农田建设管理工作中取得显著成绩的单位和个人，由县级以上人民政府按照国家有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_49d6357abb60_9 : Rule :=
  ⟨"对", "在高标准农田建设管理工作中取得显著成绩的", true, true, "，由县级以上人民政府按照国家有关规定给予", .combined⟩
theorem rule_49d6357abb60_9 (e : Evidence) :
    review check_49d6357abb60_9 e = .combined ↔ ready check_49d6357abb60_9 e :=
  ready_iff check_49d6357abb60_9 e
example : tests check_49d6357abb60_9 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
