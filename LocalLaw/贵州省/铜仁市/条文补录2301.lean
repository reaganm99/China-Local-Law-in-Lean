import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第二十三条（节选）　建设单位应当在房屋销售现场公示前期物业服务合同和临时管理规约，将其作为房屋买卖合同的附件，并向县级住房和城乡建设主管部门备案。
并列行为核对
-/
def check_adebd5adb14a_23 : Rule := ⟨"建设单位", "在房屋销售现场公示前期物业服务合同和临时管理规约，将其作为房屋买卖合同的附件", .none, "向县级住房和城乡建设主管部门备案"⟩
theorem rule_adebd5adb14a_23 (e : Evidence) :
    review check_adebd5adb14a_23 e = .met ↔ fulfilled check_adebd5adb14a_23 e :=
  met_iff check_adebd5adb14a_23 e
example : tests check_adebd5adb14a_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第十三条（节选）　主任会议、市人民政府、市人民代表大会各专门委员会（以下简称各专门委员会）提出的法规案，应当分别经主任会议、市人民政府常务会议、各专门委员会会议讨论通过，并提交提请审议的议案。
并列行为核对
-/
def check_dfa8fd5d6c45_13 : Rule := ⟨"主任会议、市人民政府、市人民代表大会各专门委员会（以下简称各专门委员会）提出的法规案，", "分别经主任会议、市人民政府常务会议、各专门委员会会议讨论通过", .none, "提交提请审议的议案"⟩
theorem rule_dfa8fd5d6c45_13 (e : Evidence) :
    review check_dfa8fd5d6c45_13 e = .met ↔ fulfilled check_dfa8fd5d6c45_13 e :=
  met_iff check_dfa8fd5d6c45_13 e
example : tests check_dfa8fd5d6c45_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第十四条（节选）　提出法规案，同时应当提出法规草案文本和说明，并提供必要的参阅资料。
并列行为核对
-/
def check_dfa8fd5d6c45_14 : Rule := ⟨"提出法规案，同时", "提出法规草案文本和说明", .none, "提供必要的参阅资料"⟩
theorem rule_dfa8fd5d6c45_14 (e : Evidence) :
    review check_dfa8fd5d6c45_14 e = .met ↔ fulfilled check_dfa8fd5d6c45_14 e :=
  met_iff check_dfa8fd5d6c45_14 e
example : tests check_dfa8fd5d6c45_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第二十四条（节选）　法规案在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_dfa8fd5d6c45_24 : Rule := ⟨"法规案在交付表决前，提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_dfa8fd5d6c45_24 (e : Evidence) :
    review check_dfa8fd5d6c45_24 e = .met ↔ fulfilled check_dfa8fd5d6c45_24 e :=
  met_iff check_dfa8fd5d6c45_24 e
example : tests check_dfa8fd5d6c45_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第十九条（节选）　污水处理企业应当保证污水处理设施的出水水质达到《城镇污水处理厂污染物排放标准》一级A标准，并对管道、窨井盖等城镇排水与污水处理设施进行日常巡查、维护和养护，
并列行为核对
-/
def check_93fc3bbf704f_19 : Rule := ⟨"污水处理企业", "保证污水处理设施的出水水质达到《城镇污水处理厂污染物排放标准》一级A标准", .none, "对管道、窨井盖等城镇排水与污水处理设施进行日常巡查、维护和养护"⟩
theorem rule_93fc3bbf704f_19 (e : Evidence) :
    review check_93fc3bbf704f_19 e = .met ↔ fulfilled check_93fc3bbf704f_19 e :=
  met_iff check_93fc3bbf704f_19 e
example : tests check_93fc3bbf704f_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
