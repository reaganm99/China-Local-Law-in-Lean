import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第十九条（节选）　已建成的城镇污水集中处理设施，应当加强配套管网的建设，并加强对城镇污水集中处理设施运营的监督管理，
并列行为核对
-/
def check_2b5c4e9dd3b9_19 : Rule := ⟨"已建成的城镇污水集中处理设施，", "加强配套管网的建设", .none, "加强对城镇污水集中处理设施运营的监督管理"⟩
theorem rule_2b5c4e9dd3b9_19 (e : Evidence) :
    review check_2b5c4e9dd3b9_19 e = .met ↔ fulfilled check_2b5c4e9dd3b9_19 e :=
  met_iff check_2b5c4e9dd3b9_19 e
example : tests check_2b5c4e9dd3b9_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第十一条（节选）　市、县（区）人民政府应当依法划定河道管理范围，向社会公告，并设立界桩和公告牌，
并列行为核对
-/
def check_44f06a5d86ea_11 : Rule := ⟨"市、县（区）人民政府", "依法划定河道管理范围，向社会公告", .none, "设立界桩和公告牌"⟩
theorem rule_44f06a5d86ea_11 (e : Evidence) :
    review check_44f06a5d86ea_11 e = .met ↔ fulfilled check_44f06a5d86ea_11 e :=
  met_iff check_44f06a5d86ea_11 e
example : tests check_44f06a5d86ea_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第二十四条（节选）　受理投诉、举报的主体对投诉、举报情况应当进行登记，及时调查处理，并将调查处理结果告知投诉人、举报人。
并列行为核对
-/
def check_67b52c40a270_24 : Rule := ⟨"受理投诉、举报的主体对投诉、举报情况", "进行登记，及时调查处理", .none, "将调查处理结果告知投诉人、举报人"⟩
theorem rule_67b52c40a270_24 (e : Evidence) :
    review check_67b52c40a270_24 e = .met ↔ fulfilled check_67b52c40a270_24 e :=
  met_iff check_67b52c40a270_24 e
example : tests check_67b52c40a270_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第四十七条（节选）　省人民代表大会常务委员会审议报请批准的地方性法规时，市人民代表大会常务委员会应当提交书面说明，并派人列席分组会议，
并列行为核对
-/
def check_f74f5f7998ea_47 : Rule := ⟨"省人民代表大会常务委员会审议报请批准的地方性法规时，市人民代表大会常务委员会", "提交书面说明", .none, "派人列席分组会议"⟩
theorem rule_f74f5f7998ea_47 (e : Evidence) :
    review check_f74f5f7998ea_47 e = .met ↔ fulfilled check_f74f5f7998ea_47 e :=
  met_iff check_f74f5f7998ea_47 e
example : tests check_f74f5f7998ea_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
