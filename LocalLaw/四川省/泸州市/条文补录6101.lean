import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第四十八条（节选）　市、县（区）人民政府应当拓宽合理利用所需资金的筹措渠道，包括：（一）市、县（区）财政预算安排的资金；（二）单位和个人的捐赠；
列举前两项归类核对
-/
def check_05671ee0ffd9_48 : Rule :=
  ⟨"市、县（区）人民政府应当拓宽合理利用所需资金的筹措渠道，包括", .member, "市、县（区）财政预算安排的资金", "单位和个人的捐赠"⟩
theorem rule_05671ee0ffd9_48 (e : Evidence) (i : Position) :
    review check_05671ee0ffd9_48 e i = .listed ↔
    e.applies check_05671ee0ffd9_48 i (words check_05671ee0ffd9_48 i) = .yes ∧
    e.fact check_05671ee0ffd9_48 i (words check_05671ee0ffd9_48 i) = .yes :=
  positive_iff check_05671ee0ffd9_48 e i
example : tests check_05671ee0ffd9_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第二十七条（节选）　业主共有部分收益包括以下方面：（一）依法利用共有的停车场、公共场地、绿地、道路等共有部分经营所得的收益；（二）利用共有的游泳池、篮球场等共用设施经营所得的收益；
列举前两项归类核对
-/
def check_a28ed77b1bf1_27 : Rule :=
  ⟨"业主共有部分收益包括以下方面", .member, "依法利用共有的停车场、公共场地、绿地、道路等共有部分经营所得的收益", "利用共有的游泳池、篮球场等共用设施经营所得的收益"⟩
theorem rule_a28ed77b1bf1_27 (e : Evidence) (i : Position) :
    review check_a28ed77b1bf1_27 e i = .listed ↔
    e.applies check_a28ed77b1bf1_27 i (words check_a28ed77b1bf1_27 i) = .yes ∧
    e.fact check_a28ed77b1bf1_27 i (words check_a28ed77b1bf1_27 i) = .yes :=
  positive_iff check_a28ed77b1bf1_27 e i
example : tests check_a28ed77b1bf1_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第十三条（节选）　下列组织和单位应当各自履行相应义务：（一）村（居）民委员会、业主委员会在本区域内发现违法建设的，应当予以劝阻并及时报告查处机关；（二）物业服务企业应当在其物业管理区域内巡查，发现违法建设的，及时制止并向查处机关报告，协助查处工作；
列举前两项分别核对
-/
def check_c33ddbb2cd12_13 : Rule :=
  ⟨"下列组织和单位应当各自履行相应义务", .must, "村（居）民委员会、业主委员会在本区域内发现违法建设的，应当予以劝阻并及时报告查处机关", "物业服务企业应当在其物业管理区域内巡查，发现违法建设的，及时制止并向查处机关报告，协助查处工作"⟩
theorem rule_c33ddbb2cd12_13 (e : Evidence) (i : Position) :
    review check_c33ddbb2cd12_13 e i = .fulfilled ↔
    e.applies check_c33ddbb2cd12_13 i (words check_c33ddbb2cd12_13 i) = .yes ∧
    e.fact check_c33ddbb2cd12_13 i (words check_c33ddbb2cd12_13 i) = .yes :=
  positive_iff check_c33ddbb2cd12_13 e i
example : tests check_c33ddbb2cd12_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
