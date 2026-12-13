import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第十四条（节选）　个人在重点管理区内饲养犬只，每一户籍且每一固定居住场所限养一只，并符合下列条件：（一）具有完全民事行为能力；（二）独户居住；
按共同前提逐项核对前两项归属
-/
def check_7b35da58f37a_14 : Rule :=
  ⟨"个人在重点管理区内饲养犬只，每一户籍且每一固定居住场所限养一只，并符合下列条件", .member, "具有完全民事行为能力", "独户居住"⟩
theorem rule_7b35da58f37a_14 (e : Evidence) (i : Position) :
    review check_7b35da58f37a_14 e i = .listed ↔
    e.applies check_7b35da58f37a_14 i (words check_7b35da58f37a_14 i) = .yes ∧
    e.fact check_7b35da58f37a_14 i (words check_7b35da58f37a_14 i) = .yes :=
  positive_iff check_7b35da58f37a_14 e i
example : tests check_7b35da58f37a_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第十七条（节选）　出租汽车经营者应当承担下列义务：（一）加强经营管理，制定并落实安全生产管理、服务质量保证等规章制度；（二）加强对驾驶员进行政策法规、职业道德、职业技能、交通安全、治安防范等培训教育；
按共同前提逐项核对前两项归属
-/
def check_3235b669d0ec_17 : Rule :=
  ⟨"出租汽车经营者应当承担下列义务", .member, "加强经营管理，制定并落实安全生产管理、服务质量保证等规章制度", "加强对驾驶员进行政策法规、职业道德、职业技能、交通安全、治安防范等培训教育"⟩
theorem rule_3235b669d0ec_17 (e : Evidence) (i : Position) :
    review check_3235b669d0ec_17 e i = .listed ↔
    e.applies check_3235b669d0ec_17 i (words check_3235b669d0ec_17 i) = .yes ∧
    e.fact check_3235b669d0ec_17 i (words check_3235b669d0ec_17 i) = .yes :=
  positive_iff check_3235b669d0ec_17 e i
example : tests check_3235b669d0ec_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第三十一条（节选）　禁止下列危及排水和再生水利用设施安全的活动：（一）损毁、盗窃、穿凿、堵塞排水和再生水利用设施；（二）向排水和再生水利用设施排放、倾倒剧毒、易燃易爆、腐蚀性废液废渣和垃圾、渣土、施工泥浆、油烟等废弃物；
按共同前提逐项核对前两项归属
-/
def check_6ce645655e0c_31 : Rule :=
  ⟨"禁止下列危及排水和再生水利用设施安全的活动", .member, "损毁、盗窃、穿凿、堵塞排水和再生水利用设施", "向排水和再生水利用设施排放、倾倒剧毒、易燃易爆、腐蚀性废液废渣和垃圾、渣土、施工泥浆、油烟等废弃物"⟩
theorem rule_6ce645655e0c_31 (e : Evidence) (i : Position) :
    review check_6ce645655e0c_31 e i = .listed ↔
    e.applies check_6ce645655e0c_31 i (words check_6ce645655e0c_31 i) = .yes ∧
    e.fact check_6ce645655e0c_31 i (words check_6ce645655e0c_31 i) = .yes :=
  positive_iff check_6ce645655e0c_31 e i
example : tests check_6ce645655e0c_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第八条（节选）　本条例所称慈城古县城保护主要是指：（一）保护古县城的传统格局、历史风貌和空间尺度；（二）保护古县城文物古迹和具有传统特色的历史街区、传统建筑、道路、河流、古树名木等；
按共同前提逐项核对前两项归属
-/
def check_8d7238f19493_8 : Rule :=
  ⟨"本条例所称慈城古县城保护主要是指", .member, "保护古县城的传统格局、历史风貌和空间尺度", "保护古县城文物古迹和具有传统特色的历史街区、传统建筑、道路、河流、古树名木等"⟩
theorem rule_8d7238f19493_8 (e : Evidence) (i : Position) :
    review check_8d7238f19493_8 e i = .listed ↔
    e.applies check_8d7238f19493_8 i (words check_8d7238f19493_8 i) = .yes ∧
    e.fact check_8d7238f19493_8 i (words check_8d7238f19493_8 i) = .yes :=
  positive_iff check_8d7238f19493_8 e i
example : tests check_8d7238f19493_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第五十二条（节选）　本条例第三十一条第一款所指的最低可捕标准为：（一）鱼类：黑鲷250克，棱鲻100克，鲻鱼200克，梭鱼200克，斑鱼祭50克，河豚150克，马鲛300克，鲳鱼150克，鱼免鱼250克，石斑鱼250克，大黄鱼250克，舌鳎100克；（二）虾类：对虾类体长9厘米，脊尾白虾体长2.5厘米；
按共同前提逐项核对前两项归属
-/
def check_28c97f0a803d_52 : Rule :=
  ⟨"本条例第三十一条第一款所指的最低可捕标准为", .member, "鱼类：黑鲷250克，棱鲻100克，鲻鱼200克，梭鱼200克，斑鱼祭50克，河豚150克，马鲛300克，鲳鱼150克，鱼免鱼250克，石斑鱼250克，大黄鱼250克，舌鳎100克", "虾类：对虾类体长9厘米，脊尾白虾体长2.5厘米"⟩
theorem rule_28c97f0a803d_52 (e : Evidence) (i : Position) :
    review check_28c97f0a803d_52 e i = .listed ↔
    e.applies check_28c97f0a803d_52 i (words check_28c97f0a803d_52 i) = .yes ∧
    e.fact check_28c97f0a803d_52 i (words check_28c97f0a803d_52 i) = .yes :=
  positive_iff check_28c97f0a803d_52 e i
example : tests check_28c97f0a803d_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
