import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第二条（节选）　县、区人民政府应当确定辖区内实施城市化管理的区域，向社会公布，并报市人民政府备案。
并列行为核对
-/
def check_9ddf1a8e5ec8_2 : Rule := ⟨"县、区人民政府", "确定辖区内实施城市化管理的区域，向社会公布", .none, "报市人民政府备案"⟩
theorem rule_9ddf1a8e5ec8_2 (e : Evidence) :
    review check_9ddf1a8e5ec8_2 e = .met ↔ fulfilled check_9ddf1a8e5ec8_2 e :=
  met_iff check_9ddf1a8e5ec8_2 e
example : tests check_9ddf1a8e5ec8_2 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第五十四条（节选）　对人民法院、人民检察院就城市管理相关行政行为提出的司法建议，相关人民政府及其城市管理行政主管部门和相关行政管理部门应当认真研究，并予以答复。
并列行为核对
-/
def check_9ddf1a8e5ec8_54 : Rule := ⟨"对人民法院、人民检察院就城市管理相关行政行为提出的司法建议，相关人民政府及其城市管理行政主管部门和相关行政管理部门", "认真研究", .none, "予以答复"⟩
theorem rule_9ddf1a8e5ec8_54 (e : Evidence) :
    review check_9ddf1a8e5ec8_54 e = .met ↔ fulfilled check_9ddf1a8e5ec8_54 e :=
  met_iff check_9ddf1a8e5ec8_54 e
example : tests check_9ddf1a8e5ec8_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第二十三条（节选）　医疗、金融、通信、生活缴费等与居家老年人日常生活密切相关的公共服务行业，应当指导、帮助老年人使用智能设备办理业务，并保留人工服务、现金支付等线下办理渠道。
并列行为核对
-/
def check_a25ae08e6792_23 : Rule := ⟨"医疗、金融、通信、生活缴费等与居家老年人日常生活密切相关的公共服务行业，", "指导、帮助老年人使用智能设备办理业务", .none, "保留人工服务、现金支付等线下办理渠道"⟩
theorem rule_a25ae08e6792_23 (e : Evidence) :
    review check_a25ae08e6792_23 e = .met ↔ fulfilled check_a25ae08e6792_23 e :=
  met_iff check_a25ae08e6792_23 e
example : tests check_a25ae08e6792_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第二十六条（节选）　河道砂石开采人应当停止采砂作业，并按照规定对作业现场进行清理、修复。
并列行为核对
-/
def check_5d04df693b27_26 : Rule := ⟨"河道砂石开采人", "停止采砂作业", .none, "按照规定对作业现场进行清理、修复"⟩
theorem rule_5d04df693b27_26 (e : Evidence) :
    review check_5d04df693b27_26 e = .met ↔ fulfilled check_5d04df693b27_26 e :=
  met_iff check_5d04df693b27_26 e
example : tests check_5d04df693b27_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第二十六条（节选）　市和县、区人民政府住房城乡建设行政主管部门应当适时组织对海绵城市建设项目的运行、维护效果进行评估，加强监督和考核，并将监督考核结果向社会公布。
并列行为核对
-/
def check_6f9b970f7a58_26 : Rule := ⟨"市和县、区人民政府住房城乡建设行政主管部门", "适时组织对海绵城市建设项目的运行、维护效果进行评估，加强监督和考核", .none, "将监督考核结果向社会公布"⟩
theorem rule_6f9b970f7a58_26 (e : Evidence) :
    review check_6f9b970f7a58_26 e = .met ↔ fulfilled check_6f9b970f7a58_26 e :=
  met_iff check_6f9b970f7a58_26 e
example : tests check_6f9b970f7a58_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
