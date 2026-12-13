import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第十一条（节选）　个人养犬应当凭下列材料申请办理养犬登记，并填写依法文明养犬承诺书：（一）个人身份证明；（二）不动产权属证明或者房屋租赁合同；
按引导语核对前两项的归属
-/
def check_c37eababe586_11 : Rule :=
  ⟨"个人养犬应当凭下列材料申请办理养犬登记，并填写依法文明养犬承诺书", .member, "个人身份证明", "不动产权属证明或者房屋租赁合同"⟩
theorem rule_c37eababe586_11 (e : Evidence) (i : Position) :
    review check_c37eababe586_11 e i = .listed ↔
    e.applies check_c37eababe586_11 i (words check_c37eababe586_11 i) = .yes ∧
    e.fact check_c37eababe586_11 i (words check_c37eababe586_11 i) = .yes :=
  positive_iff check_c37eababe586_11 e i
example : tests check_c37eababe586_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第十三条（节选）　单位应当凭下列材料申请办理养犬登记，并填写依法文明养犬承诺书：（一）单位登记证明和单位负责人身份证明；（二）养犬用途说明；
按引导语核对前两项的归属
-/
def check_c37eababe586_13 : Rule :=
  ⟨"单位应当凭下列材料申请办理养犬登记，并填写依法文明养犬承诺书", .member, "单位登记证明和单位负责人身份证明", "养犬用途说明"⟩
theorem rule_c37eababe586_13 (e : Evidence) (i : Position) :
    review check_c37eababe586_13 e i = .listed ↔
    e.applies check_c37eababe586_13 i (words check_c37eababe586_13 i) = .yes ∧
    e.fact check_c37eababe586_13 i (words check_c37eababe586_13 i) = .yes :=
  positive_iff check_c37eababe586_13 e i
example : tests check_c37eababe586_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第十七条（节选）　养老机构按照服务协议为老年人提供下列服务：（一）根据需要为老年人提供生活照料、康复护理、精神慰藉、文化娱乐等服务；（二）提供符合老年人居住条件的住房，并配备适合老年人安全保护要求的养老服务设施和用具；
按引导语核对前两项的归属
-/
def check_33cafc872240_17 : Rule :=
  ⟨"养老机构按照服务协议为老年人提供下列服务", .member, "根据需要为老年人提供生活照料、康复护理、精神慰藉、文化娱乐等服务", "提供符合老年人居住条件的住房，并配备适合老年人安全保护要求的养老服务设施和用具"⟩
theorem rule_33cafc872240_17 (e : Evidence) (i : Position) :
    review check_33cafc872240_17 e i = .listed ↔
    e.applies check_33cafc872240_17 i (words check_33cafc872240_17 i) = .yes ∧
    e.fact check_33cafc872240_17 i (words check_33cafc872240_17 i) = .yes :=
  positive_iff check_33cafc872240_17 e i
example : tests check_33cafc872240_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第十四条（节选）　任何单位和个人不得实施下列影响垃圾治理的行为：（一）随意倾倒、抛撒、堆放或者焚烧生活垃圾；（二）将生活垃圾、建筑垃圾、农业固体废物、医疗废物、工业固体废物、危险废物等向指定场所以外的农村转移、填埋或者跨行政区域转移、填埋；
按引导语核对前两项禁止事项
-/
def check_863980df5f08_14 : Rule :=
  ⟨"任何单位和个人不得实施下列影响垃圾治理的行为", .ban, "随意倾倒、抛撒、堆放或者焚烧生活垃圾", "将生活垃圾、建筑垃圾、农业固体废物、医疗废物、工业固体废物、危险废物等向指定场所以外的农村转移、填埋或者跨行政区域转移、填埋"⟩
theorem rule_863980df5f08_14 (e : Evidence) (i : Position) :
    review check_863980df5f08_14 e i = .prohibited ↔
    e.applies check_863980df5f08_14 i (words check_863980df5f08_14 i) = .yes ∧
    e.fact check_863980df5f08_14 i (words check_863980df5f08_14 i) = .yes :=
  positive_iff check_863980df5f08_14 e i
example : tests check_863980df5f08_14 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第二十四条（节选）　任何单位和个人应当维护城市环境卫生，禁止下列行为：（一）随地吐痰、便溺；（二）乱丢瓜果皮核、纸屑、烟头、口香糖、饮料罐、塑料袋、食品包装袋等废弃物;
按引导语核对前两项的归属
-/
def check_7b42560fa6aa_24 : Rule :=
  ⟨"任何单位和个人应当维护城市环境卫生，禁止下列行为", .member, "随地吐痰、便溺", "乱丢瓜果皮核、纸屑、烟头、口香糖、饮料罐、塑料袋、食品包装袋等废弃物"⟩
theorem rule_7b42560fa6aa_24 (e : Evidence) (i : Position) :
    review check_7b42560fa6aa_24 e i = .listed ↔
    e.applies check_7b42560fa6aa_24 i (words check_7b42560fa6aa_24 i) = .yes ∧
    e.fact check_7b42560fa6aa_24 i (words check_7b42560fa6aa_24 i) = .yes :=
  positive_iff check_7b42560fa6aa_24 e i
example : tests check_7b42560fa6aa_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第十四条（节选）　鼓励和倡导下列文明行为：（一）参加志愿服务活动，加入依法设立的志愿服务组织；（二）见义勇为；
按引导语核对前两项的归属
-/
def check_f0b9aacd1562_14 : Rule :=
  ⟨"鼓励和倡导下列文明行为", .member, "参加志愿服务活动，加入依法设立的志愿服务组织", "见义勇为"⟩
theorem rule_f0b9aacd1562_14 (e : Evidence) (i : Position) :
    review check_f0b9aacd1562_14 e i = .listed ↔
    e.applies check_f0b9aacd1562_14 i (words check_f0b9aacd1562_14 i) = .yes ∧
    e.fact check_f0b9aacd1562_14 i (words check_f0b9aacd1562_14 i) = .yes :=
  positive_iff check_f0b9aacd1562_14 e i
example : tests check_f0b9aacd1562_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
