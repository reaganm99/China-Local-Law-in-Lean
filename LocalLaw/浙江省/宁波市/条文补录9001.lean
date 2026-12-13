import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第二十九条（节选）　市人大常委会通过组织代表视察、跟踪督办等形式加强对代表建议、批评和意见的督办工作。
列明手段与对应事项核对
-/
def check_254a9fbecb2d_29 : Rule :=
  ⟨"市人大常委会通过", ["组织代表视察", "跟踪督办"], "形式", "加强对代表建议、批评和意见的督办工作"⟩
theorem rule_254a9fbecb2d_29 (e : Evidence) :
    review check_254a9fbecb2d_29 e = .listed ↔ matched check_254a9fbecb2d_29 e :=
  listed_iff check_254a9fbecb2d_29 e
example : tests check_254a9fbecb2d_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第五十条（节选）　城市更新项目涉及公有房屋的，公有房屋所有权人可以通过回购承租权、房屋置换等方式归集公有房屋，
可选手段及所属事项核对
-/
def check_f29068d5e79f_50 : Rule :=
  ⟨"城市更新项目涉及公有房屋的，公有房屋所有权人可以通过", ["回购承租权", "房屋置换"], "方式", "归集公有房屋"⟩
theorem rule_f29068d5e79f_50 (e : Evidence) :
    review check_f29068d5e79f_50 e = .listed ↔ matched check_f29068d5e79f_50 e :=
  listed_iff check_f29068d5e79f_50 e
example : tests check_f29068d5e79f_50 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第二十二条（节选）　鼓励产业链主导企业、行业龙头企业积极开放创新资源和应用场景，采取研发众包、构建企业生态圈等方式，推动企业资源互补、技术合作、融通创新，
列明手段与对应事项核对
-/
def check_934c12544aa9_22 : Rule :=
  ⟨"鼓励产业链主导企业、行业龙头企业积极开放创新资源和应用场景，采取", ["研发众包", "构建企业生态圈"], "方式", "推动企业资源互补、技术合作、融通创新"⟩
theorem rule_934c12544aa9_22 (e : Evidence) :
    review check_934c12544aa9_22 e = .listed ↔ matched check_934c12544aa9_22 e :=
  listed_iff check_934c12544aa9_22 e
example : tests check_934c12544aa9_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第二十条（节选）　（二）支持学校通过开发校本教材、邀请代表性传承人进校园、组织研学旅游等方式，开展非物质文化遗产知识宣传和传承、传播活动；
列明手段与对应事项核对
-/
def check_518174251823_20 : Rule :=
  ⟨"（二）支持学校通过", ["开发校本教材", "邀请代表性传承人进校园", "组织研学旅游"], "方式", "开展非物质文化遗产知识宣传和传承、传播活动"⟩
theorem rule_518174251823_20 (e : Evidence) :
    review check_518174251823_20 e = .listed ↔ matched check_518174251823_20 e :=
  listed_iff check_518174251823_20 e
example : tests check_518174251823_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第二十一条（节选）　（四）通过资金资助、物资支持、志愿服务等方式参与非物质文化遗产传承、传播活动。
列明手段与对应事项核对
-/
def check_518174251823_21 : Rule :=
  ⟨"（四）通过", ["资金资助", "物资支持", "志愿服务"], "方式", "参与非物质文化遗产传承、传播活动"⟩
theorem rule_518174251823_21 (e : Evidence) :
    review check_518174251823_21 e = .listed ↔ matched check_518174251823_21 e :=
  listed_iff check_518174251823_21 e
example : tests check_518174251823_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
