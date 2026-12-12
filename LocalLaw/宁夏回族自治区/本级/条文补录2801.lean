import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第三十三条（节选）　财政经济委员会进行初审时，应当邀请自治区人民代表大会代表参加，
邀请职责核对
-/
def check_86c365e18969_33 : Rule := ⟨"财政经济委员会进行初审时，", .procedure, "邀请", "自治区人民代表大会代表参加"⟩
theorem rule_86c365e18969_33 (e : Evidence) :
    review check_86c365e18969_33 e = .met ↔ fulfilled check_86c365e18969_33 e :=
  met_iff check_86c365e18969_33 e
example : tests check_86c365e18969_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第五十三条（节选）　县级以上人民政府应当支持单位和个人开展生态环境保护和治理、资源能源节约集约利用、灾害预防和应对、黄河文化遗产保护等领域的科学技术研究，
支持职责核对
-/
def check_14ccc0c73646_53 : Rule := ⟨"县级以上人民政府", .assistance, "支持", "单位和个人开展生态环境保护和治理、资源能源节约集约利用、灾害预防和应对、黄河文化遗产保护等领域的科学技术研究"⟩
theorem rule_14ccc0c73646_53 (e : Evidence) :
    review check_14ccc0c73646_53 e = .met ↔ fulfilled check_14ccc0c73646_53 e :=
  met_iff check_14ccc0c73646_53 e
example : tests check_14ccc0c73646_53 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
