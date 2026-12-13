import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第四十一条（节选）　违反本条例规定的行为，国家和省有关法律、法规已有法律责任规定的，从其规定。
有外部责任规定时转引
-/
def check_724d51797d69_41 : Rule :=
  ⟨"违反本条例规定的行为", "国家和省有关法律、法规", "已有法律责任规定的", "从其规定", none⟩
theorem rule_724d51797d69_41 (e : Evidence) (action : String) :
    (review check_724d51797d69_41 e = .refer check_724d51797d69_41.referral ↔
      ready check_724d51797d69_41 e ∧ e.provision check_724d51797d69_41.sources check_724d51797d69_41.criterion = .yes) ∧
    (review check_724d51797d69_41 e = .applyLocal action ↔ ready check_724d51797d69_41 e ∧
      e.provision check_724d51797d69_41.sources check_724d51797d69_41.criterion = .no ∧
      ∃ c, check_724d51797d69_41.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_724d51797d69_41 e action
example : tests check_724d51797d69_41 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第三十七条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照法律、法规的有关规定处罚。
有外部责任规定时转引
-/
def check_ee8ab006d478_37 : Rule :=
  ⟨"违反本条例规定", "法律、法规", "已有处罚规定的", "依照法律、法规的有关规定处罚", none⟩
theorem rule_ee8ab006d478_37 (e : Evidence) (action : String) :
    (review check_ee8ab006d478_37 e = .refer check_ee8ab006d478_37.referral ↔
      ready check_ee8ab006d478_37 e ∧ e.provision check_ee8ab006d478_37.sources check_ee8ab006d478_37.criterion = .yes) ∧
    (review check_ee8ab006d478_37 e = .applyLocal action ↔ ready check_ee8ab006d478_37 e ∧
      e.provision check_ee8ab006d478_37.sources check_ee8ab006d478_37.criterion = .no ∧
      ∃ c, check_ee8ab006d478_37.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ee8ab006d478_37 e action
example : tests check_ee8ab006d478_37 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第三十九条（节选）　违反本条例规定，国家和省有关法律、法规已有处理规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_26dac7a75827_39 : Rule :=
  ⟨"违反本条例规定", "国家和省有关法律、法规", "已有处理规定的", "依照其规定处理", none⟩
theorem rule_26dac7a75827_39 (e : Evidence) (action : String) :
    (review check_26dac7a75827_39 e = .refer check_26dac7a75827_39.referral ↔
      ready check_26dac7a75827_39 e ∧ e.provision check_26dac7a75827_39.sources check_26dac7a75827_39.criterion = .yes) ∧
    (review check_26dac7a75827_39 e = .applyLocal action ↔ ready check_26dac7a75827_39 e ∧
      e.provision check_26dac7a75827_39.sources check_26dac7a75827_39.criterion = .no ∧
      ∃ c, check_26dac7a75827_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_26dac7a75827_39 e action
example : tests check_26dac7a75827_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第三十四条（节选）　违反本条例规定，《中华人民共和国公共文化服务保障法》《中华人民共和国公共图书馆法》《浙江省公共文化服务保障条例》和其他法律、法规已有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_5d7c07634606_34 : Rule :=
  ⟨"违反本条例规定", "《中华人民共和国公共文化服务保障法》《中华人民共和国公共图书馆法》《浙江省公共文化服务保障条例》和其他法律、法规", "已有法律责任规定的", "依照其规定处理", none⟩
theorem rule_5d7c07634606_34 (e : Evidence) (action : String) :
    (review check_5d7c07634606_34 e = .refer check_5d7c07634606_34.referral ↔
      ready check_5d7c07634606_34 e ∧ e.provision check_5d7c07634606_34.sources check_5d7c07634606_34.criterion = .yes) ∧
    (review check_5d7c07634606_34 e = .applyLocal action ↔ ready check_5d7c07634606_34 e ∧
      e.provision check_5d7c07634606_34.sources check_5d7c07634606_34.criterion = .no ∧
      ∃ c, check_5d7c07634606_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_5d7c07634606_34 e action
example : tests check_5d7c07634606_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第四十二条（节选）　违反本条例规定的行为，国家和省有关法律、法规已有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_7b35da58f37a_42 : Rule :=
  ⟨"违反本条例规定的行为", "国家和省有关法律、法规", "已有法律责任规定的", "依照其规定处理", none⟩
theorem rule_7b35da58f37a_42 (e : Evidence) (action : String) :
    (review check_7b35da58f37a_42 e = .refer check_7b35da58f37a_42.referral ↔
      ready check_7b35da58f37a_42 e ∧ e.provision check_7b35da58f37a_42.sources check_7b35da58f37a_42.criterion = .yes) ∧
    (review check_7b35da58f37a_42 e = .applyLocal action ↔ ready check_7b35da58f37a_42 e ∧
      e.provision check_7b35da58f37a_42.sources check_7b35da58f37a_42.criterion = .no ∧
      ∃ c, check_7b35da58f37a_42.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7b35da58f37a_42 e action
example : tests check_7b35da58f37a_42 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第三十七条（节选）　违反本条例规定的行为，有关法律、法规已有处理规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_3235b669d0ec_37 : Rule :=
  ⟨"违反本条例规定的行为", "有关法律、法规", "已有处理规定的", "依照其规定处理", none⟩
theorem rule_3235b669d0ec_37 (e : Evidence) (action : String) :
    (review check_3235b669d0ec_37 e = .refer check_3235b669d0ec_37.referral ↔
      ready check_3235b669d0ec_37 e ∧ e.provision check_3235b669d0ec_37.sources check_3235b669d0ec_37.criterion = .yes) ∧
    (review check_3235b669d0ec_37 e = .applyLocal action ↔ ready check_3235b669d0ec_37 e ∧
      e.provision check_3235b669d0ec_37.sources check_3235b669d0ec_37.criterion = .no ∧
      ∃ c, check_3235b669d0ec_37.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3235b669d0ec_37 e action
example : tests check_3235b669d0ec_37 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规对法律责任已有规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_b3a1bd18e58b_63 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规和省的地方性法规对法律责任", "已有规定的", "依照其规定处理", none⟩
theorem rule_b3a1bd18e58b_63 (e : Evidence) (action : String) :
    (review check_b3a1bd18e58b_63 e = .refer check_b3a1bd18e58b_63.referral ↔
      ready check_b3a1bd18e58b_63 e ∧ e.provision check_b3a1bd18e58b_63.sources check_b3a1bd18e58b_63.criterion = .yes) ∧
    (review check_b3a1bd18e58b_63 e = .applyLocal action ↔ ready check_b3a1bd18e58b_63 e ∧
      e.provision check_b3a1bd18e58b_63.sources check_b3a1bd18e58b_63.criterion = .no ∧
      ∃ c, check_b3a1bd18e58b_63.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b3a1bd18e58b_63 e action
example : tests check_b3a1bd18e58b_63 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第二十九条（节选）　违反本条例规定的行为，国家和省有关法律、法规已有法律责任规定的，从其规定。
有外部责任规定时转引
-/
def check_e85c6ecd56fb_29 : Rule :=
  ⟨"违反本条例规定的行为", "国家和省有关法律、法规", "已有法律责任规定的", "从其规定", none⟩
theorem rule_e85c6ecd56fb_29 (e : Evidence) (action : String) :
    (review check_e85c6ecd56fb_29 e = .refer check_e85c6ecd56fb_29.referral ↔
      ready check_e85c6ecd56fb_29 e ∧ e.provision check_e85c6ecd56fb_29.sources check_e85c6ecd56fb_29.criterion = .yes) ∧
    (review check_e85c6ecd56fb_29 e = .applyLocal action ↔ ready check_e85c6ecd56fb_29 e ∧
      e.provision check_e85c6ecd56fb_29.sources check_e85c6ecd56fb_29.criterion = .no ∧
      ∃ c, check_e85c6ecd56fb_29.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e85c6ecd56fb_29 e action
example : tests check_e85c6ecd56fb_29 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第四十九条（节选）　违反本条例的行为，有关法律、法规已有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_2106932b6914_49 : Rule :=
  ⟨"违反本条例的行为", "有关法律、法规", "已有法律责任规定的", "依照其规定处理", none⟩
theorem rule_2106932b6914_49 (e : Evidence) (action : String) :
    (review check_2106932b6914_49 e = .refer check_2106932b6914_49.referral ↔
      ready check_2106932b6914_49 e ∧ e.provision check_2106932b6914_49.sources check_2106932b6914_49.criterion = .yes) ∧
    (review check_2106932b6914_49 e = .applyLocal action ↔ ready check_2106932b6914_49 e ∧
      e.provision check_2106932b6914_49.sources check_2106932b6914_49.criterion = .no ∧
      ∃ c, check_2106932b6914_49.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_2106932b6914_49 e action
example : tests check_2106932b6914_49 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第四十三条（节选）　违反本条例规定，《中华人民共和国水污染防治法》和《城镇排水与污水处理条例》等法律、行政法规和省的地方性法规对法律责任已有规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_6ce645655e0c_43 : Rule :=
  ⟨"违反本条例规定", "《中华人民共和国水污染防治法》和《城镇排水与污水处理条例》等法律、行政法规和省的地方性法规对法律责任", "已有规定的", "依照其规定处理", none⟩
theorem rule_6ce645655e0c_43 (e : Evidence) (action : String) :
    (review check_6ce645655e0c_43 e = .refer check_6ce645655e0c_43.referral ↔
      ready check_6ce645655e0c_43 e ∧ e.provision check_6ce645655e0c_43.sources check_6ce645655e0c_43.criterion = .yes) ∧
    (review check_6ce645655e0c_43 e = .applyLocal action ↔ ready check_6ce645655e0c_43 e ∧
      e.provision check_6ce645655e0c_43.sources check_6ce645655e0c_43.criterion = .no ∧
      ∃ c, check_6ce645655e0c_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_6ce645655e0c_43 e action
example : tests check_6ce645655e0c_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第四十五条（节选）　违反本条例规定，国家和省有关法律、法规已有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_7fec29b3729d_45 : Rule :=
  ⟨"违反本条例规定", "国家和省有关法律、法规", "已有法律责任规定的", "依照其规定处理", none⟩
theorem rule_7fec29b3729d_45 (e : Evidence) (action : String) :
    (review check_7fec29b3729d_45 e = .refer check_7fec29b3729d_45.referral ↔
      ready check_7fec29b3729d_45 e ∧ e.provision check_7fec29b3729d_45.sources check_7fec29b3729d_45.criterion = .yes) ∧
    (review check_7fec29b3729d_45 e = .applyLocal action ↔ ready check_7fec29b3729d_45 e ∧
      e.provision check_7fec29b3729d_45.sources check_7fec29b3729d_45.criterion = .no ∧
      ∃ c, check_7fec29b3729d_45.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7fec29b3729d_45 e action
example : tests check_7fec29b3729d_45 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第六十四条（节选）　违反本条例规定的行为，法律、行政法规和《浙江省城市市容和环境卫生管理条例》已有处理规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_df9634484fae_64 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规和《浙江省城市市容和环境卫生管理条例》", "已有处理规定的", "依照其规定处理", none⟩
theorem rule_df9634484fae_64 (e : Evidence) (action : String) :
    (review check_df9634484fae_64 e = .refer check_df9634484fae_64.referral ↔
      ready check_df9634484fae_64 e ∧ e.provision check_df9634484fae_64.sources check_df9634484fae_64.criterion = .yes) ∧
    (review check_df9634484fae_64 e = .applyLocal action ↔ ready check_df9634484fae_64 e ∧
      e.provision check_df9634484fae_64.sources check_df9634484fae_64.criterion = .no ∧
      ∃ c, check_df9634484fae_64.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_df9634484fae_64 e action
example : tests check_df9634484fae_64 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第四十七条（节选）　违反本条例规定的行为，国家和省有关法律、法规已有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_d9814042bbfa_47 : Rule :=
  ⟨"违反本条例规定的行为", "国家和省有关法律、法规", "已有法律责任规定的", "依照其规定处理", none⟩
theorem rule_d9814042bbfa_47 (e : Evidence) (action : String) :
    (review check_d9814042bbfa_47 e = .refer check_d9814042bbfa_47.referral ↔
      ready check_d9814042bbfa_47 e ∧ e.provision check_d9814042bbfa_47.sources check_d9814042bbfa_47.criterion = .yes) ∧
    (review check_d9814042bbfa_47 e = .applyLocal action ↔ ready check_d9814042bbfa_47 e ∧
      e.provision check_d9814042bbfa_47.sources check_d9814042bbfa_47.criterion = .no ∧
      ∃ c, check_d9814042bbfa_47.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d9814042bbfa_47 e action
example : tests check_d9814042bbfa_47 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第三十条（节选）　违反本条例规定的行为，国家和省有关法律、法规已有法律责任规定的，从其规定。
有外部责任规定时转引
-/
def check_645e77e2a964_30 : Rule :=
  ⟨"违反本条例规定的行为", "国家和省有关法律、法规", "已有法律责任规定的", "从其规定", none⟩
theorem rule_645e77e2a964_30 (e : Evidence) (action : String) :
    (review check_645e77e2a964_30 e = .refer check_645e77e2a964_30.referral ↔
      ready check_645e77e2a964_30 e ∧ e.provision check_645e77e2a964_30.sources check_645e77e2a964_30.criterion = .yes) ∧
    (review check_645e77e2a964_30 e = .applyLocal action ↔ ready check_645e77e2a964_30 e ∧
      e.provision check_645e77e2a964_30.sources check_645e77e2a964_30.criterion = .no ∧
      ∃ c, check_645e77e2a964_30.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_645e77e2a964_30 e action
example : tests check_645e77e2a964_30 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第三十三条（节选）　违反本条例，相关法律、法规已有处理规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_8d7238f19493_33 : Rule :=
  ⟨"违反本条例", "相关法律、法规", "已有处理规定的", "依照其规定处理", none⟩
theorem rule_8d7238f19493_33 (e : Evidence) (action : String) :
    (review check_8d7238f19493_33 e = .refer check_8d7238f19493_33.referral ↔
      ready check_8d7238f19493_33 e ∧ e.provision check_8d7238f19493_33.sources check_8d7238f19493_33.criterion = .yes) ∧
    (review check_8d7238f19493_33 e = .applyLocal action ↔ ready check_8d7238f19493_33 e ∧
      e.provision check_8d7238f19493_33.sources check_8d7238f19493_33.criterion = .no ∧
      ∃ c, check_8d7238f19493_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_8d7238f19493_33 e action
example : tests check_8d7238f19493_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第二十九条（节选）　违反本条例，相关法律、法规已有处理规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_3973bc4a6843_29 : Rule :=
  ⟨"违反本条例", "相关法律、法规", "已有处理规定的", "依照其规定处理", none⟩
theorem rule_3973bc4a6843_29 (e : Evidence) (action : String) :
    (review check_3973bc4a6843_29 e = .refer check_3973bc4a6843_29.referral ↔
      ready check_3973bc4a6843_29 e ∧ e.provision check_3973bc4a6843_29.sources check_3973bc4a6843_29.criterion = .yes) ∧
    (review check_3973bc4a6843_29 e = .applyLocal action ↔ ready check_3973bc4a6843_29 e ∧
      e.provision check_3973bc4a6843_29.sources check_3973bc4a6843_29.criterion = .no ∧
      ∃ c, check_3973bc4a6843_29.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3973bc4a6843_29 e action
example : tests check_3973bc4a6843_29 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第三十六条（节选）　违反本条例，《中华人民共和国民办教育促进法》、《中华人民共和国民办教育促进法实施条例》等法律、法规已有规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_3ee3c60b51c1_36 : Rule :=
  ⟨"违反本条例", "《中华人民共和国民办教育促进法》、《中华人民共和国民办教育促进法实施条例》等法律、法规", "已有规定的", "依照其规定处理", none⟩
theorem rule_3ee3c60b51c1_36 (e : Evidence) (action : String) :
    (review check_3ee3c60b51c1_36 e = .refer check_3ee3c60b51c1_36.referral ↔
      ready check_3ee3c60b51c1_36 e ∧ e.provision check_3ee3c60b51c1_36.sources check_3ee3c60b51c1_36.criterion = .yes) ∧
    (review check_3ee3c60b51c1_36 e = .applyLocal action ↔ ready check_3ee3c60b51c1_36 e ∧
      e.provision check_3ee3c60b51c1_36.sources check_3ee3c60b51c1_36.criterion = .no ∧
      ∃ c, check_3ee3c60b51c1_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3ee3c60b51c1_36 e action
example : tests check_3ee3c60b51c1_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第三十四条（节选）　违反本条例规定的行为，国家和省有关法律、法规已有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_ef22c24a3374_34 : Rule :=
  ⟨"违反本条例规定的行为", "国家和省有关法律、法规", "已有法律责任规定的", "依照其规定处理", none⟩
theorem rule_ef22c24a3374_34 (e : Evidence) (action : String) :
    (review check_ef22c24a3374_34 e = .refer check_ef22c24a3374_34.referral ↔
      ready check_ef22c24a3374_34 e ∧ e.provision check_ef22c24a3374_34.sources check_ef22c24a3374_34.criterion = .yes) ∧
    (review check_ef22c24a3374_34 e = .applyLocal action ↔ ready check_ef22c24a3374_34 e ∧
      e.provision check_ef22c24a3374_34.sources check_ef22c24a3374_34.criterion = .no ∧
      ∃ c, check_ef22c24a3374_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ef22c24a3374_34 e action
example : tests check_ef22c24a3374_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第三十二条（节选）　违反本条例规定的行为，国家和省有关法律、法规已有法律责任规定的，从其规定。
有外部责任规定时转引
-/
def check_8699ace607c4_32 : Rule :=
  ⟨"违反本条例规定的行为", "国家和省有关法律、法规", "已有法律责任规定的", "从其规定", none⟩
theorem rule_8699ace607c4_32 (e : Evidence) (action : String) :
    (review check_8699ace607c4_32 e = .refer check_8699ace607c4_32.referral ↔
      ready check_8699ace607c4_32 e ∧ e.provision check_8699ace607c4_32.sources check_8699ace607c4_32.criterion = .yes) ∧
    (review check_8699ace607c4_32 e = .applyLocal action ↔ ready check_8699ace607c4_32 e ∧
      e.provision check_8699ace607c4_32.sources check_8699ace607c4_32.criterion = .no ∧
      ∃ c, check_8699ace607c4_32.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_8699ace607c4_32 e action
example : tests check_8699ace607c4_32 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第三十六条（节选）　违反本条例规定的行为，国家和省有关法律、法规已有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_4b613b7f200e_36 : Rule :=
  ⟨"违反本条例规定的行为", "国家和省有关法律、法规", "已有法律责任规定的", "依照其规定处理", none⟩
theorem rule_4b613b7f200e_36 (e : Evidence) (action : String) :
    (review check_4b613b7f200e_36 e = .refer check_4b613b7f200e_36.referral ↔
      ready check_4b613b7f200e_36 e ∧ e.provision check_4b613b7f200e_36.sources check_4b613b7f200e_36.criterion = .yes) ∧
    (review check_4b613b7f200e_36 e = .applyLocal action ↔ ready check_4b613b7f200e_36 e ∧
      e.provision check_4b613b7f200e_36.sources check_4b613b7f200e_36.criterion = .no ∧
      ∃ c, check_4b613b7f200e_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4b613b7f200e_36 e action
example : tests check_4b613b7f200e_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规对法律责任已有规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_baaeaea0ec70_30 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规和省的地方性法规对法律责任", "已有规定的", "依照其规定处理", none⟩
theorem rule_baaeaea0ec70_30 (e : Evidence) (action : String) :
    (review check_baaeaea0ec70_30 e = .refer check_baaeaea0ec70_30.referral ↔
      ready check_baaeaea0ec70_30 e ∧ e.provision check_baaeaea0ec70_30.sources check_baaeaea0ec70_30.criterion = .yes) ∧
    (review check_baaeaea0ec70_30 e = .applyLocal action ↔ ready check_baaeaea0ec70_30 e ∧
      e.provision check_baaeaea0ec70_30.sources check_baaeaea0ec70_30.criterion = .no ∧
      ∃ c, check_baaeaea0ec70_30.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_baaeaea0ec70_30 e action
example : tests check_baaeaea0ec70_30 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第五十六条（节选）　违反本条例规定的行为，国家和省有关法律、法规已有法律责任规定的，从其规定。
有外部责任规定时转引
-/
def check_96e9ff15fea7_56 : Rule :=
  ⟨"违反本条例规定的行为", "国家和省有关法律、法规", "已有法律责任规定的", "从其规定", none⟩
theorem rule_96e9ff15fea7_56 (e : Evidence) (action : String) :
    (review check_96e9ff15fea7_56 e = .refer check_96e9ff15fea7_56.referral ↔
      ready check_96e9ff15fea7_56 e ∧ e.provision check_96e9ff15fea7_56.sources check_96e9ff15fea7_56.criterion = .yes) ∧
    (review check_96e9ff15fea7_56 e = .applyLocal action ↔ ready check_96e9ff15fea7_56 e ∧
      e.provision check_96e9ff15fea7_56.sources check_96e9ff15fea7_56.criterion = .no ∧
      ∃ c, check_96e9ff15fea7_56.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_96e9ff15fea7_56 e action
example : tests check_96e9ff15fea7_56 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第三十条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_786be5bc8a2a_30 : Rule :=
  ⟨"违反本条例规定的行为", "有关法律、法规", "已有法律责任规定的", "依照其规定处理", none⟩
theorem rule_786be5bc8a2a_30 (e : Evidence) (action : String) :
    (review check_786be5bc8a2a_30 e = .refer check_786be5bc8a2a_30.referral ↔
      ready check_786be5bc8a2a_30 e ∧ e.provision check_786be5bc8a2a_30.sources check_786be5bc8a2a_30.criterion = .yes) ∧
    (review check_786be5bc8a2a_30 e = .applyLocal action ↔ ready check_786be5bc8a2a_30 e ∧
      e.provision check_786be5bc8a2a_30.sources check_786be5bc8a2a_30.criterion = .no ∧
      ∃ c, check_786be5bc8a2a_30.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_786be5bc8a2a_30 e action
example : tests check_786be5bc8a2a_30 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第三十八条（节选）　违反本条例规定的行为，国家和省有关法律、法规已有法律责任规定的，从其规定。
有外部责任规定时转引
-/
def check_9d4dc449bf19_38 : Rule :=
  ⟨"违反本条例规定的行为", "国家和省有关法律、法规", "已有法律责任规定的", "从其规定", none⟩
theorem rule_9d4dc449bf19_38 (e : Evidence) (action : String) :
    (review check_9d4dc449bf19_38 e = .refer check_9d4dc449bf19_38.referral ↔
      ready check_9d4dc449bf19_38 e ∧ e.provision check_9d4dc449bf19_38.sources check_9d4dc449bf19_38.criterion = .yes) ∧
    (review check_9d4dc449bf19_38 e = .applyLocal action ↔ ready check_9d4dc449bf19_38 e ∧
      e.provision check_9d4dc449bf19_38.sources check_9d4dc449bf19_38.criterion = .no ∧
      ∃ c, check_9d4dc449bf19_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9d4dc449bf19_38 e action
example : tests check_9d4dc449bf19_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第三十九条（节选）　违反本条例规定，《中华人民共和国科学技术普及法》《浙江省公共文化服务保障条例》和有关法律、法规已有法律责任规定的，从其规定。
有外部责任规定时转引
-/
def check_60c958db5407_39 : Rule :=
  ⟨"违反本条例规定", "《中华人民共和国科学技术普及法》《浙江省公共文化服务保障条例》和有关法律、法规", "已有法律责任规定的", "从其规定", none⟩
theorem rule_60c958db5407_39 (e : Evidence) (action : String) :
    (review check_60c958db5407_39 e = .refer check_60c958db5407_39.referral ↔
      ready check_60c958db5407_39 e ∧ e.provision check_60c958db5407_39.sources check_60c958db5407_39.criterion = .yes) ∧
    (review check_60c958db5407_39 e = .applyLocal action ↔ ready check_60c958db5407_39 e ∧
      e.provision check_60c958db5407_39.sources check_60c958db5407_39.criterion = .no ∧
      ∃ c, check_60c958db5407_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_60c958db5407_39 e action
example : tests check_60c958db5407_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第四十条（节选）　违反本条例，《中华人民共和国节约能源法》和其他相关法律、法规已有处理规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_1787aa1f89ec_40 : Rule :=
  ⟨"违反本条例", "《中华人民共和国节约能源法》和其他相关法律、法规", "已有处理规定的", "依照其规定处理", none⟩
theorem rule_1787aa1f89ec_40 (e : Evidence) (action : String) :
    (review check_1787aa1f89ec_40 e = .refer check_1787aa1f89ec_40.referral ↔
      ready check_1787aa1f89ec_40 e ∧ e.provision check_1787aa1f89ec_40.sources check_1787aa1f89ec_40.criterion = .yes) ∧
    (review check_1787aa1f89ec_40 e = .applyLocal action ↔ ready check_1787aa1f89ec_40 e ∧
      e.provision check_1787aa1f89ec_40.sources check_1787aa1f89ec_40.criterion = .no ∧
      ∃ c, check_1787aa1f89ec_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1787aa1f89ec_40 e action
example : tests check_1787aa1f89ec_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第三十四条（节选）　违反本条例规定的行为，国家和省有关法律、法规已有法律责任规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_80df588a594a_34 : Rule :=
  ⟨"违反本条例规定的行为", "国家和省有关法律、法规", "已有法律责任规定的", "依照其规定处理", none⟩
theorem rule_80df588a594a_34 (e : Evidence) (action : String) :
    (review check_80df588a594a_34 e = .refer check_80df588a594a_34.referral ↔
      ready check_80df588a594a_34 e ∧ e.provision check_80df588a594a_34.sources check_80df588a594a_34.criterion = .yes) ∧
    (review check_80df588a594a_34 e = .applyLocal action ↔ ready check_80df588a594a_34 e ∧
      e.provision check_80df588a594a_34.sources check_80df588a594a_34.criterion = .no ∧
      ∃ c, check_80df588a594a_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_80df588a594a_34 e action
example : tests check_80df588a594a_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
