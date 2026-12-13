import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第三十五条（节选）　县级以上人民政府农业农村主管部门在监督检查中发现屠宰场所不再具备本条例规定条件的，应当责令停业整顿，并限期整改；
同案两步履行核对
-/
def check_fa1568400a61_35 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门在监督检查中发现屠宰场所不再具备本条例规定条件的，应当", "责令停业整顿", "并", "限期整改", .must⟩
theorem rule_fa1568400a61_35 (e : Evidence) :
    review check_fa1568400a61_35 e = .met ↔ complete check_fa1568400a61_35 e :=
  met_iff check_fa1568400a61_35 e
example : tests check_fa1568400a61_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第十一条（节选）　班车客运经营者应当按照车票标明的车次、类型等级、时间、站点运送旅客，不得在运行途中揽客；
同案履行及禁止核对
-/
def check_cf90d061170f_11 : Rule :=
  ⟨"班车客运经营者应当", "按照车票标明的车次、类型等级、时间、站点运送旅客", "不得", "在运行途中揽客", .mustNot⟩
theorem rule_cf90d061170f_11 (e : Evidence) :
    review check_cf90d061170f_11 e = .met ↔ complete check_cf90d061170f_11 e :=
  met_iff check_cf90d061170f_11 e
example : tests check_cf90d061170f_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第四十条（节选）　区域性、行业性集体合同草案应当征得区域、行业内半数以上用人单位同意，并提交区域、行业职工代表大会审议通过；
同案两步履行核对
-/
def check_505ecf508649_40 : Rule :=
  ⟨"区域性、行业性集体合同草案应当", "征得区域、行业内半数以上用人单位同意", "并", "提交区域、行业职工代表大会审议通过", .must⟩
theorem rule_505ecf508649_40 (e : Evidence) :
    review check_505ecf508649_40 e = .met ↔ complete check_505ecf508649_40 e :=
  met_iff check_505ecf508649_40 e
example : tests check_505ecf508649_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第十二条（节选）　县级以上人民政府及有关部门、人民检察院、人民法院应当加强预防未成年人犯罪工作支持服务体系，培育、引导和规范有关社会组织、社会工作者参与预防未成年人犯罪工作。
并列行动分别核对
-/
def check_6ebf0ceac28a_12 : Rule :=
  ⟨"县级以上人民政府及有关部门、人民检察院、人民法院应当", "加强预防未成年人犯罪工作支持服务体系", "", "培育、引导和规范有关社会组织、社会工作者参与预防未成年人犯罪工作", .must⟩
theorem rule_6ebf0ceac28a_12 (e : Evidence) :
    review check_6ebf0ceac28a_12 e = .met ↔ complete check_6ebf0ceac28a_12 e :=
  met_iff check_6ebf0ceac28a_12 e
example : tests check_6ebf0ceac28a_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
