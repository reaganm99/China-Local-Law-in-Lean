import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第八条（节选）　旅游文化主管部门应当根据东坡文化资源保护利用规划和保护名录，会同有关部门分类制定东坡文化资源保护利用方案并组织实施。
并列行为核对
-/
def check_8065ca860bdc_8 : Rule := ⟨"旅游文化主管部门", "根据东坡文化资源保护利用规划和保护名录，会同有关部门分类制定东坡文化资源保护利用方案", .none, "组织实施"⟩
theorem rule_8065ca860bdc_8 (e : Evidence) :
    review check_8065ca860bdc_8 e = .met ↔ fulfilled check_8065ca860bdc_8 e :=
  met_iff check_8065ca860bdc_8 e
example : tests check_8065ca860bdc_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第二十五条（节选）　市镇人民政府、办事处应当将所属部门行使的行政职权及其依据、行使主体、运行流程和相应责任，以权责清单形式向社会公布，并实施动态调整。
并列行为核对
-/
def check_ad6a04e1e67a_25 : Rule := ⟨"市镇人民政府、办事处", "将所属部门行使的行政职权及其依据、行使主体、运行流程和相应责任，以权责清单形式向社会公布", .none, "实施动态调整"⟩
theorem rule_ad6a04e1e67a_25 (e : Evidence) :
    review check_ad6a04e1e67a_25 e = .met ↔ fulfilled check_ad6a04e1e67a_25 e :=
  met_iff check_ad6a04e1e67a_25 e
example : tests check_ad6a04e1e67a_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第五十六条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_739ad2d3b121_56 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_739ad2d3b121_56 (e : Evidence) :
    review check_739ad2d3b121_56 e = .met ↔ fulfilled check_739ad2d3b121_56 e :=
  met_iff check_739ad2d3b121_56 e
example : tests check_739ad2d3b121_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
