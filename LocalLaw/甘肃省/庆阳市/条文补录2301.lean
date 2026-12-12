import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第十八条（节选）　向市人民代表大会提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_ccda66aa0b63_18 : Rule := ⟨"向市人民代表大会提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_ccda66aa0b63_18 (e : Evidence) :
    review check_ccda66aa0b63_18 e = .met ↔ fulfilled check_ccda66aa0b63_18 e :=
  met_iff check_ccda66aa0b63_18 e
example : tests check_ccda66aa0b63_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第十条（节选）　市、县（区）人民政府应当落实国家乡村振兴提出的集中居住区域基础设施由政府投入进行配套建设的要求，统筹安排居民点供水、排水、供电、供热、燃气、防洪、通信网络、厕所、垃圾收集、公共道路等基础设施建设投入，并制定农村村民在居民点建房的优惠政策，
并列行为核对
-/
def check_f78c0f63a0fc_10 : Rule := ⟨"市、县（区）人民政府", "落实国家乡村振兴提出的集中居住区域基础设施由政府投入进行配套建设的要求，统筹安排居民点供水、排水、供电、供热、燃气、防洪、通信网络、厕所、垃圾收集、公共道路等基础设施建设投入", .none, "制定农村村民在居民点建房的优惠政策"⟩
theorem rule_f78c0f63a0fc_10 (e : Evidence) :
    review check_f78c0f63a0fc_10 e = .met ↔ fulfilled check_f78c0f63a0fc_10 e :=
  met_iff check_f78c0f63a0fc_10 e
example : tests check_f78c0f63a0fc_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第十五条（节选）　设置机械式停车设备应当依照特种设备安全监管规定，向所在地市场监督管理部门履行安装、改造、修理、经营、使用、检验、检测登记手续，并严格落实特种设备监督管理的相关规定。
并列行为核对
-/
def check_75c11ec3df8f_15 : Rule := ⟨"设置机械式停车设备", "依照特种设备安全监管规定，向所在地市场监督管理部门履行安装、改造、修理、经营、使用、检验、检测登记手续", .none, "严格落实特种设备监督管理的相关规定"⟩
theorem rule_75c11ec3df8f_15 (e : Evidence) :
    review check_75c11ec3df8f_15 e = .met ↔ fulfilled check_75c11ec3df8f_15 e :=
  met_iff check_75c11ec3df8f_15 e
example : tests check_75c11ec3df8f_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第二十九条（节选）　受理申请告知承诺的县（区）城市管理部门，应当在申请人承诺后即时认证，同时将认证的停车人享受优惠停车信息上传智慧监管服务平台，并纳入停车设施电子收费系统。
并列行为核对
-/
def check_75c11ec3df8f_29 : Rule := ⟨"受理申请告知承诺的县（区）城市管理部门，", "在申请人承诺后即时认证，同时将认证的停车人享受优惠停车信息上传智慧监管服务平台", .none, "纳入停车设施电子收费系统"⟩
theorem rule_75c11ec3df8f_29 (e : Evidence) :
    review check_75c11ec3df8f_29 e = .met ↔ fulfilled check_75c11ec3df8f_29 e :=
  met_iff check_75c11ec3df8f_29 e
example : tests check_75c11ec3df8f_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第三十七条（节选）　道路停车泊位收费应当纳入政府非税收入管理，实行收支两条线，收入全额上缴县（区）级财政，并定期向社会公开。
并列时效核对
-/
def check_75c11ec3df8f_37 : Rule := ⟨"道路停车泊位收费", "纳入政府非税收入管理，实行收支两条线，收入全额上缴县（区）级财政", .timing "定期", "向社会公开"⟩
theorem rule_75c11ec3df8f_37 (e : Evidence) :
    review check_75c11ec3df8f_37 e = .met ↔ fulfilled check_75c11ec3df8f_37 e :=
  met_iff check_75c11ec3df8f_37 e
example : tests check_75c11ec3df8f_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第六十条（节选）　物业服务人要求提前解除物业服务合同，应当提前六十日告知业主委员会，按规定做好各项移交工作，并承担相应责任。
并列行为核对
-/
def check_e39cb1f0f207_60 : Rule := ⟨"物业服务人要求提前解除物业服务合同，", "提前六十日告知业主委员会，按规定做好各项移交工作", .none, "承担相应责任"⟩
theorem rule_e39cb1f0f207_60 (e : Evidence) :
    review check_e39cb1f0f207_60 e = .met ↔ fulfilled check_e39cb1f0f207_60 e :=
  met_iff check_e39cb1f0f207_60 e
example : tests check_e39cb1f0f207_60 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第七十条（节选）　业主大会成立后，决定申请将住宅专项维修资金划转的，县（区）住房和城乡建设主管部门应当将该物业管理区域内业主交存的住宅专项维修资金账面余额划转至业主委员会在商业银行开立的住宅专项维修资金账户，并将有关账目等移交业主委员会。
并列行为核对
-/
def check_e39cb1f0f207_70 : Rule := ⟨"业主大会成立后，决定申请将住宅专项维修资金划转的，县（区）住房和城乡建设主管部门", "将该物业管理区域内业主交存的住宅专项维修资金账面余额划转至业主委员会在商业银行开立的住宅专项维修资金账户", .none, "将有关账目等移交业主委员会"⟩
theorem rule_e39cb1f0f207_70 (e : Evidence) :
    review check_e39cb1f0f207_70 e = .met ↔ fulfilled check_e39cb1f0f207_70 e :=
  met_iff check_e39cb1f0f207_70 e
example : tests check_e39cb1f0f207_70 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
