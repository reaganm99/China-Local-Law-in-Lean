import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第八条（节选）　主任会议召开的两日前，常务委员会办公室应当将会议时间、地点和议题通知主任会议组成人员，并送达有关材料。
并列行为核对
-/
def check_9b4706e3e2e7_8 : Rule := ⟨"主任会议召开的两日前，常务委员会办公室", "将会议时间、地点和议题通知主任会议组成人员", .none, "送达有关材料"⟩
theorem rule_9b4706e3e2e7_8 (e : Evidence) :
    review check_9b4706e3e2e7_8 e = .met ↔ fulfilled check_9b4706e3e2e7_8 e :=
  met_iff check_9b4706e3e2e7_8 e
example : tests check_9b4706e3e2e7_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第二十条（节选）　工业集聚区应当统筹规划、建设污水集中处理设施，安装在线自动监测设备，并保证正常运行。
并列行为核对
-/
def check_8f5c0d76b74b_20 : Rule := ⟨"工业集聚区", "统筹规划、建设污水集中处理设施，安装在线自动监测设备", .none, "保证正常运行"⟩
theorem rule_8f5c0d76b74b_20 (e : Evidence) :
    review check_8f5c0d76b74b_20 e = .met ↔ fulfilled check_8f5c0d76b74b_20 e :=
  met_iff check_8f5c0d76b74b_20 e
example : tests check_8f5c0d76b74b_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
