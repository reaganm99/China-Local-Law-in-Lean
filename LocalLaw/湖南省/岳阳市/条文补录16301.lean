import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第十三条（节选）　符合下列条件之一且未被确定为不可移动文物的建筑物、构筑物，市人民政府可以确定为历史建筑进行保护：（一）反映岳阳历史文化和民俗传统，具有特定时代特征和地域特色的；（二）建筑风格、结构、材料和工程技术反映地域文化、艺术特色或者具有科学研究价值的；
按引导语核对前两项的归属
-/
def check_6327cbbf263b_13 : Rule :=
  ⟨"符合下列条件之一且未被确定为不可移动文物的建筑物、构筑物，市人民政府可以确定为历史建筑进行保护", .member, "反映岳阳历史文化和民俗传统，具有特定时代特征和地域特色的", "建筑风格、结构、材料和工程技术反映地域文化、艺术特色或者具有科学研究价值的"⟩
theorem rule_6327cbbf263b_13 (e : Evidence) (i : Position) :
    review check_6327cbbf263b_13 e i = .listed ↔
    e.applies check_6327cbbf263b_13 i (words check_6327cbbf263b_13 i) = .yes ∧
    e.fact check_6327cbbf263b_13 i (words check_6327cbbf263b_13 i) = .yes :=
  positive_iff check_6327cbbf263b_13 e i
example : tests check_6327cbbf263b_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第十六条（节选）　在历史文化名城保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_6327cbbf263b_16 : Rule :=
  ⟨"在历史文化名城保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_6327cbbf263b_16 (e : Evidence) (i : Position) :
    review check_6327cbbf263b_16 e i = .prohibited ↔
    e.applies check_6327cbbf263b_16 i (words check_6327cbbf263b_16 i) = .yes ∧
    e.fact check_6327cbbf263b_16 i (words check_6327cbbf263b_16 i) = .yes :=
  positive_iff check_6327cbbf263b_16 e i
example : tests check_6327cbbf263b_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第十八条（节选）　保护区范围内禁止下列行为，但法律、法规另有规定的除外：（一）从事砍伐、放牧、采药、开垦、烧荒、开矿、采石、挖沙等破坏保护区生态环境活动的；（二）向保护区水体和洲滩违法排放污染物、倾倒废弃物的；
按引导语核对前两项的归属
-/
def check_6c24c17b7428_18 : Rule :=
  ⟨"保护区范围内禁止下列行为，但法律、法规另有规定的除外", .member, "从事砍伐、放牧、采药、开垦、烧荒、开矿、采石、挖沙等破坏保护区生态环境活动的", "向保护区水体和洲滩违法排放污染物、倾倒废弃物的"⟩
theorem rule_6c24c17b7428_18 (e : Evidence) (i : Position) :
    review check_6c24c17b7428_18 e i = .listed ↔
    e.applies check_6c24c17b7428_18 i (words check_6c24c17b7428_18 i) = .yes ∧
    e.fact check_6c24c17b7428_18 i (words check_6c24c17b7428_18 i) = .yes :=
  positive_iff check_6c24c17b7428_18 e i
example : tests check_6c24c17b7428_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第八条（节选）　鼓励下列文明行为：（一）积极参与志愿服务活动；（二）积极参与慈善救助活动；
按引导语核对前两项的归属
-/
def check_b11a3c6d4e53_8 : Rule :=
  ⟨"鼓励下列文明行为", .member, "积极参与志愿服务活动", "积极参与慈善救助活动"⟩
theorem rule_b11a3c6d4e53_8 (e : Evidence) (i : Position) :
    review check_b11a3c6d4e53_8 e i = .listed ↔
    e.applies check_b11a3c6d4e53_8 i (words check_b11a3c6d4e53_8 i) = .yes ∧
    e.fact check_b11a3c6d4e53_8 i (words check_b11a3c6d4e53_8 i) = .yes :=
  positive_iff check_b11a3c6d4e53_8 e i
example : tests check_b11a3c6d4e53_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第十二条（节选）　维护公共卫生，遵守下列文明行为规范：（一）不随地吐痰、便溺，不乱扔果皮纸屑、烟头等废弃物，不乱倒垃圾、粪便和污水；（二）不在建（构）筑物、设备设施及树木上乱贴乱画，乱悬挂物品；
按引导语核对前两项的归属
-/
def check_b11a3c6d4e53_12 : Rule :=
  ⟨"维护公共卫生，遵守下列文明行为规范", .member, "不随地吐痰、便溺，不乱扔果皮纸屑、烟头等废弃物，不乱倒垃圾、粪便和污水", "不在建（构）筑物、设备设施及树木上乱贴乱画，乱悬挂物品"⟩
theorem rule_b11a3c6d4e53_12 (e : Evidence) (i : Position) :
    review check_b11a3c6d4e53_12 e i = .listed ↔
    e.applies check_b11a3c6d4e53_12 i (words check_b11a3c6d4e53_12 i) = .yes ∧
    e.fact check_b11a3c6d4e53_12 i (words check_b11a3c6d4e53_12 i) = .yes :=
  positive_iff check_b11a3c6d4e53_12 e i
example : tests check_b11a3c6d4e53_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第十三条（节选）　维护交通安全秩序，遵守下列文明行为规范：（一）按照道路标志、标线、交通信号灯指示通行；（二）在出入口和拥堵缓行路段互相礼让、有序通行；
按引导语核对前两项的归属
-/
def check_b11a3c6d4e53_13 : Rule :=
  ⟨"维护交通安全秩序，遵守下列文明行为规范", .member, "按照道路标志、标线、交通信号灯指示通行", "在出入口和拥堵缓行路段互相礼让、有序通行"⟩
theorem rule_b11a3c6d4e53_13 (e : Evidence) (i : Position) :
    review check_b11a3c6d4e53_13 e i = .listed ↔
    e.applies check_b11a3c6d4e53_13 i (words check_b11a3c6d4e53_13 i) = .yes ∧
    e.fact check_b11a3c6d4e53_13 i (words check_b11a3c6d4e53_13 i) = .yes :=
  positive_iff check_b11a3c6d4e53_13 e i
example : tests check_b11a3c6d4e53_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
