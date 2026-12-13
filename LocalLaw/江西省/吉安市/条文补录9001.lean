import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第三十二条（节选）　市人民政府、安福武功山管委会应当与萍乡市人民政府、萍乡武功山管委会，宜春市人民政府、宜春明月山管委会协商建立协调机制，定期举行联席会议，采取签订合作协议、信息共享等方式，研究确定规划协同、应急联动、旅游联盟、建设工程协商、综合行政执法等事项。
列明手段与对应事项核对
-/
def check_1c5f80e3536d_32 : Rule :=
  ⟨"市人民政府、安福武功山管委会应当与萍乡市人民政府、萍乡武功山管委会，宜春市人民政府、宜春明月山管委会协商建立协调机制，定期举行联席会议，采取", ["签订合作协议", "信息共享"], "方式", "研究确定规划协同、应急联动、旅游联盟、建设工程协商、综合行政执法等事项"⟩
theorem rule_1c5f80e3536d_32 (e : Evidence) :
    review check_1c5f80e3536d_32 e = .listed ↔ matched check_1c5f80e3536d_32 e :=
  listed_iff check_1c5f80e3536d_32 e
example : tests check_1c5f80e3536d_32 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
