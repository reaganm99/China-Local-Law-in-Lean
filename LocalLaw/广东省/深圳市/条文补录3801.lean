import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第二十六条（节选）　建筑废弃物的运输应当遵守相关规定。
遵守执行核对
-/
def check_520bbccb31f3_26 : Rule := ⟨"建筑废弃物的运输", none, .observe, "相关规定",
    "相关规定", [], none⟩
theorem rule_520bbccb31f3_26 (e : Evidence) :
    review check_520bbccb31f3_26 e = .unmet ↔ gap check_520bbccb31f3_26 e :=
  gap_iff check_520bbccb31f3_26 e
example : tests check_520bbccb31f3_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文节选
第二十条（节选）　禽屠宰场的规划和建设应当遵守本条例第六条、第九条的规定。
遵守执行核对
-/
def check_202d958cc967_20 : Rule := ⟨"禽屠宰场的规划和建设", none, .observe, "本条例第六条、第九条的规定",
    "本条例第六条、第九条的规定", [], none⟩
theorem rule_202d958cc967_20 (e : Evidence) :
    review check_202d958cc967_20 e = .unmet ↔ gap check_202d958cc967_20 e :=
  gap_iff check_202d958cc967_20 e
example : tests check_202d958cc967_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第二十三条（节选）　职业训练机构聘任的教师，应当符合国家规定的职业资格教育教师任职条件。
符合要求核对
-/
def check_7dfff63d680e_23 : Rule := ⟨"职业训练机构聘任的教师，", none, .matchRule, "国家规定的职业资格教育教师任职条件",
    "国家规定的职业资格教育教师任职条件", [], none⟩
theorem rule_7dfff63d680e_23 (e : Evidence) :
    review check_7dfff63d680e_23 e = .unmet ↔ gap check_7dfff63d680e_23 e :=
  gap_iff check_7dfff63d680e_23 e
example : tests check_7dfff63d680e_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
