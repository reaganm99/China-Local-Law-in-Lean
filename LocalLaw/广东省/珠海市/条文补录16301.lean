import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第二十六条（节选）　下列物品禁止在市场上交易：（一）国家和本省重点保护的野生动植物及其制品；（二）走私物品；
按引导语核对前两项禁止事项
-/
def check_301cf70e3713_26 : Rule :=
  ⟨"下列物品禁止在市场上交易", .ban, "国家和本省重点保护的野生动植物及其制品", "走私物品"⟩
theorem rule_301cf70e3713_26 (e : Evidence) (i : Position) :
    review check_301cf70e3713_26 e i = .prohibited ↔
    e.applies check_301cf70e3713_26 i (words check_301cf70e3713_26 i) = .yes ∧
    e.fact check_301cf70e3713_26 i (words check_301cf70e3713_26 i) = .yes :=
  positive_iff check_301cf70e3713_26 e i
example : tests check_301cf70e3713_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第八条（节选）　大型活动场所提供者应当履行下列安全职责：（一）保证大型活动场所、设施符合国家安全标准和消防安全规范，并向主办者提供场所人员核定容量、安全通道、出入口以及供电系统等涉及场所使用安全的资料、证明；（二）安全出入口和安全通道设置明显的指示标识，并保证畅通；
按引导语核对前两项义务
-/
def check_c0a529df17ad_8 : Rule :=
  ⟨"大型活动场所提供者应当履行下列安全职责", .must, "保证大型活动场所、设施符合国家安全标准和消防安全规范，并向主办者提供场所人员核定容量、安全通道、出入口以及供电系统等涉及场所使用安全的资料、证明", "安全出入口和安全通道设置明显的指示标识，并保证畅通"⟩
theorem rule_c0a529df17ad_8 (e : Evidence) (i : Position) :
    review check_c0a529df17ad_8 e i = .fulfilled ↔
    e.applies check_c0a529df17ad_8 i (words check_c0a529df17ad_8 i) = .yes ∧
    e.fact check_c0a529df17ad_8 i (words check_c0a529df17ad_8 i) = .yes :=
  positive_iff check_c0a529df17ad_8 e i
example : tests check_c0a529df17ad_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第二十一条（节选）　申请土地使用权初始登记应当提交下列文件：（一）申请书；（二）身份证明；
按引导语核对前两项义务
-/
def check_449cd5692bdf_21 : Rule :=
  ⟨"申请土地使用权初始登记应当提交下列文件", .must, "申请书", "身份证明"⟩
theorem rule_449cd5692bdf_21 (e : Evidence) (i : Position) :
    review check_449cd5692bdf_21 e i = .fulfilled ↔
    e.applies check_449cd5692bdf_21 i (words check_449cd5692bdf_21 i) = .yes ∧
    e.fact check_449cd5692bdf_21 i (words check_449cd5692bdf_21 i) = .yes :=
  positive_iff check_449cd5692bdf_21 e i
example : tests check_449cd5692bdf_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第十三条（节选）　在维护社区秩序方面，应当遵守下列文明行为规范：（一）遵守社区居民公约、管理规约，共建文明社区;（二）业主积极参与物业共有部分管理养护，依法解决物业矛盾纠纷；
按引导语核对前两项义务
-/
def check_a7368e6db50d_13 : Rule :=
  ⟨"在维护社区秩序方面，应当遵守下列文明行为规范", .must, "遵守社区居民公约、管理规约，共建文明社区", "业主积极参与物业共有部分管理养护，依法解决物业矛盾纠纷"⟩
theorem rule_a7368e6db50d_13 (e : Evidence) (i : Position) :
    review check_a7368e6db50d_13 e i = .fulfilled ↔
    e.applies check_a7368e6db50d_13 i (words check_a7368e6db50d_13 i) = .yes ∧
    e.fact check_a7368e6db50d_13 i (words check_a7368e6db50d_13 i) = .yes :=
  positive_iff check_a7368e6db50d_13 e i
example : tests check_a7368e6db50d_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第二十四条（节选）　移风易俗，倡导下列行为：（一）破除铺张浪费、薄养厚葬、人情攀比等不良习俗，婚事新办、丧事简办；（二）提倡生态殡葬、文明祭奠；
按引导语核对前两项的归属
-/
def check_a7368e6db50d_24 : Rule :=
  ⟨"移风易俗，倡导下列行为", .member, "破除铺张浪费、薄养厚葬、人情攀比等不良习俗，婚事新办、丧事简办", "提倡生态殡葬、文明祭奠"⟩
theorem rule_a7368e6db50d_24 (e : Evidence) (i : Position) :
    review check_a7368e6db50d_24 e i = .listed ↔
    e.applies check_a7368e6db50d_24 i (words check_a7368e6db50d_24 i) = .yes ∧
    e.fact check_a7368e6db50d_24 i (words check_a7368e6db50d_24 i) = .yes :=
  positive_iff check_a7368e6db50d_24 e i
example : tests check_a7368e6db50d_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第五十三条（节选）　本条例下列用语的含义是：（一）水上装卸设施，是指水上各种固定或浮动的用于货物装卸作业的建筑装置和平台。（二）有关作业，是指与船舶以及船舶本身的活动相关联的作业活动，包括船舶修造和拆解、船舶打捞、水上水下施工、船舶供应、码头和海上过驳作业区的货物装卸、危险货物集装箱拆（装）箱、供受燃油作业、船舶污染物回收等作业活动。
按引导语核对前两项的归属
-/
def check_0624062ffdf0_53 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "水上装卸设施，是指水上各种固定或浮动的用于货物装卸作业的建筑装置和平台", "有关作业，是指与船舶以及船舶本身的活动相关联的作业活动，包括船舶修造和拆解、船舶打捞、水上水下施工、船舶供应、码头和海上过驳作业区的货物装卸、危险货物集装箱拆（装）箱、供受燃油作业、船舶污染物回收等作业活动"⟩
theorem rule_0624062ffdf0_53 (e : Evidence) (i : Position) :
    review check_0624062ffdf0_53 e i = .listed ↔
    e.applies check_0624062ffdf0_53 i (words check_0624062ffdf0_53 i) = .yes ∧
    e.fact check_0624062ffdf0_53 i (words check_0624062ffdf0_53 i) = .yes :=
  positive_iff check_0624062ffdf0_53 e i
example : tests check_0624062ffdf0_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
