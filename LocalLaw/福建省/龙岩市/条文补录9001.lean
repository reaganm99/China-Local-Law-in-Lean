import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第三十六条（节选）　城市绿化主管部门应当采取日常巡查、随机抽查等方式，加强对城市绿化工作的监督检查，
办理要求中的列举方式核对
-/
def check_27b322dc3cb1_36 : Rule :=
  ⟨"城市绿化主管部门应当采取", ["日常巡查", "随机抽查"], "方式", "加强对城市绿化工作的监督检查"⟩
theorem rule_27b322dc3cb1_36 (e : Evidence) :
    review check_27b322dc3cb1_36 e = .listed ↔ matched check_27b322dc3cb1_36 e :=
  listed_iff check_27b322dc3cb1_36 e
example : tests check_27b322dc3cb1_36 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第十五条（节选）　市、县两级文化主管部门运用文字、图片、录音、录像、数字化多媒体等形式建立客家文化档案和数据库，
列明手段与对应事项核对
-/
def check_c731c0733e39_15 : Rule :=
  ⟨"市、县两级文化主管部门运用", ["文字", "图片", "录音", "录像", "数字化多媒体"], "形式", "建立客家文化档案和数据库"⟩
theorem rule_c731c0733e39_15 (e : Evidence) :
    review check_c731c0733e39_15 e = .listed ↔ matched check_c731c0733e39_15 e :=
  listed_iff check_c731c0733e39_15 e
example : tests check_c731c0733e39_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
