import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第三十九条（节选）　市（州）、县（市、区）人民政府拟定本行政区域区片综合地价的具体标准，包括征收农用地区片综合地价、土地补偿费和安置补助费比例等内容，逐级上报省人民政府批准后公布实施。
经准许或通过后的事项时序
-/
def check_151546df6503_39 : Rule :=
  ⟨"市（州）、县（市、区）人民政府拟定本行政区域区片综合地价的具体标准，包括征收农用地区片综合地价、土地补偿费和安置补助费比例等内容，逐级上报省人民政府批准后", .positive, "公布实施"⟩
theorem rule_151546df6503_39 (e : Evidence) :
    review check_151546df6503_39 e = .inOrder ↔ e.scope check_151546df6503_39.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_151546df6503_39.before = .yes ∧ requiredOutcome check_151546df6503_39 e = .yes ∧
      e.secondRecorded check_151546df6503_39.next = .yes ∧ ∃ i j, e.position check_151546df6503_39.before = some i ∧
        e.position check_151546df6503_39.next = some j ∧ i < j :=
  order_iff check_151546df6503_39 e
example : tests check_151546df6503_39 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第四十二条（节选）　地上附着物和青苗等的补偿标准由县（市、区）人民政府拟定，逐级上报省人民政府批准后执行。
经准许或通过后的事项时序
-/
def check_151546df6503_42 : Rule :=
  ⟨"地上附着物和青苗等的补偿标准由县（市、区）人民政府拟定，逐级上报省人民政府批准后", .positive, "执行"⟩
theorem rule_151546df6503_42 (e : Evidence) :
    review check_151546df6503_42 e = .inOrder ↔ e.scope check_151546df6503_42.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_151546df6503_42.before = .yes ∧ requiredOutcome check_151546df6503_42 e = .yes ∧
      e.secondRecorded check_151546df6503_42.next = .yes ∧ ∃ i j, e.position check_151546df6503_42.before = some i ∧
        e.position check_151546df6503_42.next = some j ∧ i < j :=
  order_iff check_151546df6503_42 e
example : tests check_151546df6503_42 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第二十条（节选）　村民小组的设立、撤销或范围调整，由村民委员会提出，经村民小组讨论同意后，报乡、民族乡、镇人民政府批准，并报县级人民政府备案。
经准许或通过后的事项时序
-/
def check_e485c6895669_20 : Rule :=
  ⟨"村民小组的设立、撤销或范围调整，由村民委员会提出，经村民小组讨论同意后", .positive, "，报乡、民族乡、镇人民政府批准，并报县级人民政府备案"⟩
theorem rule_e485c6895669_20 (e : Evidence) :
    review check_e485c6895669_20 e = .inOrder ↔ e.scope check_e485c6895669_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e485c6895669_20.before = .yes ∧ requiredOutcome check_e485c6895669_20 e = .yes ∧
      e.secondRecorded check_e485c6895669_20.next = .yes ∧ ∃ i j, e.position check_e485c6895669_20.before = some i ∧
        e.position check_e485c6895669_20.next = some j ∧ i < j :=
  order_iff check_e485c6895669_20 e
example : tests check_e485c6895669_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第十二条（节选）　申请开展预评估的项目，由所在地市（州）人民政府按照世界遗产类型向省人民政府世界遗产主管部门提出申请，由省人民政府世界遗产主管部门组织专家论证、征求相关省级部门意见，报省人民政府同意后，由省人民政府世界遗产主管部门向国务院世界遗产主管部门提出申请。
经准许或通过后的事项时序
-/
def check_bd567fc22f64_12 : Rule :=
  ⟨"申请开展预评估的项目，由所在地市（州）人民政府按照世界遗产类型向省人民政府世界遗产主管部门提出申请，由省人民政府世界遗产主管部门组织专家论证、征求相关省级部门意见，报省人民政府同意后", .positive, "，由省人民政府世界遗产主管部门向国务院世界遗产主管部门提出申请"⟩
theorem rule_bd567fc22f64_12 (e : Evidence) :
    review check_bd567fc22f64_12 e = .inOrder ↔ e.scope check_bd567fc22f64_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_bd567fc22f64_12.before = .yes ∧ requiredOutcome check_bd567fc22f64_12 e = .yes ∧
      e.secondRecorded check_bd567fc22f64_12.next = .yes ∧ ∃ i j, e.position check_bd567fc22f64_12.before = some i ∧
        e.position check_bd567fc22f64_12.next = some j ∧ i < j :=
  order_iff check_bd567fc22f64_12 e
set_option maxRecDepth 4096 in
example : tests check_bd567fc22f64_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第三十五条（节选）　省人民代表大会专门委员会提出拟重点督办的代表建议、批评和意见，经省人民代表大会常务委员会代表工作机构汇总并报省人民代表大会常务委员会主任会议审定后，交由有关机关、组织重点研究办理，由省人民代表大会专门委员会跟踪重点督办。
前一环节结束后的事项时序
-/
def check_fd90b509d8b8_35 : Rule :=
  ⟨"省人民代表大会专门委员会提出拟重点督办的代表建议、批评和意见，经省人民代表大会常务委员会代表工作机构汇总并报省人民代表大会常务委员会主任会议审定后", .done, "，交由有关机关、组织重点研究办理，由省人民代表大会专门委员会跟踪重点督办"⟩
theorem rule_fd90b509d8b8_35 (e : Evidence) :
    review check_fd90b509d8b8_35 e = .inOrder ↔ e.scope check_fd90b509d8b8_35.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_fd90b509d8b8_35.before = .yes ∧ requiredOutcome check_fd90b509d8b8_35 e = .yes ∧
      e.secondRecorded check_fd90b509d8b8_35.next = .yes ∧ ∃ i j, e.position check_fd90b509d8b8_35.before = some i ∧
        e.position check_fd90b509d8b8_35.next = some j ∧ i < j :=
  order_iff check_fd90b509d8b8_35 e
example : tests check_fd90b509d8b8_35 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第七条（节选）　建设社会公共墓地，经县（市、区）人民政府和市（地、州）民政部门审核同意后，报省人民政府民政部门审批。
经准许或通过后的事项时序
-/
def check_1c5f20a953df_7 : Rule :=
  ⟨"建设社会公共墓地，经县（市、区）人民政府和市（地、州）民政部门审核同意后", .positive, "，报省人民政府民政部门审批"⟩
theorem rule_1c5f20a953df_7 (e : Evidence) :
    review check_1c5f20a953df_7 e = .inOrder ↔ e.scope check_1c5f20a953df_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1c5f20a953df_7.before = .yes ∧ requiredOutcome check_1c5f20a953df_7 e = .yes ∧
      e.secondRecorded check_1c5f20a953df_7.next = .yes ∧ ∃ i j, e.position check_1c5f20a953df_7.before = some i ∧
        e.position check_1c5f20a953df_7.next = some j ∧ i < j :=
  order_iff check_1c5f20a953df_7 e
example : tests check_1c5f20a953df_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第十条（节选）　设置农村公益性墓地，经乡（镇）人民政府审核同意后报县（市、区）人民政府民政部门审批。
经准许或通过后的事项时序
-/
def check_1c5f20a953df_10 : Rule :=
  ⟨"设置农村公益性墓地，经乡（镇）人民政府审核同意后", .positive, "报县（市、区）人民政府民政部门审批"⟩
theorem rule_1c5f20a953df_10 (e : Evidence) :
    review check_1c5f20a953df_10 e = .inOrder ↔ e.scope check_1c5f20a953df_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1c5f20a953df_10.before = .yes ∧ requiredOutcome check_1c5f20a953df_10 e = .yes ∧
      e.secondRecorded check_1c5f20a953df_10.next = .yes ∧ ∃ i j, e.position check_1c5f20a953df_10.before = some i ∧
        e.position check_1c5f20a953df_10.next = some j ∧ i < j :=
  order_iff check_1c5f20a953df_10 e
example : tests check_1c5f20a953df_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第二十一条（节选）　居民选举委员会确认候选人提名推荐有效并报街道和县级居民委员会换届选举工作指导小组依法进行资格审查后，在选举日的十五日前按照主任、副主任、委员的职位公布被提名推荐的候选人名单。
前一环节结束后的事项时序
-/
def check_460ad363fe79_21 : Rule :=
  ⟨"居民选举委员会确认候选人提名推荐有效并报街道和县级居民委员会换届选举工作指导小组依法进行资格审查后", .done, "，在选举日的十五日前按照主任、副主任、委员的职位公布被提名推荐的候选人名单"⟩
theorem rule_460ad363fe79_21 (e : Evidence) :
    review check_460ad363fe79_21 e = .inOrder ↔ e.scope check_460ad363fe79_21.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_460ad363fe79_21.before = .yes ∧ requiredOutcome check_460ad363fe79_21 e = .yes ∧
      e.secondRecorded check_460ad363fe79_21.next = .yes ∧ ∃ i j, e.position check_460ad363fe79_21.before = some i ∧
        e.position check_460ad363fe79_21.next = some j ∧ i < j :=
  order_iff check_460ad363fe79_21 e
example : tests check_460ad363fe79_21 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第十二条（节选）　省、自治州、设区的市、县（市、区）人民代表大会选举的本级人民检察院检察长，报经上一级人民代表大会常务委员会批准后，宪法宣誓仪式由本级人民代表大会常务委员会主任会议组织。
经准许或通过后的事项时序
-/
def check_26a56d2cdbd4_12 : Rule :=
  ⟨"省、自治州、设区的市、县（市、区）人民代表大会选举的本级人民检察院检察长，报经上一级人民代表大会常务委员会批准后", .positive, "，宪法宣誓仪式由本级人民代表大会常务委员会主任会议组织"⟩
theorem rule_26a56d2cdbd4_12 (e : Evidence) :
    review check_26a56d2cdbd4_12 e = .inOrder ↔ e.scope check_26a56d2cdbd4_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_26a56d2cdbd4_12.before = .yes ∧ requiredOutcome check_26a56d2cdbd4_12 e = .yes ∧
      e.secondRecorded check_26a56d2cdbd4_12.next = .yes ∧ ∃ i j, e.position check_26a56d2cdbd4_12.before = some i ∧
        e.position check_26a56d2cdbd4_12.next = some j ∧ i < j :=
  order_iff check_26a56d2cdbd4_12 e
example : tests check_26a56d2cdbd4_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第二十三条（节选）　村民选举委员会确认候选人提名推荐有效并报乡、民族乡、镇和县级村民委员会换届选举工作指导小组依法进行资格审查后，在选举日的十五日前按照主任、副主任、委员的职位公布被提名推荐的候选人名单。
前一环节结束后的事项时序
-/
def check_68b2532774be_23 : Rule :=
  ⟨"村民选举委员会确认候选人提名推荐有效并报乡、民族乡、镇和县级村民委员会换届选举工作指导小组依法进行资格审查后", .done, "，在选举日的十五日前按照主任、副主任、委员的职位公布被提名推荐的候选人名单"⟩
theorem rule_68b2532774be_23 (e : Evidence) :
    review check_68b2532774be_23 e = .inOrder ↔ e.scope check_68b2532774be_23.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_68b2532774be_23.before = .yes ∧ requiredOutcome check_68b2532774be_23 e = .yes ∧
      e.secondRecorded check_68b2532774be_23.next = .yes ∧ ∃ i j, e.position check_68b2532774be_23.before = some i ∧
        e.position check_68b2532774be_23.next = some j ∧ i < j :=
  order_iff check_68b2532774be_23 e
example : tests check_68b2532774be_23 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文节选
第十条（节选）　对报请批准的自治条例和单行条例，省人民代表大会常务委员会一般经一次会议审议后即交付表决。
前一环节结束后的事项时序
-/
def check_b079fe003397_10 : Rule :=
  ⟨"对报请批准的自治条例和单行条例，省人民代表大会常务委员会一般经一次会议审议后", .done, "即交付表决"⟩
theorem rule_b079fe003397_10 (e : Evidence) :
    review check_b079fe003397_10 e = .inOrder ↔ e.scope check_b079fe003397_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b079fe003397_10.before = .yes ∧ requiredOutcome check_b079fe003397_10 e = .yes ∧
      e.secondRecorded check_b079fe003397_10.next = .yes ∧ ∃ i j, e.position check_b079fe003397_10.before = some i ∧
        e.position check_b079fe003397_10.next = some j ∧ i < j :=
  order_iff check_b079fe003397_10 e
example : tests check_b079fe003397_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第十四条（节选）　都江堰水利工程新灌区的建设，由当地人民政府依据都江堰灌区总体规划提出申请和方案，经省人民政府水行政主管部门和省级有关部门审核，报省人民政府或国务院水行政主管部门批准后，由省人民政府水行政主管部门组织实施。
经准许或通过后的事项时序
-/
def check_5cd03b01ac95_14 : Rule :=
  ⟨"都江堰水利工程新灌区的建设，由当地人民政府依据都江堰灌区总体规划提出申请和方案，经省人民政府水行政主管部门和省级有关部门审核，报省人民政府或国务院水行政主管部门批准后", .positive, "，由省人民政府水行政主管部门组织实施"⟩
theorem rule_5cd03b01ac95_14 (e : Evidence) :
    review check_5cd03b01ac95_14 e = .inOrder ↔ e.scope check_5cd03b01ac95_14.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5cd03b01ac95_14.before = .yes ∧ requiredOutcome check_5cd03b01ac95_14 e = .yes ∧
      e.secondRecorded check_5cd03b01ac95_14.next = .yes ∧ ∃ i j, e.position check_5cd03b01ac95_14.before = some i ∧
        e.position check_5cd03b01ac95_14.next = some j ∧ i < j :=
  order_iff check_5cd03b01ac95_14 e
example : tests check_5cd03b01ac95_14 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第九条（节选）　县级总体规划由县级人民政府林业行政主管部门依据省总体规划编制，经县级人民政府同意后，报省林业行政主管部门审批。
经准许或通过后的事项时序
-/
def check_e5ac3e7d973e_9 : Rule :=
  ⟨"县级总体规划由县级人民政府林业行政主管部门依据省总体规划编制，经县级人民政府同意后", .positive, "，报省林业行政主管部门审批"⟩
theorem rule_e5ac3e7d973e_9 (e : Evidence) :
    review check_e5ac3e7d973e_9 e = .inOrder ↔ e.scope check_e5ac3e7d973e_9.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e5ac3e7d973e_9.before = .yes ∧ requiredOutcome check_e5ac3e7d973e_9 e = .yes ∧
      e.secondRecorded check_e5ac3e7d973e_9.next = .yes ∧ ∃ i j, e.position check_e5ac3e7d973e_9.before = some i ∧
        e.position check_e5ac3e7d973e_9.next = some j ∧ i < j :=
  order_iff check_e5ac3e7d973e_9 e
example : tests check_e5ac3e7d973e_9 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
