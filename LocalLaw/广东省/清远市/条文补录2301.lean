import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第十三条（节选）　传统村落所在地乡镇人民政府、街道办事处应当组织村（居）民委员会对传统村落内有损毁危险的传统风貌建筑进行普查登记，并将普查登记结果报县（市、区）人民政府住房城乡建设主管部门。
并列行为核对
-/
def check_67f62a34b363_13 : Rule := ⟨"传统村落所在地乡镇人民政府、街道办事处", "组织村（居）民委员会对传统村落内有损毁危险的传统风貌建筑进行普查登记", .none, "将普查登记结果报县（市、区）人民政府住房城乡建设主管部门"⟩
theorem rule_67f62a34b363_13 (e : Evidence) :
    review check_67f62a34b363_13 e = .met ↔ fulfilled check_67f62a34b363_13 e :=
  met_iff check_67f62a34b363_13 e
example : tests check_67f62a34b363_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第三十三条（节选）　物业管理区域依法成立业主大会之前，建设单位应当通过招标方式选聘具有相应资格的物业服务人提供前期物业服务，签订书面的前期物业服务合同，并按照市人民政府房地产行政主管部门提供的示范文本拟定临时管理规约。
并列行为核对
-/
def check_5f4a28452e50_33 : Rule := ⟨"物业管理区域依法成立业主大会之前，建设单位", "通过招标方式选聘具有相应资格的物业服务人提供前期物业服务，签订书面的前期物业服务合同", .none, "按照市人民政府房地产行政主管部门提供的示范文本拟定临时管理规约"⟩
theorem rule_5f4a28452e50_33 (e : Evidence) :
    review check_5f4a28452e50_33 e = .met ↔ fulfilled check_5f4a28452e50_33 e :=
  met_iff check_5f4a28452e50_33 e
example : tests check_5f4a28452e50_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第二十八条（节选）　向市人民代表大会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_90a8829823c6_28 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_90a8829823c6_28 (e : Evidence) :
    review check_90a8829823c6_28 e = .met ↔ fulfilled check_90a8829823c6_28 e :=
  met_iff check_90a8829823c6_28 e
example : tests check_90a8829823c6_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文节选
第十一条（节选）　因抢险、救灾等特殊情况需要紧急排放建筑垃圾的，施工单位应当在险情、灾情消除后及时清运建筑垃圾，并在险情、灾情消除后二十四小时内将建筑垃圾处理情况报告县（市、区）人民政府建筑垃圾主管部门。
并列行为核对
-/
def check_2fe13f818a82_11 : Rule := ⟨"因抢险、救灾等特殊情况需要紧急排放建筑垃圾的，施工单位", "在险情、灾情消除后及时清运建筑垃圾", .none, "在险情、灾情消除后二十四小时内将建筑垃圾处理情况报告县（市、区）人民政府建筑垃圾主管部门"⟩
theorem rule_2fe13f818a82_11 (e : Evidence) :
    review check_2fe13f818a82_11 e = .met ↔ fulfilled check_2fe13f818a82_11 e :=
  met_iff check_2fe13f818a82_11 e
example : tests check_2fe13f818a82_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文节选
第十七条（节选）　市、县（市、区）人民政府应当统筹安排建筑垃圾长期消纳场的布局和用地，并将其纳入国土空间规划；
并列行为核对
-/
def check_2fe13f818a82_17 : Rule := ⟨"市、县（市、区）人民政府", "统筹安排建筑垃圾长期消纳场的布局和用地", .none, "将其纳入国土空间规划"⟩
theorem rule_2fe13f818a82_17 (e : Evidence) :
    review check_2fe13f818a82_17 e = .met ↔ fulfilled check_2fe13f818a82_17 e :=
  met_iff check_2fe13f818a82_17 e
example : tests check_2fe13f818a82_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
