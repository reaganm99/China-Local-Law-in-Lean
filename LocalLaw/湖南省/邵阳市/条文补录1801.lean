import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关部门应当按照水功能区划要求，加强对资江干流及其支流、水库、渠道等水域的堤坝、岸坡以及最高水位线以下的滩地、沙洲的用途管制，
依明示要求办理
-/
def check_35b2af2797c6_24 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .instruction, "按照水功能区划要求", "加强对资江干流及其支流、水库、渠道等水域的堤坝、岸坡以及最高水位线以下的滩地、沙洲的用途管制"⟩
theorem rule_35b2af2797c6_24 (e : Evidence) :
    review check_35b2af2797c6_24 e = .missing ↔ gap check_35b2af2797c6_24 e :=
  gap_iff check_35b2af2797c6_24 e
example : tests check_35b2af2797c6_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第二十七条（节选）　市、县（市、区）人民政府林业主管部门应当根据资江流域生态环境功能需要，组织开展生态湿地保护与修复，
根据实际情况办理
-/
def check_35b2af2797c6_27 : Rule := ⟨"市、县（市、区）人民政府林业主管部门", .circumstance, "根据资江流域生态环境功能需要", "组织开展生态湿地保护与修复"⟩
theorem rule_35b2af2797c6_27 (e : Evidence) :
    review check_35b2af2797c6_27 e = .missing ↔ gap check_35b2af2797c6_27 e :=
  gap_iff check_35b2af2797c6_27 e
example : tests check_35b2af2797c6_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当按照资江河湖水系连通修复方案，统筹协调河湖清淤疏浚工作，
依明示要求办理
-/
def check_35b2af2797c6_28 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照资江河湖水系连通修复方案", "统筹协调河湖清淤疏浚工作"⟩
theorem rule_35b2af2797c6_28 (e : Evidence) :
    review check_35b2af2797c6_28 e = .missing ↔ gap check_35b2af2797c6_28 e :=
  gap_iff check_35b2af2797c6_28 e
example : tests check_35b2af2797c6_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当根据长江流域发展规划、国土空间规划的要求，调整产业结构，
依明示要求办理
-/
def check_35b2af2797c6_31 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据长江流域发展规划、国土空间规划的要求", "调整产业结构"⟩
theorem rule_35b2af2797c6_31 (e : Evidence) :
    review check_35b2af2797c6_31 e = .missing ↔ gap check_35b2af2797c6_31 e :=
  gap_iff check_35b2af2797c6_31 e
example : tests check_35b2af2797c6_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当按照国家、省关于加强长江流域综合立体交通体系建设的规划要求，推动航道恢复和航道升级改造，
依明示要求办理
-/
def check_35b2af2797c6_34 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照国家、省关于加强长江流域综合立体交通体系建设的规划要求", "推动航道恢复和航道升级改造"⟩
theorem rule_35b2af2797c6_34 (e : Evidence) :
    review check_35b2af2797c6_34 e = .missing ↔ gap check_35b2af2797c6_34 e :=
  gap_iff check_35b2af2797c6_34 e
example : tests check_35b2af2797c6_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第四条（节选）　邵水流域县级以上人民政府水行政、生态环境、城市管理、自然资源和规划、工业和信息化、农业农村、林业、发展与改革、财政、交通运输、住建、公安、应急管理等主管部门应当按照各自职责，做好本行政区域内邵水保护的有关工作。
依明示要求办理
-/
def check_324d4842daa0_4 : Rule := ⟨"邵水流域县级以上人民政府水行政、生态环境、城市管理、自然资源和规划、工业和信息化、农业农村、林业、发展与改革、财政、交通运输、住建、公安、应急管理等主管部门", .instruction, "按照各自职责", "做好本行政区域内邵水保护的有关工作"⟩
theorem rule_324d4842daa0_4 (e : Evidence) :
    review check_324d4842daa0_4 e = .missing ↔ gap check_324d4842daa0_4 e :=
  gap_iff check_324d4842daa0_4 e
example : tests check_324d4842daa0_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
