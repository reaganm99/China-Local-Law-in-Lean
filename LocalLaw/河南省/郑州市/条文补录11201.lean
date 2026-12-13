import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第十条（节选）　公有房屋由所有权人按照有关规定向不动产登记机构申请产权登记，经审核确认后，领取不动产权属证书。
前一环节结束后的事项时序
-/
def check_412aa4014a8c_10 : Rule :=
  ⟨"公有房屋由所有权人按照有关规定向不动产登记机构申请产权登记，经审核确认后", .done, "，领取不动产权属证书"⟩
theorem rule_412aa4014a8c_10 (e : Evidence) :
    review check_412aa4014a8c_10 e = .inOrder ↔ e.scope check_412aa4014a8c_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_412aa4014a8c_10.before = .yes ∧ requiredOutcome check_412aa4014a8c_10 e = .yes ∧
      e.secondRecorded check_412aa4014a8c_10.next = .yes ∧ ∃ i j, e.position check_412aa4014a8c_10.before = some i ∧
        e.position check_412aa4014a8c_10.next = some j ∧ i < j :=
  order_iff check_412aa4014a8c_10 e
example : tests check_412aa4014a8c_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第八条（节选）　城市绿地系统规划由市、县（市）、上街区城乡规划行政主管部门会同城市园林绿化行政主管部门依据城市总体规划共同编制，经同级人民政府批准后公布实施。
经准许或通过后的事项时序
-/
def check_69f5f8104f3f_8 : Rule :=
  ⟨"城市绿地系统规划由市、县（市）、上街区城乡规划行政主管部门会同城市园林绿化行政主管部门依据城市总体规划共同编制，经同级人民政府批准后", .positive, "公布实施"⟩
theorem rule_69f5f8104f3f_8 (e : Evidence) :
    review check_69f5f8104f3f_8 e = .inOrder ↔ e.scope check_69f5f8104f3f_8.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_69f5f8104f3f_8.before = .yes ∧ requiredOutcome check_69f5f8104f3f_8 e = .yes ∧
      e.secondRecorded check_69f5f8104f3f_8.next = .yes ∧ ∃ i j, e.position check_69f5f8104f3f_8.before = some i ∧
        e.position check_69f5f8104f3f_8.next = some j ∧ i < j :=
  order_iff check_69f5f8104f3f_8 e
example : tests check_69f5f8104f3f_8 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第二十七条（节选）　房地产抵押合同签订后，当事人应持房屋所有权证和国有土地使用证及其他有关证件到房地产市场行政主管部门办理登记。
前一环节结束后的事项时序
-/
def check_1f60d6f30c91_27 : Rule :=
  ⟨"房地产抵押合同签订后", .done, "，当事人应持房屋所有权证和国有土地使用证及其他有关证件到房地产市场行政主管部门办理登记"⟩
theorem rule_1f60d6f30c91_27 (e : Evidence) :
    review check_1f60d6f30c91_27 e = .inOrder ↔ e.scope check_1f60d6f30c91_27.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1f60d6f30c91_27.before = .yes ∧ requiredOutcome check_1f60d6f30c91_27 e = .yes ∧
      e.secondRecorded check_1f60d6f30c91_27.next = .yes ∧ ∃ i j, e.position check_1f60d6f30c91_27.before = some i ∧
        e.position check_1f60d6f30c91_27.next = some j ∧ i < j :=
  order_iff check_1f60d6f30c91_27 e
example : tests check_1f60d6f30c91_27 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第十二条（节选）　滨河公园内铺设各种管线，必须经滨河公园管理机构同意后，按规定办理有关手续。
经准许或通过后的事项时序
-/
def check_2e5743afd033_12 : Rule :=
  ⟨"滨河公园内铺设各种管线，必须经滨河公园管理机构同意后", .positive, "，按规定办理有关手续"⟩
theorem rule_2e5743afd033_12 (e : Evidence) :
    review check_2e5743afd033_12 e = .inOrder ↔ e.scope check_2e5743afd033_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_2e5743afd033_12.before = .yes ∧ requiredOutcome check_2e5743afd033_12 e = .yes ∧
      e.secondRecorded check_2e5743afd033_12.next = .yes ∧ ∃ i j, e.position check_2e5743afd033_12.before = some i ∧
        e.position check_2e5743afd033_12.next = some j ∧ i < j :=
  order_iff check_2e5743afd033_12 e
example : tests check_2e5743afd033_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
