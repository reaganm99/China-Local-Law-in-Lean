import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第二十九条（节选）　出租汽车客运车辆实行年度审验制度。
制度运行与推行核对
-/
def check_eb2336caf7cb_29 : Rule :=
  ⟨"出租汽车客运车辆", .stated, "", .operate, none, "年度审验制度"⟩
theorem rule_eb2336caf7cb_29 (e : Evidence) :
    review check_eb2336caf7cb_29 e = .matched ↔ confirmed check_eb2336caf7cb_29 e :=
  matched_iff check_eb2336caf7cb_29 e
example : tests check_eb2336caf7cb_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第九条（节选）　地方性法规案实行统一审议制度，
制度运行与推行核对
-/
def check_8857ef91bd5b_9 : Rule :=
  ⟨"地方性法规案", .stated, "", .operate, none, "统一审议制度"⟩
theorem rule_8857ef91bd5b_9 (e : Evidence) :
    review check_8857ef91bd5b_9 e = .matched ↔ confirmed check_8857ef91bd5b_9 e :=
  matched_iff check_8857ef91bd5b_9 e
example : tests check_8857ef91bd5b_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第二十条（节选）　公交客运线路实行特许经营制度。
制度运行与推行核对
-/
def check_11d0d8697cc2_20 : Rule :=
  ⟨"公交客运线路", .stated, "", .operate, none, "特许经营制度"⟩
theorem rule_11d0d8697cc2_20 (e : Evidence) :
    review check_11d0d8697cc2_20 e = .matched ↔ confirmed check_11d0d8697cc2_20 e :=
  matched_iff check_11d0d8697cc2_20 e
example : tests check_11d0d8697cc2_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第三十九条（节选）　公交客运车辆实行年度审验制度。
制度运行与推行核对
-/
def check_11d0d8697cc2_39 : Rule :=
  ⟨"公交客运车辆", .stated, "", .operate, none, "年度审验制度"⟩
theorem rule_11d0d8697cc2_39 (e : Evidence) :
    review check_11d0d8697cc2_39 e = .matched ↔ confirmed check_11d0d8697cc2_39 e :=
  matched_iff check_11d0d8697cc2_39 e
example : tests check_11d0d8697cc2_39 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第六条（节选）　生态环境行政主管部门对扬尘污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_11e05a88ce23_6 : Rule :=
  ⟨"生态环境行政主管部门对扬尘污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_11e05a88ce23_6 (e : Evidence) :
    review check_11e05a88ce23_6 e = .matched ↔ confirmed check_11e05a88ce23_6 e :=
  matched_iff check_11e05a88ce23_6 e
example : tests check_11e05a88ce23_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第十五条（节选）　革命历史文化遗存保护实行保护责任人制度。
制度运行与推行核对
-/
def check_b695aa2c037e_15 : Rule :=
  ⟨"革命历史文化遗存保护", .stated, "", .operate, none, "保护责任人制度"⟩
theorem rule_b695aa2c037e_15 (e : Evidence) :
    review check_b695aa2c037e_15 e = .matched ↔ confirmed check_b695aa2c037e_15 e :=
  matched_iff check_b695aa2c037e_15 e
example : tests check_b695aa2c037e_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
