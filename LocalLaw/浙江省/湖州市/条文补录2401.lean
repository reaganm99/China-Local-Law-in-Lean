import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第三十五条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_1a654801c6bd_35 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_1a654801c6bd_35 (e : Evidence) :
    review check_1a654801c6bd_35 e = .missing ↔ gap check_1a654801c6bd_35 e :=
  gap_iff check_1a654801c6bd_35 e
example : tests check_1a654801c6bd_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第二十四条（节选）　配套新建的农贸市场应当按照规划与主体工程同步设计、同步建设、同步交付。
文件送达要求
-/
def check_772446791586_24 : Rule := ⟨"配套新建的农贸市场", none, "按照规划与主体工程同步设计、同步建设、同步", none, .deliver, "交付", ""⟩
theorem rule_772446791586_24 (e : Evidence) :
    review check_772446791586_24 e = .missing ↔ gap check_772446791586_24 e :=
  gap_iff check_772446791586_24 e
example : tests check_772446791586_24 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
