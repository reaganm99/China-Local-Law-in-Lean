import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第五十四条（节选）　有义务而拒绝履行协助代表执行职务义务的，有关单位应当予以批评教育，直至给予行政处分。
处分对象及认定核对
-/
def check_fc288d91b5cd_54 : Rule :=
  ⟨"有义务而拒绝履行协助代表执行职务义务的", "有关单位应当予以批评教育，直至给予行政处分", .discipline⟩
theorem rule_fc288d91b5cd_54 (e : Evidence) :
    inspectCase check_fc288d91b5cd_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc288d91b5cd_54.situation = .yes ∧ e.responseScope check_fc288d91b5cd_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc288d91b5cd_54.branch e = .yes ∧
    e.record check_fc288d91b5cd_54.branch check_fc288d91b5cd_54.response = .yes :=
  documented_iff check_fc288d91b5cd_54 e
example : tests check_fc288d91b5cd_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第五十三条（节选）　违反本条例规定的行为，依照有关法律、法规的规定进行处罚。
处理依据转引核对
-/
def check_f15b0f499e32_53 : Rule :=
  ⟨"违反本条例规定的行为", "依照有关法律、法规的规定进行处罚", .refer⟩
theorem rule_f15b0f499e32_53 (e : Evidence) :
    inspectCase check_f15b0f499e32_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f15b0f499e32_53.situation = .yes ∧ e.responseScope check_f15b0f499e32_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f15b0f499e32_53.branch e = .yes ∧
    e.record check_f15b0f499e32_53.branch check_f15b0f499e32_53.response = .yes :=
  documented_iff check_f15b0f499e32_53 e
example : tests check_f15b0f499e32_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第四十二条（节选）　违反本条例第二十五条第（四）项规定，养犬人未即时清理犬只排泄物影响环境卫生的，由城市管理部门责令改正；拒不改正的，处五十元罚款。
责令事项及前提核对
-/
def check_d62ee5de5ed7_42 : Rule :=
  ⟨"违反本条例第二十五条第（四）项规定，养犬人未即时清理犬只排泄物影响环境卫生的", "由城市管理部门责令改正", .rectify⟩
theorem rule_d62ee5de5ed7_42 (e : Evidence) :
    inspectCase check_d62ee5de5ed7_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d62ee5de5ed7_42.situation = .yes ∧ e.responseScope check_d62ee5de5ed7_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d62ee5de5ed7_42.branch e = .yes ∧
    e.record check_d62ee5de5ed7_42.branch check_d62ee5de5ed7_42.response = .yes :=
  documented_iff check_d62ee5de5ed7_42 e
example : tests check_d62ee5de5ed7_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第三十三条（节选）　法律、法规对本条例规定的不文明行为已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_4f8c9b50beff_33 : Rule :=
  ⟨"法律、法规对本条例规定的不文明行为已有处罚规定的", "从其规定", .refer⟩
theorem rule_4f8c9b50beff_33 (e : Evidence) :
    inspectCase check_4f8c9b50beff_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4f8c9b50beff_33.situation = .yes ∧ e.responseScope check_4f8c9b50beff_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4f8c9b50beff_33.branch e = .yes ∧
    e.record check_4f8c9b50beff_33.branch check_4f8c9b50beff_33.response = .yes :=
  documented_iff check_4f8c9b50beff_33 e
example : tests check_4f8c9b50beff_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
