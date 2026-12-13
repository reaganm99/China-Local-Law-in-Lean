import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第十五条（节选）　在城市规划区域内，禁止下列影响城市公共环境卫生的行为：（一）随地吐痰、便溺，乱扔烟头、瓜果皮核、纸屑、口香糖、各类包装袋等废弃物；（二）宠物便溺不及时清除；
按引导语核对前两项禁止事项
-/
def check_6b0da92686d8_15 : Rule :=
  ⟨"在城市规划区域内，禁止下列影响城市公共环境卫生的行为", .ban, "随地吐痰、便溺，乱扔烟头、瓜果皮核、纸屑、口香糖、各类包装袋等废弃物", "宠物便溺不及时清除"⟩
theorem rule_6b0da92686d8_15 (e : Evidence) (i : Position) :
    review check_6b0da92686d8_15 e i = .prohibited ↔
    e.applies check_6b0da92686d8_15 i (words check_6b0da92686d8_15 i) = .yes ∧
    e.fact check_6b0da92686d8_15 i (words check_6b0da92686d8_15 i) = .yes :=
  positive_iff check_6b0da92686d8_15 e i
example : tests check_6b0da92686d8_15 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第十五条（节选）　违反本条例第十二条规定的，按照下列规定进行处罚：（一）违反第一项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，对个人处1000元以上1万元以下的罚款，对单位处2万元以上20万元以下罚款；（二）违反第二项规定的，由县级以上人民政府农业农村主管部门责令改正，可以并处500元以上2000元以下的罚款；
按引导语核对前两项的归属
-/
def check_c75d590da3b6_15 : Rule :=
  ⟨"违反本条例第十二条规定的，按照下列规定进行处罚", .member, "违反第一项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，对个人处1000元以上1万元以下的罚款，对单位处2万元以上20万元以下罚款", "违反第二项规定的，由县级以上人民政府农业农村主管部门责令改正，可以并处500元以上2000元以下的罚款"⟩
theorem rule_c75d590da3b6_15 (e : Evidence) (i : Position) :
    review check_c75d590da3b6_15 e i = .listed ↔
    e.applies check_c75d590da3b6_15 i (words check_c75d590da3b6_15 i) = .yes ∧
    e.fact check_c75d590da3b6_15 i (words check_c75d590da3b6_15 i) = .yes :=
  positive_iff check_c75d590da3b6_15 e i
example : tests check_c75d590da3b6_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第十一条（节选）　倡导、规范下列公共场所文明行为：（一）爱护公共环境、公共设施、花草树木，自觉维护公共卫生，不向室外、车外抛撒垃圾，不高空抛物；（二）遵守秩序，着装整洁，言行文明，参加公共活动服从现场管理，等候服务时有序排队，遵守保持安全距离等文明引导标识；
按引导语核对前两项的归属
-/
def check_52b1ad72c27d_11 : Rule :=
  ⟨"倡导、规范下列公共场所文明行为", .member, "爱护公共环境、公共设施、花草树木，自觉维护公共卫生，不向室外、车外抛撒垃圾，不高空抛物", "遵守秩序，着装整洁，言行文明，参加公共活动服从现场管理，等候服务时有序排队，遵守保持安全距离等文明引导标识"⟩
theorem rule_52b1ad72c27d_11 (e : Evidence) (i : Position) :
    review check_52b1ad72c27d_11 e i = .listed ↔
    e.applies check_52b1ad72c27d_11 i (words check_52b1ad72c27d_11 i) = .yes ∧
    e.fact check_52b1ad72c27d_11 i (words check_52b1ad72c27d_11 i) = .yes :=
  positive_iff check_52b1ad72c27d_11 e i
example : tests check_52b1ad72c27d_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
