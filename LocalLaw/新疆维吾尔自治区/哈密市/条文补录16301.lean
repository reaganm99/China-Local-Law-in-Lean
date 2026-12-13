import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第三十条（节选）　除盲人携带导盲犬或者肢体重残人携带扶助犬外，禁止携带犬只进入下列单位和场所：（一）机关、团体、企事业单位的办公场所、集体宿舍，学校教学区、学生宿舍，幼儿园及其他少年儿童活动场所；（二）除动物诊疗机构外的医院诊疗区、诊所等医疗场所；
按引导语核对前两项的归属
-/
def check_057c25c95265_30 : Rule :=
  ⟨"除盲人携带导盲犬或者肢体重残人携带扶助犬外，禁止携带犬只进入下列单位和场所", .member, "机关、团体、企事业单位的办公场所、集体宿舍，学校教学区、学生宿舍，幼儿园及其他少年儿童活动场所", "除动物诊疗机构外的医院诊疗区、诊所等医疗场所"⟩
theorem rule_057c25c95265_30 (e : Evidence) (i : Position) :
    review check_057c25c95265_30 e i = .listed ↔
    e.applies check_057c25c95265_30 i (words check_057c25c95265_30 i) = .yes ∧
    e.fact check_057c25c95265_30 i (words check_057c25c95265_30 i) = .yes :=
  positive_iff check_057c25c95265_30 e i
example : tests check_057c25c95265_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第四十二条（节选）　本条例中下列用语的含义是：（一）供热单位是指从事城市供热生产经营的单位，包括拥有热源并直接向热用户供热的单位和外购热源向热用户转供热力的单位。（二）热用户是指有偿使用供热单位提供生产和生活用热以及相关服务的单位和个人。
按引导语核对前两项的归属
-/
def check_6b3f4aedbbce_42 : Rule :=
  ⟨"本条例中下列用语的含义是", .member, "供热单位是指从事城市供热生产经营的单位，包括拥有热源并直接向热用户供热的单位和外购热源向热用户转供热力的单位", "热用户是指有偿使用供热单位提供生产和生活用热以及相关服务的单位和个人"⟩
theorem rule_6b3f4aedbbce_42 (e : Evidence) (i : Position) :
    review check_6b3f4aedbbce_42 e i = .listed ↔
    e.applies check_6b3f4aedbbce_42 i (words check_6b3f4aedbbce_42 i) = .yes ∧
    e.fact check_6b3f4aedbbce_42 i (words check_6b3f4aedbbce_42 i) = .yes :=
  positive_iff check_6b3f4aedbbce_42 e i
example : tests check_6b3f4aedbbce_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
