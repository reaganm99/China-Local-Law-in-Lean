import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第十三条（节选）　市、卫河流域县级人民政府及其有关部门在编制涉及卫河流域的相关规划时，应当严格落实国家、省有关规划和管控要求，
办理程度核对
-/
def check_83843349cb10_13 : Rule := ⟨"市、卫河流域县级人民政府及其有关部门在编制涉及卫河流域的相关规划时，", .quality, "严格", "落实国家、省有关规划和管控要求"⟩
theorem rule_83843349cb10_13 (e : Evidence) :
    review check_83843349cb10_13 e = .met ↔ fulfilled check_83843349cb10_13 e :=
  met_iff check_83843349cb10_13 e
example : tests check_83843349cb10_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第二十二条（节选）　市、卫河流域县级人民政府及其有关部门编制的有关规划，应当严格落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等要求。
办理程度核对
-/
def check_83843349cb10_22 : Rule := ⟨"市、卫河流域县级人民政府及其有关部门编制的有关规划，", .quality, "严格", "落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等要求"⟩
theorem rule_83843349cb10_22 (e : Evidence) :
    review check_83843349cb10_22 e = .met ↔ fulfilled check_83843349cb10_22 e :=
  met_iff check_83843349cb10_22 e
example : tests check_83843349cb10_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第十七条（节选）　市、县（市、区）人民政府应当按照循环经济和清洁生产的要求推动工业园区建设，
行动与明示依据核对
-/
def check_91996095d3f3_17 : Rule := ⟨"市、县（市、区）人民政府", .reference, "按照循环经济和清洁生产的要求", "推动工业园区建设"⟩
theorem rule_91996095d3f3_17 (e : Evidence) :
    review check_91996095d3f3_17 e = .met ↔ fulfilled check_91996095d3f3_17 e :=
  met_iff check_91996095d3f3_17 e
example : tests check_91996095d3f3_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第三十一条（节选）　高层住宅建筑消防控制室应当按照国家标准配备值班操作人员，
行动与明示依据核对
-/
def check_589576e42ca4_31 : Rule := ⟨"高层住宅建筑消防控制室", .reference, "按照国家标准", "配备值班操作人员"⟩
theorem rule_589576e42ca4_31 (e : Evidence) :
    review check_589576e42ca4_31 e = .met ↔ fulfilled check_589576e42ca4_31 e :=
  met_iff check_589576e42ca4_31 e
example : tests check_589576e42ca4_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第二十条（节选）　报刊、杂志、广播、电视、网络平台、手机客户端等大众传播媒介和新时代文明实践中心（所、站）、志愿服务中心（站）等公共文化服务平台应当积极宣传文明行为规范，
办理程度核对
-/
def check_7455332e5ef5_20 : Rule := ⟨"报刊、杂志、广播、电视、网络平台、手机客户端等大众传播媒介和新时代文明实践中心（所、站）、志愿服务中心（站）等公共文化服务平台", .quality, "积极", "宣传文明行为规范"⟩
theorem rule_7455332e5ef5_20 (e : Evidence) :
    review check_7455332e5ef5_20 e = .met ↔ fulfilled check_7455332e5ef5_20 e :=
  met_iff check_7455332e5ef5_20 e
example : tests check_7455332e5ef5_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第三十三条（节选）　市、县（市）、区生态环境部门应当严格落实排污许可证制度，
办理程度核对
-/
def check_1804721f0bae_33 : Rule := ⟨"市、县（市）、区生态环境部门", .quality, "严格", "落实排污许可证制度"⟩
theorem rule_1804721f0bae_33 (e : Evidence) :
    review check_1804721f0bae_33 e = .met ↔ fulfilled check_1804721f0bae_33 e :=
  met_iff check_1804721f0bae_33 e
example : tests check_1804721f0bae_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
