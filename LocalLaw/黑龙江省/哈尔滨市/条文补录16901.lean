import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第二十三条（节选）　单位饲养护卫犬只，应当持下列材料到所在地公安机关办理养犬登记：（一）单位主体资格证明，法定代表人或者负责人的身份证明；（二）养犬登记申请；
按共同前提逐项核对前两项归属
-/
def check_fe3a14d16910_23 : Rule :=
  ⟨"单位饲养护卫犬只，应当持下列材料到所在地公安机关办理养犬登记", .member, "单位主体资格证明，法定代表人或者负责人的身份证明", "养犬登记申请"⟩
theorem rule_fe3a14d16910_23 (e : Evidence) (i : Position) :
    review check_fe3a14d16910_23 e i = .listed ↔
    e.applies check_fe3a14d16910_23 i (words check_fe3a14d16910_23 i) = .yes ∧
    e.fact check_fe3a14d16910_23 i (words check_fe3a14d16910_23 i) = .yes :=
  positive_iff check_fe3a14d16910_23 e i
example : tests check_fe3a14d16910_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第三十七条（节选）　下列犬只必须拴养或者圈养：（一）单位饲养的犬只；（二）需要隔离的病犬；
按共同前提逐项核对前两项归属
-/
def check_fe3a14d16910_37 : Rule :=
  ⟨"下列犬只必须拴养或者圈养", .member, "单位饲养的犬只", "需要隔离的病犬"⟩
theorem rule_fe3a14d16910_37 (e : Evidence) (i : Position) :
    review check_fe3a14d16910_37 e i = .listed ↔
    e.applies check_fe3a14d16910_37 i (words check_fe3a14d16910_37 i) = .yes ∧
    e.fact check_fe3a14d16910_37 i (words check_fe3a14d16910_37 i) = .yes :=
  positive_iff check_fe3a14d16910_37 e i
example : tests check_fe3a14d16910_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第四十四条（节选）　养犬人应当妥善处理下列犬只；无法自行处置的，应当将犬只送交留检机构：（一）放弃饲养的；（二）超过限养数量的;
按共同前提逐项核对前两项归属
-/
def check_fe3a14d16910_44 : Rule :=
  ⟨"养犬人应当妥善处理下列犬只；无法自行处置的，应当将犬只送交留检机构", .member, "放弃饲养的", "超过限养数量的"⟩
theorem rule_fe3a14d16910_44 (e : Evidence) (i : Position) :
    review check_fe3a14d16910_44 e i = .listed ↔
    e.applies check_fe3a14d16910_44 i (words check_fe3a14d16910_44 i) = .yes ∧
    e.fact check_fe3a14d16910_44 i (words check_fe3a14d16910_44 i) = .yes :=
  positive_iff check_fe3a14d16910_44 e i
example : tests check_fe3a14d16910_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第五十七条（节选）　养犬人违反本条例规定有下列行为之一的，由公安机关责令改正，对个人处以二百元罚款，对单位处以一千元罚款；情节严重的，可以并处没收犬只、吊销养犬登记证书：（一）利用敞开式阳台饲养犬只或者在公共楼道等建筑物的共有区域搭设犬舍、放置犬笼和其他养犬器具的；（二）未按规定用犬绳牵领犬只的；
按共同前提逐项核对前两项归属
-/
def check_fe3a14d16910_57 : Rule :=
  ⟨"养犬人违反本条例规定有下列行为之一的，由公安机关责令改正，对个人处以二百元罚款，对单位处以一千元罚款；情节严重的，可以并处没收犬只、吊销养犬登记证书", .member, "利用敞开式阳台饲养犬只或者在公共楼道等建筑物的共有区域搭设犬舍、放置犬笼和其他养犬器具的", "未按规定用犬绳牵领犬只的"⟩
theorem rule_fe3a14d16910_57 (e : Evidence) (i : Position) :
    review check_fe3a14d16910_57 e i = .listed ↔
    e.applies check_fe3a14d16910_57 i (words check_fe3a14d16910_57 i) = .yes ∧
    e.fact check_fe3a14d16910_57 i (words check_fe3a14d16910_57 i) = .yes :=
  positive_iff check_fe3a14d16910_57 e i
example : tests check_fe3a14d16910_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第四十条（节选）　禁止下列影响城市轨道交通运营安全的行为：（一）拦截列车、阻断列车运行；（二）擅自操作有警示标志的按钮、开关装置，非紧急状态下动用应急或者安全装置；
按共同前提逐项核对前两项归属
-/
def check_8bb90a4ad258_40 : Rule :=
  ⟨"禁止下列影响城市轨道交通运营安全的行为", .member, "拦截列车、阻断列车运行", "擅自操作有警示标志的按钮、开关装置，非紧急状态下动用应急或者安全装置"⟩
theorem rule_8bb90a4ad258_40 (e : Evidence) (i : Position) :
    review check_8bb90a4ad258_40 e i = .listed ↔
    e.applies check_8bb90a4ad258_40 i (words check_8bb90a4ad258_40 i) = .yes ∧
    e.fact check_8bb90a4ad258_40 i (words check_8bb90a4ad258_40 i) = .yes :=
  positive_iff check_8bb90a4ad258_40 e i
example : tests check_8bb90a4ad258_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
