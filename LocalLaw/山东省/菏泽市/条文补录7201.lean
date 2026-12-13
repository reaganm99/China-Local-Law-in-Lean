import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第十二条（节选）　公共资源交易实行目录清单管理。
制度运行与推行核对
-/
def check_0a599f01b7f1_12 : Rule :=
  ⟨"公共资源交易", .stated, "", .operate, none, "目录清单管理"⟩
theorem rule_0a599f01b7f1_12 (e : Evidence) :
    review check_0a599f01b7f1_12 e = .matched ↔ confirmed check_0a599f01b7f1_12 e :=
  matched_iff check_0a599f01b7f1_12 e
example : tests check_0a599f01b7f1_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第十条（节选）　城镇容貌和环境卫生实行责任区管理制度。
制度运行与推行核对
-/
def check_8a8b041c14cb_10 : Rule :=
  ⟨"城镇容貌和环境卫生", .stated, "", .operate, none, "责任区管理制度"⟩
theorem rule_8a8b041c14cb_10 (e : Evidence) :
    review check_8a8b041c14cb_10 e = .matched ↔ confirmed check_8a8b041c14cb_10 e :=
  matched_iff check_8a8b041c14cb_10 e
example : tests check_8a8b041c14cb_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第二十六条（节选）　城镇强弱电线路管理实行地下管网制度。
制度运行与推行核对
-/
def check_8a8b041c14cb_26 : Rule :=
  ⟨"城镇强弱电线路管理", .stated, "", .operate, none, "地下管网制度"⟩
theorem rule_8a8b041c14cb_26 (e : Evidence) :
    review check_8a8b041c14cb_26 e = .matched ↔ confirmed check_8a8b041c14cb_26 e :=
  matched_iff check_8a8b041c14cb_26 e
example : tests check_8a8b041c14cb_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第三十条（节选）　本市实行饮用水水源保护区制度。
制度运行与推行核对
-/
def check_0556c9396557_30 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "饮用水水源保护区制度"⟩
theorem rule_0556c9396557_30 (e : Evidence) :
    review check_0556c9396557_30 e = .matched ↔ confirmed check_0556c9396557_30 e :=
  matched_iff check_0556c9396557_30 e
example : tests check_0556c9396557_30 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
