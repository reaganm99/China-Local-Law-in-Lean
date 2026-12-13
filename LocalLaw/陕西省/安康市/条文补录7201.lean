import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第九条（节选）　12345热线实行一号对外、统一受理、分类处置、限时办结、评价反馈的工作机制。
制度运行与推行核对
-/
def check_59eb8441898c_9 : Rule :=
  ⟨"12345热线", .stated, "", .operate, none, "一号对外、统一受理、分类处置、限时办结、评价反馈的工作机制"⟩
theorem rule_59eb8441898c_9 (e : Evidence) :
    review check_59eb8441898c_9 e = .matched ↔ confirmed check_59eb8441898c_9 e :=
  matched_iff check_59eb8441898c_9 e
example : tests check_59eb8441898c_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第二十五条（节选）　市12345热线管理机构建立督办体系，
制度建设动作核对
-/
def check_59eb8441898c_25 : Rule :=
  ⟨"市12345热线管理机构", .stated, "", .establish, none, "督办体系"⟩
theorem rule_59eb8441898c_25 (e : Evidence) :
    review check_59eb8441898c_25 e = .matched ↔ confirmed check_59eb8441898c_25 e :=
  matched_iff check_59eb8441898c_25 e
example : tests check_59eb8441898c_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第三十八条（节选）　本市人民政府与汉中市人民政府共同建立汉江流域跨行政区域协调联动机制，
制度建设动作核对
-/
def check_cd8b0bce80e4_38 : Rule :=
  ⟨"本市人民政府与汉中市人民政府", .stated, "共同", .establish, none, "汉江流域跨行政区域协调联动机制"⟩
theorem rule_cd8b0bce80e4_38 (e : Evidence) :
    review check_cd8b0bce80e4_38 e = .matched ↔ confirmed check_cd8b0bce80e4_38 e :=
  matched_iff check_cd8b0bce80e4_38 e
example : tests check_cd8b0bce80e4_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第十六条（节选）　市、县（市、区）人民政府建立完善硒资源保护与利用科技资源开放共享和激励机制。
制度建立和完善分项核对
-/
def check_cb192b0190a6_16 : Rule :=
  ⟨"市、县（市、区）人民政府", .stated, "", .establish, (some .improve), "硒资源保护与利用科技资源开放共享和激励机制"⟩
theorem rule_cb192b0190a6_16 (e : Evidence) :
    review check_cb192b0190a6_16 e = .matched ↔ confirmed check_cb192b0190a6_16 e :=
  matched_iff check_cb192b0190a6_16 e
example : tests check_cb192b0190a6_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第十三条（节选）　红色文化遗存实行名录管理制度。
制度运行与推行核对
-/
def check_279066df337a_13 : Rule :=
  ⟨"红色文化遗存", .stated, "", .operate, none, "名录管理制度"⟩
theorem rule_279066df337a_13 (e : Evidence) :
    review check_279066df337a_13 e = .matched ↔ confirmed check_279066df337a_13 e :=
  matched_iff check_279066df337a_13 e
example : tests check_279066df337a_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
