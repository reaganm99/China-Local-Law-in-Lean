import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第四十条（节选）　备案审查工作情况报告根据常委会组成人员的审议意见修改后，在市人大常委会公报和上海人大公众网刊载。
前一环节结束后的事项时序
-/
def check_5b5b877011dc_40 : Rule :=
  ⟨"备案审查工作情况报告根据常委会组成人员的审议意见修改后", .done, "，在市人大常委会公报和上海人大公众网刊载"⟩
theorem rule_5b5b877011dc_40 (e : Evidence) :
    review check_5b5b877011dc_40 e = .inOrder ↔ e.scope check_5b5b877011dc_40.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5b5b877011dc_40.before = .yes ∧ requiredOutcome check_5b5b877011dc_40 e = .yes ∧
      e.secondRecorded check_5b5b877011dc_40.next = .yes ∧ ∃ i j, e.position check_5b5b877011dc_40.before = some i ∧
        e.position check_5b5b877011dc_40.next = some j ∧ i < j :=
  order_iff check_5b5b877011dc_40 e
example : tests check_5b5b877011dc_40 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第十六条（节选）　商务区管委会会同四区人民政府编制商务区区域内土地年度储备、土地出让、政府重点投资项目以及重大项目实施等计划，经规定程序批准后，作为市和四区相关部门推进项目实施的依据。
经准许或通过后的事项时序
-/
def check_303415c401bf_16 : Rule :=
  ⟨"商务区管委会会同四区人民政府编制商务区区域内土地年度储备、土地出让、政府重点投资项目以及重大项目实施等计划，经规定程序批准后", .positive, "，作为市和四区相关部门推进项目实施的依据"⟩
theorem rule_303415c401bf_16 (e : Evidence) :
    review check_303415c401bf_16 e = .inOrder ↔ e.scope check_303415c401bf_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_303415c401bf_16.before = .yes ∧ requiredOutcome check_303415c401bf_16 e = .yes ∧
      e.secondRecorded check_303415c401bf_16.next = .yes ∧ ∃ i j, e.position check_303415c401bf_16.before = some i ∧
        e.position check_303415c401bf_16.next = some j ∧ i < j :=
  order_iff check_303415c401bf_16 e
example : tests check_303415c401bf_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第六十二条（节选）　养老服务机构登记后即可开展服务活动。
前一环节结束后的事项时序
-/
def check_47edc0560861_62 : Rule :=
  ⟨"养老服务机构登记后", .done, "即可开展服务活动"⟩
theorem rule_47edc0560861_62 (e : Evidence) :
    review check_47edc0560861_62 e = .inOrder ↔ e.scope check_47edc0560861_62.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_47edc0560861_62.before = .yes ∧ requiredOutcome check_47edc0560861_62 e = .yes ∧
      e.secondRecorded check_47edc0560861_62.next = .yes ∧ ∃ i j, e.position check_47edc0560861_62.before = some i ∧
        e.position check_47edc0560861_62.next = some j ∧ i < j :=
  order_iff check_47edc0560861_62 e
example : tests check_47edc0560861_62 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第四十二条（节选）　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议决定提请常务委员会全体会议表决。
前一环节结束后的事项时序
-/
def check_46784262d050_42 : Rule :=
  ⟨"地方性法规草案修改稿经常务委员会会议审议后", .done, "，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议决定提请常务委员会全体会议表决"⟩
theorem rule_46784262d050_42 (e : Evidence) :
    review check_46784262d050_42 e = .inOrder ↔ e.scope check_46784262d050_42.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_46784262d050_42.before = .yes ∧ requiredOutcome check_46784262d050_42 e = .yes ∧
      e.secondRecorded check_46784262d050_42.next = .yes ∧ ∃ i j, e.position check_46784262d050_42.before = some i ∧
        e.position check_46784262d050_42.next = some j ∧ i < j :=
  order_iff check_46784262d050_42 e
example : tests check_46784262d050_42 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第十一条（节选）　本市充分发挥上海作为中国共产党诞生地、党成立后党中央机关长期驻扎地、社会主义建设重要基地、改革开放前沿阵地的红色资源优势，并加强与其他省市联动合作，共同守护好中国共产党人的精神家园。
前一环节结束后的事项时序
-/
def check_37432314a98e_11 : Rule :=
  ⟨"本市充分发挥上海作为中国共产党诞生地、党成立后", .done, "党中央机关长期驻扎地、社会主义建设重要基地、改革开放前沿阵地的红色资源优势，并加强与其他省市联动合作，共同守护好中国共产党人的精神家园"⟩
theorem rule_37432314a98e_11 (e : Evidence) :
    review check_37432314a98e_11 e = .inOrder ↔ e.scope check_37432314a98e_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_37432314a98e_11.before = .yes ∧ requiredOutcome check_37432314a98e_11 e = .yes ∧
      e.secondRecorded check_37432314a98e_11.next = .yes ∧ ∃ i j, e.position check_37432314a98e_11.before = some i ∧
        e.position check_37432314a98e_11.next = some j ∧ i < j :=
  order_iff check_37432314a98e_11 e
example : tests check_37432314a98e_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
