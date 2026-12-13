import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第二十五条（节选）　本办法下列用语的含义：新生儿疾病筛查，是指运用实验室手段对新生儿进行检测，从中发现导致儿童体格发育和智力发育障碍的先天性、遗传性内分泌及代谢缺陷性疾病，以达到早期诊断、早期治疗的目的。
管理制度、保护对象和法定职责的列举范围
-/
-- 只核对本办法对新生儿疾病筛查明示的两个目的，不判断个人情况。第一项取「新生儿疾病筛查」这类主体或条件，第二项取「早期诊断」这类对应事项。
def listedPair_66e0ce365311_25 (scope item : String) : Bool :=
  (["新生儿疾病筛查"] : List String).contains scope && (["早期诊断", "早期治疗"] : List String).contains item
theorem rule_66e0ce365311_25 (s i : String) :
    listedPair_66e0ce365311_25 s i = true ↔ s ∈ (["新生儿疾病筛查"] : List String) ∧ i ∈ (["早期诊断", "早期治疗"] : List String) := by
  simp only [listedPair_66e0ce365311_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_66e0ce365311_25 "新生儿疾病筛查" "早期诊断" = true := by decide
example : listedPair_66e0ce365311_25 "新生儿疾病筛查" "早期治疗" = true := by decide
example : listedPair_66e0ce365311_25 "新生儿疾病筛查" "未列事项" = false := by decide
example : listedPair_66e0ce365311_25 "未列对象" "早期治疗" = false := by decide

end LocalLaw.Supplement
