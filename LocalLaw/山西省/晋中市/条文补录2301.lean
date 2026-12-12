import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第十二条（节选）　市、县（市、区）教育行政部门应当会同规划和自然资源部门，每二年组织对中小学校、幼儿园布局专项规划实施情况进行评估，并提出评估报告。
并列行为核对
-/
def check_0515e26b9ec8_12 : Rule := ⟨"市、县（市、区）教育行政部门", "会同规划和自然资源部门，每二年组织对中小学校、幼儿园布局专项规划实施情况进行评估", .none, "提出评估报告"⟩
theorem rule_0515e26b9ec8_12 (e : Evidence) :
    review check_0515e26b9ec8_12 e = .met ↔ fulfilled check_0515e26b9ec8_12 e :=
  met_iff check_0515e26b9ec8_12 e
example : tests check_0515e26b9ec8_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第三十五条（节选）　供热期内，因供热设施故障需要中断供热的，供热企业应当事先通知受影响区域的用户并立即组织抢修，
并列时效核对
-/
def check_68e3f826fcbd_35 : Rule := ⟨"供热期内，因供热设施故障需要中断供热的，供热企业", "事先通知受影响区域的用户", .timing "立即", "组织抢修"⟩
theorem rule_68e3f826fcbd_35 (e : Evidence) :
    review check_68e3f826fcbd_35 e = .met ↔ fulfilled check_68e3f826fcbd_35 e :=
  met_iff check_68e3f826fcbd_35 e
example : tests check_68e3f826fcbd_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第十二条（节选）　从事房屋建筑、市政基础设施建设、河道治理以及建（构）筑物拆除等施工单位，应当落实扬尘污染防治主体责任，制定施工过程中扬尘污染防治实施方案，并向有关监督管理部门备案。
并列行为核对
-/
def check_8ae9c336785c_12 : Rule := ⟨"从事房屋建筑、市政基础设施建设、河道治理以及建（构）筑物拆除等施工单位，", "落实扬尘污染防治主体责任，制定施工过程中扬尘污染防治实施方案", .none, "向有关监督管理部门备案"⟩
theorem rule_8ae9c336785c_12 (e : Evidence) :
    review check_8ae9c336785c_12 e = .met ↔ fulfilled check_8ae9c336785c_12 e :=
  met_iff check_8ae9c336785c_12 e
example : tests check_8ae9c336785c_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第八条（节选）　市、县（市、区）人民政府应当将燃煤污染防治纳入大气污染防治目标责任制，完善考核评价制度并严格考核，
并列行为核对
-/
def check_dd849316cd96_8 : Rule := ⟨"市、县（市、区）人民政府", "将燃煤污染防治纳入大气污染防治目标责任制，完善考核评价制度", .none, "严格考核"⟩
theorem rule_dd849316cd96_8 (e : Evidence) :
    review check_dd849316cd96_8 e = .met ↔ fulfilled check_dd849316cd96_8 e :=
  met_iff check_dd849316cd96_8 e
example : tests check_dd849316cd96_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《晋中市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c26307d63e1
原文节选
第三条（节选）　餐饮服务提供者应当履行管理责任，为餐饮服务从业人员免费提供清洁的口罩，并督促其规范佩戴。
并列行为核对
-/
def check_855b6cf2819d_3 : Rule := ⟨"餐饮服务提供者", "履行管理责任，为餐饮服务从业人员免费提供清洁的口罩", .none, "督促其规范佩戴"⟩
theorem rule_855b6cf2819d_3 (e : Evidence) :
    review check_855b6cf2819d_3 e = .met ↔ fulfilled check_855b6cf2819d_3 e :=
  met_iff check_855b6cf2819d_3 e
example : tests check_855b6cf2819d_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
