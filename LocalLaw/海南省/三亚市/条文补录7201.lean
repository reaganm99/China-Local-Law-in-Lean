import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第五条（节选）　市人民代表大会常务委员会建立常态化工作机制，
制度建设动作核对
-/
def check_f499fe853f4c_5 : Rule :=
  ⟨"市人民代表大会常务委员会", .stated, "", .establish, none, "常态化工作机制"⟩
theorem rule_f499fe853f4c_5 (e : Evidence) :
    review check_f499fe853f4c_5 e = .matched ↔ confirmed check_f499fe853f4c_5 e :=
  matched_iff check_f499fe853f4c_5 e
example : tests check_f499fe853f4c_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第二十三条（节选）　市生态环境主管部门会同其他有关部门建立扬尘污染防治守信联合激励和失信联合惩戒机制，
制度建设动作核对
-/
def check_b054d8ec9ad5_23 : Rule :=
  ⟨"市生态环境主管部门会同其他有关部门", .stated, "", .establish, none, "扬尘污染防治守信联合激励和失信联合惩戒机制"⟩
theorem rule_b054d8ec9ad5_23 (e : Evidence) :
    review check_b054d8ec9ad5_23 e = .matched ↔ confirmed check_b054d8ec9ad5_23 e :=
  matched_iff check_b054d8ec9ad5_23 e
example : tests check_b054d8ec9ad5_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第十八条（节选）　本市爱国卫生工作实行单位卫生达标考核制度。
制度运行与推行核对
-/
def check_d457c7ee24ad_18 : Rule :=
  ⟨"本市爱国卫生工作", .stated, "", .operate, none, "单位卫生达标考核制度"⟩
theorem rule_d457c7ee24ad_18 (e : Evidence) :
    review check_d457c7ee24ad_18 e = .matched ↔ confirmed check_d457c7ee24ad_18 e :=
  matched_iff check_d457c7ee24ad_18 e
example : tests check_d457c7ee24ad_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第十九条（节选）　市生态环境主管部门会同有关部门实施餐饮业油烟污染防治守信联合激励和失信联合惩戒机制，
制度运行与推行核对
-/
def check_314e030b4cd6_19 : Rule :=
  ⟨"市生态环境主管部门会同有关部门", .stated, "", .implement, none, "餐饮业油烟污染防治守信联合激励和失信联合惩戒机制"⟩
theorem rule_314e030b4cd6_19 (e : Evidence) :
    review check_314e030b4cd6_19 e = .matched ↔ confirmed check_314e030b4cd6_19 e :=
  matched_iff check_314e030b4cd6_19 e
example : tests check_314e030b4cd6_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
