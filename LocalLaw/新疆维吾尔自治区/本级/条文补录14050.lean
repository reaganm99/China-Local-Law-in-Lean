import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第十五条（节选）　经营主体申请办理住所变更登记的，登记机关应当依法及时办理。
触发事实下的义务记录
-/
def check_a23cba3fdac8_15 : Rule :=
  ⟨"经营主体申请办理住所变更登记的", "登记机关", "依法及时办理", .condition, .duty⟩
theorem rule_a23cba3fdac8_15 (e : Evidence) :
    review check_a23cba3fdac8_15 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_a23cba3fdac8_15.condition = .yes ∧
      e.sameSubject check_a23cba3fdac8_15.subject = .yes ∧ stageFact check_a23cba3fdac8_15 e = .yes ∧
      e.occurrence check_a23cba3fdac8_15.action = .yes :=
  positive_iff check_a23cba3fdac8_15 e
example : tests check_a23cba3fdac8_15 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第七条（节选）　拖拉机、联合收割机使用期间登记事项发生变更、所有权转移、抵押或者报废的，其所有人应当到登记地农业机械化主管部门办理有关手续。
触发事实下的义务记录
-/
def check_b1ab13f06661_7 : Rule :=
  ⟨"拖拉机、联合收割机使用期间登记事项发生变更、所有权转移、抵押或者报废的", "其所有人", "到登记地农业机械化主管部门办理有关手续", .condition, .duty⟩
theorem rule_b1ab13f06661_7 (e : Evidence) :
    review check_b1ab13f06661_7 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_b1ab13f06661_7.condition = .yes ∧
      e.sameSubject check_b1ab13f06661_7.subject = .yes ∧ stageFact check_b1ab13f06661_7 e = .yes ∧
      e.occurrence check_b1ab13f06661_7.action = .yes :=
  positive_iff check_b1ab13f06661_7 e
example : tests check_b1ab13f06661_7 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第十八条（节选）　农村公路建设项目完工后，应当按照有关规定进行验收。
后续时点下的义务记录
-/
def check_2cee74f49287_18 : Rule :=
  ⟨"农村公路建设项目完工后", "", "按照有关规定进行验收", .after, .duty⟩
theorem rule_2cee74f49287_18 (e : Evidence) :
    review check_2cee74f49287_18 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_2cee74f49287_18.condition = .yes ∧
      e.sameSubject check_2cee74f49287_18.subject = .yes ∧ stageFact check_2cee74f49287_18 e = .yes ∧
      e.occurrence check_2cee74f49287_18.action = .yes :=
  positive_iff check_2cee74f49287_18 e
example : tests check_2cee74f49287_18 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .otherStage, .dutyRecorded] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第四十四条（节选）　经过两次选举仍然未能选出足额的代表时，选举委员会可以宣布结束选举。
办理场合下的可选路径记录
-/
def check_2661f2031802_44 : Rule :=
  ⟨"经过两次选举仍然未能选出足额的代表时", "选举委员会", "宣布结束选举", .during, .option⟩
theorem rule_2661f2031802_44 (e : Evidence) :
    review check_2661f2031802_44 e = .selected ↔ e.scope = .yes ∧ e.facts check_2661f2031802_44.condition = .yes ∧
      e.sameSubject check_2661f2031802_44.subject = .yes ∧ stageFact check_2661f2031802_44 e = .yes ∧
      e.occurrence check_2661f2031802_44.action = .yes :=
  positive_iff check_2661f2031802_44 e
example : tests check_2661f2031802_44 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .selected, .otherStage] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第二十四条（节选）　发展规划草案在报送审核或者批准前，发展规划编制部门应当通过公布规划草案、举行听证会等形式，广泛听取社会公众的意见。
前置时点下的义务记录
-/
def check_5d7268523e8a_24 : Rule :=
  ⟨"发展规划草案在报送审核或者批准前", "发展规划编制部门", "通过公布规划草案、举行听证会等形式，广泛听取社会公众的意见", .before, .duty⟩
theorem rule_5d7268523e8a_24 (e : Evidence) :
    review check_5d7268523e8a_24 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_5d7268523e8a_24.condition = .yes ∧
      e.sameSubject check_5d7268523e8a_24.subject = .yes ∧ stageFact check_5d7268523e8a_24 e = .yes ∧
      e.occurrence check_5d7268523e8a_24.action = .yes :=
  positive_iff check_5d7268523e8a_24 e
example : tests check_5d7268523e8a_24 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .dutyRecorded, .otherStage, .otherStage] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第五十一条（节选）　人民法院通知司法鉴定人出庭作证的，应当依法在开庭三日前将通知书送达司法鉴定机构，并给予司法鉴定人必要的在途时间。
触发事实下的义务记录
-/
def check_4a59f2d6ac94_51 : Rule :=
  ⟨"人民法院通知司法鉴定人出庭作证的", "", "依法在开庭三日前将通知书送达司法鉴定机构，并给予司法鉴定人必要的在途时间", .condition, .duty⟩
theorem rule_4a59f2d6ac94_51 (e : Evidence) :
    review check_4a59f2d6ac94_51 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_4a59f2d6ac94_51.condition = .yes ∧
      e.sameSubject check_4a59f2d6ac94_51.subject = .yes ∧ stageFact check_4a59f2d6ac94_51 e = .yes ∧
      e.occurrence check_4a59f2d6ac94_51.action = .yes :=
  positive_iff check_4a59f2d6ac94_51 e
example : tests check_4a59f2d6ac94_51 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第八条（节选）　按份共有人转让其享有的份额的，可以单方申请。
触发事实下的可选路径记录
-/
def check_9305dbd0e8f0_8 : Rule :=
  ⟨"按份共有人转让其享有的份额的", "", "单方申请", .condition, .option⟩
theorem rule_9305dbd0e8f0_8 (e : Evidence) :
    review check_9305dbd0e8f0_8 e = .selected ↔ e.scope = .yes ∧ e.facts check_9305dbd0e8f0_8.condition = .yes ∧
      e.sameSubject check_9305dbd0e8f0_8.subject = .yes ∧ stageFact check_9305dbd0e8f0_8 e = .yes ∧
      e.occurrence check_9305dbd0e8f0_8.action = .yes :=
  positive_iff check_9305dbd0e8f0_8 e
example : tests check_9305dbd0e8f0_8 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第二十一条（节选）　对自管供热设施无管理能力的，可以委托供热单位有偿代管，具体事项由双方协商确定。
触发事实下的可选路径记录
-/
def check_ce80f8961a30_21 : Rule :=
  ⟨"对自管供热设施无管理能力的", "", "委托供热单位有偿代管，具体事项由双方协商确定", .condition, .option⟩
theorem rule_ce80f8961a30_21 (e : Evidence) :
    review check_ce80f8961a30_21 e = .selected ↔ e.scope = .yes ∧ e.facts check_ce80f8961a30_21.condition = .yes ∧
      e.sameSubject check_ce80f8961a30_21.subject = .yes ∧ stageFact check_ce80f8961a30_21 e = .yes ∧
      e.occurrence check_ce80f8961a30_21.action = .yes :=
  positive_iff check_ce80f8961a30_21 e
example : tests check_ce80f8961a30_21 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第二十二条（节选）　因热源单位或者供热单位责任造成连续停热超过二十四小时的，供热单位应当按日折算标准热价，并在供热期结束后向热用户两倍退还热费。
触发事实下的义务记录
-/
def check_ce80f8961a30_22 : Rule :=
  ⟨"因热源单位或者供热单位责任造成连续停热超过二十四小时的", "供热单位", "按日折算标准热价，并在供热期结束后向热用户两倍退还热费", .condition, .duty⟩
theorem rule_ce80f8961a30_22 (e : Evidence) :
    review check_ce80f8961a30_22 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_ce80f8961a30_22.condition = .yes ∧
      e.sameSubject check_ce80f8961a30_22.subject = .yes ∧ stageFact check_ce80f8961a30_22 e = .yes ∧
      e.occurrence check_ce80f8961a30_22.action = .yes :=
  positive_iff check_ce80f8961a30_22 e
example : tests check_ce80f8961a30_22 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第二十七条（节选）　热用户逾期不交纳热费的，应当按照供用热力合同约定支付违约金。
触发事实下的义务记录
-/
def check_ce80f8961a30_27 : Rule :=
  ⟨"热用户逾期不交纳热费的", "", "按照供用热力合同约定支付违约金", .condition, .duty⟩
theorem rule_ce80f8961a30_27 (e : Evidence) :
    review check_ce80f8961a30_27 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_ce80f8961a30_27.condition = .yes ∧
      e.sameSubject check_ce80f8961a30_27.subject = .yes ∧ stageFact check_ce80f8961a30_27 e = .yes ∧
      e.occurrence check_ce80f8961a30_27.action = .yes :=
  positive_iff check_ce80f8961a30_27 e
example : tests check_ce80f8961a30_27 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第二十三条（节选）　用人单位在录（聘）用女职工时，应当依法与其签订具备女职工特殊保护条款的劳动（聘用）合同或者服务协议。
办理场合下的义务记录
-/
def check_6f3e0f6994b1_23 : Rule :=
  ⟨"用人单位在录（聘）用女职工时", "", "依法与其签订具备女职工特殊保护条款的劳动（聘用）合同或者服务协议", .during, .duty⟩
theorem rule_6f3e0f6994b1_23 (e : Evidence) :
    review check_6f3e0f6994b1_23 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_6f3e0f6994b1_23.condition = .yes ∧
      e.sameSubject check_6f3e0f6994b1_23.subject = .yes ∧ stageFact check_6f3e0f6994b1_23 e = .yes ∧
      e.occurrence check_6f3e0f6994b1_23.action = .yes :=
  positive_iff check_6f3e0f6994b1_23 e
example : tests check_6f3e0f6994b1_23 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第十五条（节选）　通过协议定价的，应当在本单位公示科技成果名称和拟交易价格。
触发事实下的义务记录
-/
def check_949a73e321a1_15 : Rule :=
  ⟨"通过协议定价的", "", "在本单位公示科技成果名称和拟交易价格", .condition, .duty⟩
theorem rule_949a73e321a1_15 (e : Evidence) :
    review check_949a73e321a1_15 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_949a73e321a1_15.condition = .yes ∧
      e.sameSubject check_949a73e321a1_15.subject = .yes ∧ stageFact check_949a73e321a1_15 e = .yes ∧
      e.occurrence check_949a73e321a1_15.action = .yes :=
  positive_iff check_949a73e321a1_15 e
example : tests check_949a73e321a1_15 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第十五条（节选）　发包方将勘察设计平行发包给几个勘察设计单位的，必须选定一个勘察设计单位作为主设计单位，负责整个工程项目勘察设计的总体协调。
触发事实下的义务记录
-/
def check_3ed6fe051900_15 : Rule :=
  ⟨"发包方将勘察设计平行发包给几个勘察设计单位的", "", "选定一个勘察设计单位作为主设计单位，负责整个工程项目勘察设计的总体协调", .condition, .duty⟩
theorem rule_3ed6fe051900_15 (e : Evidence) :
    review check_3ed6fe051900_15 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_3ed6fe051900_15.condition = .yes ∧
      e.sameSubject check_3ed6fe051900_15.subject = .yes ∧ stageFact check_3ed6fe051900_15 e = .yes ∧
      e.occurrence check_3ed6fe051900_15.action = .yes :=
  positive_iff check_3ed6fe051900_15 e
example : tests check_3ed6fe051900_15 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第五十八条（节选）　数据处理者委托他人代为处理数据的，应当与其签订安全协议，明确数据安全保护责任。
触发事实下的义务记录
-/
def check_2f1dadf24251_58 : Rule :=
  ⟨"数据处理者委托他人代为处理数据的", "", "与其签订安全协议，明确数据安全保护责任", .condition, .duty⟩
theorem rule_2f1dadf24251_58 (e : Evidence) :
    review check_2f1dadf24251_58 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_2f1dadf24251_58.condition = .yes ∧
      e.sameSubject check_2f1dadf24251_58.subject = .yes ∧ stageFact check_2f1dadf24251_58 e = .yes ∧
      e.occurrence check_2f1dadf24251_58.action = .yes :=
  positive_iff check_2f1dadf24251_58 e
example : tests check_2f1dadf24251_58 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第三十一条（节选）　复审结论为修订地方标准的，应当按照本条例规定的地方标准制定程序执行。
触发事实下的义务记录
-/
def check_6faa9a96f8e2_31 : Rule :=
  ⟨"复审结论为修订地方标准的", "", "按照本条例规定的地方标准制定程序执行", .condition, .duty⟩
theorem rule_6faa9a96f8e2_31 (e : Evidence) :
    review check_6faa9a96f8e2_31 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_6faa9a96f8e2_31.condition = .yes ∧
      e.sameSubject check_6faa9a96f8e2_31.subject = .yes ∧ stageFact check_6faa9a96f8e2_31 e = .yes ∧
      e.occurrence check_6faa9a96f8e2_31.action = .yes :=
  positive_iff check_6faa9a96f8e2_31 e
example : tests check_6faa9a96f8e2_31 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第七十四条（节选）　供水、供电、供热、供气、通信、有线电视等专业经营单位，委托物业服务人对物业管理区域内有关设施设备进行日常维修养护的，双方应当签订书面委托协议，明确委托的主要事项和费用支付的标准和方式。
触发事实下的义务记录
-/
def check_4ff48313a194_74 : Rule :=
  ⟨"供水、供电、供热、供气、通信、有线电视等专业经营单位，委托物业服务人对物业管理区域内有关设施设备进行日常维修养护的", "双方", "签订书面委托协议，明确委托的主要事项和费用支付的标准和方式", .condition, .duty⟩
theorem rule_4ff48313a194_74 (e : Evidence) :
    review check_4ff48313a194_74 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_4ff48313a194_74.condition = .yes ∧
      e.sameSubject check_4ff48313a194_74.subject = .yes ∧ stageFact check_4ff48313a194_74 e = .yes ∧
      e.occurrence check_4ff48313a194_74.action = .yes :=
  positive_iff check_4ff48313a194_74 e
example : tests check_4ff48313a194_74 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第十六条（节选）　子女或者其他亲属以老年人的名义向有关部门、机构申请办理房屋产权、股权、土地承包经营权、土地使用权等权益的权属转移、变更登记，或者申请办理公证时，有关部门和机构应当通过面谈、电话、视频或者书面等方式核实老年人的真实意思，依法办理并为老年人提供便利。
办理场合下的义务记录
-/
def check_5483536fd485_16 : Rule :=
  ⟨"子女或者其他亲属以老年人的名义向有关部门、机构申请办理房屋产权、股权、土地承包经营权、土地使用权等权益的权属转移、变更登记，或者申请办理公证时", "有关部门和机构", "通过面谈、电话、视频或者书面等方式核实老年人的真实意思，依法办理并为老年人提供便利", .during, .duty⟩
theorem rule_5483536fd485_16 (e : Evidence) :
    review check_5483536fd485_16 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_5483536fd485_16.condition = .yes ∧
      e.sameSubject check_5483536fd485_16.subject = .yes ∧ stageFact check_5483536fd485_16 e = .yes ∧
      e.occurrence check_5483536fd485_16.action = .yes :=
  positive_iff check_5483536fd485_16 e
example : tests check_5483536fd485_16 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第二十条（节选）　收件人发现内件短少、损毁或者与运单不符时，可以拒绝签收，并在运单上注明原因、时间，签署姓名。
办理场合下的可选路径记录
-/
def check_2a37d639f7de_20 : Rule :=
  ⟨"收件人发现内件短少、损毁或者与运单不符时", "", "拒绝签收，并在运单上注明原因、时间，签署姓名", .during, .option⟩
theorem rule_2a37d639f7de_20 (e : Evidence) :
    review check_2a37d639f7de_20 e = .selected ↔ e.scope = .yes ∧ e.facts check_2a37d639f7de_20.condition = .yes ∧
      e.sameSubject check_2a37d639f7de_20.subject = .yes ∧ stageFact check_2a37d639f7de_20 e = .yes ∧
      e.occurrence check_2a37d639f7de_20.action = .yes :=
  positive_iff check_2a37d639f7de_20 e
example : tests check_2a37d639f7de_20 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .selected, .otherStage] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第二十三条（节选）　确因工作需要调整其工作岗位的，应当事先征求用人单位工会和上一级工会的意见，并征得本人同意。
触发事实下的义务记录
-/
def check_505ecf508649_23 : Rule :=
  ⟨"确因工作需要调整其工作岗位的", "", "事先征求用人单位工会和上一级工会的意见，并征得本人同意", .condition, .duty⟩
theorem rule_505ecf508649_23 (e : Evidence) :
    review check_505ecf508649_23 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_505ecf508649_23.condition = .yes ∧
      e.sameSubject check_505ecf508649_23.subject = .yes ∧ stageFact check_505ecf508649_23 e = .yes ∧
      e.occurrence check_505ecf508649_23.action = .yes :=
  positive_iff check_505ecf508649_23 e
example : tests check_505ecf508649_23 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第三十九条（节选）　高速公路建筑控制区内原有的合法建筑物、构筑物需要拆除的，应当依法给予补偿。
触发事实下的义务记录
-/
def check_da3c012ad40b_39 : Rule :=
  ⟨"高速公路建筑控制区内原有的合法建筑物、构筑物需要拆除的", "", "依法给予补偿", .condition, .duty⟩
theorem rule_da3c012ad40b_39 (e : Evidence) :
    review check_da3c012ad40b_39 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_da3c012ad40b_39.condition = .yes ∧
      e.sameSubject check_da3c012ad40b_39.subject = .yes ∧ stageFact check_da3c012ad40b_39 e = .yes ∧
      e.occurrence check_da3c012ad40b_39.action = .yes :=
  positive_iff check_da3c012ad40b_39 e
example : tests check_da3c012ad40b_39 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
