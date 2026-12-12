import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第三条（节选）　在本市行政区域内管理、开办市场和在市场内从事商品交易或者服务活动的公民、法人和其他组织，应当遵守本条例。
遵守执行核对
-/
def check_301cf70e3713_3 : Rule := ⟨"在本市行政区域内管理、开办市场和在市场内从事商品交易或者服务活动的公民、法人和其他组织，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_301cf70e3713_3 (e : Evidence) :
    review check_301cf70e3713_3 e = .unmet ↔ gap check_301cf70e3713_3 e :=
  gap_iff check_301cf70e3713_3 e
example : tests check_301cf70e3713_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第六条（节选）　服务项目的选址应当符合建设工程的使用功能和环境保护的要求。
符合要求核对
-/
def check_6fe909cd165b_6 : Rule := ⟨"服务项目的选址", none, .matchRule, "建设工程的使用功能和环境保护的要求",
    "建设工程的使用功能和环境保护的要求", [], none⟩
theorem rule_6fe909cd165b_6 (e : Evidence) :
    review check_6fe909cd165b_6 e = .unmet ↔ gap check_6fe909cd165b_6 e :=
  gap_iff check_6fe909cd165b_6 e
example : tests check_6fe909cd165b_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
