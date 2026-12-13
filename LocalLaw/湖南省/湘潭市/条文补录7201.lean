import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《湘潭市中小学校园餐管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63
原文节选
第七条（节选）　学校应当实行集中用餐陪餐制度，
制度运行与推行核对
-/
def check_c987b08b0e09_7 : Rule :=
  ⟨"学校", .duty, "", .operate, none, "集中用餐陪餐制度"⟩
theorem rule_c987b08b0e09_7 (e : Evidence) :
    review check_c987b08b0e09_7 e = .matched ↔ confirmed check_c987b08b0e09_7 e :=
  matched_iff check_c987b08b0e09_7 e
example : tests check_c987b08b0e09_7 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文节选
第十条（节选）　韶山风景名胜区内推行红色旅游服务标准体系，
制度运行与推行核对
-/
def check_56c02e8356cb_10 : Rule :=
  ⟨"韶山风景名胜区内", .stated, "", .promote, none, "红色旅游服务标准体系"⟩
theorem rule_56c02e8356cb_10 (e : Evidence) :
    review check_56c02e8356cb_10 e = .matched ↔ confirmed check_56c02e8356cb_10 e :=
  matched_iff check_56c02e8356cb_10 e
example : tests check_56c02e8356cb_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文节选
第十五条（节选）　韶山市人民政府依法建立健全旅游经营者及其从业人员旅游领域信用记录制度。
制度建立和完善分项核对
-/
def check_56c02e8356cb_15 : Rule :=
  ⟨"韶山市人民政府", .stated, "依法", .establish, (some .strengthen), "旅游经营者及其从业人员旅游领域信用记录制度"⟩
theorem rule_56c02e8356cb_15 (e : Evidence) :
    review check_56c02e8356cb_15 e = .matched ↔ confirmed check_56c02e8356cb_15 e :=
  matched_iff check_56c02e8356cb_15 e
example : tests check_56c02e8356cb_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第二十一条（节选）　受益县（市、区）以上人民政府水行政、生态环境主管部门建立水量、水质信息共享机制，
制度建设动作核对
-/
def check_21aae30947d7_21 : Rule :=
  ⟨"受益县（市、区）以上人民政府水行政、生态环境主管部门", .stated, "", .establish, none, "水量、水质信息共享机制"⟩
theorem rule_21aae30947d7_21 (e : Evidence) :
    review check_21aae30947d7_21 e = .matched ↔ confirmed check_21aae30947d7_21 e :=
  matched_iff check_21aae30947d7_21 e
example : tests check_21aae30947d7_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
