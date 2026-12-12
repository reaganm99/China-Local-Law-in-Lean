import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第二十一条（节选）　市人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_f0f6c9e5c15a_21 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_f0f6c9e5c15a_21 (e : Evidence) :
    review check_f0f6c9e5c15a_21 e = .met ↔ fulfilled check_f0f6c9e5c15a_21 e :=
  met_iff check_f0f6c9e5c15a_21 e
example : tests check_f0f6c9e5c15a_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第十条（节选）　县（市、区）人民政府应当依法安排农村住房建设用地指标，
行动合法性核对
-/
def check_714b3f54f059_10 : Rule := ⟨"县（市、区）人民政府", .lawful, "依法", "安排农村住房建设用地指标"⟩
theorem rule_714b3f54f059_10 (e : Evidence) :
    review check_714b3f54f059_10 e = .met ↔ fulfilled check_714b3f54f059_10 e :=
  met_iff check_714b3f54f059_10 e
example : tests check_714b3f54f059_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第二十七条（节选）　在主次干道、公园广场、窗口单位、景区景点、公共交通工具、商场超市、学校医院、农贸市场、建筑工地、居民小区、机场车站等人员较集中的区域，应当依法设置、刊播公益广告，
行动合法性核对
-/
def check_f0eecf66679a_27 : Rule := ⟨"在主次干道、公园广场、窗口单位、景区景点、公共交通工具、商场超市、学校医院、农贸市场、建筑工地、居民小区、机场车站等人员较集中的区域，", .lawful, "依法", "设置、刊播公益广告"⟩
theorem rule_f0eecf66679a_27 (e : Evidence) :
    review check_f0eecf66679a_27 e = .met ↔ fulfilled check_f0eecf66679a_27 e :=
  met_iff check_f0eecf66679a_27 e
example : tests check_f0eecf66679a_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第四条（节选）　各级人民政府及有关部门、人民法院、人民检察院、群团组织、基层群众性自治组织、企业事业单位、行业协会和其他社会组织等责任主体，应当按照各自职责建立健全矛盾纠纷多元化解机制。
行动与明示依据核对
-/
def check_12aaa2da370d_4 : Rule := ⟨"各级人民政府及有关部门、人民法院、人民检察院、群团组织、基层群众性自治组织、企业事业单位、行业协会和其他社会组织等责任主体，", .reference, "按照各自职责", "建立健全矛盾纠纷多元化解机制"⟩
theorem rule_12aaa2da370d_4 (e : Evidence) :
    review check_12aaa2da370d_4 e = .met ↔ fulfilled check_12aaa2da370d_4 e :=
  met_iff check_12aaa2da370d_4 e
example : tests check_12aaa2da370d_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第九条（节选）　机关、群团组织、企业事业单位和其他组织等应当按照各自职责开展法治宣传教育，
行动与明示依据核对
-/
def check_12aaa2da370d_9 : Rule := ⟨"机关、群团组织、企业事业单位和其他组织等", .reference, "按照各自职责", "开展法治宣传教育"⟩
theorem rule_12aaa2da370d_9 (e : Evidence) :
    review check_12aaa2da370d_9 e = .met ↔ fulfilled check_12aaa2da370d_9 e :=
  met_iff check_12aaa2da370d_9 e
example : tests check_12aaa2da370d_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第十三条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_b2672f70f034_13 : Rule := ⟨"市人民代表大会有关专门委员会、常务委员会有关工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_b2672f70f034_13 (e : Evidence) :
    review check_b2672f70f034_13 e = .met ↔ fulfilled check_b2672f70f034_13 e :=
  met_iff check_b2672f70f034_13 e
example : tests check_b2672f70f034_13 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
