import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第十八条（节选）　城市公共供水实行特许经营制度。
制度运行与推行核对
-/
def check_e7d249ff2f7c_18 : Rule :=
  ⟨"城市公共供水", .stated, "", .operate, none, "特许经营制度"⟩
theorem rule_e7d249ff2f7c_18 (e : Evidence) :
    review check_e7d249ff2f7c_18 e = .matched ↔ confirmed check_e7d249ff2f7c_18 e :=
  matched_iff check_e7d249ff2f7c_18 e
example : tests check_e7d249ff2f7c_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第四十四条（节选）　城市排水实行许可制度。
制度运行与推行核对
-/
def check_e7d249ff2f7c_44 : Rule :=
  ⟨"城市排水", .stated, "", .operate, none, "许可制度"⟩
theorem rule_e7d249ff2f7c_44 (e : Evidence) :
    review check_e7d249ff2f7c_44 e = .matched ↔ confirmed check_e7d249ff2f7c_44 e :=
  matched_iff check_e7d249ff2f7c_44 e
example : tests check_e7d249ff2f7c_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第六十三条（节选）　非居民用户用水实行超定额累进加价制度。
制度运行与推行核对
-/
def check_e7d249ff2f7c_63 : Rule :=
  ⟨"非居民用户用水", .stated, "", .operate, none, "超定额累进加价制度"⟩
theorem rule_e7d249ff2f7c_63 (e : Evidence) :
    review check_e7d249ff2f7c_63 e = .matched ↔ confirmed check_e7d249ff2f7c_63 e :=
  matched_iff check_e7d249ff2f7c_63 e
example : tests check_e7d249ff2f7c_63 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
