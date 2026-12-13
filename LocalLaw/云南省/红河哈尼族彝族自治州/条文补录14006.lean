import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第二十九条（节选）　（四）非机动船舶未经许可擅自进入三海的，处5000元以上1万元以下罚款；情节严重的，处1万元以上2万元以下罚款。
处罚条件及认定核对
-/
def check_edd8197f25fa_29 : Rule :=
  ⟨"（四）非机动船舶未经许可擅自进入三海的", "处5000元以上1万元以下罚款", .impose⟩
theorem rule_edd8197f25fa_29 (e : Evidence) :
    inspectCase check_edd8197f25fa_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_edd8197f25fa_29.situation = .yes ∧ e.responseScope check_edd8197f25fa_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_edd8197f25fa_29.branch e = .yes ∧
    e.record check_edd8197f25fa_29.branch check_edd8197f25fa_29.response = .yes :=
  documented_iff check_edd8197f25fa_29 e
example : tests check_edd8197f25fa_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第三十二条（节选）　违反本条例规定的违法行为，本条例未作处罚规定的，由相关行政主管部门依照有关法律法规予以处罚；构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_edd8197f25fa_32 : Rule :=
  ⟨"违反本条例规定的违法行为，本条例未作处罚规定的", "由相关行政主管部门依照有关法律法规予以处罚", .impose⟩
theorem rule_edd8197f25fa_32 (e : Evidence) :
    inspectCase check_edd8197f25fa_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_edd8197f25fa_32.situation = .yes ∧ e.responseScope check_edd8197f25fa_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_edd8197f25fa_32.branch e = .yes ∧
    e.record check_edd8197f25fa_32.branch check_edd8197f25fa_32.response = .yes :=
  documented_iff check_edd8197f25fa_32 e
example : tests check_edd8197f25fa_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第三十三条（节选）　国家机关工作人员在三海保护管理工作中玩忽职守、滥用职权、徇私舞弊的，由有关部门依法给予政务处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_edd8197f25fa_33 : Rule :=
  ⟨"国家机关工作人员在三海保护管理工作中玩忽职守、滥用职权、徇私舞弊的", "由有关部门依法给予政务处分", .discipline⟩
theorem rule_edd8197f25fa_33 (e : Evidence) :
    inspectCase check_edd8197f25fa_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_edd8197f25fa_33.situation = .yes ∧ e.responseScope check_edd8197f25fa_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_edd8197f25fa_33.branch e = .yes ∧
    e.record check_edd8197f25fa_33.branch check_edd8197f25fa_33.response = .yes :=
  documented_iff check_edd8197f25fa_33 e
example : tests check_edd8197f25fa_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_641f3b59ba48_32 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_641f3b59ba48_32 (e : Evidence) :
    inspectCase check_641f3b59ba48_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_641f3b59ba48_32.situation = .yes ∧ e.responseScope check_641f3b59ba48_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_641f3b59ba48_32.branch e = .yes ∧
    e.record check_641f3b59ba48_32.branch check_641f3b59ba48_32.response = .yes :=
  documented_iff check_641f3b59ba48_32 e
example : tests check_641f3b59ba48_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第四十六条（节选）　国家机关及其工作人员在城市管理工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_e574ee3bd24c_46 : Rule :=
  ⟨"国家机关及其工作人员在城市管理工作中滥用职权、玩忽职守、徇私舞弊的", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_e574ee3bd24c_46 (e : Evidence) :
    inspectCase check_e574ee3bd24c_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e574ee3bd24c_46.situation = .yes ∧ e.responseScope check_e574ee3bd24c_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e574ee3bd24c_46.branch e = .yes ∧
    e.record check_e574ee3bd24c_46.branch check_e574ee3bd24c_46.response = .yes :=
  documented_iff check_e574ee3bd24c_46 e
example : tests check_e574ee3bd24c_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
