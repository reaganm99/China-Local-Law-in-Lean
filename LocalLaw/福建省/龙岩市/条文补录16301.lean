import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第三十二条（节选）　违反本条例规定，在中小学校、幼儿园周围或者预留用地周围新建、改建、扩建建筑物或者构筑物及其他设施，有下列情形的，由市、县（市、区）人民政府确定的主管部门或者乡（镇）人民政府责令停止建设、限期改正；逾期未改正的，依法予以处置：（一）妨碍中小学校、幼儿园规划建设实施的；（二）违反国家规定的间距要求，妨碍中小学校、幼儿园通风、采光和日照的；
按引导语核对前两项的归属
-/
def check_7629b2acbbe3_32 : Rule :=
  ⟨"违反本条例规定，在中小学校、幼儿园周围或者预留用地周围新建、改建、扩建建筑物或者构筑物及其他设施，有下列情形的，由市、县（市、区）人民政府确定的主管部门或者乡（镇）人民政府责令停止建设、限期改正；逾期未改正的，依法予以处置", .member, "妨碍中小学校、幼儿园规划建设实施的", "违反国家规定的间距要求，妨碍中小学校、幼儿园通风、采光和日照的"⟩
theorem rule_7629b2acbbe3_32 (e : Evidence) (i : Position) :
    review check_7629b2acbbe3_32 e i = .listed ↔
    e.applies check_7629b2acbbe3_32 i (words check_7629b2acbbe3_32 i) = .yes ∧
    e.fact check_7629b2acbbe3_32 i (words check_7629b2acbbe3_32 i) = .yes :=
  positive_iff check_7629b2acbbe3_32 e i
example : tests check_7629b2acbbe3_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第八条（节选）　市、县（市、区）林长履行以下职责：（一）组织领导责任区域内森林资源保护发展工作，督促推进林长制实施，开展巡林工作；（二）统筹协调解决林长制实施过程中的重大问题；
按引导语核对前两项义务
-/
def check_76674ea6bbe2_8 : Rule :=
  ⟨"市、县（市、区）林长履行以下职责", .must, "组织领导责任区域内森林资源保护发展工作，督促推进林长制实施，开展巡林工作", "统筹协调解决林长制实施过程中的重大问题"⟩
theorem rule_76674ea6bbe2_8 (e : Evidence) (i : Position) :
    review check_76674ea6bbe2_8 e i = .fulfilled ↔
    e.applies check_76674ea6bbe2_8 i (words check_76674ea6bbe2_8 i) = .yes ∧
    e.fact check_76674ea6bbe2_8 i (words check_76674ea6bbe2_8 i) = .yes :=
  positive_iff check_76674ea6bbe2_8 e i
example : tests check_76674ea6bbe2_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第九条（节选）　乡镇（街道）林长履行以下职责：（一）组织落实责任区域内森林资源保护发展工作目标任务；（二）开展巡林工作和森林资源保护宣传活动；
按引导语核对前两项义务
-/
def check_76674ea6bbe2_9 : Rule :=
  ⟨"乡镇（街道）林长履行以下职责", .must, "组织落实责任区域内森林资源保护发展工作目标任务", "开展巡林工作和森林资源保护宣传活动"⟩
theorem rule_76674ea6bbe2_9 (e : Evidence) (i : Position) :
    review check_76674ea6bbe2_9 e i = .fulfilled ↔
    e.applies check_76674ea6bbe2_9 i (words check_76674ea6bbe2_9 i) = .yes ∧
    e.fact check_76674ea6bbe2_9 i (words check_76674ea6bbe2_9 i) = .yes :=
  positive_iff check_76674ea6bbe2_9 e i
example : tests check_76674ea6bbe2_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第十条（节选）　倡导公民自觉遵守下列文明行为规范：（一）在公共场所衣着整洁，举止得体，用语礼貌；（二）不在医院、图书馆、博物馆、影剧院等公共场所喧哗和大声接打电话；
按引导语核对前两项的归属
-/
def check_6e514d429798_10 : Rule :=
  ⟨"倡导公民自觉遵守下列文明行为规范", .member, "在公共场所衣着整洁，举止得体，用语礼貌", "不在医院、图书馆、博物馆、影剧院等公共场所喧哗和大声接打电话"⟩
theorem rule_6e514d429798_10 (e : Evidence) (i : Position) :
    review check_6e514d429798_10 e i = .listed ↔
    e.applies check_6e514d429798_10 i (words check_6e514d429798_10 i) = .yes ∧
    e.fact check_6e514d429798_10 i (words check_6e514d429798_10 i) = .yes :=
  positive_iff check_6e514d429798_10 e i
example : tests check_6e514d429798_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第十一条（节选）　公民应当自觉遵守下列公共秩序文明行为规范：（一）不从建筑物、构筑物内向外抛掷物品；（二）开展广场舞、露天演唱等健身娱乐活动时合理选择场地和时间，控制音量，不干扰周围居民生活；
按引导语核对前两项义务
-/
def check_6e514d429798_11 : Rule :=
  ⟨"公民应当自觉遵守下列公共秩序文明行为规范", .must, "不从建筑物、构筑物内向外抛掷物品", "开展广场舞、露天演唱等健身娱乐活动时合理选择场地和时间，控制音量，不干扰周围居民生活"⟩
theorem rule_6e514d429798_11 (e : Evidence) (i : Position) :
    review check_6e514d429798_11 e i = .fulfilled ↔
    e.applies check_6e514d429798_11 i (words check_6e514d429798_11 i) = .yes ∧
    e.fact check_6e514d429798_11 i (words check_6e514d429798_11 i) = .yes :=
  positive_iff check_6e514d429798_11 e i
example : tests check_6e514d429798_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第十四条（节选）　公民应当自觉遵守下列社区文明行为规范：（一）不违法搭建建筑物、构筑物以及挖掘房屋地下空间；（二）爱护和合理使用共用设施、设备，不侵占损坏公共场地、共用部位、共用设施设备；
按引导语核对前两项义务
-/
def check_6e514d429798_14 : Rule :=
  ⟨"公民应当自觉遵守下列社区文明行为规范", .must, "不违法搭建建筑物、构筑物以及挖掘房屋地下空间", "爱护和合理使用共用设施、设备，不侵占损坏公共场地、共用部位、共用设施设备"⟩
theorem rule_6e514d429798_14 (e : Evidence) (i : Position) :
    review check_6e514d429798_14 e i = .fulfilled ↔
    e.applies check_6e514d429798_14 i (words check_6e514d429798_14 i) = .yes ∧
    e.fact check_6e514d429798_14 i (words check_6e514d429798_14 i) = .yes :=
  positive_iff check_6e514d429798_14 e i
example : tests check_6e514d429798_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第三十三条（节选）　下列不文明行为列入重点治理清单：（一）驾驶机动车不按规定避让行人；（二）不按规定停放车辆；
按引导语核对前两项的归属
-/
def check_6e514d429798_33 : Rule :=
  ⟨"下列不文明行为列入重点治理清单", .member, "驾驶机动车不按规定避让行人", "不按规定停放车辆"⟩
theorem rule_6e514d429798_33 (e : Evidence) (i : Position) :
    review check_6e514d429798_33 e i = .listed ↔
    e.applies check_6e514d429798_33 i (words check_6e514d429798_33 i) = .yes ∧
    e.fact check_6e514d429798_33 i (words check_6e514d429798_33 i) = .yes :=
  positive_iff check_6e514d429798_33 e i
example : tests check_6e514d429798_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第三十一条（节选）　禁止在长汀历史文化名城保护范围内从事下列活动：（一）占用保护规划确定保留的园林绿地、河流水系、传统街巷、道路等；（二）擅自设置户外广告；
按引导语核对前两项的归属
-/
def check_2a2e8e301f15_31 : Rule :=
  ⟨"禁止在长汀历史文化名城保护范围内从事下列活动", .member, "占用保护规划确定保留的园林绿地、河流水系、传统街巷、道路等", "擅自设置户外广告"⟩
theorem rule_2a2e8e301f15_31 (e : Evidence) (i : Position) :
    review check_2a2e8e301f15_31 e i = .listed ↔
    e.applies check_2a2e8e301f15_31 i (words check_2a2e8e301f15_31 i) = .yes ∧
    e.fact check_2a2e8e301f15_31 i (words check_2a2e8e301f15_31 i) = .yes :=
  positive_iff check_2a2e8e301f15_31 e i
example : tests check_2a2e8e301f15_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第四十七条（节选）　本条例下列用语的含义：（一）历史地段，包括历史文化街区和历史风貌区，是指历史城区内存有较多的文物古迹或者成片的传统风貌建筑，能较完整、真实地体现长汀传统街巷特色，并具有一定规模的地段。（二）历史文化街区，是指历史城区内保存文物特别丰富、历史建筑和传统风貌建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的街区。
按引导语核对前两项的归属
-/
def check_2a2e8e301f15_47 : Rule :=
  ⟨"本条例下列用语的含义", .member, "历史地段，包括历史文化街区和历史风貌区，是指历史城区内存有较多的文物古迹或者成片的传统风貌建筑，能较完整、真实地体现长汀传统街巷特色，并具有一定规模的地段", "历史文化街区，是指历史城区内保存文物特别丰富、历史建筑和传统风貌建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的街区"⟩
theorem rule_2a2e8e301f15_47 (e : Evidence) (i : Position) :
    review check_2a2e8e301f15_47 e i = .listed ↔
    e.applies check_2a2e8e301f15_47 i (words check_2a2e8e301f15_47 i) = .yes ∧
    e.fact check_2a2e8e301f15_47 i (words check_2a2e8e301f15_47 i) = .yes :=
  positive_iff check_2a2e8e301f15_47 e i
example : tests check_2a2e8e301f15_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
