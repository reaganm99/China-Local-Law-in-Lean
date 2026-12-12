import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第二十条（节选）　人大代表联络站应当做好人大代表进站履职登记工作，建立履职档案。
并列行动分别核对
-/
def check_599152f2ac93_20 : Rule :=
  ⟨"人大代表联络站应当", "做好人大代表进站履职登记工作", "", "建立履职档案", .must⟩
theorem rule_599152f2ac93_20 (e : Evidence) :
    review check_599152f2ac93_20 e = .met ↔ complete check_599152f2ac93_20 e :=
  met_iff check_599152f2ac93_20 e
example : tests check_599152f2ac93_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第三十一条（节选）　市、县（市、区）人民政府对国际花园城市建设过程中的重大政策、规划、项目应当通过召开座谈会、听证会、论证会等形式听取公众意见建议，并及时反馈。
同案两步履行核对
-/
def check_6479b605db2b_31 : Rule :=
  ⟨"市、县（市、区）人民政府对国际花园城市建设过程中的重大政策、规划、项目应当", "通过召开座谈会、听证会、论证会等形式听取公众意见建议", "并", "及时反馈", .must⟩
theorem rule_6479b605db2b_31 (e : Evidence) :
    review check_6479b605db2b_31 e = .met ↔ complete check_6479b605db2b_31 e :=
  met_iff check_6479b605db2b_31 e
example : tests check_6479b605db2b_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第十一条（节选）　电动自行车销售者应当查验产品合格证明、检验报告和有关标识，不得销售未获得强制性产品认证证书的电动自行车。
同案履行及禁止核对
-/
def check_1fa2ea23285b_11 : Rule :=
  ⟨"电动自行车销售者应当", "查验产品合格证明、检验报告和有关标识", "不得", "销售未获得强制性产品认证证书的电动自行车", .mustNot⟩
theorem rule_1fa2ea23285b_11 (e : Evidence) :
    review check_1fa2ea23285b_11 e = .met ↔ complete check_1fa2ea23285b_11 e :=
  met_iff check_1fa2ea23285b_11 e
example : tests check_1fa2ea23285b_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第二十二条（节选）　运行维护责任人应当服从防汛指挥机构的统一指挥、调度和监督，配合做好易涝点海绵城市设施的检查、维护、清疏、监测。
并列行动分别核对
-/
def check_bf81089d071e_22 : Rule :=
  ⟨"运行维护责任人应当", "服从防汛指挥机构的统一指挥、调度和监督", "", "配合做好易涝点海绵城市设施的检查、维护、清疏、监测", .must⟩
theorem rule_bf81089d071e_22 (e : Evidence) :
    review check_bf81089d071e_22 e = .met ↔ complete check_bf81089d071e_22 e :=
  met_iff check_bf81089d071e_22 e
example : tests check_bf81089d071e_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第三十七条（节选）　物业服务合同期限届满，业主大会已经选聘新的物业服务人的，原物业服务人应当依法退出物业管理区域，不得以业主欠交物业服务费、阶段工作未完成、债权债务纠纷未解决、对业主组织决定有异议等理由拒不退出物业管理区域。
同案履行及禁止核对
-/
def check_40bd46e35bce_37 : Rule :=
  ⟨"物业服务合同期限届满，业主大会已经选聘新的物业服务人的，原物业服务人应当", "依法退出物业管理区域", "不得", "以业主欠交物业服务费、阶段工作未完成、债权债务纠纷未解决、对业主组织决定有异议等理由拒不退出物业管理区域", .mustNot⟩
theorem rule_40bd46e35bce_37 (e : Evidence) :
    review check_40bd46e35bce_37 e = .met ↔ complete check_40bd46e35bce_37 e :=
  met_iff check_40bd46e35bce_37 e
example : tests check_40bd46e35bce_37 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
