import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第三十五条（节选）　广告主发布涉及专利的广告，应当提供该专利权有效证明。
文书及材料核对
-/
def check_cb3d125c8f0f_35 : Rule := ⟨"广告主发布涉及专利的广告，", .submit, none, "提供", "该专利权有效证明", []⟩
theorem rule_cb3d125c8f0f_35 (e : Evidence) :
    review check_cb3d125c8f0f_35 e = .unmet ↔ deficient check_cb3d125c8f0f_35 e :=
  gap_iff check_cb3d125c8f0f_35 e
example : tests check_cb3d125c8f0f_35 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第九条（节选）　交通建设工程招标文件应当依法明确安全生产要求，
明确事项核对
-/
def check_88fe87251209_9 : Rule := ⟨"交通建设工程招标文件", .specify, some "依法", "明确", "安全生产要求", []⟩
theorem rule_88fe87251209_9 (e : Evidence) :
    review check_88fe87251209_9 e = .unmet ↔ deficient check_88fe87251209_9 e :=
  gap_iff check_88fe87251209_9 e
example : tests check_88fe87251209_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第四十三条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_4a0f2003a56d_43 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_4a0f2003a56d_43 (e : Evidence) :
    review check_4a0f2003a56d_43 e = .unmet ↔ deficient check_4a0f2003a56d_43 e :=
  gap_iff check_4a0f2003a56d_43 e
example : tests check_4a0f2003a56d_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第三十条（节选）　议案在交付表决前，提案人要求撤回的，应当说明理由。
说明与告知内容核对
-/
def check_5c39907991c8_30 : Rule := ⟨"议案在交付表决前，提案人要求撤回的，", .explain, none, "说明", "理由", []⟩
theorem rule_5c39907991c8_30 (e : Evidence) :
    review check_5c39907991c8_30 e = .unmet ↔ deficient check_5c39907991c8_30 e :=
  gap_iff check_5c39907991c8_30 e
example : tests check_5c39907991c8_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第四十九条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_5c39907991c8_49 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_5c39907991c8_49 (e : Evidence) :
    review check_5c39907991c8_49 e = .unmet ↔ deficient check_5c39907991c8_49 e :=
  gap_iff check_5c39907991c8_49 e
example : tests check_5c39907991c8_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第五十五条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_5c39907991c8_55 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_5c39907991c8_55 (e : Evidence) :
    review check_5c39907991c8_55 e = .unmet ↔ deficient check_5c39907991c8_55 e :=
  gap_iff check_5c39907991c8_55 e
example : tests check_5c39907991c8_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第五条（节选）　企业录用职工，必须依法订立劳动合同。
签署事项核对
-/
def check_f623fb229e98_5 : Rule := ⟨"企业录用职工，", .sign, some "依法", "订立", "劳动合同", []⟩
theorem rule_f623fb229e98_5 (e : Evidence) :
    review check_f623fb229e98_5 e = .unmet ↔ deficient check_f623fb229e98_5 e :=
  gap_iff check_f623fb229e98_5 e
example : tests check_f623fb229e98_5 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第二十条（节选）　捐赠兴建公益事业工程项目的，捐赠人与受赠人应当订立书面捐赠协议，
签署事项核对
-/
def check_6549541c9c36_20 : Rule := ⟨"捐赠兴建公益事业工程项目的，捐赠人与受赠人", .sign, none, "订立", "书面捐赠协议", []⟩
theorem rule_6549541c9c36_20 (e : Evidence) :
    review check_6549541c9c36_20 e = .unmet ↔ deficient check_6549541c9c36_20 e :=
  gap_iff check_6549541c9c36_20 e
example : tests check_6549541c9c36_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第五十二条（节选）　罢免要求应当写明罢免理由。
明示记载内容核对
-/
def check_27c48bbf3fdd_52 : Rule := ⟨"罢免要求", .record, none, "写明", "罢免理由", []⟩
theorem rule_27c48bbf3fdd_52 (e : Evidence) :
    review check_27c48bbf3fdd_52 e = .unmet ↔ deficient check_27c48bbf3fdd_52 e :=
  gap_iff check_27c48bbf3fdd_52 e
example : tests check_27c48bbf3fdd_52 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第三十九条（节选）　抵押合同变更、终止或解除的，抵押双方当事人应当提出书面申请，
文书及材料核对
-/
def check_2e6325da2d62_39 : Rule := ⟨"抵押合同变更、终止或解除的，抵押双方当事人", .submit, none, "提出", "书面申请", []⟩
theorem rule_2e6325da2d62_39 (e : Evidence) :
    review check_2e6325da2d62_39 e = .unmet ↔ deficient check_2e6325da2d62_39 e :=
  gap_iff check_2e6325da2d62_39 e
example : tests check_2e6325da2d62_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第七条（节选）　城市总体规划应当包括城市园林绿化规划。
明确事项核对
-/
def check_437065f75dd8_7 : Rule := ⟨"城市总体规划", .specify, none, "包括", "城市园林绿化规划", []⟩
theorem rule_437065f75dd8_7 (e : Evidence) :
    review check_437065f75dd8_7 e = .unmet ↔ deficient check_437065f75dd8_7 e :=
  gap_iff check_437065f75dd8_7 e
example : tests check_437065f75dd8_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第二十一条（节选）　城市总体规划应当包括城市环境卫生设施规划。
明确事项核对
-/
def check_a67a2579b4a4_21 : Rule := ⟨"城市总体规划", .specify, none, "包括", "城市环境卫生设施规划", []⟩
theorem rule_a67a2579b4a4_21 (e : Evidence) :
    review check_a67a2579b4a4_21 e = .unmet ↔ deficient check_a67a2579b4a4_21 e :=
  gap_iff check_a67a2579b4a4_21 e
example : tests check_a67a2579b4a4_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第十七条（节选）　运用会计信息化手段进行会计核算的单位，还应当提供相应的电子数据。
文书及材料核对
-/
def check_f07590512103_17 : Rule := ⟨"运用会计信息化手段进行会计核算的单位，还", .submit, none, "提供", "相应的电子数据", []⟩
theorem rule_f07590512103_17 (e : Evidence) :
    review check_f07590512103_17 e = .unmet ↔ deficient check_f07590512103_17 e :=
  gap_iff check_f07590512103_17 e
example : tests check_f07590512103_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第四十三条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_0b08bedcdc43_43 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_0b08bedcdc43_43 (e : Evidence) :
    review check_0b08bedcdc43_43 e = .unmet ↔ deficient check_0b08bedcdc43_43 e :=
  gap_iff check_0b08bedcdc43_43 e
example : tests check_0b08bedcdc43_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第八条（节选）　买卖房屋、与经营者调换房屋产权证应当签订书面合同。
签署事项核对
-/
def check_63ac0f9702a5_8 : Rule := ⟨"买卖房屋、与经营者调换房屋产权证", .sign, none, "签订", "书面合同", []⟩
theorem rule_63ac0f9702a5_8 (e : Evidence) :
    review check_63ac0f9702a5_8 e = .unmet ↔ deficient check_63ac0f9702a5_8 e :=
  gap_iff check_63ac0f9702a5_8 e
example : tests check_63ac0f9702a5_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第六条（节选）　受赠单位接受台湾同胞捐赠，应当提出受赠申请书，
文书及材料核对
-/
def check_7cdcbcab7822_6 : Rule := ⟨"受赠单位接受台湾同胞捐赠，", .submit, none, "提出", "受赠申请书", []⟩
theorem rule_7cdcbcab7822_6 (e : Evidence) :
    review check_7cdcbcab7822_6 e = .unmet ↔ deficient check_7cdcbcab7822_6 e :=
  gap_iff check_7cdcbcab7822_6 e
example : tests check_7cdcbcab7822_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第三十条（节选）　总体规划中应当明确涉台文物的保护标准和保护重点，
明确事项核对
-/
def check_a0463a945a8f_30 : Rule := ⟨"总体规划中", .specify, none, "明确", "涉台文物的保护标准和保护重点", []⟩
theorem rule_a0463a945a8f_30 (e : Evidence) :
    review check_a0463a945a8f_30 e = .unmet ↔ deficient check_a0463a945a8f_30 e :=
  gap_iff check_a0463a945a8f_30 e
example : tests check_a0463a945a8f_30 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第十一条（节选）　森林火灾应急方案应当包括火情报告、职责分工、人员调配、火灾扑救、保障措施、疏散撤离、灾后处置等内容。
明确事项核对
-/
def check_7241dc953955_11 : Rule := ⟨"森林火灾应急方案", .specify, none, "包括", "火情报告、职责分工、人员调配、火灾扑救、保障措施、疏散撤离、灾后处置等内容", []⟩
theorem rule_7241dc953955_11 (e : Evidence) :
    review check_7241dc953955_11 e = .unmet ↔ deficient check_7241dc953955_11 e :=
  gap_iff check_7241dc953955_11 e
example : tests check_7241dc953955_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第四十条（节选）　登载、展示的地图应当标明编制单位的名称和地图审图号。
明示记载内容核对
-/
def check_5ca802163610_40 : Rule := ⟨"登载、展示的地图", .record, none, "标明", "编制单位的名称和地图审图号", []⟩
theorem rule_5ca802163610_40 (e : Evidence) :
    review check_5ca802163610_40 e = .unmet ↔ deficient check_5ca802163610_40 e :=
  gap_iff check_5ca802163610_40 e
example : tests check_5ca802163610_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第十八条（节选）　依法登记的交通运输船舶、渔业船舶、体育运动船舶应当标明船名船号。
明示记载内容核对
-/
def check_2a297d8fe7c6_18 : Rule := ⟨"依法登记的交通运输船舶、渔业船舶、体育运动船舶", .record, none, "标明", "船名船号", []⟩
theorem rule_2a297d8fe7c6_18 (e : Evidence) :
    review check_2a297d8fe7c6_18 e = .unmet ↔ deficient check_2a297d8fe7c6_18 e :=
  gap_iff check_2a297d8fe7c6_18 e
example : tests check_2a297d8fe7c6_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第二十八条（节选）　承担防汛任务的水工程管理单位必须明确防洪安全责任人，
明确事项核对
-/
def check_f0948cd3f72e_28 : Rule := ⟨"承担防汛任务的水工程管理单位", .specify, none, "明确", "防洪安全责任人", []⟩
theorem rule_f0948cd3f72e_28 (e : Evidence) :
    review check_f0948cd3f72e_28 e = .unmet ↔ deficient check_f0948cd3f72e_28 e :=
  gap_iff check_f0948cd3f72e_28 e
example : tests check_f0948cd3f72e_28 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第十七条（节选）　风景名胜区规划报送审批的材料应当包括社会各界的意见以及意见采纳的情况和未予采纳的理由。
明确事项核对
-/
def check_73e408255b19_17 : Rule := ⟨"风景名胜区规划报送审批的材料", .specify, none, "包括", "社会各界的意见以及意见采纳的情况和未予采纳的理由", []⟩
theorem rule_73e408255b19_17 (e : Evidence) :
    review check_73e408255b19_17 e = .unmet ↔ deficient check_73e408255b19_17 e :=
  gap_iff check_73e408255b19_17 e
example : tests check_73e408255b19_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
