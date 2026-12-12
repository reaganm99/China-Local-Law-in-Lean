import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第十七条（节选）　设置公共汽车客运线路站牌，应当标明线路编码、所在站点和途经站点的名称、开往方向、首末班运营时间、票价、投诉电话等内容，并保持清晰。
并列行为核对
-/
def check_3ef4a50c3a1c_17 : Rule := ⟨"设置公共汽车客运线路站牌，", "标明线路编码、所在站点和途经站点的名称、开往方向、首末班运营时间、票价、投诉电话等内容", .none, "保持清晰"⟩
theorem rule_3ef4a50c3a1c_17 (e : Evidence) :
    review check_3ef4a50c3a1c_17 e = .met ↔ fulfilled check_3ef4a50c3a1c_17 e :=
  met_iff check_3ef4a50c3a1c_17 e
example : tests check_3ef4a50c3a1c_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第十九条（节选）　销售自产自销食用农产品的，应当服从农贸市场开办者的日常管理，向市场开办者登记相关信息，并保证所售食用农产品的质量安全。
并列行为核对
-/
def check_46ffe9ea3ee1_19 : Rule := ⟨"销售自产自销食用农产品的，", "服从农贸市场开办者的日常管理，向市场开办者登记相关信息", .none, "保证所售食用农产品的质量安全"⟩
theorem rule_46ffe9ea3ee1_19 (e : Evidence) :
    review check_46ffe9ea3ee1_19 e = .met ↔ fulfilled check_46ffe9ea3ee1_19 e :=
  met_iff check_46ffe9ea3ee1_19 e
example : tests check_46ffe9ea3ee1_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第三十三条（节选）　早市、夜市以及其他便民摊点应当定时定点经营并保持摊点场地整洁，
并列行为核对
-/
def check_4ea739918036_33 : Rule := ⟨"早市、夜市以及其他便民摊点", "定时定点经营", .none, "保持摊点场地整洁"⟩
theorem rule_4ea739918036_33 (e : Evidence) :
    review check_4ea739918036_33 e = .met ↔ fulfilled check_4ea739918036_33 e :=
  met_iff check_4ea739918036_33 e
example : tests check_4ea739918036_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
