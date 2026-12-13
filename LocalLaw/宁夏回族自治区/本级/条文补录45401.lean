import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第四十八条（节选）　自治区坚持绿色低碳循环发展,加快供给侧结构性改革和新旧动能转换，优化生产要素配置，加大科技创新投入力度，推动制造业高质量发展和资源型产业转型，推进产业向高端化、绿色化、智能化、融合化方向发展，构建特色优势现代产业体系。
地方立法依据及事项（链接取显示文字）
-/
-- 只列自治区绿色低碳循环发展中的三个工作要求，档案链接仅取显示文字。第一项取「自治区」这类主体或条件，第二项取「优化生产要素配置」这类对应事项。
def listedPair_14ccc0c73646_48 (scope item : String) : Bool :=
  (["自治区"] : List String).contains scope && (["优化生产要素配置", "加大科技创新投入力度", "推动制造业高质量发展和资源型产业转型"] : List String).contains item
theorem rule_14ccc0c73646_48 (s i : String) :
    listedPair_14ccc0c73646_48 s i = true ↔ s ∈ (["自治区"] : List String) ∧ i ∈ (["优化生产要素配置", "加大科技创新投入力度", "推动制造业高质量发展和资源型产业转型"] : List String) := by
  simp only [listedPair_14ccc0c73646_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_14ccc0c73646_48 "自治区" "优化生产要素配置" = true := by decide
example : listedPair_14ccc0c73646_48 "自治区" "推动制造业高质量发展和资源型产业转型" = true := by decide
example : listedPair_14ccc0c73646_48 "自治区" "未列事项" = false := by decide
example : listedPair_14ccc0c73646_48 "未列对象" "推动制造业高质量发展和资源型产业转型" = false := by decide

end LocalLaw.Supplement
