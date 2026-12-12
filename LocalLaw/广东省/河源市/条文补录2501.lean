import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第五条（节选）　农业农村、发展改革、科学技术、财政、自然资源、生态环境、水行政、市场监督管理、国有资产监督管理、文化广电旅游体育、林业、商务、住房城乡建设、教育、金融、统计等有关主管部门应当按照各自职责做好农业气候资源保护和开发利用相关工作。
行动与明示依据核对
-/
def check_efb98bcf45d6_5 : Rule := ⟨"农业农村、发展改革、科学技术、财政、自然资源、生态环境、水行政、市场监督管理、国有资产监督管理、文化广电旅游体育、林业、商务、住房城乡建设、教育、金融、统计等有关主管部门", .reference, "按照各自职责", "做好农业气候资源保护和开发利用相关工作"⟩
theorem rule_efb98bcf45d6_5 (e : Evidence) :
    review check_efb98bcf45d6_5 e = .met ↔ fulfilled check_efb98bcf45d6_5 e :=
  met_iff check_efb98bcf45d6_5 e
example : tests check_efb98bcf45d6_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第十四条（节选）　农村公共场所以及确实不具备上门分类收集条件的地方，村民委员会应当合理设置生活垃圾分类投放点和分类收集容器。
办理程度核对
-/
def check_c1ef0ed3419a_14 : Rule := ⟨"农村公共场所以及确实不具备上门分类收集条件的地方，村民委员会", .quality, "合理", "设置生活垃圾分类投放点和分类收集容器"⟩
theorem rule_c1ef0ed3419a_14 (e : Evidence) :
    review check_c1ef0ed3419a_14 e = .met ↔ fulfilled check_c1ef0ed3419a_14 e :=
  met_iff check_c1ef0ed3419a_14 e
example : tests check_c1ef0ed3419a_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第二十条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_e7f25b64f67b_20 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_e7f25b64f67b_20 (e : Evidence) :
    review check_e7f25b64f67b_20 e = .met ↔ fulfilled check_e7f25b64f67b_20 e :=
  met_iff check_e7f25b64f67b_20 e
example : tests check_e7f25b64f67b_20 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第七条（节选）　各级河湖长应当依法履行职责，
行动合法性核对
-/
def check_55b6f8f85cc9_7 : Rule := ⟨"各级河湖长", .lawful, "依法", "履行职责"⟩
theorem rule_55b6f8f85cc9_7 (e : Evidence) :
    review check_55b6f8f85cc9_7 e = .met ↔ fulfilled check_55b6f8f85cc9_7 e :=
  met_iff check_55b6f8f85cc9_7 e
example : tests check_55b6f8f85cc9_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第五条（节选）　新闻媒体应当积极开展电力设施保护、安全用电、节约用电、绿色用电公益宣传，
办理程度核对
-/
def check_b7c49c099cb0_5 : Rule := ⟨"新闻媒体", .quality, "积极", "开展电力设施保护、安全用电、节约用电、绿色用电公益宣传"⟩
theorem rule_b7c49c099cb0_5 (e : Evidence) :
    review check_b7c49c099cb0_5 e = .met ↔ fulfilled check_b7c49c099cb0_5 e :=
  met_iff check_b7c49c099cb0_5 e
example : tests check_b7c49c099cb0_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
