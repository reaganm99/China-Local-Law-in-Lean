import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第三十二条（节选）　拟订常务委员会关于有关报告的决议草案，经常务委员会会议审议后，提请全体会议通过。
前一环节结束后的事项时序
-/
def check_896b435b3e96_32 : Rule :=
  ⟨"拟订常务委员会关于有关报告的决议草案，经常务委员会会议审议后", .done, "，提请全体会议通过"⟩
theorem rule_896b435b3e96_32 (e : Evidence) :
    review check_896b435b3e96_32 e = .inOrder ↔ e.scope check_896b435b3e96_32.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_896b435b3e96_32.before = .yes ∧ requiredOutcome check_896b435b3e96_32 e = .yes ∧
      e.secondRecorded check_896b435b3e96_32.next = .yes ∧ ∃ i j, e.position check_896b435b3e96_32.before = some i ∧
        e.position check_896b435b3e96_32.next = some j ∧ i < j :=
  order_iff check_896b435b3e96_32 e
example : tests check_896b435b3e96_32 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第三十四条（节选）　拟订常务委员会年度工作要点草案，提请常务委员会会议审议后组织实施。
前一环节结束后的事项时序
-/
def check_896b435b3e96_34 : Rule :=
  ⟨"拟订常务委员会年度工作要点草案，提请常务委员会会议审议后", .done, "组织实施"⟩
theorem rule_896b435b3e96_34 (e : Evidence) :
    review check_896b435b3e96_34 e = .inOrder ↔ e.scope check_896b435b3e96_34.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_896b435b3e96_34.before = .yes ∧ requiredOutcome check_896b435b3e96_34 e = .yes ∧
      e.secondRecorded check_896b435b3e96_34.next = .yes ∧ ∃ i j, e.position check_896b435b3e96_34.before = some i ∧
        e.position check_896b435b3e96_34.next = some j ∧ i < j :=
  order_iff check_896b435b3e96_34 e
example : tests check_896b435b3e96_34 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第十五条（节选）　省人大常委会对报请批准的自治条例、单行条例，一般经一次会议审议后交付表决。
前一环节结束后的事项时序
-/
def check_43fe1e81f13c_15 : Rule :=
  ⟨"省人大常委会对报请批准的自治条例、单行条例，一般经一次会议审议后", .done, "交付表决"⟩
theorem rule_43fe1e81f13c_15 (e : Evidence) :
    review check_43fe1e81f13c_15 e = .inOrder ↔ e.scope check_43fe1e81f13c_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_43fe1e81f13c_15.before = .yes ∧ requiredOutcome check_43fe1e81f13c_15 e = .yes ∧
      e.secondRecorded check_43fe1e81f13c_15.next = .yes ∧ ∃ i j, e.position check_43fe1e81f13c_15.before = some i ∧
        e.position check_43fe1e81f13c_15.next = some j ∧ i < j :=
  order_iff check_43fe1e81f13c_15 e
example : tests check_43fe1e81f13c_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第三十一条（节选）　需要报废的农村水利工程，应报请原工程建设审批机关核准后方可报废，其国有设备和物资的残值有价调拨使用。
经准许或通过后的事项时序
-/
def check_0499cfb75e65_31 : Rule :=
  ⟨"需要报废的农村水利工程，应报请原工程建设审批机关核准后", .positive, "方可报废，其国有设备和物资的残值有价调拨使用"⟩
theorem rule_0499cfb75e65_31 (e : Evidence) :
    review check_0499cfb75e65_31 e = .inOrder ↔ e.scope check_0499cfb75e65_31.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_0499cfb75e65_31.before = .yes ∧ requiredOutcome check_0499cfb75e65_31 e = .yes ∧
      e.secondRecorded check_0499cfb75e65_31.next = .yes ∧ ∃ i j, e.position check_0499cfb75e65_31.before = some i ∧
        e.position check_0499cfb75e65_31.next = some j ∧ i < j :=
  order_iff check_0499cfb75e65_31 e
example : tests check_0499cfb75e65_31 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第十三条（节选）　省宗教团体设立的宗教院校聘用外籍专业人员，应当征得该宗教团体同意后，向省宗教事务部门提出申请。
经准许或通过后的事项时序
-/
def check_60fdad97aa85_13 : Rule :=
  ⟨"省宗教团体设立的宗教院校聘用外籍专业人员，应当征得该宗教团体同意后", .positive, "，向省宗教事务部门提出申请"⟩
theorem rule_60fdad97aa85_13 (e : Evidence) :
    review check_60fdad97aa85_13 e = .inOrder ↔ e.scope check_60fdad97aa85_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_60fdad97aa85_13.before = .yes ∧ requiredOutcome check_60fdad97aa85_13 e = .yes ∧
      e.secondRecorded check_60fdad97aa85_13.next = .yes ∧ ∃ i j, e.position check_60fdad97aa85_13.before = some i ∧
        e.position check_60fdad97aa85_13.next = some j ∧ i < j :=
  order_iff check_60fdad97aa85_13 e
example : tests check_60fdad97aa85_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第十一条（节选）　在机场内进行工程项目建设的，应当在征得机场管理机构同意后，依法办理审批手续。
经准许或通过后的事项时序
-/
def check_91b31d7a41ce_11 : Rule :=
  ⟨"在机场内进行工程项目建设的，应当在征得机场管理机构同意后", .positive, "，依法办理审批手续"⟩
theorem rule_91b31d7a41ce_11 (e : Evidence) :
    review check_91b31d7a41ce_11 e = .inOrder ↔ e.scope check_91b31d7a41ce_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_91b31d7a41ce_11.before = .yes ∧ requiredOutcome check_91b31d7a41ce_11 e = .yes ∧
      e.secondRecorded check_91b31d7a41ce_11.next = .yes ∧ ∃ i j, e.position check_91b31d7a41ce_11.before = some i ∧
        e.position check_91b31d7a41ce_11.next = some j ∧ i < j :=
  order_iff check_91b31d7a41ce_11 e
example : tests check_91b31d7a41ce_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
