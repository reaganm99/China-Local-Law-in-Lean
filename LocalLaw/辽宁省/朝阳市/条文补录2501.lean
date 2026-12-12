import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第六条（节选）　对濒临灭失的保护对象的保护资金，市、县（市）区人民政府应当依法予以保障。
行动合法性核对
-/
def check_5a7a2972cd09_6 : Rule := ⟨"对濒临灭失的保护对象的保护资金，市、县（市）区人民政府", .lawful, "依法", "予以保障"⟩
theorem rule_5a7a2972cd09_6 (e : Evidence) :
    review check_5a7a2972cd09_6 e = .met ↔ fulfilled check_5a7a2972cd09_6 e :=
  met_iff check_5a7a2972cd09_6 e
example : tests check_5a7a2972cd09_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第六条（节选）　国家机关、企事业单位、工会、共青团、妇联等人民团体、其他社会组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_7584c1216666_6 : Rule := ⟨"国家机关、企事业单位、工会、共青团、妇联等人民团体、其他社会组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_7584c1216666_6 (e : Evidence) :
    review check_7584c1216666_6 e = .met ↔ fulfilled check_7584c1216666_6 e :=
  met_iff check_7584c1216666_6 e
example : tests check_7584c1216666_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第二十九条（节选）　报刊、广播、电视、网络等公共媒体应当积极宣传文明行为规范，
办理程度核对
-/
def check_7584c1216666_29 : Rule := ⟨"报刊、广播、电视、网络等公共媒体", .quality, "积极", "宣传文明行为规范"⟩
theorem rule_7584c1216666_29 (e : Evidence) :
    review check_7584c1216666_29 e = .met ↔ fulfilled check_7584c1216666_29 e :=
  met_iff check_7584c1216666_29 e
example : tests check_7584c1216666_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第十二条（节选）　本市行政区域内设立的各类开发区、产业园区等特定区域应当依法开展区域性气候可行性论证。
行动合法性核对
-/
def check_5f9258328499_12 : Rule := ⟨"本市行政区域内设立的各类开发区、产业园区等特定区域", .lawful, "依法", "开展区域性气候可行性论证"⟩
theorem rule_5f9258328499_12 (e : Evidence) :
    review check_5f9258328499_12 e = .met ↔ fulfilled check_5f9258328499_12 e :=
  met_iff check_5f9258328499_12 e
example : tests check_5f9258328499_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第十三条（节选）　有关行业主管部门应当依法依规推进法律、金融、会计、审计、医疗、教育、家政、工程建设、生态环境、平台经济等领域从业人员和取得国家职业资格人员等重点职业人群的信用管理制度建设。
行动合法性核对
-/
def check_a432044acb04_13 : Rule := ⟨"有关行业主管部门", .lawful, "依法依规", "推进法律、金融、会计、审计、医疗、教育、家政、工程建设、生态环境、平台经济等领域从业人员和取得国家职业资格人员等重点职业人群的信用管理制度建设"⟩
theorem rule_a432044acb04_13 (e : Evidence) :
    review check_a432044acb04_13 e = .met ↔ fulfilled check_a432044acb04_13 e :=
  met_iff check_a432044acb04_13 e
example : tests check_a432044acb04_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第四十条（节选）　市、县（市）区发展改革、市场监管、数据、人力资源社会保障等部门应当按照各自职责加强对社会信用服务组织从事信用服务活动的日常监督检查，
行动与明示依据核对
-/
def check_a432044acb04_40 : Rule := ⟨"市、县（市）区发展改革、市场监管、数据、人力资源社会保障等部门", .reference, "按照各自职责", "加强对社会信用服务组织从事信用服务活动的日常监督检查"⟩
theorem rule_a432044acb04_40 (e : Evidence) :
    review check_a432044acb04_40 e = .met ↔ fulfilled check_a432044acb04_40 e :=
  met_iff check_a432044acb04_40 e
example : tests check_a432044acb04_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
