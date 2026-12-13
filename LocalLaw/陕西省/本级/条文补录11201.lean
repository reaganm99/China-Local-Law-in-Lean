import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第十六条（节选）　依照本条例第十五条规定，领取出租汽车经营许可证件和车辆营运证件的企业和个人，依法办理工商、税务登记后，方可营业。
前一环节结束后的事项时序
-/
def check_10a1aa0ae19d_16 : Rule :=
  ⟨"依照本条例第十五条规定，领取出租汽车经营许可证件和车辆营运证件的企业和个人，依法办理工商、税务登记后", .done, "，方可营业"⟩
theorem rule_10a1aa0ae19d_16 (e : Evidence) :
    review check_10a1aa0ae19d_16 e = .inOrder ↔ e.scope check_10a1aa0ae19d_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_10a1aa0ae19d_16.before = .yes ∧ requiredOutcome check_10a1aa0ae19d_16 e = .yes ∧
      e.secondRecorded check_10a1aa0ae19d_16.next = .yes ∧ ∃ i j, e.position check_10a1aa0ae19d_16.before = some i ∧
        e.position check_10a1aa0ae19d_16.next = some j ∧ i < j :=
  order_iff check_10a1aa0ae19d_16 e
example : tests check_10a1aa0ae19d_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第六十八条（节选）　设区的市地方性法规须报省人民代表大会常务委员会批准后施行。
经准许或通过后的事项时序
-/
def check_83bf6fcfef56_68 : Rule :=
  ⟨"设区的市地方性法规须报省人民代表大会常务委员会批准后", .positive, "施行"⟩
theorem rule_83bf6fcfef56_68 (e : Evidence) :
    review check_83bf6fcfef56_68 e = .inOrder ↔ e.scope check_83bf6fcfef56_68.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_83bf6fcfef56_68.before = .yes ∧ requiredOutcome check_83bf6fcfef56_68 e = .yes ∧
      e.secondRecorded check_83bf6fcfef56_68.next = .yes ∧ ∃ i j, e.position check_83bf6fcfef56_68.before = some i ∧
        e.position check_83bf6fcfef56_68.next = some j ∧ i < j :=
  order_iff check_83bf6fcfef56_68 e
example : tests check_83bf6fcfef56_68 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第十一条（节选）　在国务院和省人民政府批准规划范围内完成退耕还草的，经县级以上草原行政主管部门核实登记后，依法履行土地用途变更手续，由县级以上人民政府核发草原权属证书。
前一环节结束后的事项时序
-/
def check_f7d01ea47b07_11 : Rule :=
  ⟨"在国务院和省人民政府批准规划范围内完成退耕还草的，经县级以上草原行政主管部门核实登记后", .done, "，依法履行土地用途变更手续，由县级以上人民政府核发草原权属证书"⟩
theorem rule_f7d01ea47b07_11 (e : Evidence) :
    review check_f7d01ea47b07_11 e = .inOrder ↔ e.scope check_f7d01ea47b07_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f7d01ea47b07_11.before = .yes ∧ requiredOutcome check_f7d01ea47b07_11 e = .yes ∧
      e.secondRecorded check_f7d01ea47b07_11.next = .yes ∧ ∃ i j, e.position check_f7d01ea47b07_11.before = some i ∧
        e.position check_f7d01ea47b07_11.next = some j ∧ i < j :=
  order_iff check_f7d01ea47b07_11 e
example : tests check_f7d01ea47b07_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第十八条（节选）　律师事务所变更组织形式的，应当对章程、合伙协议作出相应修改后，按照法定设立许可程序办理。
前一环节结束后的事项时序
-/
def check_90dd1051502b_18 : Rule :=
  ⟨"律师事务所变更组织形式的，应当对章程、合伙协议作出相应修改后", .done, "，按照法定设立许可程序办理"⟩
theorem rule_90dd1051502b_18 (e : Evidence) :
    review check_90dd1051502b_18 e = .inOrder ↔ e.scope check_90dd1051502b_18.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_90dd1051502b_18.before = .yes ∧ requiredOutcome check_90dd1051502b_18 e = .yes ∧
      e.secondRecorded check_90dd1051502b_18.next = .yes ∧ ∃ i j, e.position check_90dd1051502b_18.before = some i ∧
        e.position check_90dd1051502b_18.next = some j ∧ i < j :=
  order_iff check_90dd1051502b_18 e
example : tests check_90dd1051502b_18 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第十五条（节选）　符合本条例第十四条规定的现代农业园区，由园区经营者提出申请，经县级以上农业农村行政主管部门审核后提出意见，报请本级人民政府批准，命名为本级现代农业园区。
前一环节结束后的事项时序
-/
def check_959e08de7261_15 : Rule :=
  ⟨"符合本条例第十四条规定的现代农业园区，由园区经营者提出申请，经县级以上农业农村行政主管部门审核后", .done, "提出意见，报请本级人民政府批准，命名为本级现代农业园区"⟩
theorem rule_959e08de7261_15 (e : Evidence) :
    review check_959e08de7261_15 e = .inOrder ↔ e.scope check_959e08de7261_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_959e08de7261_15.before = .yes ∧ requiredOutcome check_959e08de7261_15 e = .yes ∧
      e.secondRecorded check_959e08de7261_15.next = .yes ∧ ∃ i j, e.position check_959e08de7261_15.before = some i ∧
        e.position check_959e08de7261_15.next = some j ∧ i < j :=
  order_iff check_959e08de7261_15 e
example : tests check_959e08de7261_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第六条（节选）　全省矿产资源勘查、开发规划，由省人民政府自然资源行政主管部门根据国家矿产资源规划，组织有关部门编制，经省人民政府批准后实施。
经准许或通过后的事项时序
-/
def check_eca64a133a9b_6 : Rule :=
  ⟨"全省矿产资源勘查、开发规划，由省人民政府自然资源行政主管部门根据国家矿产资源规划，组织有关部门编制，经省人民政府批准后", .positive, "实施"⟩
theorem rule_eca64a133a9b_6 (e : Evidence) :
    review check_eca64a133a9b_6 e = .inOrder ↔ e.scope check_eca64a133a9b_6.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_eca64a133a9b_6.before = .yes ∧ requiredOutcome check_eca64a133a9b_6 e = .yes ∧
      e.secondRecorded check_eca64a133a9b_6.next = .yes ∧ ∃ i j, e.position check_eca64a133a9b_6.before = some i ∧
        e.position check_eca64a133a9b_6.next = some j ∧ i < j :=
  order_iff check_eca64a133a9b_6 e
example : tests check_eca64a133a9b_6 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第二十七条（节选）　守信激励对象的具体评定办法和标准由省社会信用体系建设主管部门会同有关部门制定，经省人民政府批准后公布实施。
经准许或通过后的事项时序
-/
def check_4f2315f8572f_27 : Rule :=
  ⟨"守信激励对象的具体评定办法和标准由省社会信用体系建设主管部门会同有关部门制定，经省人民政府批准后", .positive, "公布实施"⟩
theorem rule_4f2315f8572f_27 (e : Evidence) :
    review check_4f2315f8572f_27 e = .inOrder ↔ e.scope check_4f2315f8572f_27.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4f2315f8572f_27.before = .yes ∧ requiredOutcome check_4f2315f8572f_27 e = .yes ∧
      e.secondRecorded check_4f2315f8572f_27.next = .yes ∧ ∃ i j, e.position check_4f2315f8572f_27.before = some i ∧
        e.position check_4f2315f8572f_27.next = some j ∧ i < j :=
  order_iff check_4f2315f8572f_27 e
example : tests check_4f2315f8572f_27 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第二十一条（节选）　地震工作主管部门同意后，方可办理审批手续。
经准许或通过后的事项时序
-/
def check_0e4ea36d8450_21 : Rule :=
  ⟨"地震工作主管部门同意后", .positive, "，方可办理审批手续"⟩
theorem rule_0e4ea36d8450_21 (e : Evidence) :
    review check_0e4ea36d8450_21 e = .inOrder ↔ e.scope check_0e4ea36d8450_21.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_0e4ea36d8450_21.before = .yes ∧ requiredOutcome check_0e4ea36d8450_21 e = .yes ∧
      e.secondRecorded check_0e4ea36d8450_21.next = .yes ∧ ∃ i j, e.position check_0e4ea36d8450_21.before = some i ∧
        e.position check_0e4ea36d8450_21.next = some j ∧ i < j :=
  order_iff check_0e4ea36d8450_21 e
example : tests check_0e4ea36d8450_21 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
