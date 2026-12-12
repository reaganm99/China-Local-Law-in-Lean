import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第三十二条（节选）　能够查明养犬人身份信息的，应当通知养犬人在五日内领回，
通知告知要求
-/
def check_15b3136bd09d_32 : Rule := ⟨"能够查明养犬人身份信息的，", none, "", none, .notify, "通知", "养犬人在五日内领回"⟩
theorem rule_15b3136bd09d_32 (e : Evidence) :
    review check_15b3136bd09d_32 e = .missing ↔ gap check_15b3136bd09d_32 e :=
  gap_iff check_15b3136bd09d_32 e
example : tests check_15b3136bd09d_32 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第十条（节选）　城市大气环境质量限期达标规划应当向社会公开。
公示公开要求
-/
def check_0af3265117b0_10 : Rule := ⟨"城市大气环境质量限期达标规划", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_0af3265117b0_10 (e : Evidence) :
    review check_0af3265117b0_10 e = .missing ↔ gap check_0af3265117b0_10 e :=
  gap_iff check_0af3265117b0_10 e
example : tests check_0af3265117b0_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
