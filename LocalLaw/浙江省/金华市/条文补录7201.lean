import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第二十二条（节选）　城市绿化养护管理责任人应当建立养护管理制度，
制度建设动作核对
-/
def check_76c62f684cd1_22 : Rule :=
  ⟨"城市绿化养护管理责任人", .duty, "", .establish, none, "养护管理制度"⟩
theorem rule_76c62f684cd1_22 (e : Evidence) :
    review check_76c62f684cd1_22 e = .matched ↔ confirmed check_76c62f684cd1_22 e :=
  matched_iff check_76c62f684cd1_22 e
example : tests check_76c62f684cd1_22 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第六条（节选）　水生态环境保护实行目标责任制和考核评价制度。
制度运行与推行核对
-/
def check_9e23f9250b2d_6 : Rule :=
  ⟨"水生态环境保护", .stated, "", .operate, none, "目标责任制和考核评价制度"⟩
theorem rule_9e23f9250b2d_6 (e : Evidence) :
    review check_9e23f9250b2d_6 e = .matched ↔ confirmed check_9e23f9250b2d_6 e :=
  matched_iff check_9e23f9250b2d_6 e
example : tests check_9e23f9250b2d_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第十一条（节选）　新建、扩建、改建有水污染物排放的项目实行新增水污染物总量削减替代制度。
制度运行与推行核对
-/
def check_9e23f9250b2d_11 : Rule :=
  ⟨"新建、扩建、改建有水污染物排放的项目", .stated, "", .operate, none, "新增水污染物总量削减替代制度"⟩
theorem rule_9e23f9250b2d_11 (e : Evidence) :
    review check_9e23f9250b2d_11 e = .matched ↔ confirmed check_9e23f9250b2d_11 e :=
  matched_iff check_9e23f9250b2d_11 e
example : tests check_9e23f9250b2d_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第二十八条（节选）　轨道交通实行安全保护区制度。
制度运行与推行核对
-/
def check_f0df844969d1_28 : Rule :=
  ⟨"轨道交通", .stated, "", .operate, none, "安全保护区制度"⟩
theorem rule_f0df844969d1_28 (e : Evidence) :
    review check_f0df844969d1_28 e = .matched ↔ confirmed check_f0df844969d1_28 e :=
  matched_iff check_f0df844969d1_28 e
example : tests check_f0df844969d1_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
