import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第三十九条（节选）　市、县（市、区）人民政府及其有关部门、保护区管理机构、乡镇人民政府或者街道办事处及其相关工作人员在保护区保护与管理工作中不依法履行监督管理职责的，依相关法律法规的规定追究责任。
明示条件分句·追责前提及认定核对
-/
def check_6c24c17b7428_39 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门、保护区管理机构、乡镇人民政府或者街道办事处及其相关工作人员在保护区保护与管理工作中不依法履行监督管理职责的", "依相关法律法规的规定追究责任", .liability⟩
theorem rule_6c24c17b7428_39 (e : Evidence) :
    inspectCase check_6c24c17b7428_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6c24c17b7428_39.situation = .yes ∧ e.responseScope check_6c24c17b7428_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6c24c17b7428_39.branch e = .yes ∧
    e.record check_6c24c17b7428_39.branch check_6c24c17b7428_39.response = .yes :=
  documented_iff check_6c24c17b7428_39 e
example : tests check_6c24c17b7428_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第三十二条（节选）　违反本条例第十三条规定，向道路上抛撒物品的，由公安机关交通管理部门、城市管理综合执法部门按照各自职责处以警告，并可处一百元的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b11a3c6d4e53_32 : Rule :=
  ⟨"违反本条例第十三条规定，向道路上抛撒物品的", "由公安机关交通管理部门、城市管理综合执法部门按照各自职责处以警告，并可处一百元的罚款", .impose⟩
theorem rule_b11a3c6d4e53_32 (e : Evidence) :
    inspectCase check_b11a3c6d4e53_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b11a3c6d4e53_32.situation = .yes ∧ e.responseScope check_b11a3c6d4e53_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b11a3c6d4e53_32.branch e = .yes ∧
    e.record check_b11a3c6d4e53_32.branch check_b11a3c6d4e53_32.response = .yes :=
  documented_iff check_b11a3c6d4e53_32 e
example : tests check_b11a3c6d4e53_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第三十八条（节选）　对违反本条例第二十九条、第三十条关于机动车停放、临时停车规定，妨碍车辆或者行人通行的，由城市管理主管部门或者公安机关交通管理部门依法采取警告、责令驶离、罚款、强制拖移车辆等方式进行处置。
明示条件分句·处罚条件及认定核对
-/
def check_32942594e3c1_38 : Rule :=
  ⟨"对违反本条例第二十九条、第三十条关于机动车停放、临时停车规定，妨碍车辆或者行人通行的", "由城市管理主管部门或者公安机关交通管理部门依法采取警告、责令驶离、罚款、强制拖移车辆等方式进行处置", .impose⟩
theorem rule_32942594e3c1_38 (e : Evidence) :
    inspectCase check_32942594e3c1_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32942594e3c1_38.situation = .yes ∧ e.responseScope check_32942594e3c1_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32942594e3c1_38.branch e = .yes ∧
    e.record check_32942594e3c1_38.branch check_32942594e3c1_38.response = .yes :=
  documented_iff check_32942594e3c1_38 e
example : tests check_32942594e3c1_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
