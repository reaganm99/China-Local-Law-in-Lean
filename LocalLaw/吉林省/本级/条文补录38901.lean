import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第十五条（节选）　编纂出版地方志书、综合年鉴，要达到资料翔实准确，分类科学、领属得当，地方特色突出，审校、装祯、印刷符合出版要求的质量标准。
地方职责、权利范围及政策适用事项
-/
-- 编纂出版时逐一核对所列质量要求。第一项取「地方志书」这类主体或条件，第二项取「资料翔实准确」这类对应事项。
def listedPair_c89f8631037f_15 (scope item : String) : Bool :=
  (["地方志书", "综合年鉴"] : List String).contains scope && (["资料翔实准确", "分类科学", "领属得当", "地方特色突出"] : List String).contains item
theorem rule_c89f8631037f_15 (s i : String) :
    listedPair_c89f8631037f_15 s i = true ↔ s ∈ (["地方志书", "综合年鉴"] : List String) ∧ i ∈ (["资料翔实准确", "分类科学", "领属得当", "地方特色突出"] : List String) := by
  simp only [listedPair_c89f8631037f_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c89f8631037f_15 "地方志书" "资料翔实准确" = true := by decide
example : listedPair_c89f8631037f_15 "综合年鉴" "地方特色突出" = true := by decide
example : listedPair_c89f8631037f_15 "地方志书" "未列事项" = false := by decide
example : listedPair_c89f8631037f_15 "未列对象" "地方特色突出" = false := by decide

end LocalLaw.Supplement
