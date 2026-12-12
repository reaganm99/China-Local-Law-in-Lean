import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第三条（节选）　在古城范围内居住和从事保护、管理、利用及其他活动，应当遵守本条例。
遵守执行核对
-/
def check_be6abbd573cf_3 : Rule := ⟨"在古城范围内居住和从事保护、管理、利用及其他活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_be6abbd573cf_3 (e : Evidence) :
    review check_be6abbd573cf_3 e = .unmet ↔ gap check_be6abbd573cf_3 e :=
  gap_iff check_be6abbd573cf_3 e
example : tests check_be6abbd573cf_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第二十二条（节选）　重度污染天气条件下，相关单位应当根据市人民政府发布的重污染天气预警等级和应对预案，采取停止工地土石方作业和建筑物拆除施工等扬尘管理控制应对措施。
办理依据核对
-/
def check_7c25b2964ba1_22 : Rule := ⟨"重度污染天气条件下，相关单位", none, .basedOn, "市人民政府发布的重污染天气预警等级和应对预案",
    "市人民政府发布的重污染天气预警等级和应对预案", [], some "采取停止工地土石方作业和建筑物拆除施工等扬尘管理控制应对措施"⟩
theorem rule_7c25b2964ba1_22 (e : Evidence) :
    review check_7c25b2964ba1_22 e = .unmet ↔ gap check_7c25b2964ba1_22 e :=
  gap_iff check_7c25b2964ba1_22 e
example : tests check_7c25b2964ba1_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第三条（节选）　沮漳河流域保护应当坚持生态优先、绿色发展、统筹协调、系统治理、公众参与、损害担责的原则。
原则适用核对
-/
def check_eec162da5149_3 : Rule := ⟨"沮漳河流域保护", none, .principle, "生态优先、绿色发展、统筹协调、系统治理、公众参与、损害担责的原则",
    "生态优先、绿色发展、统筹协调、系统治理、公众参与、损害担责的原则", [], none⟩
theorem rule_eec162da5149_3 (e : Evidence) :
    review check_eec162da5149_3 e = .unmet ↔ gap check_eec162da5149_3 e :=
  gap_iff check_eec162da5149_3 e
example : tests check_eec162da5149_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
