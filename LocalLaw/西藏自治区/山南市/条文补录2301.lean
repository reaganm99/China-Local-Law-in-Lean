import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第二十四条（节选）　在城市公共绿地内开设商业、服务摊点的，应当经市、县（区）人民政府绿化主管部门同意后，持市场监督管理部门批准的营业执照，在公共绿地管理单位指定的地点从事经营活动，并遵守公共绿地和市场监督管理的规定。
并列行为核对
-/
def check_97f37fe3d4c7_24 : Rule := ⟨"在城市公共绿地内开设商业、服务摊点的，", "经市、县（区）人民政府绿化主管部门同意后，持市场监督管理部门批准的营业执照，在公共绿地管理单位指定的地点从事经营活动", .none, "遵守公共绿地和市场监督管理的规定"⟩
theorem rule_97f37fe3d4c7_24 (e : Evidence) :
    review check_97f37fe3d4c7_24 e = .met ↔ fulfilled check_97f37fe3d4c7_24 e :=
  met_iff check_97f37fe3d4c7_24 e
example : tests check_97f37fe3d4c7_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第三十二条（节选）　市、县（区、市）人民政府应当公开投诉举报方式，依法及时处理投诉举报事项，并将处理结果反馈投诉举报人。
并列行为核对
-/
def check_1e7beb315855_32 : Rule := ⟨"市、县（区、市）人民政府", "公开投诉举报方式，依法及时处理投诉举报事项", .none, "将处理结果反馈投诉举报人"⟩
theorem rule_1e7beb315855_32 (e : Evidence) :
    review check_1e7beb315855_32 e = .met ↔ fulfilled check_1e7beb315855_32 e :=
  met_iff check_1e7beb315855_32 e
example : tests check_1e7beb315855_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山南市沙棘林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5
原文节选
第四条（节选）　市、县（区）人民政府应当将沙棘林保护和管理作为生态文明建设的重要组成部分，纳入国民经济和社会发展规划，纳入生态文明建设规划、林地保护利用规划，并将所需经费纳入本级财政预算。
并列行为核对
-/
def check_3a5d26d120e7_4 : Rule := ⟨"市、县（区）人民政府", "将沙棘林保护和管理作为生态文明建设的重要组成部分，纳入国民经济和社会发展规划，纳入生态文明建设规划、林地保护利用规划", .none, "将所需经费纳入本级财政预算"⟩
theorem rule_3a5d26d120e7_4 (e : Evidence) :
    review check_3a5d26d120e7_4 e = .met ↔ fulfilled check_3a5d26d120e7_4 e :=
  met_iff check_3a5d26d120e7_4 e
example : tests check_3a5d26d120e7_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第六十一条（节选）　向市人民代表大会及其常务委员会提出地方性法规案应当同时提出藏汉两种文字的法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_c9885e79679d_61 : Rule := ⟨"向市人民代表大会及其常务委员会提出地方性法规案", "同时提出藏汉两种文字的法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_c9885e79679d_61 (e : Evidence) :
    review check_c9885e79679d_61 e = .met ↔ fulfilled check_c9885e79679d_61 e :=
  met_iff check_c9885e79679d_61 e
example : tests check_c9885e79679d_61 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第三十五条（节选）　市、雅鲁藏布江流域县（区）人民政府应当组织有关部门并鼓励公益组织对雅鲁藏布江干流、支流的漂浮物进行拦截打捞。
并列行为核对
-/
def check_c45053ce1cc2_35 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "组织有关部门", .none, "鼓励公益组织对雅鲁藏布江干流、支流的漂浮物进行拦截打捞"⟩
theorem rule_c45053ce1cc2_35 (e : Evidence) :
    review check_c45053ce1cc2_35 e = .met ↔ fulfilled check_c45053ce1cc2_35 e :=
  met_iff check_c45053ce1cc2_35 e
example : tests check_c45053ce1cc2_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
