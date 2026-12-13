import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第十一条（节选）　市实行市容环境卫生责任区制度。
制度运行与推行核对
-/
def check_aca150766727_11 : Rule :=
  ⟨"市", .stated, "", .operate, none, "市容环境卫生责任区制度"⟩
theorem rule_aca150766727_11 (e : Evidence) :
    review check_aca150766727_11 e = .matched ↔ confirmed check_aca150766727_11 e :=
  matched_iff check_aca150766727_11 e
example : tests check_aca150766727_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第十八条（节选）　河道采砂实行总量控制制度。
制度运行与推行核对
-/
def check_0bb8b763f17f_18 : Rule :=
  ⟨"河道采砂", .stated, "", .operate, none, "总量控制制度"⟩
theorem rule_0bb8b763f17f_18 (e : Evidence) :
    review check_0bb8b763f17f_18 e = .matched ↔ confirmed check_0bb8b763f17f_18 e :=
  matched_iff check_0bb8b763f17f_18 e
example : tests check_0bb8b763f17f_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第十二条（节选）　红色资源名录实行动态管理。
制度运行与推行核对
-/
def check_4524668c2df9_12 : Rule :=
  ⟨"红色资源名录", .stated, "", .operate, none, "动态管理"⟩
theorem rule_4524668c2df9_12 (e : Evidence) :
    review check_4524668c2df9_12 e = .matched ↔ confirmed check_4524668c2df9_12 e :=
  matched_iff check_4524668c2df9_12 e
example : tests check_4524668c2df9_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第二十三条（节选）　市、县（区）人民政府实行饮用水水源地保护目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_a12d7e6b2700_23 : Rule :=
  ⟨"市、县（区）人民政府", .stated, "", .operate, none, "饮用水水源地保护目标责任制和考核评价制度"⟩
theorem rule_a12d7e6b2700_23 (e : Evidence) :
    review check_a12d7e6b2700_23 e = .matched ↔ confirmed check_a12d7e6b2700_23 e :=
  matched_iff check_a12d7e6b2700_23 e
example : tests check_a12d7e6b2700_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
