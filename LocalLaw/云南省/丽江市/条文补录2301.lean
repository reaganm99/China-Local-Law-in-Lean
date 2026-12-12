import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第十四条（节选）　拟提交市人民代表大会及其常务委员会审议的地方性法规草案，提案人在提出地方性法规案前，应当对其必要性、合法性、可行性进行论证并提交论证报告。
并列行为核对
-/
def check_ce7feb9a3e25_14 : Rule := ⟨"拟提交市人民代表大会及其常务委员会审议的地方性法规草案，提案人在提出地方性法规案前，", "对其必要性、合法性、可行性进行论证", .none, "提交论证报告"⟩
theorem rule_ce7feb9a3e25_14 (e : Evidence) :
    review check_ce7feb9a3e25_14 e = .met ↔ fulfilled check_ce7feb9a3e25_14 e :=
  met_iff check_ce7feb9a3e25_14 e
example : tests check_ce7feb9a3e25_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第十九条（节选）　网络交易平台经营者应当要求申请进入平台从事旅游经营活动的经营者提交其身份、地址、联系方式、行政许可等真实信息，进行核验、登记，建立登记档案，并定期核验更新。
并列时效核对
-/
def check_d62a4ddcdbe3_19 : Rule := ⟨"网络交易平台经营者", "要求申请进入平台从事旅游经营活动的经营者提交其身份、地址、联系方式、行政许可等真实信息，进行核验、登记，建立登记档案", .timing "定期", "核验更新"⟩
theorem rule_d62a4ddcdbe3_19 (e : Evidence) :
    review check_d62a4ddcdbe3_19 e = .met ↔ fulfilled check_d62a4ddcdbe3_19 e :=
  met_iff check_d62a4ddcdbe3_19 e
example : tests check_d62a4ddcdbe3_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
