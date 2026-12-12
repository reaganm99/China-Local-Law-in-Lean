import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第八条（节选）　公园绿地应当依法规划相应的防灾避险场地，并统筹考虑市政建设项目和通信基站、机房、管道、杆路、电源等通信基础设施建设。
并列行为核对
-/
def check_556298360920_8 : Rule := ⟨"公园绿地", "依法规划相应的防灾避险场地", .none, "统筹考虑市政建设项目和通信基站、机房、管道、杆路、电源等通信基础设施建设"⟩
theorem rule_556298360920_8 (e : Evidence) :
    review check_556298360920_8 e = .met ↔ fulfilled check_556298360920_8 e :=
  met_iff check_556298360920_8 e
example : tests check_556298360920_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第二十四条（节选）　向市人民代表大会提出地方性法规案，应当同时提交地方性法规草案文本及其说明，并提供征求意见资料及其他必要的参阅资料。
并列行为核对
-/
def check_39c4f781ddd1_24 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提交地方性法规草案文本及其说明", .none, "提供征求意见资料及其他必要的参阅资料"⟩
theorem rule_39c4f781ddd1_24 (e : Evidence) :
    review check_39c4f781ddd1_24 e = .met ↔ fulfilled check_39c4f781ddd1_24 e :=
  met_iff check_39c4f781ddd1_24 e
example : tests check_39c4f781ddd1_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第三十七条（节选）　向常务委员会提出地方性法规案，应当同时提交地方性法规草案文本及其说明，并提供征求意见资料及其他必要的参阅资料。
并列行为核对
-/
def check_39c4f781ddd1_37 : Rule := ⟨"向常务委员会提出地方性法规案，", "同时提交地方性法规草案文本及其说明", .none, "提供征求意见资料及其他必要的参阅资料"⟩
theorem rule_39c4f781ddd1_37 (e : Evidence) :
    review check_39c4f781ddd1_37 e = .met ↔ fulfilled check_39c4f781ddd1_37 e :=
  met_iff check_39c4f781ddd1_37 e
example : tests check_39c4f781ddd1_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第九条（节选）　负有扬尘污染防治监督管理职责的主管部门应当根据当地扬尘污染防治要求，按照各自职责制定实施方案并组织落实；
并列行为核对
-/
def check_d72094e7abe1_9 : Rule := ⟨"负有扬尘污染防治监督管理职责的主管部门", "根据当地扬尘污染防治要求，按照各自职责制定实施方案", .none, "组织落实"⟩
theorem rule_d72094e7abe1_9 (e : Evidence) :
    review check_d72094e7abe1_9 e = .met ↔ fulfilled check_d72094e7abe1_9 e :=
  met_iff check_d72094e7abe1_9 e
example : tests check_d72094e7abe1_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第十三条（节选）　在漠阳江流域内山区、丘陵区以及水土保持规划确定的容易发生水土流失的其他区域开办可能造成水土流失的生产建设项目，生产建设单位应当按照水土保持技术规范和标准编制水土保持方案，报县级以上人民政府水行政主管部门审批，并按照批准的水土保持方案，
并列行为核对
-/
def check_324fa73f4996_13 : Rule := ⟨"在漠阳江流域内山区、丘陵区以及水土保持规划确定的容易发生水土流失的其他区域开办可能造成水土流失的生产建设项目，生产建设单位", "按照水土保持技术规范和标准编制水土保持方案，报县级以上人民政府水行政主管部门审批", .none, "按照批准的水土保持方案"⟩
theorem rule_324fa73f4996_13 (e : Evidence) :
    review check_324fa73f4996_13 e = .met ↔ fulfilled check_324fa73f4996_13 e :=
  met_iff check_324fa73f4996_13 e
example : tests check_324fa73f4996_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
