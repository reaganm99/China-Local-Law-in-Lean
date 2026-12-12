import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第十条（节选）　相关部门接到举报、投诉后应当登记，及时处理，并将处理情况告知举报人、投诉人。
并列行为核对
-/
def check_771c48d5516c_10 : Rule := ⟨"相关部门接到举报、投诉后", "登记，及时处理", .none, "将处理情况告知举报人、投诉人"⟩
theorem rule_771c48d5516c_10 (e : Evidence) :
    review check_771c48d5516c_10 e = .met ↔ fulfilled check_771c48d5516c_10 e :=
  met_iff check_771c48d5516c_10 e
example : tests check_771c48d5516c_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第十五条（节选）　市、县（区）人民政府及其有关行政主管部门应当按照规定对见义勇为人员实行精神奖励和物质奖励，保障其合法权益，并在其需要时提供法律援助。
并列行为核对
-/
def check_93f0a4f444e3_15 : Rule := ⟨"市、县（区）人民政府及其有关行政主管部门", "按照规定对见义勇为人员实行精神奖励和物质奖励，保障其合法权益", .none, "在其需要时提供法律援助"⟩
theorem rule_93f0a4f444e3_15 (e : Evidence) :
    review check_93f0a4f444e3_15 e = .met ↔ fulfilled check_93f0a4f444e3_15 e :=
  met_iff check_93f0a4f444e3_15 e
example : tests check_93f0a4f444e3_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第十二条（节选）　规划部门在审查建设工程设计方案时，应当征求物业管理行政主管部门意见，在建设工程规划许可证中载明物业服务用房的面积，并在附图中注明其具体位置。
并列行为核对
-/
def check_74c4a0b62f43_12 : Rule := ⟨"规划部门在审查建设工程设计方案时，", "征求物业管理行政主管部门意见，在建设工程规划许可证中载明物业服务用房的面积", .none, "在附图中注明其具体位置"⟩
theorem rule_74c4a0b62f43_12 (e : Evidence) :
    review check_74c4a0b62f43_12 e = .met ↔ fulfilled check_74c4a0b62f43_12 e :=
  met_iff check_74c4a0b62f43_12 e
example : tests check_74c4a0b62f43_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第二十条（节选）　候补委员应当符合业主委员会委员资格，并在业主委员会委员出现空缺时按照得票数由高到低的顺序依次递补。
并列行为核对
-/
def check_74c4a0b62f43_20 : Rule := ⟨"候补委员", "符合业主委员会委员资格", .none, "在业主委员会委员出现空缺时按照得票数由高到低的顺序依次递补"⟩
theorem rule_74c4a0b62f43_20 (e : Evidence) :
    review check_74c4a0b62f43_20 e = .met ↔ fulfilled check_74c4a0b62f43_20 e :=
  met_iff check_74c4a0b62f43_20 e
example : tests check_74c4a0b62f43_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第十五条（节选）　新安装的电梯，应当配备具有运行参数采集、网络远程传输、故障自动报警等功能的电梯运行监测装置，按照规定配备统一接口，并对市场监督管理部门开放。
并列行为核对
-/
def check_c08b5b96b71b_15 : Rule := ⟨"新安装的电梯，", "配备具有运行参数采集、网络远程传输、故障自动报警等功能的电梯运行监测装置，按照规定配备统一接口", .none, "对市场监督管理部门开放"⟩
theorem rule_c08b5b96b71b_15 (e : Evidence) :
    review check_c08b5b96b71b_15 e = .met ↔ fulfilled check_c08b5b96b71b_15 e :=
  met_iff check_c08b5b96b71b_15 e
example : tests check_c08b5b96b71b_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
