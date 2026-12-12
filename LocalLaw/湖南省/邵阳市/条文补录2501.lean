import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第四十三条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_75fba41cc3e6_43 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_75fba41cc3e6_43 (e : Evidence) :
    review check_75fba41cc3e6_43 e = .met ↔ fulfilled check_75fba41cc3e6_43 e :=
  met_iff check_75fba41cc3e6_43 e
example : tests check_75fba41cc3e6_43 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第十一条（节选）　建设单位必须按照批准的设计方案进行施工。
行动与明示依据核对
-/
def check_20e99a3c1324_11 : Rule := ⟨"建设单位", .reference, "按照批准的设计方案", "进行施工"⟩
theorem rule_20e99a3c1324_11 (e : Evidence) :
    review check_20e99a3c1324_11 e = .met ↔ fulfilled check_20e99a3c1324_11 e :=
  met_iff check_20e99a3c1324_11 e
example : tests check_20e99a3c1324_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第二十六条（节选）　广播、电视、报刊、网络平台和手机客户端等大众传播媒介应当积极开展文明行为宣传工作，
办理程度核对
-/
def check_e495f8387536_26 : Rule := ⟨"广播、电视、报刊、网络平台和手机客户端等大众传播媒介", .quality, "积极", "开展文明行为宣传工作"⟩
theorem rule_e495f8387536_26 (e : Evidence) :
    review check_e495f8387536_26 e = .met ↔ fulfilled check_e495f8387536_26 e :=
  met_iff check_e495f8387536_26 e
example : tests check_e495f8387536_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邵阳市武冈历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7e1efc795a
原文节选
第九条（节选）　武冈市人民政府应当依法编制武冈城墙保护规划，
行动合法性核对
-/
def check_18fa914de3e6_9 : Rule := ⟨"武冈市人民政府", .lawful, "依法", "编制武冈城墙保护规划"⟩
theorem rule_18fa914de3e6_9 (e : Evidence) :
    review check_18fa914de3e6_9 e = .met ↔ fulfilled check_18fa914de3e6_9 e :=
  met_iff check_18fa914de3e6_9 e
example : tests check_18fa914de3e6_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
