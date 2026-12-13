import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第十七条（节选）　单位和个人应当自觉维护村容村貌、环境卫生，禁止下列行为：（一）随意倾倒、抛撒、堆放、填埋或者焚烧垃圾；（二）随意倾倒、堆放、丢弃、遗撒建筑垃圾、渣土等；
按引导语核对前两项的归属
-/
def check_f9aa647760df_17 : Rule :=
  ⟨"单位和个人应当自觉维护村容村貌、环境卫生，禁止下列行为", .member, "随意倾倒、抛撒、堆放、填埋或者焚烧垃圾", "随意倾倒、堆放、丢弃、遗撒建筑垃圾、渣土等"⟩
theorem rule_f9aa647760df_17 (e : Evidence) (i : Position) :
    review check_f9aa647760df_17 e i = .listed ↔
    e.applies check_f9aa647760df_17 i (words check_f9aa647760df_17 i) = .yes ∧
    e.fact check_f9aa647760df_17 i (words check_f9aa647760df_17 i) = .yes :=
  positive_iff check_f9aa647760df_17 e i
example : tests check_f9aa647760df_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第十条（节选）　倡导、鼓励下列绿色环保、健康生活文明行为：（一）低碳生活，节约水、电、油、气等公共资源；（二）绿色出行，优先选择步行、骑行或者乘坐公共交通工具；
按引导语核对前两项的归属
-/
def check_118e54c98881_10 : Rule :=
  ⟨"倡导、鼓励下列绿色环保、健康生活文明行为", .member, "低碳生活，节约水、电、油、气等公共资源", "绿色出行，优先选择步行、骑行或者乘坐公共交通工具"⟩
theorem rule_118e54c98881_10 (e : Evidence) (i : Position) :
    review check_118e54c98881_10 e i = .listed ↔
    e.applies check_118e54c98881_10 i (words check_118e54c98881_10 i) = .yes ∧
    e.fact check_118e54c98881_10 i (words check_118e54c98881_10 i) = .yes :=
  positive_iff check_118e54c98881_10 e i
example : tests check_118e54c98881_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第十二条（节选）　倡导、鼓励下列公共场所秩序文明行为：（一）等候服务时有序排队，言行举止文明，遵守保持安全距离等文明引导标识；（二）有序乘坐公共交通工具，礼让老弱病残孕、携带婴幼儿和其他有需要的人员；
按引导语核对前两项的归属
-/
def check_118e54c98881_12 : Rule :=
  ⟨"倡导、鼓励下列公共场所秩序文明行为", .member, "等候服务时有序排队，言行举止文明，遵守保持安全距离等文明引导标识", "有序乘坐公共交通工具，礼让老弱病残孕、携带婴幼儿和其他有需要的人员"⟩
theorem rule_118e54c98881_12 (e : Evidence) (i : Position) :
    review check_118e54c98881_12 e i = .listed ↔
    e.applies check_118e54c98881_12 i (words check_118e54c98881_12 i) = .yes ∧
    e.fact check_118e54c98881_12 i (words check_118e54c98881_12 i) = .yes :=
  positive_iff check_118e54c98881_12 e i
example : tests check_118e54c98881_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第十三条（节选）　倡导、鼓励下列乡风文明行为：（一）维护民族团结，铸牢中华民族共同体意识；（二）传承和弘扬各民族优秀传统文化；
按引导语核对前两项的归属
-/
def check_118e54c98881_13 : Rule :=
  ⟨"倡导、鼓励下列乡风文明行为", .member, "维护民族团结，铸牢中华民族共同体意识", "传承和弘扬各民族优秀传统文化"⟩
theorem rule_118e54c98881_13 (e : Evidence) (i : Position) :
    review check_118e54c98881_13 e i = .listed ↔
    e.applies check_118e54c98881_13 i (words check_118e54c98881_13 i) = .yes ∧
    e.fact check_118e54c98881_13 i (words check_118e54c98881_13 i) = .yes :=
  positive_iff check_118e54c98881_13 e i
example : tests check_118e54c98881_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第十五条（节选）　倡导、鼓励下列守法经营文明行为：（一）依法经营、诚实守信、公平竞争、文明服务；（二）维护市场竞争秩序，不做虚假或者引人误解的宣传，不销售假冒伪劣商品和侵权商品；
按引导语核对前两项的归属
-/
def check_118e54c98881_15 : Rule :=
  ⟨"倡导、鼓励下列守法经营文明行为", .member, "依法经营、诚实守信、公平竞争、文明服务", "维护市场竞争秩序，不做虚假或者引人误解的宣传，不销售假冒伪劣商品和侵权商品"⟩
theorem rule_118e54c98881_15 (e : Evidence) (i : Position) :
    review check_118e54c98881_15 e i = .listed ↔
    e.applies check_118e54c98881_15 i (words check_118e54c98881_15 i) = .yes ∧
    e.fact check_118e54c98881_15 i (words check_118e54c98881_15 i) = .yes :=
  positive_iff check_118e54c98881_15 e i
example : tests check_118e54c98881_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第十六条（节选）　倡导、鼓励下列网络文明行为：（一）文明互动，理性表达；（二）抵制网络谣言和不良信息，不造谣、不信谣、不传谣；
按引导语核对前两项的归属
-/
def check_118e54c98881_16 : Rule :=
  ⟨"倡导、鼓励下列网络文明行为", .member, "文明互动，理性表达", "抵制网络谣言和不良信息，不造谣、不信谣、不传谣"⟩
theorem rule_118e54c98881_16 (e : Evidence) (i : Position) :
    review check_118e54c98881_16 e i = .listed ↔
    e.applies check_118e54c98881_16 i (words check_118e54c98881_16 i) = .yes ∧
    e.fact check_118e54c98881_16 i (words check_118e54c98881_16 i) = .yes :=
  positive_iff check_118e54c98881_16 e i
example : tests check_118e54c98881_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第十七条（节选）　禁止下列不文明行为：（一）随地吐痰、便溺，乱扔果皮、纸屑、烟头、塑料制品等废弃物；（二）不按照规定排放污水、随意倾倒泔水、垃圾或者其他污秽物质等；
按引导语核对前两项禁止事项
-/
def check_118e54c98881_17 : Rule :=
  ⟨"禁止下列不文明行为", .ban, "随地吐痰、便溺，乱扔果皮、纸屑、烟头、塑料制品等废弃物", "不按照规定排放污水、随意倾倒泔水、垃圾或者其他污秽物质等"⟩
theorem rule_118e54c98881_17 (e : Evidence) (i : Position) :
    review check_118e54c98881_17 e i = .prohibited ↔
    e.applies check_118e54c98881_17 i (words check_118e54c98881_17 i) = .yes ∧
    e.fact check_118e54c98881_17 i (words check_118e54c98881_17 i) = .yes :=
  positive_iff check_118e54c98881_17 e i
example : tests check_118e54c98881_17 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第三十二条（节选）　违反本条例第二十一条规定行为之一的，由相关行政主管部门责令停止违法行为，限期采取补救措施，并按照下列规定处罚；造成损失的予以赔偿；需要依法强制清理、拆除的，费用由违法行为人承担：（一）违反第一项、第二项规定的，处以2000元以上1万元以下罚款；（二）违反第三项至第六项规定的，处以5000元以上2万元以下罚款；
按引导语核对前两项的归属
-/
def check_9f296c1890c0_32 : Rule :=
  ⟨"违反本条例第二十一条规定行为之一的，由相关行政主管部门责令停止违法行为，限期采取补救措施，并按照下列规定处罚；造成损失的予以赔偿；需要依法强制清理、拆除的，费用由违法行为人承担", .member, "违反第一项、第二项规定的，处以2000元以上1万元以下罚款", "违反第三项至第六项规定的，处以5000元以上2万元以下罚款"⟩
theorem rule_9f296c1890c0_32 (e : Evidence) (i : Position) :
    review check_9f296c1890c0_32 e i = .listed ↔
    e.applies check_9f296c1890c0_32 i (words check_9f296c1890c0_32 i) = .yes ∧
    e.fact check_9f296c1890c0_32 i (words check_9f296c1890c0_32 i) = .yes :=
  positive_iff check_9f296c1890c0_32 e i
example : tests check_9f296c1890c0_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
