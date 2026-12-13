import Std

/- 《汉中市养犬管理条例》
汉中市人民代表大会常务委员会 · 索引公布日 2021-08-02，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
-/

namespace LocalLaw.«陕西省».«汉中市».«汉中市养犬管理条例»

/- 原文
第二十四条　发现狂犬病染疫犬只或者疑似染疫犬只，应当依照《中华人民共和国动物防疫法》的有关规定报告和控制。
-/

/- 第二十四条报告义务及触发条件。发现者发现属于外部已判定的染疫或疑似染疫类别的犬只，应依《中华人民共和国动物防疫法》有关规定报告。 -/
def article24ReportRequired (discovered confirmed suspected : Bool) : Bool :=
  discovered && (confirmed || suspected)

theorem article24_report_required_iff (discovered confirmed suspected : Bool) :
    article24ReportRequired discovered confirmed suspected = true ↔
      discovered = true ∧ (confirmed = true ∨ suspected = true) := by
  cases discovered <;> cases confirmed <;> cases suspected <;> decide

example : article24ReportRequired true true false = true := by decide
example : article24ReportRequired true false true = true := by decide
example : article24ReportRequired false true false = false := by decide
example : article24ReportRequired true false false = false := by decide

end LocalLaw.«陕西省».«汉中市».«汉中市养犬管理条例»
