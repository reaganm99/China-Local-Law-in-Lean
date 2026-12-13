import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第十三条（节选）　公共场所应当自觉遵守公共秩序，并遵守以下规定：（一）着装整洁得体，言行举止文明得当；（二）轻声交谈和接打电话，不得喧哗；
按引导语核对前两项的归属
-/
def check_b4325cb4e769_13 : Rule :=
  ⟨"公共场所应当自觉遵守公共秩序，并遵守以下规定", .member, "着装整洁得体，言行举止文明得当", "轻声交谈和接打电话，不得喧哗"⟩
theorem rule_b4325cb4e769_13 (e : Evidence) (i : Position) :
    review check_b4325cb4e769_13 e i = .listed ↔
    e.applies check_b4325cb4e769_13 i (words check_b4325cb4e769_13 i) = .yes ∧
    e.fact check_b4325cb4e769_13 i (words check_b4325cb4e769_13 i) = .yes :=
  positive_iff check_b4325cb4e769_13 e i
example : tests check_b4325cb4e769_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第十四条（节选）　维护公共环境卫生，并遵守以下规定：（一）不得随地便溺、吐痰，不得乱扔果皮、纸屑、烟蒂、口香糖、塑料瓶（袋）等废弃物；（二）不得随意倾倒污物、脏水；
按引导语核对前两项的归属
-/
def check_b4325cb4e769_14 : Rule :=
  ⟨"维护公共环境卫生，并遵守以下规定", .member, "不得随地便溺、吐痰，不得乱扔果皮、纸屑、烟蒂、口香糖、塑料瓶（袋）等废弃物", "不得随意倾倒污物、脏水"⟩
theorem rule_b4325cb4e769_14 (e : Evidence) (i : Position) :
    review check_b4325cb4e769_14 e i = .listed ↔
    e.applies check_b4325cb4e769_14 i (words check_b4325cb4e769_14 i) = .yes ∧
    e.fact check_b4325cb4e769_14 i (words check_b4325cb4e769_14 i) = .yes :=
  positive_iff check_b4325cb4e769_14 e i
example : tests check_b4325cb4e769_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第十七条（节选）　维护社区公共文明，并遵守以下规定：（一）进行室内装修作业应当限定作业时间，采取有效措施，减轻、避免噪声、粉尘对周围居民的影响；（二）使用电器、乐器或者进行其他家庭娱乐、体育锻炼等活动的，应当采取有效措施，避免干扰周边居民正常生活；
按引导语核对前两项的归属
-/
def check_b4325cb4e769_17 : Rule :=
  ⟨"维护社区公共文明，并遵守以下规定", .member, "进行室内装修作业应当限定作业时间，采取有效措施，减轻、避免噪声、粉尘对周围居民的影响", "使用电器、乐器或者进行其他家庭娱乐、体育锻炼等活动的，应当采取有效措施，避免干扰周边居民正常生活"⟩
theorem rule_b4325cb4e769_17 (e : Evidence) (i : Position) :
    review check_b4325cb4e769_17 e i = .listed ↔
    e.applies check_b4325cb4e769_17 i (words check_b4325cb4e769_17 i) = .yes ∧
    e.fact check_b4325cb4e769_17 i (words check_b4325cb4e769_17 i) = .yes :=
  positive_iff check_b4325cb4e769_17 e i
example : tests check_b4325cb4e769_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第二十七条（节选）　客运船舶航行、停泊、作业，应当遵守下列安全规定：（一）按照主管部门许可的营运类型、营运方式、营运区域活动，遵守交通流量和航速控制规定；（二）安装船舶自动识别系统并保持正常开启，随船携带与岸上保持有效通讯的设备；
按引导语核对前两项义务
-/
def check_f8f28f0c95a6_27 : Rule :=
  ⟨"客运船舶航行、停泊、作业，应当遵守下列安全规定", .must, "按照主管部门许可的营运类型、营运方式、营运区域活动，遵守交通流量和航速控制规定", "安装船舶自动识别系统并保持正常开启，随船携带与岸上保持有效通讯的设备"⟩
theorem rule_f8f28f0c95a6_27 (e : Evidence) (i : Position) :
    review check_f8f28f0c95a6_27 e i = .fulfilled ↔
    e.applies check_f8f28f0c95a6_27 i (words check_f8f28f0c95a6_27 i) = .yes ∧
    e.fact check_f8f28f0c95a6_27 i (words check_f8f28f0c95a6_27 i) = .yes :=
  positive_iff check_f8f28f0c95a6_27 e i
example : tests check_f8f28f0c95a6_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第五十三条（节选）　本条例中下列用语的含义是：（一）船舶，指各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他移动式装置。（二）海上设施，指水上水下各种固定或者浮动建筑、装置和固定平台，但是不包括码头、防波堤等港口设施。
按引导语核对前两项的归属
-/
def check_f8f28f0c95a6_53 : Rule :=
  ⟨"本条例中下列用语的含义是", .member, "船舶，指各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他移动式装置", "海上设施，指水上水下各种固定或者浮动建筑、装置和固定平台，但是不包括码头、防波堤等港口设施"⟩
theorem rule_f8f28f0c95a6_53 (e : Evidence) (i : Position) :
    review check_f8f28f0c95a6_53 e i = .listed ↔
    e.applies check_f8f28f0c95a6_53 i (words check_f8f28f0c95a6_53 i) = .yes ∧
    e.fact check_f8f28f0c95a6_53 i (words check_f8f28f0c95a6_53 i) = .yes :=
  positive_iff check_f8f28f0c95a6_53 e i
example : tests check_f8f28f0c95a6_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第三十三条（节选）　本条例下列用语的含义：（一）海岸线，是指多年大潮平均高潮位时水陆分界痕迹线，包括自然岸线、人工岸线。（二）自然岸线，是指由海陆相互作用形成的海岸线，包括砂质岸线、淤泥质岸线、基岩岸线、生物岸线等原生岸线，以及整治修复后具有海岸自然形态特征和生态功能的海岸线。
按引导语核对前两项的归属
-/
def check_3b89890049c7_33 : Rule :=
  ⟨"本条例下列用语的含义", .member, "海岸线，是指多年大潮平均高潮位时水陆分界痕迹线，包括自然岸线、人工岸线", "自然岸线，是指由海陆相互作用形成的海岸线，包括砂质岸线、淤泥质岸线、基岩岸线、生物岸线等原生岸线，以及整治修复后具有海岸自然形态特征和生态功能的海岸线"⟩
theorem rule_3b89890049c7_33 (e : Evidence) (i : Position) :
    review check_3b89890049c7_33 e i = .listed ↔
    e.applies check_3b89890049c7_33 i (words check_3b89890049c7_33 i) = .yes ∧
    e.fact check_3b89890049c7_33 i (words check_3b89890049c7_33 i) = .yes :=
  positive_iff check_3b89890049c7_33 e i
example : tests check_3b89890049c7_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文节选
第十五条（节选）　当实时海况达到下列条件之一的，禁止临时登乘人员登乘海洋牧场平台；已登临海洋牧场平台的，应当在确保安全的前提下撤离：（一）气象部门发布大风蓝色以上预警的；（二）能见度低于一千米的；
按引导语核对前两项的归属
-/
def check_2775d25e9fc9_15 : Rule :=
  ⟨"当实时海况达到下列条件之一的，禁止临时登乘人员登乘海洋牧场平台；已登临海洋牧场平台的，应当在确保安全的前提下撤离", .member, "气象部门发布大风蓝色以上预警的", "能见度低于一千米的"⟩
theorem rule_2775d25e9fc9_15 (e : Evidence) (i : Position) :
    review check_2775d25e9fc9_15 e i = .listed ↔
    e.applies check_2775d25e9fc9_15 i (words check_2775d25e9fc9_15 i) = .yes ∧
    e.fact check_2775d25e9fc9_15 i (words check_2775d25e9fc9_15 i) = .yes :=
  positive_iff check_2775d25e9fc9_15 e i
example : tests check_2775d25e9fc9_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
