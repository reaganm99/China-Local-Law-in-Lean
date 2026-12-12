import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第三十条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，
并列行为核对
-/
def check_cfaec50ad22c_30 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_cfaec50ad22c_30 (e : Evidence) :
    review check_cfaec50ad22c_30 e = .met ↔ fulfilled check_cfaec50ad22c_30 e :=
  met_iff check_cfaec50ad22c_30 e
example : tests check_cfaec50ad22c_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第十一条（节选）　利用公园广场设施进行公益宣传的，应当征得公园广场主管部门同意，并定期维护，
并列时效核对
-/
def check_1ef173631a3d_11 : Rule := ⟨"利用公园广场设施进行公益宣传的，", "征得公园广场主管部门同意", .timing "定期", "维护"⟩
theorem rule_1ef173631a3d_11 (e : Evidence) :
    review check_1ef173631a3d_11 e = .met ↔ fulfilled check_1ef173631a3d_11 e :=
  met_iff check_1ef173631a3d_11 e
example : tests check_1ef173631a3d_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第二十四条（节选）　排放油烟的餐饮服务业经营者，应当安装油烟净化设施并保证正常使用，
并列行为核对
-/
def check_d3d6930a6fa9_24 : Rule := ⟨"排放油烟的餐饮服务业经营者，", "安装油烟净化设施", .none, "保证正常使用"⟩
theorem rule_d3d6930a6fa9_24 (e : Evidence) :
    review check_d3d6930a6fa9_24 e = .met ↔ fulfilled check_d3d6930a6fa9_24 e :=
  met_iff check_d3d6930a6fa9_24 e
example : tests check_d3d6930a6fa9_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第二十三条（节选）　市、区精神文明建设工作机构及政府有关部门，应当公布不文明行为投诉、举报电话、信箱等，依法及时处理投诉、举报，并将处理结果及时反馈投诉人、举报人。
并列行为核对
-/
def check_f4bd6b296c9f_23 : Rule := ⟨"市、区精神文明建设工作机构及政府有关部门，", "公布不文明行为投诉、举报电话、信箱等，依法及时处理投诉、举报", .none, "将处理结果及时反馈投诉人、举报人"⟩
theorem rule_f4bd6b296c9f_23 (e : Evidence) :
    review check_f4bd6b296c9f_23 e = .met ↔ fulfilled check_f4bd6b296c9f_23 e :=
  met_iff check_f4bd6b296c9f_23 e
example : tests check_f4bd6b296c9f_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
