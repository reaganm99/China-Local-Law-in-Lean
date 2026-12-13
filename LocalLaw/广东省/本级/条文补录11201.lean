import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第四十二条（节选）　人力资源社会保障行政部门对金钱给付等投诉案件，可以依一方当事人申请并经对方同意后，组织双方调解。
经准许或通过后的事项时序
-/
def check_65bb8addd3c0_42 : Rule :=
  ⟨"人力资源社会保障行政部门对金钱给付等投诉案件，可以依一方当事人申请并经对方同意后", .positive, "，组织双方调解"⟩
theorem rule_65bb8addd3c0_42 (e : Evidence) :
    review check_65bb8addd3c0_42 e = .inOrder ↔ e.scope check_65bb8addd3c0_42.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_65bb8addd3c0_42.before = .yes ∧ requiredOutcome check_65bb8addd3c0_42 e = .yes ∧
      e.secondRecorded check_65bb8addd3c0_42.next = .yes ∧ ∃ i j, e.position check_65bb8addd3c0_42.before = some i ∧
        e.position check_65bb8addd3c0_42.next = some j ∧ i < j :=
  order_iff check_65bb8addd3c0_42 e
example : tests check_65bb8addd3c0_42 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第五十一条（节选）　司法鉴定机构保管鉴定档案超过十年的，经当地档案馆同意后移交其保管。
经准许或通过后的事项时序
-/
def check_30a0141263f9_51 : Rule :=
  ⟨"司法鉴定机构保管鉴定档案超过十年的，经当地档案馆同意后", .positive, "移交其保管"⟩
theorem rule_30a0141263f9_51 (e : Evidence) :
    review check_30a0141263f9_51 e = .inOrder ↔ e.scope check_30a0141263f9_51.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_30a0141263f9_51.before = .yes ∧ requiredOutcome check_30a0141263f9_51 e = .yes ∧
      e.secondRecorded check_30a0141263f9_51.next = .yes ∧ ∃ i j, e.position check_30a0141263f9_51.before = some i ∧
        e.position check_30a0141263f9_51.next = some j ∧ i < j :=
  order_iff check_30a0141263f9_51 e
example : tests check_30a0141263f9_51 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第四十五条（节选）　各项职务的正式候选人名单确定后，主席团应当向代表介绍正式候选人的情况，可以组织候选人与代表见面，也可以由候选人作简要的自我介绍。
前一环节结束后的事项时序
-/
def check_de57a38d7235_45 : Rule :=
  ⟨"各项职务的正式候选人名单确定后", .done, "，主席团应当向代表介绍正式候选人的情况，可以组织候选人与代表见面，也可以由候选人作简要的自我介绍"⟩
theorem rule_de57a38d7235_45 (e : Evidence) :
    review check_de57a38d7235_45 e = .inOrder ↔ e.scope check_de57a38d7235_45.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_de57a38d7235_45.before = .yes ∧ requiredOutcome check_de57a38d7235_45 e = .yes ∧
      e.secondRecorded check_de57a38d7235_45.next = .yes ∧ ∃ i j, e.position check_de57a38d7235_45.before = some i ∧
        e.position check_de57a38d7235_45.next = some j ∧ i < j :=
  order_iff check_de57a38d7235_45 e
example : tests check_de57a38d7235_45 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第二十一条（节选）　专业设施名称、公共场所和文化设施名称的命名、更名，由该专业单位向其专业主管部门提出申请，征得所在地地名主管部门同意后，由专业主管部门审批。
经准许或通过后的事项时序
-/
def check_de589094c9ee_21 : Rule :=
  ⟨"专业设施名称、公共场所和文化设施名称的命名、更名，由该专业单位向其专业主管部门提出申请，征得所在地地名主管部门同意后", .positive, "，由专业主管部门审批"⟩
theorem rule_de589094c9ee_21 (e : Evidence) :
    review check_de589094c9ee_21 e = .inOrder ↔ e.scope check_de589094c9ee_21.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_de589094c9ee_21.before = .yes ∧ requiredOutcome check_de589094c9ee_21 e = .yes ∧
      e.secondRecorded check_de589094c9ee_21.next = .yes ∧ ∃ i j, e.position check_de589094c9ee_21.before = some i ∧
        e.position check_de589094c9ee_21.next = some j ∧ i < j :=
  order_iff check_de589094c9ee_21 e
example : tests check_de589094c9ee_21 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第七十四条（节选）　设区的市的地方性法规须报省人民代表大会常务委员会批准后施行。
经准许或通过后的事项时序
-/
def check_a9ef6a47ad76_74 : Rule :=
  ⟨"设区的市的地方性法规须报省人民代表大会常务委员会批准后", .positive, "施行"⟩
theorem rule_a9ef6a47ad76_74 (e : Evidence) :
    review check_a9ef6a47ad76_74 e = .inOrder ↔ e.scope check_a9ef6a47ad76_74.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a9ef6a47ad76_74.before = .yes ∧ requiredOutcome check_a9ef6a47ad76_74 e = .yes ∧
      e.secondRecorded check_a9ef6a47ad76_74.next = .yes ∧ ∃ i j, e.position check_a9ef6a47ad76_74.before = some i ∧
        e.position check_a9ef6a47ad76_74.next = some j ∧ i < j :=
  order_iff check_a9ef6a47ad76_74 e
example : tests check_a9ef6a47ad76_74 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第三十条（节选）　本条例第二条规定的省人民政府指定编制控制性详细规划的镇，由省人民政府城市规划行政主管部门根据经济社会发展和推进城镇化的需要，分期提出控制性详细规划的编制、审批和实施适用本条例的城镇名单，报省人民政府同意后予以公布。
经准许或通过后的事项时序
-/
def check_dca7ece526e2_30 : Rule :=
  ⟨"本条例第二条规定的省人民政府指定编制控制性详细规划的镇，由省人民政府城市规划行政主管部门根据经济社会发展和推进城镇化的需要，分期提出控制性详细规划的编制、审批和实施适用本条例的城镇名单，报省人民政府同意后", .positive, "予以公布"⟩
theorem rule_dca7ece526e2_30 (e : Evidence) :
    review check_dca7ece526e2_30 e = .inOrder ↔ e.scope check_dca7ece526e2_30.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_dca7ece526e2_30.before = .yes ∧ requiredOutcome check_dca7ece526e2_30 e = .yes ∧
      e.secondRecorded check_dca7ece526e2_30.next = .yes ∧ ∃ i j, e.position check_dca7ece526e2_30.before = some i ∧
        e.position check_dca7ece526e2_30.next = some j ∧ i < j :=
  order_iff check_dca7ece526e2_30 e
set_option maxRecDepth 4096 in
example : tests check_dca7ece526e2_30 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128371c4876a1
原文节选
第十五条（节选）　民政部门对居民委员会建设的日常工作进行指导，居民委员会的设立、撤销、规模调整等事宜，由不设区的市（县）、市辖区的民政局审核后报本级人民政府决定。
前一环节结束后的事项时序
-/
def check_abc328e3d9af_15 : Rule :=
  ⟨"民政部门对居民委员会建设的日常工作进行指导，居民委员会的设立、撤销、规模调整等事宜，由不设区的市（县）、市辖区的民政局审核后", .done, "报本级人民政府决定"⟩
theorem rule_abc328e3d9af_15 (e : Evidence) :
    review check_abc328e3d9af_15 e = .inOrder ↔ e.scope check_abc328e3d9af_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_abc328e3d9af_15.before = .yes ∧ requiredOutcome check_abc328e3d9af_15 e = .yes ∧
      e.secondRecorded check_abc328e3d9af_15.next = .yes ∧ ∃ i j, e.position check_abc328e3d9af_15.before = some i ∧
        e.position check_abc328e3d9af_15.next = some j ∧ i < j :=
  order_iff check_abc328e3d9af_15 e
example : tests check_abc328e3d9af_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第二十四条（节选）　实施义务教育和普通高中教育的民办学校收取费用的项目和标准由学校提出，报审批部门审核，经价格主管部门批准后由学校公示执行。
经准许或通过后的事项时序
-/
def check_3af66db4b8d8_24 : Rule :=
  ⟨"实施义务教育和普通高中教育的民办学校收取费用的项目和标准由学校提出，报审批部门审核，经价格主管部门批准后", .positive, "由学校公示执行"⟩
theorem rule_3af66db4b8d8_24 (e : Evidence) :
    review check_3af66db4b8d8_24 e = .inOrder ↔ e.scope check_3af66db4b8d8_24.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3af66db4b8d8_24.before = .yes ∧ requiredOutcome check_3af66db4b8d8_24 e = .yes ∧
      e.secondRecorded check_3af66db4b8d8_24.next = .yes ∧ ∃ i j, e.position check_3af66db4b8d8_24.before = some i ∧
        e.position check_3af66db4b8d8_24.next = some j ∧ i < j :=
  order_iff check_3af66db4b8d8_24 e
example : tests check_3af66db4b8d8_24 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第三十八条（节选）　县级以上精神文明建设委员会办事机构根据本区域文明行为促进工作的现状和目标，结合群众性精神文明创建活动工作周期制定不文明行为重点治理清单和治理方案，经本级精神文明建设委员会批准后公布实施。
经准许或通过后的事项时序
-/
def check_74e9b18dd9da_38 : Rule :=
  ⟨"县级以上精神文明建设委员会办事机构根据本区域文明行为促进工作的现状和目标，结合群众性精神文明创建活动工作周期制定不文明行为重点治理清单和治理方案，经本级精神文明建设委员会批准后", .positive, "公布实施"⟩
theorem rule_74e9b18dd9da_38 (e : Evidence) :
    review check_74e9b18dd9da_38 e = .inOrder ↔ e.scope check_74e9b18dd9da_38.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_74e9b18dd9da_38.before = .yes ∧ requiredOutcome check_74e9b18dd9da_38 e = .yes ∧
      e.secondRecorded check_74e9b18dd9da_38.next = .yes ∧ ∃ i j, e.position check_74e9b18dd9da_38.before = some i ∧
        e.position check_74e9b18dd9da_38.next = some j ∧ i < j :=
  order_iff check_74e9b18dd9da_38 e
set_option maxRecDepth 4096 in
example : tests check_74e9b18dd9da_38 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第五条（节选）　对本省已通航和可开发通航的河流（包括运河，下同）、出海口门及沿海航道，编制或修订航道发展规划，应按国家规定权限报经批准后实施。
经准许或通过后的事项时序
-/
def check_07285a1726b2_5 : Rule :=
  ⟨"对本省已通航和可开发通航的河流（包括运河，下同）、出海口门及沿海航道，编制或修订航道发展规划，应按国家规定权限报经批准后", .positive, "实施"⟩
theorem rule_07285a1726b2_5 (e : Evidence) :
    review check_07285a1726b2_5 e = .inOrder ↔ e.scope check_07285a1726b2_5.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_07285a1726b2_5.before = .yes ∧ requiredOutcome check_07285a1726b2_5 e = .yes ∧
      e.secondRecorded check_07285a1726b2_5.next = .yes ∧ ∃ i j, e.position check_07285a1726b2_5.before = some i ∧
        e.position check_07285a1726b2_5.next = some j ∧ i < j :=
  order_iff check_07285a1726b2_5 e
example : tests check_07285a1726b2_5 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第十二条（节选）　县级以上人民政府对本省设定的行政许可，根据本行政区域经济和社会发展情况，认为可以停止实施的，按照程序报设定机关批准后，可以在本行政区域内停止实施该行政许可。
经准许或通过后的事项时序
-/
def check_dcb392ab084b_12 : Rule :=
  ⟨"县级以上人民政府对本省设定的行政许可，根据本行政区域经济和社会发展情况，认为可以停止实施的，按照程序报设定机关批准后", .positive, "，可以在本行政区域内停止实施该行政许可"⟩
theorem rule_dcb392ab084b_12 (e : Evidence) :
    review check_dcb392ab084b_12 e = .inOrder ↔ e.scope check_dcb392ab084b_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_dcb392ab084b_12.before = .yes ∧ requiredOutcome check_dcb392ab084b_12 e = .yes ∧
      e.secondRecorded check_dcb392ab084b_12.next = .yes ∧ ∃ i j, e.position check_dcb392ab084b_12.before = some i ∧
        e.position check_dcb392ab084b_12.next = some j ∧ i < j :=
  order_iff check_dcb392ab084b_12 e
example : tests check_dcb392ab084b_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
