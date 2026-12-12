import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《湘潭市中小学校园餐管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63
原文节选
第六条（节选）　采购结果应当向社会公示，
公示公开要求
-/
def check_c987b08b0e09_6 : Rule := ⟨"采购结果", none, "向社会", none, .publish, "公示", ""⟩
theorem rule_c987b08b0e09_6 (e : Evidence) :
    review check_c987b08b0e09_6 e = .missing ↔ gap check_c987b08b0e09_6 e :=
  gap_iff check_c987b08b0e09_6 e
example : tests check_c987b08b0e09_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第九条（节选）　城市管理行政主管部门、住房和城乡建设行政主管部门应当公布举报方式，
公示公开要求
-/
def check_082a4fa46c50_9 : Rule := ⟨"城市管理行政主管部门、住房和城乡建设行政主管部门", none, "", none, .publish, "公布", "举报方式"⟩
theorem rule_082a4fa46c50_9 (e : Evidence) :
    review check_082a4fa46c50_9 e = .missing ↔ gap check_082a4fa46c50_9 e :=
  gap_iff check_082a4fa46c50_9 e
example : tests check_082a4fa46c50_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第七条（节选）　委托行政机关和韶灌局应当将委托书向社会公布。
公示公开要求
-/
def check_21aae30947d7_7 : Rule := ⟨"委托行政机关和韶灌局", none, "将委托书", some "向社会", .publish, "公布", ""⟩
theorem rule_21aae30947d7_7 (e : Evidence) :
    review check_21aae30947d7_7 e = .missing ↔ gap check_21aae30947d7_7 e :=
  gap_iff check_21aae30947d7_7 e
example : tests check_21aae30947d7_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
