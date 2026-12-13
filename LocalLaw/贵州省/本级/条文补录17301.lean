import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第三条（节选）　本条例所称人工影响天气，是指通过科技手段对局部大气的物理、化学过程进行人工影响，开展防雹、增雨、消（减）雨、消雾、防霜以及改善空气质量等活动。
地方用语在完整释义下的个案归类
-/
def check_ee558237ce8d_3 : Rule :=
  ⟨"人工影响天气", "通过科技手段对局部大气的物理、化学过程进行人工影响，开展防雹、增雨、消（减）雨、消雾、防霜以及改善空气质量等活动"⟩
theorem rule_ee558237ce8d_3 (e : Review) :
    assess check_ee558237ce8d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ee558237ce8d_3.term = .yes ∧
      ((e.description check_ee558237ce8d_3.meaning = .yes ∧ e.usage check_ee558237ce8d_3.term = .no) ∨
       (e.description check_ee558237ce8d_3.meaning = .no ∧ e.usage check_ee558237ce8d_3.term = .yes)) :=
  conflict_iff check_ee558237ce8d_3 e
example : tests check_ee558237ce8d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第三条（节选）　本条例所称保健用品，是指直接或者间接作用于人体皮肤表面，不以预防和治疗疾病为目的，具有日常保健、促进康复功能的贴剂、膏剂、擦剂、喷剂等产品。
地方用语在完整释义下的个案归类
-/
def check_a61d605622df_3 : Rule :=
  ⟨"保健用品", "直接或者间接作用于人体皮肤表面，不以预防和治疗疾病为目的，具有日常保健、促进康复功能的贴剂、膏剂、擦剂、喷剂等产品"⟩
theorem rule_a61d605622df_3 (e : Review) :
    assess check_a61d605622df_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a61d605622df_3.term = .yes ∧
      ((e.description check_a61d605622df_3.meaning = .yes ∧ e.usage check_a61d605622df_3.term = .no) ∨
       (e.description check_a61d605622df_3.meaning = .no ∧ e.usage check_a61d605622df_3.term = .yes)) :=
  conflict_iff check_a61d605622df_3 e
example : tests check_a61d605622df_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第三条（节选）　本条例所称公安机关警务辅助人员（以下简称辅警），是指根据社会治安形势和公安工作实际需要，面向社会公开招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员，分为勤务辅警和文职辅警。
地方用语在完整释义下的个案归类
-/
def check_0eed7c43ff5b_3 : Rule :=
  ⟨"公安机关警务辅助人员（以下简称辅警）", "根据社会治安形势和公安工作实际需要，面向社会公开招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员，分为勤务辅警和文职辅警"⟩
theorem rule_0eed7c43ff5b_3 (e : Review) :
    assess check_0eed7c43ff5b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0eed7c43ff5b_3.term = .yes ∧
      ((e.description check_0eed7c43ff5b_3.meaning = .yes ∧ e.usage check_0eed7c43ff5b_3.term = .no) ∨
       (e.description check_0eed7c43ff5b_3.meaning = .no ∧ e.usage check_0eed7c43ff5b_3.term = .yes)) :=
  conflict_iff check_0eed7c43ff5b_3 e
example : tests check_0eed7c43ff5b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第三条（节选）　本条例所称农产品质量安全，是指农产品质量达到农产品质量安全标准，符合保障人的健康、安全的要求。
地方用语在完整释义下的个案归类
-/
def check_3e277fbdb6ae_3 : Rule :=
  ⟨"农产品质量安全", "农产品质量达到农产品质量安全标准，符合保障人的健康、安全的要求"⟩
theorem rule_3e277fbdb6ae_3 (e : Review) :
    assess check_3e277fbdb6ae_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3e277fbdb6ae_3.term = .yes ∧
      ((e.description check_3e277fbdb6ae_3.meaning = .yes ∧ e.usage check_3e277fbdb6ae_3.term = .no) ∨
       (e.description check_3e277fbdb6ae_3.meaning = .no ∧ e.usage check_3e277fbdb6ae_3.term = .yes)) :=
  conflict_iff check_3e277fbdb6ae_3 e
example : tests check_3e277fbdb6ae_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第三条（节选）　本条例所称动物，是指家畜家禽和人工饲养、捕获的其他动物。
地方用语在完整释义下的个案归类
-/
def check_77cfc6987009_3 : Rule :=
  ⟨"动物", "家畜家禽和人工饲养、捕获的其他动物"⟩
theorem rule_77cfc6987009_3 (e : Review) :
    assess check_77cfc6987009_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_77cfc6987009_3.term = .yes ∧
      ((e.description check_77cfc6987009_3.meaning = .yes ∧ e.usage check_77cfc6987009_3.term = .no) ∨
       (e.description check_77cfc6987009_3.meaning = .no ∧ e.usage check_77cfc6987009_3.term = .yes)) :=
  conflict_iff check_77cfc6987009_3 e
example : tests check_77cfc6987009_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第三条（节选）　本条例所称的家庭教育，是指在家庭生活中父母或者其他有监护能力的家庭成员（以下简称其他家庭成员）对未成年人进行的教育、引导和积极影响。
地方用语在完整释义下的个案归类
-/
def check_fa3cc8e38677_3 : Rule :=
  ⟨"家庭教育", "在家庭生活中父母或者其他有监护能力的家庭成员（以下简称其他家庭成员）对未成年人进行的教育、引导和积极影响"⟩
theorem rule_fa3cc8e38677_3 (e : Review) :
    assess check_fa3cc8e38677_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fa3cc8e38677_3.term = .yes ∧
      ((e.description check_fa3cc8e38677_3.meaning = .yes ∧ e.usage check_fa3cc8e38677_3.term = .no) ∨
       (e.description check_fa3cc8e38677_3.meaning = .no ∧ e.usage check_fa3cc8e38677_3.term = .yes)) :=
  conflict_iff check_fa3cc8e38677_3 e
example : tests check_fa3cc8e38677_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第二条（节选）　本条例所称母婴保健是指母亲和七周岁以下婴幼儿的医疗保健。
地方用语在完整释义下的个案归类
-/
def check_2cdefc8ea881_2 : Rule :=
  ⟨"母婴保健", "母亲和七周岁以下婴幼儿的医疗保健"⟩
theorem rule_2cdefc8ea881_2 (e : Review) :
    assess check_2cdefc8ea881_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2cdefc8ea881_2.term = .yes ∧
      ((e.description check_2cdefc8ea881_2.meaning = .yes ∧ e.usage check_2cdefc8ea881_2.term = .no) ∨
       (e.description check_2cdefc8ea881_2.meaning = .no ∧ e.usage check_2cdefc8ea881_2.term = .yes)) :=
  conflict_iff check_2cdefc8ea881_2 e
example : tests check_2cdefc8ea881_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第二条（节选）　本条例所称科学技术普及（以下简称科普）是指以公众易于理解、接受和参与的方式，普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神。
地方用语在完整释义下的个案归类
-/
def check_6256590e2fc5_2 : Rule :=
  ⟨"科学技术普及（以下简称科普）", "以公众易于理解、接受和参与的方式，普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神"⟩
theorem rule_6256590e2fc5_2 (e : Review) :
    assess check_6256590e2fc5_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6256590e2fc5_2.term = .yes ∧
      ((e.description check_6256590e2fc5_2.meaning = .yes ∧ e.usage check_6256590e2fc5_2.term = .no) ∨
       (e.description check_6256590e2fc5_2.meaning = .no ∧ e.usage check_6256590e2fc5_2.term = .yes)) :=
  conflict_iff check_6256590e2fc5_2 e
example : tests check_6256590e2fc5_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第二条（节选）　本条例所称见义勇为，是指非因法定职责或者法定义务，为保护国家利益、社会公共利益和他人人身、财产安全，挺身而出，与正在发生的违法犯罪行为作斗争或者抢险、救灾、救人的合法行为。
地方用语在完整释义下的个案归类
-/
def check_fd11b7e61055_2 : Rule :=
  ⟨"见义勇为", "非因法定职责或者法定义务，为保护国家利益、社会公共利益和他人人身、财产安全，挺身而出，与正在发生的违法犯罪行为作斗争或者抢险、救灾、救人的合法行为"⟩
theorem rule_fd11b7e61055_2 (e : Review) :
    assess check_fd11b7e61055_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fd11b7e61055_2.term = .yes ∧
      ((e.description check_fd11b7e61055_2.meaning = .yes ∧ e.usage check_fd11b7e61055_2.term = .no) ∨
       (e.description check_fd11b7e61055_2.meaning = .no ∧ e.usage check_fd11b7e61055_2.term = .yes)) :=
  conflict_iff check_fd11b7e61055_2 e
example : tests check_fd11b7e61055_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第十条（节选）　本条例所称的产区，是指赤水河流域最适宜酱香型白酒酿造的区域和最优质空间，包括茅台酒地理标志区、茅台镇传统优势产区、仁怀集聚区、习水集聚区以及赤水河流域其他适宜酱香型白酒酿造的区域。
地方用语在完整释义下的个案归类
-/
def check_8d2333d41077_10 : Rule :=
  ⟨"产区", "赤水河流域最适宜酱香型白酒酿造的区域和最优质空间，包括茅台酒地理标志区、茅台镇传统优势产区、仁怀集聚区、习水集聚区以及赤水河流域其他适宜酱香型白酒酿造的区域"⟩
theorem rule_8d2333d41077_10 (e : Review) :
    assess check_8d2333d41077_10 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8d2333d41077_10.term = .yes ∧
      ((e.description check_8d2333d41077_10.meaning = .yes ∧ e.usage check_8d2333d41077_10.term = .no) ∨
       (e.description check_8d2333d41077_10.meaning = .no ∧ e.usage check_8d2333d41077_10.term = .yes)) :=
  conflict_iff check_8d2333d41077_10 e
example : tests check_8d2333d41077_10 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
