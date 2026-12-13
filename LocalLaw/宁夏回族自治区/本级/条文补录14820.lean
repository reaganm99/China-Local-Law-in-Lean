import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第五条（节选）　检察、监察机关办理举报案件必须执行《中华人民共和国刑事诉讼法》和《中华人民共和国行政监察条例》中关于回避的规定。
遵守执行核对
-/
def check_f69ec1744fd5_5 : Rule := ⟨"检察、监察机关办理举报案件", none, .observe, "《中华人民共和国刑事诉讼法》和《中华人民共和国行政监察条例》中关于回避的规定",
    "《中华人民共和国刑事诉讼法》和《中华人民共和国行政监察条例》中关于回避的规定", [], none⟩
theorem rule_f69ec1744fd5_5 (e : Evidence) :
    review check_f69ec1744fd5_5 e = .unmet ↔ gap check_f69ec1744fd5_5 e :=
  gap_iff check_f69ec1744fd5_5 e
example : tests check_f69ec1744fd5_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第九条（节选）　受民政部门委托或者批准的寄养未成年人的家庭，应当根据寄养协议，保障被寄养未成年人的合法权益。
办理依据核对
-/
def check_73080d1649fa_9 : Rule := ⟨"受民政部门委托或者批准的寄养未成年人的家庭，", none, .basedOn, "寄养协议",
    "寄养协议", [], some "保障被寄养未成年人的合法权益"⟩
theorem rule_73080d1649fa_9 (e : Evidence) :
    review check_73080d1649fa_9 e = .unmet ↔ gap check_73080d1649fa_9 e :=
  gap_iff check_73080d1649fa_9 e
example : tests check_73080d1649fa_9 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
