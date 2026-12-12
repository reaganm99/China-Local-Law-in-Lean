import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第十二条（节选）　停车场应当按照无障碍设施工程建设标准，设置无障碍停车位，
依明示要求办理
-/
def check_69a74300a38c_12 : Rule := ⟨"停车场", .instruction, "按照无障碍设施工程建设标准", "设置无障碍停车位"⟩
theorem rule_69a74300a38c_12 (e : Evidence) :
    review check_69a74300a38c_12 e = .missing ↔ gap check_69a74300a38c_12 e :=
  gap_iff check_69a74300a38c_12 e
example : tests check_69a74300a38c_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第十四条（节选）　农村公路应当按照有关技术标准，设置安全防护、排水、交通标志，
依明示要求办理
-/
def check_896bd4a8338d_14 : Rule := ⟨"农村公路", .instruction, "按照有关技术标准", "设置安全防护、排水、交通标志"⟩
theorem rule_896bd4a8338d_14 (e : Evidence) :
    review check_896bd4a8338d_14 e = .missing ↔ gap check_896bd4a8338d_14 e :=
  gap_iff check_896bd4a8338d_14 e
example : tests check_896bd4a8338d_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第三十八条（节选）　区（市）人民政府和镇人民政府、街道办事处应当按照农村公路绿化规划，组织实施公路绿化。
依明示要求办理
-/
def check_896bd4a8338d_38 : Rule := ⟨"区（市）人民政府和镇人民政府、街道办事处", .instruction, "按照农村公路绿化规划", "组织实施公路绿化"⟩
theorem rule_896bd4a8338d_38 (e : Evidence) :
    review check_896bd4a8338d_38 e = .missing ↔ gap check_896bd4a8338d_38 e :=
  gap_iff check_896bd4a8338d_38 e
example : tests check_896bd4a8338d_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第四十四条（节选）　市、区（市）人民政府应当按照交通运输事权和支出责任划分原则，建立健全以省市奖补为引导、区（市）投入为主体、社会资金参与为补充的农村公路建设养护资金投入机制。
依明示要求办理
-/
def check_896bd4a8338d_44 : Rule := ⟨"市、区（市）人民政府", .instruction, "按照交通运输事权和支出责任划分原则", "建立健全以省市奖补为引导、区（市）投入为主体、社会资金参与为补充的农村公路建设养护资金投入机制"⟩
theorem rule_896bd4a8338d_44 (e : Evidence) :
    review check_896bd4a8338d_44 e = .missing ↔ gap check_896bd4a8338d_44 e :=
  gap_iff check_896bd4a8338d_44 e
example : tests check_896bd4a8338d_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第九条（节选）　市、区（市）人民政府应当按照城乡统筹、优化布局、便民惠民的原则，有序推进燃气管网建设。
依明示要求办理
-/
def check_82a418a2be96_9 : Rule := ⟨"市、区（市）人民政府", .instruction, "按照城乡统筹、优化布局、便民惠民的原则", "有序推进燃气管网建设"⟩
theorem rule_82a418a2be96_9 (e : Evidence) :
    review check_82a418a2be96_9 e = .missing ↔ gap check_82a418a2be96_9 e :=
  gap_iff check_82a418a2be96_9 e
example : tests check_82a418a2be96_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第二十六条（节选）　财政、商务、税务、海关等部门应当按照各自职责，及时指导和帮助锂电企业依法享受税费优惠政策，
依明示要求办理
-/
def check_b0b9e1d36b95_26 : Rule := ⟨"财政、商务、税务、海关等部门", .instruction, "按照各自职责", "及时指导和帮助锂电企业依法享受税费优惠政策"⟩
theorem rule_b0b9e1d36b95_26 (e : Evidence) :
    review check_b0b9e1d36b95_26 e = .missing ↔ gap check_b0b9e1d36b95_26 e :=
  gap_iff check_b0b9e1d36b95_26 e
example : tests check_b0b9e1d36b95_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
