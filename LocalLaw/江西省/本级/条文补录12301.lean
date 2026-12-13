import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第三十二条（节选）　区域性、行业性工资集体合同范围内的企业和本企业职工方单独进行工资协商的，其约定的工资不得低于区域性、行业性工资集体合同规定的标准。
触发事实下的禁令记录
-/
def check_835ef11d152a_32 : Rule :=
  ⟨"区域性、行业性工资集体合同范围内的企业和本企业职工方单独进行工资协商的", "其约定的工资", "低于区域性、行业性工资集体合同规定的标准", .condition, .ban⟩
theorem rule_835ef11d152a_32 (e : Evidence) :
    review check_835ef11d152a_32 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_835ef11d152a_32.condition = .yes ∧
      e.sameSubject check_835ef11d152a_32.subject = .yes ∧ stageFact check_835ef11d152a_32 e = .yes ∧
      e.occurrence check_835ef11d152a_32.action = .yes :=
  positive_iff check_835ef11d152a_32 e
example : tests check_835ef11d152a_32 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第十一条（节选）　村集体经济组织或者村民委员会发包的，不得改变村内各集体经济组织农民集体所有的土地的所有权。
触发事实下的禁令记录
-/
def check_e091b4510f99_11 : Rule :=
  ⟨"村集体经济组织或者村民委员会发包的", "", "改变村内各集体经济组织农民集体所有的土地的所有权", .condition, .ban⟩
theorem rule_e091b4510f99_11 (e : Evidence) :
    review check_e091b4510f99_11 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_e091b4510f99_11.condition = .yes ∧
      e.sameSubject check_e091b4510f99_11.subject = .yes ∧ stageFact check_e091b4510f99_11 e = .yes ∧
      e.occurrence check_e091b4510f99_11.action = .yes :=
  positive_iff check_e091b4510f99_11 e
example : tests check_e091b4510f99_11 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第二十七条（节选）　以联合体形式投标的，联合体各方均应当具备承担招标项目的相应能力。
触发事实下的义务记录
-/
def check_db8c38cd5f79_27 : Rule :=
  ⟨"以联合体形式投标的", "联合体各方均", "具备承担招标项目的相应能力", .condition, .duty⟩
theorem rule_db8c38cd5f79_27 (e : Evidence) :
    review check_db8c38cd5f79_27 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_db8c38cd5f79_27.condition = .yes ∧
      e.sameSubject check_db8c38cd5f79_27.subject = .yes ∧ stageFact check_db8c38cd5f79_27 e = .yes ∧
      e.occurrence check_db8c38cd5f79_27.action = .yes :=
  positive_iff check_db8c38cd5f79_27 e
example : tests check_db8c38cd5f79_27 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第五十三条（节选）　被审计单位对审计机关作出的有关财政收支的审计决定不服的，可以提请审计机关的本级人民政府裁决，本级人民政府的裁决为最终决定。
触发事实下的可选路径记录
-/
def check_b27ad4300a79_53 : Rule :=
  ⟨"被审计单位对审计机关作出的有关财政收支的审计决定不服的", "", "提请审计机关的本级人民政府裁决，本级人民政府的裁决为最终决定", .condition, .option⟩
theorem rule_b27ad4300a79_53 (e : Evidence) :
    review check_b27ad4300a79_53 e = .selected ↔ e.scope = .yes ∧ e.facts check_b27ad4300a79_53.condition = .yes ∧
      e.sameSubject check_b27ad4300a79_53.subject = .yes ∧ stageFact check_b27ad4300a79_53 e = .yes ∧
      e.occurrence check_b27ad4300a79_53.action = .yes :=
  positive_iff check_b27ad4300a79_53 e
example : tests check_b27ad4300a79_53 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第十三条（节选）　森林公园内的森林、林木、林地及其他土地等自然资源和房屋等财产的所有权人、使用权人的合法权益受法律保护，因设立森林公园造成其财产损失的，应当依法给予补偿。
触发事实下的义务记录
-/
def check_afc61c98027f_13 : Rule :=
  ⟨"森林公园内的森林、林木、林地及其他土地等自然资源和房屋等财产的所有权人、使用权人的合法权益受法律保护，因设立森林公园造成其财产损失的", "", "依法给予补偿", .condition, .duty⟩
theorem rule_afc61c98027f_13 (e : Evidence) :
    review check_afc61c98027f_13 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_afc61c98027f_13.condition = .yes ∧
      e.sameSubject check_afc61c98027f_13.subject = .yes ∧ stageFact check_afc61c98027f_13 e = .yes ∧
      e.occurrence check_afc61c98027f_13.action = .yes :=
  positive_iff check_afc61c98027f_13 e
example : tests check_afc61c98027f_13 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第二十一条（节选）　受让人按照转让合同的规定支付转让金后，应当会同转让人向核发原森林资源所有权或者使用权证书的县级以上不动产登记机构申请办理权属变更登记手续。
后续时点下的义务记录
-/
def check_9b197cccc512_21 : Rule :=
  ⟨"受让人按照转让合同的规定支付转让金后", "", "会同转让人向核发原森林资源所有权或者使用权证书的县级以上不动产登记机构申请办理权属变更登记手续", .after, .duty⟩
theorem rule_9b197cccc512_21 (e : Evidence) :
    review check_9b197cccc512_21 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_9b197cccc512_21.condition = .yes ∧
      e.sameSubject check_9b197cccc512_21.subject = .yes ∧ stageFact check_9b197cccc512_21 e = .yes ∧
      e.occurrence check_9b197cccc512_21.action = .yes :=
  positive_iff check_9b197cccc512_21 e
example : tests check_9b197cccc512_21 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .otherStage, .dutyRecorded] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第二十一条（节选）　职工代表在任期内，其尚未履行的劳动合同期限短于任期的，劳动合同期限可以延长至任期期满。
触发事实下的可选路径记录
-/
def check_e4717c4274ad_21 : Rule :=
  ⟨"职工代表在任期内，其尚未履行的劳动合同期限短于任期的", "劳动合同期限", "延长至任期期满", .condition, .option⟩
theorem rule_e4717c4274ad_21 (e : Evidence) :
    review check_e4717c4274ad_21 e = .selected ↔ e.scope = .yes ∧ e.facts check_e4717c4274ad_21.condition = .yes ∧
      e.sameSubject check_e4717c4274ad_21.subject = .yes ∧ stageFact check_e4717c4274ad_21 e = .yes ∧
      e.occurrence check_e4717c4274ad_21.action = .yes :=
  positive_iff check_e4717c4274ad_21 e
example : tests check_e4717c4274ad_21 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第四十四条（节选）　清算组在清理企业财产、编制资产负债表和财产清单后，应当制定清算方案，报职工(股东)代表大会和主管机关确认。
后续时点下的义务记录
-/
def check_05dc7d1961b0_44 : Rule :=
  ⟨"清算组在清理企业财产、编制资产负债表和财产清单后", "", "制定清算方案，报职工(股东)代表大会和主管机关确认", .after, .duty⟩
theorem rule_05dc7d1961b0_44 (e : Evidence) :
    review check_05dc7d1961b0_44 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_05dc7d1961b0_44.condition = .yes ∧
      e.sameSubject check_05dc7d1961b0_44.subject = .yes ∧ stageFact check_05dc7d1961b0_44 e = .yes ∧
      e.occurrence check_05dc7d1961b0_44.action = .yes :=
  positive_iff check_05dc7d1961b0_44 e
example : tests check_05dc7d1961b0_44 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .otherStage, .dutyRecorded] := by rfl

end LocalLaw.Supplement
