import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第三十三条（节选）　交通运输、邮政、电信、医药卫生、食品和粮食供应、工程建筑、能源化工、大型水利设施、民用核设施、新闻媒体、国防科研生产和市政设施保障等依法担负国防勤务的单位，应当按照专业对口、人员精干、应急有效的原则组建专业保障队伍，定期组织训练、演练，配备相关专业技术装备器材，提高快速动员和遂行国防勤务能力。
公共政策、机构分工与行政管理事项
-/
-- 仅核对法律明列的组织原则。第一项取「依法担负国防勤务的单位」这类主体或条件，第二项取「专业对口」这类对应事项。
def listedPair_d3a595e3c30e_33 (scope item : String) : Bool :=
  (["依法担负国防勤务的单位"] : List String).contains scope && (["专业对口", "人员精干", "应急有效"] : List String).contains item
theorem rule_d3a595e3c30e_33 (s i : String) :
    listedPair_d3a595e3c30e_33 s i = true ↔ s ∈ (["依法担负国防勤务的单位"] : List String) ∧ i ∈ (["专业对口", "人员精干", "应急有效"] : List String) := by
  simp only [listedPair_d3a595e3c30e_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d3a595e3c30e_33 "依法担负国防勤务的单位" "专业对口" = true := by decide
example : listedPair_d3a595e3c30e_33 "依法担负国防勤务的单位" "应急有效" = true := by decide
example : listedPair_d3a595e3c30e_33 "依法担负国防勤务的单位" "未列事项" = false := by decide
example : listedPair_d3a595e3c30e_33 "未列对象" "应急有效" = false := by decide

end LocalLaw.Supplement
