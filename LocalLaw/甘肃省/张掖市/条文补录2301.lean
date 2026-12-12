import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第十条（节选）　市、县（区）人民政府水行政主管部门应当根据省人民政府下达的地下水取用水总量控制指标、水位控制指标，科学制定地下水年度取水计划，对本行政区域内的年度取用地下水实行总量控制，并报上一级人民政府水行政主管部门备案。
并列行为核对
-/
def check_1df3539796b1_10 : Rule := ⟨"市、县（区）人民政府水行政主管部门", "根据省人民政府下达的地下水取用水总量控制指标、水位控制指标，科学制定地下水年度取水计划，对本行政区域内的年度取用地下水实行总量控制", .none, "报上一级人民政府水行政主管部门备案"⟩
theorem rule_1df3539796b1_10 (e : Evidence) :
    review check_1df3539796b1_10 e = .met ↔ fulfilled check_1df3539796b1_10 e :=
  met_iff check_1df3539796b1_10 e
example : tests check_1df3539796b1_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第十六条（节选）　集贸市场的开办单位应当保持场内和周围环境整洁，根据垃圾日产生量设置垃圾收集容器，并做到日产日清。
并列行为核对
-/
def check_bdbdb847ecdf_16 : Rule := ⟨"集贸市场的开办单位", "保持场内和周围环境整洁，根据垃圾日产生量设置垃圾收集容器", .none, "做到日产日清"⟩
theorem rule_bdbdb847ecdf_16 (e : Evidence) :
    review check_bdbdb847ecdf_16 e = .met ↔ fulfilled check_bdbdb847ecdf_16 e :=
  met_iff check_bdbdb847ecdf_16 e
example : tests check_bdbdb847ecdf_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
