import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第十三条（节选）　继续教育实行考核评估制度。
制度运行与推行核对
-/
def check_5b2e5c24f544_13 : Rule :=
  ⟨"继续教育", .stated, "", .operate, none, "考核评估制度"⟩
theorem rule_5b2e5c24f544_13 (e : Evidence) :
    review check_5b2e5c24f544_13 e = .matched ↔ confirmed check_5b2e5c24f544_13 e :=
  matched_iff check_5b2e5c24f544_13 e
example : tests check_5b2e5c24f544_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第十四条（节选）　对继续教育实行目标管理，
制度运行与推行核对
-/
def check_5b2e5c24f544_14 : Rule :=
  ⟨"对继续教育", .stated, "", .operate, none, "目标管理"⟩
theorem rule_5b2e5c24f544_14 (e : Evidence) :
    review check_5b2e5c24f544_14 e = .matched ↔ confirmed check_5b2e5c24f544_14 e :=
  matched_iff check_5b2e5c24f544_14 e
example : tests check_5b2e5c24f544_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第十九条（节选）　市人民政府建立专利保护维权援助机制，
制度建设动作核对
-/
def check_511dfeb2afa4_19 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "专利保护维权援助机制"⟩
theorem rule_511dfeb2afa4_19 (e : Evidence) :
    review check_511dfeb2afa4_19 e = .matched ↔ confirmed check_511dfeb2afa4_19 e :=
  matched_iff check_511dfeb2afa4_19 e
example : tests check_511dfeb2afa4_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第四条（节选）　养犬管理实行重点管理区和一般管理区分区管理制度。
制度运行与推行核对
-/
def check_b1f6bf4449de_4 : Rule :=
  ⟨"养犬管理", .stated, "", .operate, none, "重点管理区和一般管理区分区管理制度"⟩
theorem rule_b1f6bf4449de_4 (e : Evidence) :
    review check_b1f6bf4449de_4 e = .matched ↔ confirmed check_b1f6bf4449de_4 e :=
  matched_iff check_b1f6bf4449de_4 e
example : tests check_b1f6bf4449de_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第五十二条（节选）　本市建立健全城市更新社会公众参与机制，
制度建立和完善分项核对
-/
def check_ece0151f5db6_52 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "城市更新社会公众参与机制"⟩
theorem rule_ece0151f5db6_52 (e : Evidence) :
    review check_ece0151f5db6_52 e = .matched ↔ confirmed check_ece0151f5db6_52 e :=
  matched_iff check_ece0151f5db6_52 e
example : tests check_ece0151f5db6_52 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第六条（节选）　建筑垃圾实行源头减量目标管理，
制度运行与推行核对
-/
def check_93474a5f59a9_6 : Rule :=
  ⟨"建筑垃圾", .stated, "", .operate, none, "源头减量目标管理"⟩
theorem rule_93474a5f59a9_6 (e : Evidence) :
    review check_93474a5f59a9_6 e = .matched ↔ confirmed check_93474a5f59a9_6 e :=
  matched_iff check_93474a5f59a9_6 e
example : tests check_93474a5f59a9_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第七条（节选）　新建建设工程建筑垃圾实行限量管理，
制度运行与推行核对
-/
def check_93474a5f59a9_7 : Rule :=
  ⟨"新建建设工程建筑垃圾", .stated, "", .operate, none, "限量管理"⟩
theorem rule_93474a5f59a9_7 (e : Evidence) :
    review check_93474a5f59a9_7 e = .matched ↔ confirmed check_93474a5f59a9_7 e :=
  matched_iff check_93474a5f59a9_7 e
example : tests check_93474a5f59a9_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第十五条（节选）　用水实行总量控制和定额管理相结合的制度。
制度运行与推行核对
-/
def check_58721e56d333_15 : Rule :=
  ⟨"用水", .stated, "", .operate, none, "总量控制和定额管理相结合的制度"⟩
theorem rule_58721e56d333_15 (e : Evidence) :
    review check_58721e56d333_15 e = .matched ↔ confirmed check_58721e56d333_15 e :=
  matched_iff check_58721e56d333_15 e
example : tests check_58721e56d333_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第十三条（节选）　河道采砂实行许可证制度，
制度运行与推行核对
-/
def check_882f73f9d970_13 : Rule :=
  ⟨"河道采砂", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_882f73f9d970_13 (e : Evidence) :
    review check_882f73f9d970_13 e = .matched ↔ confirmed check_882f73f9d970_13 e :=
  matched_iff check_882f73f9d970_13 e
example : tests check_882f73f9d970_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
