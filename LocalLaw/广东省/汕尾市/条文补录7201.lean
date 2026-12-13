import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第六条（节选）　市人民政府建立品清湖生态环境保护工作协调联动机制，
制度建设动作核对
-/
def check_413127287423_6 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "品清湖生态环境保护工作协调联动机制"⟩
theorem rule_413127287423_6 (e : Evidence) :
    review check_413127287423_6 e = .matched ↔ confirmed check_413127287423_6 e :=
  matched_iff check_413127287423_6 e
example : tests check_413127287423_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第十四条（节选）　生活垃圾分类投放管理实行责任人制度。
制度运行与推行核对
-/
def check_6bcbf1f710e4_14 : Rule :=
  ⟨"生活垃圾分类投放管理", .stated, "", .operate, none, "责任人制度"⟩
theorem rule_6bcbf1f710e4_14 (e : Evidence) :
    review check_6bcbf1f710e4_14 e = .matched ↔ confirmed check_6bcbf1f710e4_14 e :=
  matched_iff check_6bcbf1f710e4_14 e
example : tests check_6bcbf1f710e4_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第七条（节选）　生态环境主管部门对本行政区域的扬尘污染防治实施统一监督管理，
制度运行与推行核对
-/
def check_6f3808e8ec6e_7 : Rule :=
  ⟨"生态环境主管部门对本行政区域的扬尘污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_6f3808e8ec6e_7 (e : Evidence) :
    review check_6f3808e8ec6e_7 e = .matched ↔ confirmed check_6f3808e8ec6e_7 e :=
  matched_iff check_6f3808e8ec6e_7 e
example : tests check_6f3808e8ec6e_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第七条（节选）　市、县级人民政府建立健全水生态环境保护工作协调机制，
制度建立和完善分项核对
-/
def check_bf13a5c89a4c_7 : Rule :=
  ⟨"市、县级人民政府", .stated, "", .establish, (some .strengthen), "水生态环境保护工作协调机制"⟩
theorem rule_bf13a5c89a4c_7 (e : Evidence) :
    review check_bf13a5c89a4c_7 e = .matched ↔ confirmed check_bf13a5c89a4c_7 e :=
  matched_iff check_bf13a5c89a4c_7 e
example : tests check_bf13a5c89a4c_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第十九条（节选）　红色资源保护建立保护责任人制度。
制度建设动作核对
-/
def check_af3e5da15d36_19 : Rule :=
  ⟨"红色资源保护", .stated, "", .establish, none, "保护责任人制度"⟩
theorem rule_af3e5da15d36_19 (e : Evidence) :
    review check_af3e5da15d36_19 e = .matched ↔ confirmed check_af3e5da15d36_19 e :=
  matched_iff check_af3e5da15d36_19 e
example : tests check_af3e5da15d36_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
