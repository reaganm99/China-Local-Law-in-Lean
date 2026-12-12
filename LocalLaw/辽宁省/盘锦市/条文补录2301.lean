import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第十七条（节选）　湿地保护名录应当明确湿地的名称、类型、保护级别、保护范围、管理单位及联系方式等事项，并在保护标志上标明。
并列行为核对
-/
def check_5cacc39e9402_17 : Rule := ⟨"湿地保护名录", "明确湿地的名称、类型、保护级别、保护范围、管理单位及联系方式等事项", .none, "在保护标志上标明"⟩
theorem rule_5cacc39e9402_17 (e : Evidence) :
    review check_5cacc39e9402_17 e = .met ↔ fulfilled check_5cacc39e9402_17 e :=
  met_iff check_5cacc39e9402_17 e
example : tests check_5cacc39e9402_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第三十条（节选）　各行业协会，应当通过行业自律规范引导、制定本行业生活垃圾分类和减量工作方案并组织实施，
并列行为核对
-/
def check_89320eefb500_30 : Rule := ⟨"各行业协会，", "通过行业自律规范引导、制定本行业生活垃圾分类和减量工作方案", .none, "组织实施"⟩
theorem rule_89320eefb500_30 (e : Evidence) :
    review check_89320eefb500_30 e = .met ↔ fulfilled check_89320eefb500_30 e :=
  met_iff check_89320eefb500_30 e
example : tests check_89320eefb500_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
