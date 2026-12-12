import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第二十七条（节选）　文化和旅游部门应当依法加强对玻璃栈道、室内冰雪冰雕、露营营地的日常监督检查。
行动合法性核对
-/
def check_3e788260db51_27 : Rule := ⟨"文化和旅游部门", .lawful, "依法", "加强对玻璃栈道、室内冰雪冰雕、露营营地的日常监督检查"⟩
theorem rule_3e788260db51_27 (e : Evidence) :
    review check_3e788260db51_27 e = .met ↔ fulfilled check_3e788260db51_27 e :=
  met_iff check_3e788260db51_27 e
example : tests check_3e788260db51_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第七条（节选）　农贸市场应当按照国家和省的有关标准规范建设，
行动与明示依据核对
-/
def check_c6dcdc1f69a7_7 : Rule := ⟨"农贸市场", .reference, "按照国家和省的有关标准", "规范建设"⟩
theorem rule_c6dcdc1f69a7_7 (e : Evidence) :
    review check_c6dcdc1f69a7_7 e = .met ↔ fulfilled check_c6dcdc1f69a7_7 e :=
  met_iff check_c6dcdc1f69a7_7 e
example : tests check_c6dcdc1f69a7_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第八条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_1a654801c6bd_8 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_1a654801c6bd_8 (e : Evidence) :
    review check_1a654801c6bd_8 e = .met ↔ fulfilled check_1a654801c6bd_8 e :=
  met_iff check_1a654801c6bd_8 e
example : tests check_1a654801c6bd_8 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第二十四条（节选）　市、区县人民政府应当积极参与长三角区域大气污染联防联控，
办理程度核对
-/
def check_7dcdbfa21c99_24 : Rule := ⟨"市、区县人民政府", .quality, "积极", "参与长三角区域大气污染联防联控"⟩
theorem rule_7dcdbfa21c99_24 (e : Evidence) :
    review check_7dcdbfa21c99_24 e = .met ↔ fulfilled check_7dcdbfa21c99_24 e :=
  met_iff check_7dcdbfa21c99_24 e
example : tests check_7dcdbfa21c99_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第七条（节选）　国家机关、企事业单位、社会团体、其他组织、公民应当积极支持、参与文明行为促进工作。
办理程度核对
-/
def check_e82a6e792077_7 : Rule := ⟨"国家机关、企事业单位、社会团体、其他组织、公民", .quality, "积极", "支持、参与文明行为促进工作"⟩
theorem rule_e82a6e792077_7 (e : Evidence) :
    review check_e82a6e792077_7 e = .met ↔ fulfilled check_e82a6e792077_7 e :=
  met_iff check_e82a6e792077_7 e
example : tests check_e82a6e792077_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第十条（节选）　市、区县人民政府应当充分运用大数据、云计算等现代信息技术，
办理程度核对
-/
def check_595fdbf562f6_10 : Rule := ⟨"市、区县人民政府", .quality, "充分", "运用大数据、云计算等现代信息技术"⟩
theorem rule_595fdbf562f6_10 (e : Evidence) :
    review check_595fdbf562f6_10 e = .met ↔ fulfilled check_595fdbf562f6_10 e :=
  met_iff check_595fdbf562f6_10 e
example : tests check_595fdbf562f6_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第三十八条（节选）　从事产生扬尘污染活动的企业事业单位和其他生产经营者，应当依法做好扬尘污染防治工作。
行动合法性核对
-/
def check_8e345b48dcf6_38 : Rule := ⟨"从事产生扬尘污染活动的企业事业单位和其他生产经营者，", .lawful, "依法", "做好扬尘污染防治工作"⟩
theorem rule_8e345b48dcf6_38 (e : Evidence) :
    review check_8e345b48dcf6_38 e = .met ↔ fulfilled check_8e345b48dcf6_38 e :=
  met_iff check_8e345b48dcf6_38 e
example : tests check_8e345b48dcf6_38 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第七条（节选）　人民检察院应当依法履行法律监督职责，
行动合法性核对
-/
def check_eaa655a05615_7 : Rule := ⟨"人民检察院", .lawful, "依法", "履行法律监督职责"⟩
theorem rule_eaa655a05615_7 (e : Evidence) :
    review check_eaa655a05615_7 e = .met ↔ fulfilled check_eaa655a05615_7 e :=
  met_iff check_eaa655a05615_7 e
example : tests check_eaa655a05615_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第十条（节选）　国家公职人员、人大代表、政协委员、先进模范等应当积极支持、参与矛盾纠纷的预防和化解工作。
办理程度核对
-/
def check_eaa655a05615_10 : Rule := ⟨"国家公职人员、人大代表、政协委员、先进模范等", .quality, "积极", "支持、参与矛盾纠纷的预防和化解工作"⟩
theorem rule_eaa655a05615_10 (e : Evidence) :
    review check_eaa655a05615_10 e = .met ↔ fulfilled check_eaa655a05615_10 e :=
  met_iff check_eaa655a05615_10 e
example : tests check_eaa655a05615_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
