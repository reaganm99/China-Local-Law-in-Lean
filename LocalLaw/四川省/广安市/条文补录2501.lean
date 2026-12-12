import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第十五条（节选）　编制立法项目库、年度立法计划草案，应当认真研究代表议案和建议，
办理程度核对
-/
def check_a86f31bf00d7_15 : Rule := ⟨"编制立法项目库、年度立法计划草案，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_a86f31bf00d7_15 (e : Evidence) :
    review check_a86f31bf00d7_15 e = .met ↔ fulfilled check_a86f31bf00d7_15 e :=
  met_iff check_a86f31bf00d7_15 e
example : tests check_a86f31bf00d7_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第六十七条（节选）　县（市、区）人民代表大会常务委员会应当积极发挥在地方立法中的作用，
办理程度核对
-/
def check_a86f31bf00d7_67 : Rule := ⟨"县（市、区）人民代表大会常务委员会", .quality, "积极", "发挥在地方立法中的作用"⟩
theorem rule_a86f31bf00d7_67 (e : Evidence) :
    review check_a86f31bf00d7_67 e = .met ↔ fulfilled check_a86f31bf00d7_67 e :=
  met_iff check_a86f31bf00d7_67 e
example : tests check_a86f31bf00d7_67 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第十二条（节选）　城镇新区的开发建设，应当优先安排污水处理设施建设；
行动优先性核对
-/
def check_7a56283a42de_12 : Rule := ⟨"城镇新区的开发建设，", .priority, "优先", "安排污水处理设施建设"⟩
theorem rule_7a56283a42de_12 (e : Evidence) :
    review check_7a56283a42de_12 e = .met ↔ fulfilled check_7a56283a42de_12 e :=
  met_iff check_7a56283a42de_12 e
example : tests check_7a56283a42de_12 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第十九条（节选）　城市公园应当按照批准的规划进行建设。
行动与明示依据核对
-/
def check_95a3f9332520_19 : Rule := ⟨"城市公园", .reference, "按照批准的规划", "进行建设"⟩
theorem rule_95a3f9332520_19 (e : Evidence) :
    review check_95a3f9332520_19 e = .met ↔ fulfilled check_95a3f9332520_19 e :=
  met_iff check_95a3f9332520_19 e
example : tests check_95a3f9332520_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第三十八条（节选）　养护责任人应当按照养护规范做好日常养护工作，
行动与明示依据核对
-/
def check_95a3f9332520_38 : Rule := ⟨"养护责任人", .reference, "按照养护规范", "做好日常养护工作"⟩
theorem rule_95a3f9332520_38 (e : Evidence) :
    review check_95a3f9332520_38 e = .met ↔ fulfilled check_95a3f9332520_38 e :=
  met_iff check_95a3f9332520_38 e
example : tests check_95a3f9332520_38 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第七条（节选）　市、县级人民政府应当积极改善环卫工人劳动条件。
办理程度核对
-/
def check_74345f4028a3_7 : Rule := ⟨"市、县级人民政府", .quality, "积极", "改善环卫工人劳动条件"⟩
theorem rule_74345f4028a3_7 (e : Evidence) :
    review check_74345f4028a3_7 e = .met ↔ fulfilled check_74345f4028a3_7 e :=
  met_iff check_74345f4028a3_7 e
example : tests check_74345f4028a3_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第三十二条（节选）　市、县级精神文明建设指导机构的办事机构、民政、工会、共青团、妇联、红十字会等应当积极发展志愿服务队伍，
办理程度核对
-/
def check_f7999c9f8478_32 : Rule := ⟨"市、县级精神文明建设指导机构的办事机构、民政、工会、共青团、妇联、红十字会等", .quality, "积极", "发展志愿服务队伍"⟩
theorem rule_f7999c9f8478_32 (e : Evidence) :
    review check_f7999c9f8478_32 e = .met ↔ fulfilled check_f7999c9f8478_32 e :=
  met_iff check_f7999c9f8478_32 e
example : tests check_f7999c9f8478_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第十五条（节选）　红色物质资源保护责任人应当按照规定履行责任。
行动与明示依据核对
-/
def check_f9e301db3516_15 : Rule := ⟨"红色物质资源保护责任人", .reference, "按照规定", "履行责任"⟩
theorem rule_f9e301db3516_15 (e : Evidence) :
    review check_f9e301db3516_15 e = .met ↔ fulfilled check_f9e301db3516_15 e :=
  met_iff check_f9e301db3516_15 e
example : tests check_f9e301db3516_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第三十二条（节选）　本市各级人民政府及其相关部门，应当充分发挥邓小平故里爱国主义教育基地作用，
办理程度核对
-/
def check_23d23624f703_32 : Rule := ⟨"本市各级人民政府及其相关部门，", .quality, "充分", "发挥邓小平故里爱国主义教育基地作用"⟩
theorem rule_23d23624f703_32 (e : Evidence) :
    review check_23d23624f703_32 e = .met ↔ fulfilled check_23d23624f703_32 e :=
  met_iff check_23d23624f703_32 e
example : tests check_23d23624f703_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
