import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第二十七条（节选）　行业管理部门对地下管线运行维护实施监督管理，
制度运行与推行核对
-/
def check_c7fd25d443ef_27 : Rule :=
  ⟨"行业管理部门对地下管线运行维护", .stated, "", .implement, none, "监督管理"⟩
theorem rule_c7fd25d443ef_27 (e : Evidence) :
    review check_c7fd25d443ef_27 e = .matched ↔ confirmed check_c7fd25d443ef_27 e :=
  matched_iff check_c7fd25d443ef_27 e
example : tests check_c7fd25d443ef_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第二十三条（节选）　建筑垃圾实行统一管理，
制度运行与推行核对
-/
def check_a8d377d02356_23 : Rule :=
  ⟨"建筑垃圾", .stated, "", .operate, none, "统一管理"⟩
theorem rule_a8d377d02356_23 (e : Evidence) :
    review check_a8d377d02356_23 e = .matched ↔ confirmed check_a8d377d02356_23 e :=
  matched_iff check_a8d377d02356_23 e
example : tests check_a8d377d02356_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第四条（节选）　市、区县建立志愿服务工作协调机制。
制度建设动作核对
-/
def check_f9c9473f78d8_4 : Rule :=
  ⟨"市、区县", .stated, "", .establish, none, "志愿服务工作协调机制"⟩
theorem rule_f9c9473f78d8_4 (e : Evidence) :
    review check_f9c9473f78d8_4 e = .matched ↔ confirmed check_f9c9473f78d8_4 e :=
  matched_iff check_f9c9473f78d8_4 e
example : tests check_f9c9473f78d8_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第三十三条（节选）　用水总量控制实行规划期用水控制指标与年度用水控制指标管理相结合的制度。
制度运行与推行核对
-/
def check_dc53312064fc_33 : Rule :=
  ⟨"用水总量控制", .stated, "", .operate, none, "规划期用水控制指标与年度用水控制指标管理相结合的制度"⟩
theorem rule_dc53312064fc_33 (e : Evidence) :
    review check_dc53312064fc_33 e = .matched ↔ confirmed check_dc53312064fc_33 e :=
  matched_iff check_dc53312064fc_33 e
example : tests check_dc53312064fc_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第七十七条（节选）　本市建立健全人民调解、行业调解、行政调解、司法调解构成的多元纠纷解决机制，
制度建立和完善分项核对
-/
def check_a19fcb1ab656_77 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "人民调解、行业调解、行政调解、司法调解构成的多元纠纷解决机制"⟩
theorem rule_a19fcb1ab656_77 (e : Evidence) :
    review check_a19fcb1ab656_77 e = .matched ↔ confirmed check_a19fcb1ab656_77 e :=
  matched_iff check_a19fcb1ab656_77 e
example : tests check_a19fcb1ab656_77 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
