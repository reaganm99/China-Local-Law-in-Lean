import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第二十二条（节选）　建设单位与前期物业服务人应当在县（区）人民政府住房和城乡建设主管部门、乡（镇）人民政府、街道办事处的指导监督下，对物业服务区域内的共有部分进行承接查验，并签订物业承接查验协议，
并列行为核对
-/
def check_7c74d41aef51_22 : Rule := ⟨"建设单位与前期物业服务人", "在县（区）人民政府住房和城乡建设主管部门、乡（镇）人民政府、街道办事处的指导监督下，对物业服务区域内的共有部分进行承接查验", .none, "签订物业承接查验协议"⟩
theorem rule_7c74d41aef51_22 (e : Evidence) :
    review check_7c74d41aef51_22 e = .met ↔ fulfilled check_7c74d41aef51_22 e :=
  met_iff check_7c74d41aef51_22 e
example : tests check_7c74d41aef51_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第十九条（节选）　市、县（区）人民政府应当在饮用水水源保护区、准保护区安装监控设备，并组织生态环境、水行政、住房和城乡建设、卫生健康等部门和供水单位建立巡查机制，
并列行为核对
-/
def check_83f1837a87aa_19 : Rule := ⟨"市、县（区）人民政府", "在饮用水水源保护区、准保护区安装监控设备", .none, "组织生态环境、水行政、住房和城乡建设、卫生健康等部门和供水单位建立巡查机制"⟩
theorem rule_83f1837a87aa_19 (e : Evidence) :
    review check_83f1837a87aa_19 e = .met ↔ fulfilled check_83f1837a87aa_19 e :=
  met_iff check_83f1837a87aa_19 e
example : tests check_83f1837a87aa_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
