import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第三十二条（节选）　违反本条例第二十九条第一项至第四项规定的，由城市管理综合执法部门或者公安机关交通管理部门，依照各自管理权限，责令立即改正；
明示条件分句·责令事项及前提核对
-/
def check_8f469c6285a3_32 : Rule :=
  ⟨"违反本条例第二十九条第一项至第四项规定的", "由城市管理综合执法部门或者公安机关交通管理部门，依照各自管理权限，责令立即改正", .rectify⟩
theorem rule_8f469c6285a3_32 (e : Evidence) :
    inspectCase check_8f469c6285a3_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f469c6285a3_32.situation = .yes ∧ e.responseScope check_8f469c6285a3_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f469c6285a3_32.branch e = .yes ∧
    e.record check_8f469c6285a3_32.branch check_8f469c6285a3_32.response = .yes :=
  documented_iff check_8f469c6285a3_32 e
example : tests check_8f469c6285a3_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第十四条（节选）　森林草原防火期内，擅自在森林防火区和草原野外焚烧祭祀用品的，由林业草原行政管理部门责令停止违法行为，依据相关法律法规处理。
明示条件分句·责令事项及前提核对
-/
def check_7f0e6b209e7f_14 : Rule :=
  ⟨"森林草原防火期内，擅自在森林防火区和草原野外焚烧祭祀用品的", "由林业草原行政管理部门责令停止违法行为，依据相关法律法规处理", .rectify⟩
theorem rule_7f0e6b209e7f_14 (e : Evidence) :
    inspectCase check_7f0e6b209e7f_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f0e6b209e7f_14.situation = .yes ∧ e.responseScope check_7f0e6b209e7f_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f0e6b209e7f_14.branch e = .yes ∧
    e.record check_7f0e6b209e7f_14.branch check_7f0e6b209e7f_14.response = .yes :=
  documented_iff check_7f0e6b209e7f_14 e
example : tests check_7f0e6b209e7f_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第三十二条（节选）　以威胁、侮辱、殴打等方式打击报复不文明行为劝阻人、投诉人、举报人，违反《中华人民共和国治安管理处罚法》的，由公安机关依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_13543cb89a2a_32 : Rule :=
  ⟨"以威胁、侮辱、殴打等方式打击报复不文明行为劝阻人、投诉人、举报人，违反《中华人民共和国治安管理处罚法》的", "由公安机关依法处罚", .impose⟩
theorem rule_13543cb89a2a_32 (e : Evidence) :
    inspectCase check_13543cb89a2a_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_13543cb89a2a_32.situation = .yes ∧ e.responseScope check_13543cb89a2a_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_13543cb89a2a_32.branch e = .yes ∧
    e.record check_13543cb89a2a_32.branch check_13543cb89a2a_32.response = .yes :=
  documented_iff check_13543cb89a2a_32 e
example : tests check_13543cb89a2a_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第三十条（节选）　违反本条例规定，刻划、涂污或者以其他方式故意损坏红色文化资源的，由市、县（市、区）红色文化资源管理部门给予警告，责令恢复原貌；
明示条件分句·处罚条件及认定核对
-/
def check_1215724c5a0a_30 : Rule :=
  ⟨"违反本条例规定，刻划、涂污或者以其他方式故意损坏红色文化资源的", "由市、县（市、区）红色文化资源管理部门给予警告，责令恢复原貌", .impose⟩
theorem rule_1215724c5a0a_30 (e : Evidence) :
    inspectCase check_1215724c5a0a_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1215724c5a0a_30.situation = .yes ∧ e.responseScope check_1215724c5a0a_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1215724c5a0a_30.branch e = .yes ∧
    e.record check_1215724c5a0a_30.branch check_1215724c5a0a_30.response = .yes :=
  documented_iff check_1215724c5a0a_30 e
example : tests check_1215724c5a0a_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第三十二条（节选）　违反本条例规定，歪曲、贬损、丑化红色文化资源的，由市、县（市、区）红色文化资源管理部门责令停止违法行为、限期消除影响，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_1215724c5a0a_32 : Rule :=
  ⟨"违反本条例规定，歪曲、贬损、丑化红色文化资源的", "由市、县（市、区）红色文化资源管理部门责令停止违法行为、限期消除影响，给予警告", .impose⟩
theorem rule_1215724c5a0a_32 (e : Evidence) :
    inspectCase check_1215724c5a0a_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1215724c5a0a_32.situation = .yes ∧ e.responseScope check_1215724c5a0a_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1215724c5a0a_32.branch e = .yes ∧
    e.record check_1215724c5a0a_32.branch check_1215724c5a0a_32.response = .yes :=
  documented_iff check_1215724c5a0a_32 e
example : tests check_1215724c5a0a_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
