import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第三条（节选）　本条例所称农产品气候品质评价，是指依据相关技术标准和规范，对特定区域内影响农产品品质的气候条件进行评定的活动。
地方文件明列术语与完整释义
-/
def check_d1fd2b37119a_3 : Rule :=
  ⟨"农产品气候品质评价", "依据相关技术标准和规范，对特定区域内影响农产品品质的气候条件进行评定的活动"⟩
theorem rule_d1fd2b37119a_3 (e : Review) :
    assess check_d1fd2b37119a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d1fd2b37119a_3.term = .yes ∧
      ((e.description check_d1fd2b37119a_3.meaning = .yes ∧ e.usage check_d1fd2b37119a_3.term = .no) ∨
       (e.description check_d1fd2b37119a_3.meaning = .no ∧ e.usage check_d1fd2b37119a_3.term = .yes)) :=
  conflict_iff check_d1fd2b37119a_3 e
example : tests check_d1fd2b37119a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第三条（节选）　本条例所称涉案物价格鉴证，是指对诉讼、行政执法（执纪）、仲裁、执行案件和刑事案件侦查过程中涉及的各类有形财产、无形资产进行的价格鉴定、价格认证或者价格评估行为。
地方文件明列术语与完整释义
-/
def check_70c73e77f330_3 : Rule :=
  ⟨"涉案物价格鉴证", "对诉讼、行政执法（执纪）、仲裁、执行案件和刑事案件侦查过程中涉及的各类有形财产、无形资产进行的价格鉴定、价格认证或者价格评估行为"⟩
theorem rule_70c73e77f330_3 (e : Review) :
    assess check_70c73e77f330_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_70c73e77f330_3.term = .yes ∧
      ((e.description check_70c73e77f330_3.meaning = .yes ∧ e.usage check_70c73e77f330_3.term = .no) ∨
       (e.description check_70c73e77f330_3.meaning = .no ∧ e.usage check_70c73e77f330_3.term = .yes)) :=
  conflict_iff check_70c73e77f330_3 e
example : tests check_70c73e77f330_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
