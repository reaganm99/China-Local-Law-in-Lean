import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第二十八条（节选）　市、县（市）区人民政府及有关部门应当依法制定并公布市场主体轻微违法行为不予行政处罚清单。
并列行为核对
-/
def check_8ab36ce845a7_28 : Rule := ⟨"市、县（市）区人民政府及有关部门", "依法制定", .none, "公布市场主体轻微违法行为不予行政处罚清单"⟩
theorem rule_8ab36ce845a7_28 (e : Evidence) :
    review check_8ab36ce845a7_28 e = .met ↔ fulfilled check_8ab36ce845a7_28 e :=
  met_iff check_8ab36ce845a7_28 e
example : tests check_8ab36ce845a7_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第十六条（节选）　建设建筑垃圾消纳场，应当科学选址，节约用地，进行环境影响评价，并听取选址地所在社区（村）的公众意见。
并列行为核对
-/
def check_307eb7b3cb39_16 : Rule := ⟨"建设建筑垃圾消纳场，", "科学选址，节约用地，进行环境影响评价", .none, "听取选址地所在社区（村）的公众意见"⟩
theorem rule_307eb7b3cb39_16 (e : Evidence) :
    review check_307eb7b3cb39_16 e = .met ↔ fulfilled check_307eb7b3cb39_16 e :=
  met_iff check_307eb7b3cb39_16 e
example : tests check_307eb7b3cb39_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第十七条（节选）　经鉴定属于危险房屋的，房屋使用安全主管部门应当在收到房屋安全鉴定报告后向房屋使用安全责任人发出危险房屋治理通知书，提出对危险房屋的治理要求，并抄送房屋所在地的镇人民政府、街道办事处及其他相关部门。
并列行为核对
-/
def check_c2db54eb4bf2_17 : Rule := ⟨"经鉴定属于危险房屋的，房屋使用安全主管部门", "在收到房屋安全鉴定报告后向房屋使用安全责任人发出危险房屋治理通知书，提出对危险房屋的治理要求", .none, "抄送房屋所在地的镇人民政府、街道办事处及其他相关部门"⟩
theorem rule_c2db54eb4bf2_17 (e : Evidence) :
    review check_c2db54eb4bf2_17 e = .met ↔ fulfilled check_c2db54eb4bf2_17 e :=
  met_iff check_c2db54eb4bf2_17 e
example : tests check_c2db54eb4bf2_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第七条（节选）　市、县（市）区人民政府应当按照管理权限划定河道管理范围，并向社会公告，
并列公开核对
-/
def check_f9994dfa1545_7 : Rule := ⟨"市、县（市）区人民政府", "按照管理权限划定河道管理范围", .audience "向社会", "公告"⟩
theorem rule_f9994dfa1545_7 (e : Evidence) :
    review check_f9994dfa1545_7 e = .met ↔ fulfilled check_f9994dfa1545_7 e :=
  met_iff check_f9994dfa1545_7 e
example : tests check_f9994dfa1545_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第十一条（节选）　市、县（市）区人民政府应当在权限范围内制定并组织实施本行政区域的水系连通修复方案，
并列行为核对
-/
def check_f9994dfa1545_11 : Rule := ⟨"市、县（市）区人民政府", "在权限范围内制定", .none, "组织实施本行政区域的水系连通修复方案"⟩
theorem rule_f9994dfa1545_11 (e : Evidence) :
    review check_f9994dfa1545_11 e = .met ↔ fulfilled check_f9994dfa1545_11 e :=
  met_iff check_f9994dfa1545_11 e
example : tests check_f9994dfa1545_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
