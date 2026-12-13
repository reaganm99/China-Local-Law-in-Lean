import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第四十条（节选）　违反本条例第二十五条第一项、第二项规定，责令改正，处五十元的罚款；违反第三项规定，责令改正，处二百元的罚款；违反第四项规定，处一千元的罚款。
责令事项及前提核对
-/
def check_08bf0beaa2b4_40 : Rule :=
  ⟨"违反本条例第二十五条第一项、第二项规定", "责令改正，处五十元的罚款", .rectify⟩
theorem rule_08bf0beaa2b4_40 (e : Evidence) :
    inspectCase check_08bf0beaa2b4_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_08bf0beaa2b4_40.situation = .yes ∧ e.responseScope check_08bf0beaa2b4_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_08bf0beaa2b4_40.branch e = .yes ∧
    e.record check_08bf0beaa2b4_40.branch check_08bf0beaa2b4_40.response = .yes :=
  documented_iff check_08bf0beaa2b4_40 e
example : tests check_08bf0beaa2b4_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第三十九条（节选）　违反本条例规定，未按公示标准收费的，由市场监督管理部门依照《价格违法行为行政处罚规定》的有关规定予以处罚。
处罚条件及认定核对
-/
def check_7715a93d7ca0_39 : Rule :=
  ⟨"违反本条例规定，未按公示标准收费的", "由市场监督管理部门依照《价格违法行为行政处罚规定》的有关规定予以处罚", .impose⟩
theorem rule_7715a93d7ca0_39 (e : Evidence) :
    inspectCase check_7715a93d7ca0_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7715a93d7ca0_39.situation = .yes ∧ e.responseScope check_7715a93d7ca0_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7715a93d7ca0_39.branch e = .yes ∧
    e.record check_7715a93d7ca0_39.branch check_7715a93d7ca0_39.response = .yes :=
  documented_iff check_7715a93d7ca0_39 e
example : tests check_7715a93d7ca0_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
