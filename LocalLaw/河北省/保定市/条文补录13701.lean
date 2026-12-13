import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第四十七条（节选）　违反本条例规定，临时占用城市道路和公共场地举办文化、公益及商业等活动，未按照要求设置环境卫生设施或者在活动结束后未及时清扫现场的，责令限期改正。
责令事项及前提核对
-/
def check_85481e54e05b_47 : Rule :=
  ⟨"违反本条例规定，临时占用城市道路和公共场地举办文化、公益及商业等活动，未按照要求设置环境卫生设施或者在活动结束后未及时清扫现场的", "责令限期改正", .rectify⟩
theorem rule_85481e54e05b_47 (e : Evidence) :
    inspectCase check_85481e54e05b_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_85481e54e05b_47.situation = .yes ∧ e.responseScope check_85481e54e05b_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_85481e54e05b_47.branch e = .yes ∧
    e.record check_85481e54e05b_47.branch check_85481e54e05b_47.response = .yes :=
  documented_iff check_85481e54e05b_47 e
example : tests check_85481e54e05b_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第五十四条（节选）　违反本条例规定，经营快递业务的企业及其分支机构、末端网点向收件人违规收取费用的，由政府价格主管部门依照《中华人民共和国价格法》的规定处罚。
处罚条件及认定核对
-/
def check_21a3c99fbc5d_54 : Rule :=
  ⟨"违反本条例规定，经营快递业务的企业及其分支机构、末端网点向收件人违规收取费用的", "由政府价格主管部门依照《中华人民共和国价格法》的规定处罚", .impose⟩
theorem rule_21a3c99fbc5d_54 (e : Evidence) :
    inspectCase check_21a3c99fbc5d_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21a3c99fbc5d_54.situation = .yes ∧ e.responseScope check_21a3c99fbc5d_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21a3c99fbc5d_54.branch e = .yes ∧
    e.record check_21a3c99fbc5d_54.branch check_21a3c99fbc5d_54.response = .yes :=
  documented_iff check_21a3c99fbc5d_54 e
example : tests check_21a3c99fbc5d_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第四十三条（节选）　法律、法规对本条例规定的不文明行为已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_2d968b67fcb9_43 : Rule :=
  ⟨"法律、法规对本条例规定的不文明行为已有处罚规定的", "从其规定", .refer⟩
theorem rule_2d968b67fcb9_43 (e : Evidence) :
    inspectCase check_2d968b67fcb9_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2d968b67fcb9_43.situation = .yes ∧ e.responseScope check_2d968b67fcb9_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2d968b67fcb9_43.branch e = .yes ∧
    e.record check_2d968b67fcb9_43.branch check_2d968b67fcb9_43.response = .yes :=
  documented_iff check_2d968b67fcb9_43 e
example : tests check_2d968b67fcb9_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第二十二条（节选）　从事法律法规禁止的其他活动的，从其规定处罚。
处理依据转引核对
-/
def check_c6b513582776_22 : Rule :=
  ⟨"从事法律法规禁止的其他活动的", "从其规定处罚", .refer⟩
theorem rule_c6b513582776_22 (e : Evidence) :
    inspectCase check_c6b513582776_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6b513582776_22.situation = .yes ∧ e.responseScope check_c6b513582776_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6b513582776_22.branch e = .yes ∧
    e.record check_c6b513582776_22.branch check_c6b513582776_22.response = .yes :=
  documented_iff check_c6b513582776_22 e
example : tests check_c6b513582776_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
