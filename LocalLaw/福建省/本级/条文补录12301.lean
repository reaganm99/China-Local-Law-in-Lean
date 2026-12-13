import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第十八条（节选）　实行牌证管理的农业机械所有权发生转移和登记内容变更、用作抵押、报废以及农业机械操作（驾驶）人员换证、补证、注销证件的，应当到农业机械管理部门办理相应的登记手续。
触发事实下的义务记录
-/
def check_258f51bbffcd_18 : Rule :=
  ⟨"实行牌证管理的农业机械所有权发生转移和登记内容变更、用作抵押、报废以及农业机械操作（驾驶）人员换证、补证、注销证件的", "", "到农业机械管理部门办理相应的登记手续", .condition, .duty⟩
theorem rule_258f51bbffcd_18 (e : Evidence) :
    review check_258f51bbffcd_18 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_258f51bbffcd_18.condition = .yes ∧
      e.sameSubject check_258f51bbffcd_18.subject = .yes ∧ stageFact check_258f51bbffcd_18 e = .yes ∧
      e.occurrence check_258f51bbffcd_18.action = .yes :=
  positive_iff check_258f51bbffcd_18 e
example : tests check_258f51bbffcd_18 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第四十三条（节选）　所有权人不具备维护和修缮能力的，城市、县人民政府应当采取措施进行保护。
触发事实下的义务记录
-/
def check_87beb5c038b7_43 : Rule :=
  ⟨"所有权人不具备维护和修缮能力的", "城市、县人民政府", "采取措施进行保护", .condition, .duty⟩
theorem rule_87beb5c038b7_43 (e : Evidence) :
    review check_87beb5c038b7_43 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_87beb5c038b7_43.condition = .yes ∧
      e.sameSubject check_87beb5c038b7_43.subject = .yes ∧ stageFact check_87beb5c038b7_43 e = .yes ∧
      e.occurrence check_87beb5c038b7_43.action = .yes :=
  positive_iff check_87beb5c038b7_43 e
example : tests check_87beb5c038b7_43 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第十条（节选）　人大常委会会议审议有关重大事项的议案、报告时，提请机关主要负责人应当到会说明，回答询问。
办理场合下的义务记录
-/
def check_08c489470381_10 : Rule :=
  ⟨"人大常委会会议审议有关重大事项的议案、报告时", "提请机关主要负责人", "到会说明，回答询问", .during, .duty⟩
theorem rule_08c489470381_10 (e : Evidence) :
    review check_08c489470381_10 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_08c489470381_10.condition = .yes ∧
      e.sameSubject check_08c489470381_10.subject = .yes ∧ stageFact check_08c489470381_10 e = .yes ∧
      e.occurrence check_08c489470381_10.action = .yes :=
  positive_iff check_08c489470381_10 e
example : tests check_08c489470381_10 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第十四条（节选）　土地改革后营造的林木，仅林木所有权发生争议的，投资、造林、管护的凭证可以作为处理依据。
触发事实下的可选路径记录
-/
def check_4d05489d519a_14 : Rule :=
  ⟨"土地改革后营造的林木，仅林木所有权发生争议的", "投资、造林、管护的凭证", "作为处理依据", .condition, .option⟩
theorem rule_4d05489d519a_14 (e : Evidence) :
    review check_4d05489d519a_14 e = .selected ↔ e.scope = .yes ∧ e.facts check_4d05489d519a_14.condition = .yes ∧
      e.sameSubject check_4d05489d519a_14.subject = .yes ∧ stageFact check_4d05489d519a_14 e = .yes ∧
      e.occurrence check_4d05489d519a_14.action = .yes :=
  positive_iff check_4d05489d519a_14 e
example : tests check_4d05489d519a_14 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第二十一条（节选）　物业服务企业为电梯使用管理单位的，电梯日常运行费用和修理费用的收取、管理和列支应当由电梯所有权人与物业服务企业双方在物业服务合同（包括前期物业服务合同）中约定。
触发事实下的义务记录
-/
def check_28cf3d04b0e9_21 : Rule :=
  ⟨"物业服务企业为电梯使用管理单位的", "电梯日常运行费用和修理费用的收取、管理和列支", "由电梯所有权人与物业服务企业双方在物业服务合同（包括前期物业服务合同）中约定", .condition, .duty⟩
theorem rule_28cf3d04b0e9_21 (e : Evidence) :
    review check_28cf3d04b0e9_21 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_28cf3d04b0e9_21.condition = .yes ∧
      e.sameSubject check_28cf3d04b0e9_21.subject = .yes ∧ stageFact check_28cf3d04b0e9_21 e = .yes ∧
      e.occurrence check_28cf3d04b0e9_21.action = .yes :=
  positive_iff check_28cf3d04b0e9_21 e
example : tests check_28cf3d04b0e9_21 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第二十二条（节选）　违法建设当事人未在强制拆除公告载明的期限内搬离违法建筑内财物的，违法建设处置部门或者乡（镇）人民政府应当在公证机构公证或者无利害关系的第三方见证下，将财物登记造册，运送他处存放，并通知当事人领取。
触发事实下的义务记录
-/
def check_bb9214469b24_22 : Rule :=
  ⟨"违法建设当事人未在强制拆除公告载明的期限内搬离违法建筑内财物的", "违法建设处置部门或者乡（镇）人民政府", "在公证机构公证或者无利害关系的第三方见证下，将财物登记造册，运送他处存放，并通知当事人领取", .condition, .duty⟩
theorem rule_bb9214469b24_22 (e : Evidence) :
    review check_bb9214469b24_22 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_bb9214469b24_22.condition = .yes ∧
      e.sameSubject check_bb9214469b24_22.subject = .yes ∧ stageFact check_bb9214469b24_22 e = .yes ∧
      e.occurrence check_bb9214469b24_22.action = .yes :=
  positive_iff check_bb9214469b24_22 e
example : tests check_bb9214469b24_22 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
