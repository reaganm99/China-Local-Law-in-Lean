import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第九条（节选）　向省人民代表大会提出法规案，在省人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第三章规定的有关程序审议后，决定提请省人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_a8dc95d80edd_9 : Rule :=
  ⟨"向省人民代表大会提出法规案，在省人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第三章规定的有关程序审议后", .done, "，决定提请省人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_a8dc95d80edd_9 (e : Evidence) :
    review check_a8dc95d80edd_9 e = .inOrder ↔ e.scope check_a8dc95d80edd_9.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a8dc95d80edd_9.before = .yes ∧ requiredOutcome check_a8dc95d80edd_9 e = .yes ∧
      e.secondRecorded check_a8dc95d80edd_9.next = .yes ∧ ∃ i j, e.position check_a8dc95d80edd_9.before = some i ∧
        e.position check_a8dc95d80edd_9.next = some j ∧ i < j :=
  order_iff check_a8dc95d80edd_9 e
example : tests check_a8dc95d80edd_9 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第三十六条（节选）　省人民代表大会会议听取和审议各项工作报告后作出相应的决议。
前一环节结束后的事项时序
-/
def check_5c39907991c8_36 : Rule :=
  ⟨"省人民代表大会会议听取和审议各项工作报告后", .done, "作出相应的决议"⟩
theorem rule_5c39907991c8_36 (e : Evidence) :
    review check_5c39907991c8_36 e = .inOrder ↔ e.scope check_5c39907991c8_36.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5c39907991c8_36.before = .yes ∧ requiredOutcome check_5c39907991c8_36 e = .yes ∧
      e.secondRecorded check_5c39907991c8_36.next = .yes ∧ ∃ i j, e.position check_5c39907991c8_36.before = some i ∧
        e.position check_5c39907991c8_36.next = some j ∧ i < j :=
  order_iff check_5c39907991c8_36 e
example : tests check_5c39907991c8_36 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第十四条（节选）　原穿越城镇的公路路段两侧建筑控制区，由县级以上人民政府交通主管部门会同同级规划部门，依据《中华人民共和国公路法》和《中华人民共和国城市规划法》确定，经同级人民政府批准后，予以公告。
经准许或通过后的事项时序
-/
def check_aafcd7199ffd_14 : Rule :=
  ⟨"原穿越城镇的公路路段两侧建筑控制区，由县级以上人民政府交通主管部门会同同级规划部门，依据《中华人民共和国公路法》和《中华人民共和国城市规划法》确定，经同级人民政府批准后", .positive, "，予以公告"⟩
theorem rule_aafcd7199ffd_14 (e : Evidence) :
    review check_aafcd7199ffd_14 e = .inOrder ↔ e.scope check_aafcd7199ffd_14.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_aafcd7199ffd_14.before = .yes ∧ requiredOutcome check_aafcd7199ffd_14 e = .yes ∧
      e.secondRecorded check_aafcd7199ffd_14.next = .yes ∧ ∃ i j, e.position check_aafcd7199ffd_14.before = some i ∧
        e.position check_aafcd7199ffd_14.next = some j ∧ i < j :=
  order_iff check_aafcd7199ffd_14 e
example : tests check_aafcd7199ffd_14 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第三十八条（节选）　土地所有权人应当将集体经营性建设用地依法评估后，根据土地估价结果、产业政策和土地市场情况等，经依法民主决策，综合确定出让、出租底价，以及投标保证金、竞买保证金、起始价等。
前一环节结束后的事项时序
-/
def check_a6764ba02342_38 : Rule :=
  ⟨"土地所有权人应当将集体经营性建设用地依法评估后", .done, "，根据土地估价结果、产业政策和土地市场情况等，经依法民主决策，综合确定出让、出租底价，以及投标保证金、竞买保证金、起始价等"⟩
theorem rule_a6764ba02342_38 (e : Evidence) :
    review check_a6764ba02342_38 e = .inOrder ↔ e.scope check_a6764ba02342_38.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a6764ba02342_38.before = .yes ∧ requiredOutcome check_a6764ba02342_38 e = .yes ∧
      e.secondRecorded check_a6764ba02342_38.next = .yes ∧ ∃ i j, e.position check_a6764ba02342_38.before = some i ∧
        e.position check_a6764ba02342_38.next = some j ∧ i < j :=
  order_iff check_a6764ba02342_38 e
example : tests check_a6764ba02342_38 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第十四条（节选）　外商投资企业、私营企业及其职工，城镇个体劳动者缴费基数难以确定的，由企业和城镇个体劳动者申报，经当地地方税务机关核准后予以确定。
经准许或通过后的事项时序
-/
def check_ba140424a521_14 : Rule :=
  ⟨"外商投资企业、私营企业及其职工，城镇个体劳动者缴费基数难以确定的，由企业和城镇个体劳动者申报，经当地地方税务机关核准后", .positive, "予以确定"⟩
theorem rule_ba140424a521_14 (e : Evidence) :
    review check_ba140424a521_14 e = .inOrder ↔ e.scope check_ba140424a521_14.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_ba140424a521_14.before = .yes ∧ requiredOutcome check_ba140424a521_14 e = .yes ∧
      e.secondRecorded check_ba140424a521_14.next = .yes ∧ ∃ i j, e.position check_ba140424a521_14.before = some i ∧
        e.position check_ba140424a521_14.next = some j ∧ i < j :=
  order_iff check_ba140424a521_14 e
example : tests check_ba140424a521_14 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第十三条（节选）　村庄建设规划须经村民会议或村民代表会议讨论通过，由乡（镇）人民政府审查同意后，报县级人民政府批准。
经准许或通过后的事项时序
-/
def check_75a7ddc08d4e_13 : Rule :=
  ⟨"村庄建设规划须经村民会议或村民代表会议讨论通过，由乡（镇）人民政府审查同意后", .positive, "，报县级人民政府批准"⟩
theorem rule_75a7ddc08d4e_13 (e : Evidence) :
    review check_75a7ddc08d4e_13 e = .inOrder ↔ e.scope check_75a7ddc08d4e_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_75a7ddc08d4e_13.before = .yes ∧ requiredOutcome check_75a7ddc08d4e_13 e = .yes ∧
      e.secondRecorded check_75a7ddc08d4e_13.next = .yes ∧ ∃ i j, e.position check_75a7ddc08d4e_13.before = some i ∧
        e.position check_75a7ddc08d4e_13.next = some j ∧ i < j :=
  order_iff check_75a7ddc08d4e_13 e
example : tests check_75a7ddc08d4e_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第二十条（节选）　县级以上地方人民政府水行政主管部门根据河道堤防的重要程度、堤基状况等，可以在河道管理范围的相连地域划定堤防安全保护区，经本级人民政府批准后，予以公布并设立标志。
经准许或通过后的事项时序
-/
def check_798fa7fb70fa_20 : Rule :=
  ⟨"县级以上地方人民政府水行政主管部门根据河道堤防的重要程度、堤基状况等，可以在河道管理范围的相连地域划定堤防安全保护区，经本级人民政府批准后", .positive, "，予以公布并设立标志"⟩
theorem rule_798fa7fb70fa_20 (e : Evidence) :
    review check_798fa7fb70fa_20 e = .inOrder ↔ e.scope check_798fa7fb70fa_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_798fa7fb70fa_20.before = .yes ∧ requiredOutcome check_798fa7fb70fa_20 e = .yes ∧
      e.secondRecorded check_798fa7fb70fa_20.next = .yes ∧ ∃ i j, e.position check_798fa7fb70fa_20.before = some i ∧
        e.position check_798fa7fb70fa_20.next = some j ∧ i < j :=
  order_iff check_798fa7fb70fa_20 e
example : tests check_798fa7fb70fa_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第十一条（节选）　航道建设项目应当根据建设规模、资金来源等由设区的市以上航道主管部门依据管理职责组织竣工验收，验收合格后方可交付使用。
经准许或通过后的事项时序
-/
def check_8279be21f511_11 : Rule :=
  ⟨"航道建设项目应当根据建设规模、资金来源等由设区的市以上航道主管部门依据管理职责组织竣工验收，验收合格后", .positive, "方可交付使用"⟩
theorem rule_8279be21f511_11 (e : Evidence) :
    review check_8279be21f511_11 e = .inOrder ↔ e.scope check_8279be21f511_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8279be21f511_11.before = .yes ∧ requiredOutcome check_8279be21f511_11 e = .yes ∧
      e.secondRecorded check_8279be21f511_11.next = .yes ∧ ∃ i j, e.position check_8279be21f511_11.before = some i ∧
        e.position check_8279be21f511_11.next = some j ∧ i < j :=
  order_iff check_8279be21f511_11 e
example : tests check_8279be21f511_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
