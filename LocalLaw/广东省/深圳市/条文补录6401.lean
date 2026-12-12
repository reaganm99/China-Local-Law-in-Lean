import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第三十四条（节选）　鼓励农产品批发市场、农贸市场、大型超市、食堂、餐饮单位以及有条件的住宅区安装符合标准的厨余垃圾处理装置，进行就地处理。
单项政策用词核对
-/
def check_c9757f2a337c_34 : Rule :=
  ⟨"", "农产品批发市场、农贸市场、大型超市、食堂、餐饮单位以及有条件的住宅区安装符合标准的厨余垃圾处理装置，进行就地处理", .encourage, none⟩
theorem rule_c9757f2a337c_34 (e : Evidence) (t : Term) :
    review check_c9757f2a337c_34 e t = .stated ↔
    e.applies check_c9757f2a337c_34 = .yes ∧ e.matchesTopic check_c9757f2a337c_34 = .yes ∧
    (t = check_c9757f2a337c_34.main ∨ check_c9757f2a337c_34.paired = some t) :=
  stated_iff check_c9757f2a337c_34 e t
example : tests check_c9757f2a337c_34 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
