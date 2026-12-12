import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第五十一条（节选）　县级以上人民政府自然资源主管部门、农业农村主管部门应当按照职责分工，开展监督检查工作，
明示办理依据核对
-/
def check_c35184502caf_51 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门、农业农村主管部门应当", false, "按照职责分工", "开展监督检查工作", .division, false⟩
theorem rule_c35184502caf_51 (e : Evidence) :
    review check_c35184502caf_51 e = .met ↔ observed check_c35184502caf_51 e :=
  met_iff check_c35184502caf_51 e
example : tests check_c35184502caf_51 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第十条（节选）　实行排污许可管理的企业事业单位和其他生产经营者，应当按照规定取得排污许可证，
明示办理依据核对
-/
def check_97badc8bd6e7_10 : Rule :=
  ⟨"实行排污许可管理的企业事业单位和其他生产经营者，应当", false, "按照规定", "取得排污许可证", .rules, false⟩
theorem rule_97badc8bd6e7_10 (e : Evidence) :
    review check_97badc8bd6e7_10 e = .met ↔ observed check_97badc8bd6e7_10 e :=
  met_iff check_97badc8bd6e7_10 e
example : tests check_97badc8bd6e7_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第二十八条（节选）　县级以上人民政府价格主管部门、审计机关和人民银行等有权机关，应当按照各自职责，加强对政府非税收入管理的监督检查，
明示办理依据核对
-/
def check_c6a58f4084db_28 : Rule :=
  ⟨"县级以上人民政府价格主管部门、审计机关和人民银行等有权机关，应当", false, "按照各自职责", "加强对政府非税收入管理的监督检查", .division, false⟩
theorem rule_c6a58f4084db_28 (e : Evidence) :
    review check_c6a58f4084db_28 e = .met ↔ observed check_c6a58f4084db_28 e :=
  met_iff check_c6a58f4084db_28 e
example : tests check_c6a58f4084db_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第二十三条（节选）　在通航水域发生沉船、沉物，有关人员应当按照规定立即设置标志，
明示办理依据核对
-/
def check_05babb19b552_23 : Rule :=
  ⟨"在通航水域发生沉船、沉物，有关人员应当", false, "按照规定", "立即设置标志", .rules, false⟩
theorem rule_05babb19b552_23 (e : Evidence) :
    review check_05babb19b552_23 e = .met ↔ observed check_05babb19b552_23 e :=
  met_iff check_05babb19b552_23 e
example : tests check_05babb19b552_23 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
