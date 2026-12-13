import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第九条（节选）　下列公共建筑未配建停车场或者配建的停车场未达到设置标准和设计规范，客观环境条件允许的，应当按照规定补建或者改建：（一）火车站、道路客运站、客运码头、机场以及公共交通与自用车辆换乘的枢纽站；（二）体育场（馆）、影（剧）院、图书馆、医院、学校、会展场所、旅游景点、贸易市场、商务办公楼等。
按引导语核对前两项的归属
-/
def check_b1f0c753829c_9 : Rule :=
  ⟨"下列公共建筑未配建停车场或者配建的停车场未达到设置标准和设计规范，客观环境条件允许的，应当按照规定补建或者改建", .member, "火车站、道路客运站、客运码头、机场以及公共交通与自用车辆换乘的枢纽站", "体育场（馆）、影（剧）院、图书馆、医院、学校、会展场所、旅游景点、贸易市场、商务办公楼等"⟩
theorem rule_b1f0c753829c_9 (e : Evidence) (i : Position) :
    review check_b1f0c753829c_9 e i = .listed ↔
    e.applies check_b1f0c753829c_9 i (words check_b1f0c753829c_9 i) = .yes ∧
    e.fact check_b1f0c753829c_9 i (words check_b1f0c753829c_9 i) = .yes :=
  positive_iff check_b1f0c753829c_9 e i
example : tests check_b1f0c753829c_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第三十七条（节选）　在城市蓝线范围内，禁止从事下列行为：（一）建设建筑物、构筑物，但是建设水工程和环境保护设施除外；（二）开垦、填埋湿地；
按引导语核对前两项禁止事项
-/
def check_aa6d0d64f364_37 : Rule :=
  ⟨"在城市蓝线范围内，禁止从事下列行为", .ban, "建设建筑物、构筑物，但是建设水工程和环境保护设施除外", "开垦、填埋湿地"⟩
theorem rule_aa6d0d64f364_37 (e : Evidence) (i : Position) :
    review check_aa6d0d64f364_37 e i = .prohibited ↔
    e.applies check_aa6d0d64f364_37 i (words check_aa6d0d64f364_37 i) = .yes ∧
    e.fact check_aa6d0d64f364_37 i (words check_aa6d0d64f364_37 i) = .yes :=
  positive_iff check_aa6d0d64f364_37 e i
example : tests check_aa6d0d64f364_37 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第六十二条（节选）　政府有关部门及其工作人员有下列行为之一的，由市、区（县级市）人民政府或者有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法办理养老机构设立登记、备案等有关手续的；（二）未依法履行监督检查职责，造成不良后果的；
按引导语核对前两项的归属
-/
def check_f9d788f9021c_62 : Rule :=
  ⟨"政府有关部门及其工作人员有下列行为之一的，由市、区（县级市）人民政府或者有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未依法办理养老机构设立登记、备案等有关手续的", "未依法履行监督检查职责，造成不良后果的"⟩
theorem rule_f9d788f9021c_62 (e : Evidence) (i : Position) :
    review check_f9d788f9021c_62 e i = .listed ↔
    e.applies check_f9d788f9021c_62 i (words check_f9d788f9021c_62 i) = .yes ∧
    e.fact check_f9d788f9021c_62 i (words check_f9d788f9021c_62 i) = .yes :=
  positive_iff check_f9d788f9021c_62 e i
example : tests check_f9d788f9021c_62 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第十一条（节选）　符合下列条件之一的山体，应当纳入保护名录：（一）反映城乡自然山水格局主要特征的；（二）承载地域历史文化记忆的;
按引导语核对前两项的归属
-/
def check_59c3e7be575d_11 : Rule :=
  ⟨"符合下列条件之一的山体，应当纳入保护名录", .member, "反映城乡自然山水格局主要特征的", "承载地域历史文化记忆的"⟩
theorem rule_59c3e7be575d_11 (e : Evidence) (i : Position) :
    review check_59c3e7be575d_11 e i = .listed ↔
    e.applies check_59c3e7be575d_11 i (words check_59c3e7be575d_11 i) = .yes ∧
    e.fact check_59c3e7be575d_11 i (words check_59c3e7be575d_11 i) = .yes :=
  positive_iff check_59c3e7be575d_11 e i
example : tests check_59c3e7be575d_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第六十条（节选）　本条例中下列用语的含义是：（一）船舶，指各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他移动式装置。（二）海上设施，指水上水下各种固定或者浮动建筑、装置和固定平台，但是不包括码头、防波堤等港口设施。
按引导语核对前两项的归属
-/
def check_8fc48d1f0467_60 : Rule :=
  ⟨"本条例中下列用语的含义是", .member, "船舶，指各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他移动式装置", "海上设施，指水上水下各种固定或者浮动建筑、装置和固定平台，但是不包括码头、防波堤等港口设施"⟩
theorem rule_8fc48d1f0467_60 (e : Evidence) (i : Position) :
    review check_8fc48d1f0467_60 e i = .listed ↔
    e.applies check_8fc48d1f0467_60 i (words check_8fc48d1f0467_60 i) = .yes ∧
    e.fact check_8fc48d1f0467_60 i (words check_8fc48d1f0467_60 i) = .yes :=
  positive_iff check_8fc48d1f0467_60 e i
example : tests check_8fc48d1f0467_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第二十二条（节选）　当实时海况达到下列条件之一的，禁止临时登乘人员登乘海洋牧场平台；已登临海洋牧场平台的，应当在确保安全的前提下撤离：（一）风力达到蒲氏风级五级以上的；（二）能见度低于一千米的；
按引导语核对前两项的归属
-/
def check_d5cae19aab85_22 : Rule :=
  ⟨"当实时海况达到下列条件之一的，禁止临时登乘人员登乘海洋牧场平台；已登临海洋牧场平台的，应当在确保安全的前提下撤离", .member, "风力达到蒲氏风级五级以上的", "能见度低于一千米的"⟩
theorem rule_d5cae19aab85_22 (e : Evidence) (i : Position) :
    review check_d5cae19aab85_22 e i = .listed ↔
    e.applies check_d5cae19aab85_22 i (words check_d5cae19aab85_22 i) = .yes ∧
    e.fact check_d5cae19aab85_22 i (words check_d5cae19aab85_22 i) = .yes :=
  positive_iff check_d5cae19aab85_22 e i
example : tests check_d5cae19aab85_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第十四条（节选）　禁止在饮用水水源准保护区内从事下列活动：（一）新建、扩建对水体污染严重的建设项目，或者改建增加排污量的建设项目；（二）影响饮用水水源地水质的矿产勘查、开采活动；
按引导语核对前两项的归属
-/
def check_ccbaa8488601_14 : Rule :=
  ⟨"禁止在饮用水水源准保护区内从事下列活动", .member, "新建、扩建对水体污染严重的建设项目，或者改建增加排污量的建设项目", "影响饮用水水源地水质的矿产勘查、开采活动"⟩
theorem rule_ccbaa8488601_14 (e : Evidence) (i : Position) :
    review check_ccbaa8488601_14 e i = .listed ↔
    e.applies check_ccbaa8488601_14 i (words check_ccbaa8488601_14 i) = .yes ∧
    e.fact check_ccbaa8488601_14 i (words check_ccbaa8488601_14 i) = .yes :=
  positive_iff check_ccbaa8488601_14 e i
example : tests check_ccbaa8488601_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第十六条（节选）　禁止在饮用水水源一级保护区内从事下列活动：（一）新建、改建、扩建与供水设施和保护水源无关的项目和设施；（二）设置与供水需要无关的码头；
按引导语核对前两项的归属
-/
def check_ccbaa8488601_16 : Rule :=
  ⟨"禁止在饮用水水源一级保护区内从事下列活动", .member, "新建、改建、扩建与供水设施和保护水源无关的项目和设施", "设置与供水需要无关的码头"⟩
theorem rule_ccbaa8488601_16 (e : Evidence) (i : Position) :
    review check_ccbaa8488601_16 e i = .listed ↔
    e.applies check_ccbaa8488601_16 i (words check_ccbaa8488601_16 i) = .yes ∧
    e.fact check_ccbaa8488601_16 i (words check_ccbaa8488601_16 i) = .yes :=
  positive_iff check_ccbaa8488601_16 e i
example : tests check_ccbaa8488601_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
