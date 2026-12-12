import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第十一条（节选）　县（区）交通运输主管部门应当会同同级发展改革部门，根据农村公路规划编制农村公路建设项目库，报本级人民政府批准，并报市交通运输主管部门审核备案；
并列行为核对
-/
def check_0bdce701464a_11 : Rule := ⟨"县（区）交通运输主管部门", "会同同级发展改革部门，根据农村公路规划编制农村公路建设项目库，报本级人民政府批准", .none, "报市交通运输主管部门审核备案"⟩
theorem rule_0bdce701464a_11 (e : Evidence) :
    review check_0bdce701464a_11 e = .met ↔ fulfilled check_0bdce701464a_11 e :=
  met_iff check_0bdce701464a_11 e
example : tests check_0bdce701464a_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第二十五条（节选）　农村公路养护属于建设工程的，应当按照国家和省有关规范和标准进行设计，履行有关管理程序，并按照建设工程有关规定进行验收。
并列行为核对
-/
def check_0bdce701464a_25 : Rule := ⟨"农村公路养护属于建设工程的，", "按照国家和省有关规范和标准进行设计，履行有关管理程序", .none, "按照建设工程有关规定进行验收"⟩
theorem rule_0bdce701464a_25 (e : Evidence) :
    review check_0bdce701464a_25 e = .met ↔ fulfilled check_0bdce701464a_25 e :=
  met_iff check_0bdce701464a_25 e
example : tests check_0bdce701464a_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第十三条（节选）　产生工业固体废物的单位委托他人运输、利用、处置工业固体废物的，应当核实受托人经营范围、证照信息和技术能力等，并依法签订书面合同，
并列依据核对
-/
def check_ba91a7143633_13 : Rule := ⟨"产生工业固体废物的单位委托他人运输、利用、处置工业固体废物的，", "核实受托人经营范围、证照信息和技术能力等", .legalBasis "依法", "签订书面合同"⟩
theorem rule_ba91a7143633_13 (e : Evidence) :
    review check_ba91a7143633_13 e = .met ↔ fulfilled check_ba91a7143633_13 e :=
  met_iff check_ba91a7143633_13 e
example : tests check_ba91a7143633_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第二十四条（节选）　在湿地范围内从事旅游、种植、畜牧、水产养殖、航运等利用活动，应当避免改变湿地的自然状况，并采取措施减轻对湿地生态功能的不利影响。
并列行为核对
-/
def check_9c2b30aeec61_24 : Rule := ⟨"在湿地范围内从事旅游、种植、畜牧、水产养殖、航运等利用活动，", "避免改变湿地的自然状况", .none, "采取措施减轻对湿地生态功能的不利影响"⟩
theorem rule_9c2b30aeec61_24 (e : Evidence) :
    review check_9c2b30aeec61_24 e = .met ↔ fulfilled check_9c2b30aeec61_24 e :=
  met_iff check_9c2b30aeec61_24 e
example : tests check_9c2b30aeec61_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
