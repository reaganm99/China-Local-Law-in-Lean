import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第五十三条（节选）　市、县（区）人民政府建立温室气体排放统计核算制度，
制度建设动作核对
-/
def check_ee196aaff2f9_53 : Rule :=
  ⟨"市、县（区）人民政府", .stated, "", .establish, none, "温室气体排放统计核算制度"⟩
theorem rule_ee196aaff2f9_53 (e : Evidence) :
    review check_ee196aaff2f9_53 e = .matched ↔ confirmed check_ee196aaff2f9_53 e :=
  matched_iff check_ee196aaff2f9_53 e
example : tests check_ee196aaff2f9_53 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第五条（节选）　管理中心与其分支机构应当实行统一的规章制度，
制度运行与推行核对
-/
def check_f9e05c0efb2a_5 : Rule :=
  ⟨"管理中心与其分支机构", .duty, "", .operate, none, "统一的规章制度"⟩
theorem rule_f9e05c0efb2a_5 (e : Evidence) :
    review check_f9e05c0efb2a_5 e = .matched ↔ confirmed check_f9e05c0efb2a_5 e :=
  matched_iff check_f9e05c0efb2a_5 e
example : tests check_f9e05c0efb2a_5 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第十条（节选）　本市实行历史文化名城保护名录（以下简称保护名录）制度。
制度运行与推行核对
-/
def check_1b54e1fab548_10 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "历史文化名城保护名录（以下简称保护名录）制度"⟩
theorem rule_1b54e1fab548_10 (e : Evidence) :
    review check_1b54e1fab548_10 e = .matched ↔ confirmed check_1b54e1fab548_10 e :=
  matched_iff check_1b54e1fab548_10 e
example : tests check_1b54e1fab548_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第十八条（节选）　本市城镇实行非居民用水超定额累进加价制度和居民用水阶梯水价制度。
制度运行与推行核对
-/
def check_05eb593f5e0d_18 : Rule :=
  ⟨"本市城镇", .stated, "", .operate, none, "非居民用水超定额累进加价制度和居民用水阶梯水价制度"⟩
theorem rule_05eb593f5e0d_18 (e : Evidence) :
    review check_05eb593f5e0d_18 e = .matched ↔ confirmed check_05eb593f5e0d_18 e :=
  matched_iff check_05eb593f5e0d_18 e
example : tests check_05eb593f5e0d_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第十六条（节选）　本市实行饮用水水源保护区制度。
制度运行与推行核对
-/
def check_acf80030145a_16 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "饮用水水源保护区制度"⟩
theorem rule_acf80030145a_16 (e : Evidence) :
    review check_acf80030145a_16 e = .matched ↔ confirmed check_acf80030145a_16 e :=
  matched_iff check_acf80030145a_16 e
example : tests check_acf80030145a_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
