import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第三十条（节选）　村（居）民委员会违反本条例规定，不履行巡查、报告和协助职责的，由乡（镇）人民政府、街道办事处予以通报批评，责令限期改正。
责令事项及前提核对
-/
def check_c33ddbb2cd12_30 : Rule :=
  ⟨"村（居）民委员会违反本条例规定，不履行巡查、报告和协助职责的", "由乡（镇）人民政府、街道办事处予以通报批评，责令限期改正", .rectify⟩
theorem rule_c33ddbb2cd12_30 (e : Evidence) :
    inspectCase check_c33ddbb2cd12_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c33ddbb2cd12_30.situation = .yes ∧ e.responseScope check_c33ddbb2cd12_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c33ddbb2cd12_30.branch e = .yes ∧
    e.record check_c33ddbb2cd12_30.branch check_c33ddbb2cd12_30.response = .yes :=
  documented_iff check_c33ddbb2cd12_30 e
example : tests check_c33ddbb2cd12_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第三十一条（节选）　属于本条例第十八条规定的情形，对按期改正违法建设部分的，处建设工程造价百分之五的罚款；逾期不改正的，依法采取强制拆除等措施，并处建设工程造价百分之十的罚款。
处罚条件及认定核对
-/
def check_c33ddbb2cd12_31 : Rule :=
  ⟨"属于本条例第十八条规定的情形，对按期改正违法建设部分的", "处建设工程造价百分之五的罚款", .impose⟩
theorem rule_c33ddbb2cd12_31 (e : Evidence) :
    inspectCase check_c33ddbb2cd12_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c33ddbb2cd12_31.situation = .yes ∧ e.responseScope check_c33ddbb2cd12_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c33ddbb2cd12_31.branch e = .yes ∧
    e.record check_c33ddbb2cd12_31.branch check_c33ddbb2cd12_31.response = .yes :=
  documented_iff check_c33ddbb2cd12_31 e
example : tests check_c33ddbb2cd12_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第三十二条（节选）　属于本条例第十九条规定的情形，对逾期不拆除的，依法强制拆除，并处建设工程造价百分之十的罚款。
处罚条件及认定核对
-/
def check_c33ddbb2cd12_32 : Rule :=
  ⟨"属于本条例第十九条规定的情形，对逾期不拆除的", "依法强制拆除，并处建设工程造价百分之十的罚款", .impose⟩
theorem rule_c33ddbb2cd12_32 (e : Evidence) :
    inspectCase check_c33ddbb2cd12_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c33ddbb2cd12_32.situation = .yes ∧ e.responseScope check_c33ddbb2cd12_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c33ddbb2cd12_32.branch e = .yes ∧
    e.record check_c33ddbb2cd12_32.branch check_c33ddbb2cd12_32.response = .yes :=
  documented_iff check_c33ddbb2cd12_32 e
example : tests check_c33ddbb2cd12_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
