import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第四十七条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_d623301e6458_47 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_d623301e6458_47 (e : Evidence) :
    review check_d623301e6458_47 e = .met ↔ fulfilled check_d623301e6458_47 e :=
  met_iff check_d623301e6458_47 e
example : tests check_d623301e6458_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第五十五条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前提案人要求撤回的，提案人应当说明理由，经主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_d623301e6458_55 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，在交付表决前提案人要求撤回的，提案人", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_d623301e6458_55 (e : Evidence) :
    review check_d623301e6458_55 e = .met ↔ fulfilled check_d623301e6458_55 e :=
  met_iff check_d623301e6458_55 e
example : tests check_d623301e6458_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第二十二条（节选）　工业园区等区域应当配套建设相应的污水集中处理设施、按照相关规定安装自动监测设备，与生态环境主管部门的监控设备联网，并保证污水处理设施、监测设备正常运行、污染物达标排放。
并列行为核对
-/
def check_4f04aee2ba23_22 : Rule := ⟨"工业园区等区域", "配套建设相应的污水集中处理设施、按照相关规定安装自动监测设备，与生态环境主管部门的监控设备联网", .none, "保证污水处理设施、监测设备正常运行、污染物达标排放"⟩
theorem rule_4f04aee2ba23_22 (e : Evidence) :
    review check_4f04aee2ba23_22 e = .met ↔ fulfilled check_4f04aee2ba23_22 e :=
  met_iff check_4f04aee2ba23_22 e
example : tests check_4f04aee2ba23_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第十条（节选）　公园内应当根据游人容量和公众需求合理设置公厕、座椅、园灯、垃圾箱等公共服务设施，并按照有关标准设置无障碍设施。
并列行为核对
-/
def check_8541475737e4_10 : Rule := ⟨"公园内", "根据游人容量和公众需求合理设置公厕、座椅、园灯、垃圾箱等公共服务设施", .none, "按照有关标准设置无障碍设施"⟩
theorem rule_8541475737e4_10 (e : Evidence) :
    review check_8541475737e4_10 e = .met ↔ fulfilled check_8541475737e4_10 e :=
  met_iff check_8541475737e4_10 e
example : tests check_8541475737e4_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第二十四条（节选）　在公园内组织团体活动的，应当事先征得公园管理单位同意并在指定区域和时间进行，
并列行为核对
-/
def check_8541475737e4_24 : Rule := ⟨"在公园内组织团体活动的，", "事先征得公园管理单位同意", .none, "在指定区域和时间进行"⟩
theorem rule_8541475737e4_24 (e : Evidence) :
    review check_8541475737e4_24 e = .met ↔ fulfilled check_8541475737e4_24 e :=
  met_iff check_8541475737e4_24 e
example : tests check_8541475737e4_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第九条（节选）　建设单位应当依照有关法律法规的规定，对配套建设的煤矸石污染环境防治设施进行验收，编制验收报告，并向社会公开。
并列公开核对
-/
def check_2a112754cd8e_9 : Rule := ⟨"建设单位", "依照有关法律法规的规定，对配套建设的煤矸石污染环境防治设施进行验收，编制验收报告", .audience "向社会", "公开"⟩
theorem rule_2a112754cd8e_9 (e : Evidence) :
    review check_2a112754cd8e_9 e = .met ↔ fulfilled check_2a112754cd8e_9 e :=
  met_iff check_2a112754cd8e_9 e
example : tests check_2a112754cd8e_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
