import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第六条（节选）　市、县（区）人民政府建立凤凰山区域生态环境保护联席会议制度，
制度建设动作核对
-/
def check_fcdadaa00a97_6 : Rule :=
  ⟨"市、县（区）人民政府", .stated, "", .establish, none, "凤凰山区域生态环境保护联席会议制度"⟩
theorem rule_fcdadaa00a97_6 (e : Evidence) :
    review check_fcdadaa00a97_6 e = .matched ↔ confirmed check_fcdadaa00a97_6 e :=
  matched_iff check_fcdadaa00a97_6 e
example : tests check_fcdadaa00a97_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第二十八条（节选）　历史文化名城保护建立保护责任人制度。
制度建设动作核对
-/
def check_c36883064121_28 : Rule :=
  ⟨"历史文化名城保护", .stated, "", .establish, none, "保护责任人制度"⟩
theorem rule_c36883064121_28 (e : Evidence) :
    review check_c36883064121_28 e = .matched ↔ confirmed check_c36883064121_28 e :=
  matched_iff check_c36883064121_28 e
example : tests check_c36883064121_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第二十四条（节选）　黄冈河流域实行重点水污染物排放总量控制制度。
制度运行与推行核对
-/
def check_e2c06bf84c40_24 : Rule :=
  ⟨"黄冈河流域", .stated, "", .operate, none, "重点水污染物排放总量控制制度"⟩
theorem rule_e2c06bf84c40_24 (e : Evidence) :
    review check_e2c06bf84c40_24 e = .matched ↔ confirmed check_e2c06bf84c40_24 e :=
  matched_iff check_e2c06bf84c40_24 e
example : tests check_e2c06bf84c40_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
