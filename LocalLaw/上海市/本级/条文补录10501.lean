import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第七十八条（节选）　违反本规定的行为，法律、行政法规或者本市其他法规有处罚规定的，依照有关法律、法规处理。
有外部责任规定时转引
-/
def check_8951bc663b8b_78 : Rule :=
  ⟨"违反本规定的行为", "法律、行政法规或者本市其他法规", "有处罚规定的", "依照有关法律、法规处理", none⟩
theorem rule_8951bc663b8b_78 (e : Evidence) (action : String) :
    (review check_8951bc663b8b_78 e = .refer check_8951bc663b8b_78.referral ↔
      ready check_8951bc663b8b_78 e ∧ e.provision check_8951bc663b8b_78.sources check_8951bc663b8b_78.criterion = .yes) ∧
    (review check_8951bc663b8b_78 e = .applyLocal action ↔ ready check_8951bc663b8b_78 e ∧
      e.provision check_8951bc663b8b_78.sources check_8951bc663b8b_78.criterion = .no ∧
      ∃ c, check_8951bc663b8b_78.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_8951bc663b8b_78 e action
example : tests check_8951bc663b8b_78 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第六十六条（节选）　违反本条例规定的行为，《中华人民共和国公共文化服务保障法》等法律、行政法规有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_59b5edb871ff_66 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国公共文化服务保障法》等法律、行政法规", "有处理规定的", "从其规定", none⟩
theorem rule_59b5edb871ff_66 (e : Evidence) (action : String) :
    (review check_59b5edb871ff_66 e = .refer check_59b5edb871ff_66.referral ↔
      ready check_59b5edb871ff_66 e ∧ e.provision check_59b5edb871ff_66.sources check_59b5edb871ff_66.criterion = .yes) ∧
    (review check_59b5edb871ff_66 e = .applyLocal action ↔ ready check_59b5edb871ff_66 e ∧
      e.provision check_59b5edb871ff_66.sources check_59b5edb871ff_66.criterion = .no ∧
      ∃ c, check_59b5edb871ff_66.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_59b5edb871ff_66 e action
example : tests check_59b5edb871ff_66 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，按照其规定予以处罚。
有外部责任规定时转引
-/
def check_4f1af66b8aff_30 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "有处罚规定的", "按照其规定予以处罚", none⟩
theorem rule_4f1af66b8aff_30 (e : Evidence) (action : String) :
    (review check_4f1af66b8aff_30 e = .refer check_4f1af66b8aff_30.referral ↔
      ready check_4f1af66b8aff_30 e ∧ e.provision check_4f1af66b8aff_30.sources check_4f1af66b8aff_30.criterion = .yes) ∧
    (review check_4f1af66b8aff_30 e = .applyLocal action ↔ ready check_4f1af66b8aff_30 e ∧
      e.provision check_4f1af66b8aff_30.sources check_4f1af66b8aff_30.criterion = .no ∧
      ∃ c, check_4f1af66b8aff_30.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4f1af66b8aff_30 e action
example : tests check_4f1af66b8aff_30 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第六十七条（节选）　违反本条例规定的行为，《中华人民共和国妇女权益保障法》等法律、法规已有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_60170d42a2fb_67 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国妇女权益保障法》等法律、法规", "已有处理规定的", "从其规定", none⟩
theorem rule_60170d42a2fb_67 (e : Evidence) (action : String) :
    (review check_60170d42a2fb_67 e = .refer check_60170d42a2fb_67.referral ↔
      ready check_60170d42a2fb_67 e ∧ e.provision check_60170d42a2fb_67.sources check_60170d42a2fb_67.criterion = .yes) ∧
    (review check_60170d42a2fb_67 e = .applyLocal action ↔ ready check_60170d42a2fb_67 e ∧
      e.provision check_60170d42a2fb_67.sources check_60170d42a2fb_67.criterion = .no ∧
      ∃ c, check_60170d42a2fb_67.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_60170d42a2fb_67 e action
example : tests check_60170d42a2fb_67 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、法规有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_d24e8c610dab_55 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "有处理规定的", "从其规定", none⟩
theorem rule_d24e8c610dab_55 (e : Evidence) (action : String) :
    (review check_d24e8c610dab_55 e = .refer check_d24e8c610dab_55.referral ↔
      ready check_d24e8c610dab_55 e ∧ e.provision check_d24e8c610dab_55.sources check_d24e8c610dab_55.criterion = .yes) ∧
    (review check_d24e8c610dab_55 e = .applyLocal action ↔ ready check_d24e8c610dab_55 e ∧
      e.provision check_d24e8c610dab_55.sources check_d24e8c610dab_55.criterion = .no ∧
      ∃ c, check_d24e8c610dab_55.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d24e8c610dab_55 e action
example : tests check_d24e8c610dab_55 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_473182527b7b_38 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "有处罚规定的", "依照其规定处理", none⟩
theorem rule_473182527b7b_38 (e : Evidence) (action : String) :
    (review check_473182527b7b_38 e = .refer check_473182527b7b_38.referral ↔
      ready check_473182527b7b_38 e ∧ e.provision check_473182527b7b_38.sources check_473182527b7b_38.criterion = .yes) ∧
    (review check_473182527b7b_38 e = .applyLocal action ↔ ready check_473182527b7b_38 e ∧
      e.provision check_473182527b7b_38.sources check_473182527b7b_38.criterion = .no ∧
      ∃ c, check_473182527b7b_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_473182527b7b_38 e action
example : tests check_473182527b7b_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第五十一条（节选）　违反本条例规定的行为，《中华人民共和国建筑法》《建设工程质量管理条例》及其他有关法律、行政法规已有处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_0520e5e1d2ae_51 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国建筑法》《建设工程质量管理条例》及其他有关法律、行政法规", "已有处罚规定的", "从其规定", none⟩
theorem rule_0520e5e1d2ae_51 (e : Evidence) (action : String) :
    (review check_0520e5e1d2ae_51 e = .refer check_0520e5e1d2ae_51.referral ↔
      ready check_0520e5e1d2ae_51 e ∧ e.provision check_0520e5e1d2ae_51.sources check_0520e5e1d2ae_51.criterion = .yes) ∧
    (review check_0520e5e1d2ae_51 e = .applyLocal action ↔ ready check_0520e5e1d2ae_51 e ∧
      e.provision check_0520e5e1d2ae_51.sources check_0520e5e1d2ae_51.criterion = .no ∧
      ∃ c, check_0520e5e1d2ae_51.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0520e5e1d2ae_51 e action
example : tests check_0520e5e1d2ae_51 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、行政法规有处理规定的，依照有关法律、行政法规的规定处理。
有外部责任规定时转引
-/
def check_28c4a859cadc_58 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "有处理规定的", "依照有关法律、行政法规的规定处理", none⟩
theorem rule_28c4a859cadc_58 (e : Evidence) (action : String) :
    (review check_28c4a859cadc_58 e = .refer check_28c4a859cadc_58.referral ↔
      ready check_28c4a859cadc_58 e ∧ e.provision check_28c4a859cadc_58.sources check_28c4a859cadc_58.criterion = .yes) ∧
    (review check_28c4a859cadc_58 e = .applyLocal action ↔ ready check_28c4a859cadc_58 e ∧
      e.provision check_28c4a859cadc_58.sources check_28c4a859cadc_58.criterion = .no ∧
      ∃ c, check_28c4a859cadc_58.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_28c4a859cadc_58 e action
example : tests check_28c4a859cadc_58 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第二十八条（节选）　违反本条例的行为，法律、行政法规有处理规定的，依照法律、行政法规的规定处理。
有外部责任规定时转引
-/
def check_e1c0a8b502c2_28 : Rule :=
  ⟨"违反本条例的行为", "法律、行政法规", "有处理规定的", "依照法律、行政法规的规定处理", none⟩
theorem rule_e1c0a8b502c2_28 (e : Evidence) (action : String) :
    (review check_e1c0a8b502c2_28 e = .refer check_e1c0a8b502c2_28.referral ↔
      ready check_e1c0a8b502c2_28 e ∧ e.provision check_e1c0a8b502c2_28.sources check_e1c0a8b502c2_28.criterion = .yes) ∧
    (review check_e1c0a8b502c2_28 e = .applyLocal action ↔ ready check_e1c0a8b502c2_28 e ∧
      e.provision check_e1c0a8b502c2_28.sources check_e1c0a8b502c2_28.criterion = .no ∧
      ∃ c, check_e1c0a8b502c2_28.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e1c0a8b502c2_28 e action
example : tests check_e1c0a8b502c2_28 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第四十条（节选）　违反本条例规定的行为，《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》及其他有关法律、行政法规已有处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_016c7267f7f9_40 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》及其他有关法律、行政法规", "已有处罚规定的", "从其规定", none⟩
theorem rule_016c7267f7f9_40 (e : Evidence) (action : String) :
    (review check_016c7267f7f9_40 e = .refer check_016c7267f7f9_40.referral ↔
      ready check_016c7267f7f9_40 e ∧ e.provision check_016c7267f7f9_40.sources check_016c7267f7f9_40.criterion = .yes) ∧
    (review check_016c7267f7f9_40 e = .applyLocal action ↔ ready check_016c7267f7f9_40 e ∧
      e.provision check_016c7267f7f9_40.sources check_016c7267f7f9_40.criterion = .no ∧
      ∃ c, check_016c7267f7f9_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_016c7267f7f9_40 e action
example : tests check_016c7267f7f9_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_d4b3f4024383_39 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "有处罚规定的", "依照其规定处理", none⟩
theorem rule_d4b3f4024383_39 (e : Evidence) (action : String) :
    (review check_d4b3f4024383_39 e = .refer check_d4b3f4024383_39.referral ↔
      ready check_d4b3f4024383_39 e ∧ e.provision check_d4b3f4024383_39.sources check_d4b3f4024383_39.criterion = .yes) ∧
    (review check_d4b3f4024383_39 e = .applyLocal action ↔ ready check_d4b3f4024383_39 e ∧
      e.provision check_d4b3f4024383_39.sources check_d4b3f4024383_39.criterion = .no ∧
      ∃ c, check_d4b3f4024383_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d4b3f4024383_39 e action
example : tests check_d4b3f4024383_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第五十四条（节选）　违反本条例规定的行为，《中华人民共和国档案法》等法律、行政法规已有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_d5645e67f5b6_54 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国档案法》等法律、行政法规", "已有处理规定的", "从其规定", none⟩
theorem rule_d5645e67f5b6_54 (e : Evidence) (action : String) :
    (review check_d5645e67f5b6_54 e = .refer check_d5645e67f5b6_54.referral ↔
      ready check_d5645e67f5b6_54 e ∧ e.provision check_d5645e67f5b6_54.sources check_d5645e67f5b6_54.criterion = .yes) ∧
    (review check_d5645e67f5b6_54 e = .applyLocal action ↔ ready check_d5645e67f5b6_54 e ∧
      e.provision check_d5645e67f5b6_54.sources check_d5645e67f5b6_54.criterion = .no ∧
      ∃ c, check_d5645e67f5b6_54.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d5645e67f5b6_54 e action
example : tests check_d5645e67f5b6_54 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_7efc45a17005_38 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "有处罚规定的", "依照其规定处理", none⟩
theorem rule_7efc45a17005_38 (e : Evidence) (action : String) :
    (review check_7efc45a17005_38 e = .refer check_7efc45a17005_38.referral ↔
      ready check_7efc45a17005_38 e ∧ e.provision check_7efc45a17005_38.sources check_7efc45a17005_38.criterion = .yes) ∧
    (review check_7efc45a17005_38 e = .applyLocal action ↔ ready check_7efc45a17005_38 e ∧
      e.provision check_7efc45a17005_38.sources check_7efc45a17005_38.criterion = .no ∧
      ∃ c, check_7efc45a17005_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7efc45a17005_38 e action
example : tests check_7efc45a17005_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第七十四条（节选）　违反本条例规定的行为，其他有关法律、法规已有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_f4f5dee5a30b_74 : Rule :=
  ⟨"违反本条例规定的行为", "其他有关法律、法规", "已有处理规定的", "从其规定", none⟩
theorem rule_f4f5dee5a30b_74 (e : Evidence) (action : String) :
    (review check_f4f5dee5a30b_74 e = .refer check_f4f5dee5a30b_74.referral ↔
      ready check_f4f5dee5a30b_74 e ∧ e.provision check_f4f5dee5a30b_74.sources check_f4f5dee5a30b_74.criterion = .yes) ∧
    (review check_f4f5dee5a30b_74 e = .applyLocal action ↔ ready check_f4f5dee5a30b_74 e ∧
      e.provision check_f4f5dee5a30b_74.sources check_f4f5dee5a30b_74.criterion = .no ∧
      ∃ c, check_f4f5dee5a30b_74.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f4f5dee5a30b_74 e action
example : tests check_f4f5dee5a30b_74 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第六十七条（节选）　违反本条例规定的行为，法律、行政法规有处理规定的，依照有关法律、行政法规的规定处理。
有外部责任规定时转引
-/
def check_7fa2c991aff9_67 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "有处理规定的", "依照有关法律、行政法规的规定处理", none⟩
theorem rule_7fa2c991aff9_67 (e : Evidence) (action : String) :
    (review check_7fa2c991aff9_67 e = .refer check_7fa2c991aff9_67.referral ↔
      ready check_7fa2c991aff9_67 e ∧ e.provision check_7fa2c991aff9_67.sources check_7fa2c991aff9_67.criterion = .yes) ∧
    (review check_7fa2c991aff9_67 e = .applyLocal action ↔ ready check_7fa2c991aff9_67 e ∧
      e.provision check_7fa2c991aff9_67.sources check_7fa2c991aff9_67.criterion = .no ∧
      ∃ c, check_7fa2c991aff9_67.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7fa2c991aff9_67 e action
example : tests check_7fa2c991aff9_67 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_247de5fb2342_55 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "有处理规定的", "从其规定", none⟩
theorem rule_247de5fb2342_55 (e : Evidence) (action : String) :
    (review check_247de5fb2342_55 e = .refer check_247de5fb2342_55.referral ↔
      ready check_247de5fb2342_55 e ∧ e.provision check_247de5fb2342_55.sources check_247de5fb2342_55.criterion = .yes) ∧
    (review check_247de5fb2342_55 e = .applyLocal action ↔ ready check_247de5fb2342_55 e ∧
      e.provision check_247de5fb2342_55.sources check_247de5fb2342_55.criterion = .no ∧
      ∃ c, check_247de5fb2342_55.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_247de5fb2342_55 e action
example : tests check_247de5fb2342_55 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第四十六条（节选）　违反本条例的行为，《中华人民共和国种子法》等法律、行政法规已有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_9e25e61ea8fc_46 : Rule :=
  ⟨"违反本条例的行为", "《中华人民共和国种子法》等法律、行政法规", "已有处理规定的", "从其规定", none⟩
theorem rule_9e25e61ea8fc_46 (e : Evidence) (action : String) :
    (review check_9e25e61ea8fc_46 e = .refer check_9e25e61ea8fc_46.referral ↔
      ready check_9e25e61ea8fc_46 e ∧ e.provision check_9e25e61ea8fc_46.sources check_9e25e61ea8fc_46.criterion = .yes) ∧
    (review check_9e25e61ea8fc_46 e = .applyLocal action ↔ ready check_9e25e61ea8fc_46 e ∧
      e.provision check_9e25e61ea8fc_46.sources check_9e25e61ea8fc_46.criterion = .no ∧
      ∃ c, check_9e25e61ea8fc_46.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9e25e61ea8fc_46 e action
example : tests check_9e25e61ea8fc_46 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第六十五条（节选）　违反本条例规定的行为，法律、行政法规有处理规定的，依照有关法律、行政法规的规定处理。
有外部责任规定时转引
-/
def check_fa1fa3a5574d_65 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "有处理规定的", "依照有关法律、行政法规的规定处理", none⟩
theorem rule_fa1fa3a5574d_65 (e : Evidence) (action : String) :
    (review check_fa1fa3a5574d_65 e = .refer check_fa1fa3a5574d_65.referral ↔
      ready check_fa1fa3a5574d_65 e ∧ e.provision check_fa1fa3a5574d_65.sources check_fa1fa3a5574d_65.criterion = .yes) ∧
    (review check_fa1fa3a5574d_65 e = .applyLocal action ↔ ready check_fa1fa3a5574d_65 e ∧
      e.provision check_fa1fa3a5574d_65.sources check_fa1fa3a5574d_65.criterion = .no ∧
      ∃ c, check_fa1fa3a5574d_65.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_fa1fa3a5574d_65 e action
example : tests check_fa1fa3a5574d_65 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第六十八条（节选）　违反本条例规定的行为，《中华人民共和国教育法》、《中华人民共和国民办教育促进法》等有关法律、行政法规有处理规定的，按照有关规定处理。
有外部责任规定时转引
-/
def check_e2b9ecad8a81_68 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国教育法》、《中华人民共和国民办教育促进法》等有关法律、行政法规", "有处理规定的", "按照有关规定处理", none⟩
theorem rule_e2b9ecad8a81_68 (e : Evidence) (action : String) :
    (review check_e2b9ecad8a81_68 e = .refer check_e2b9ecad8a81_68.referral ↔
      ready check_e2b9ecad8a81_68 e ∧ e.provision check_e2b9ecad8a81_68.sources check_e2b9ecad8a81_68.criterion = .yes) ∧
    (review check_e2b9ecad8a81_68 e = .applyLocal action ↔ ready check_e2b9ecad8a81_68 e ∧
      e.provision check_e2b9ecad8a81_68.sources check_e2b9ecad8a81_68.criterion = .no ∧
      ∃ c, check_e2b9ecad8a81_68.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e2b9ecad8a81_68 e action
example : tests check_e2b9ecad8a81_68 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_3b2b686147cd_37 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "有处理规定的", "从其规定", none⟩
theorem rule_3b2b686147cd_37 (e : Evidence) (action : String) :
    (review check_3b2b686147cd_37 e = .refer check_3b2b686147cd_37.referral ↔
      ready check_3b2b686147cd_37 e ∧ e.provision check_3b2b686147cd_37.sources check_3b2b686147cd_37.criterion = .yes) ∧
    (review check_3b2b686147cd_37 e = .applyLocal action ↔ ready check_3b2b686147cd_37 e ∧
      e.provision check_3b2b686147cd_37.sources check_3b2b686147cd_37.criterion = .no ∧
      ∃ c, check_3b2b686147cd_37.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3b2b686147cd_37 e action
example : tests check_3b2b686147cd_37 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第七十四条（节选）　违反本条例规定的其他行为，法律、行政法规有处理规定的，依照其规定进行处理。
有外部责任规定时转引
-/
def check_0ed908e1adff_74 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、行政法规", "有处理规定的", "依照其规定进行处理", none⟩
theorem rule_0ed908e1adff_74 (e : Evidence) (action : String) :
    (review check_0ed908e1adff_74 e = .refer check_0ed908e1adff_74.referral ↔
      ready check_0ed908e1adff_74 e ∧ e.provision check_0ed908e1adff_74.sources check_0ed908e1adff_74.criterion = .yes) ∧
    (review check_0ed908e1adff_74 e = .applyLocal action ↔ ready check_0ed908e1adff_74 e ∧
      e.provision check_0ed908e1adff_74.sources check_0ed908e1adff_74.criterion = .no ∧
      ∃ c, check_0ed908e1adff_74.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0ed908e1adff_74 e action
example : tests check_0ed908e1adff_74 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第七十二条（节选）　违反本条例规定的行为，《中华人民共和国道路交通安全法》及其实施条例等有关法律、行政法规有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_6554fedcb342_72 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国道路交通安全法》及其实施条例等有关法律、行政法规", "有处理规定的", "从其规定", none⟩
theorem rule_6554fedcb342_72 (e : Evidence) (action : String) :
    (review check_6554fedcb342_72 e = .refer check_6554fedcb342_72.referral ↔
      ready check_6554fedcb342_72 e ∧ e.provision check_6554fedcb342_72.sources check_6554fedcb342_72.criterion = .yes) ∧
    (review check_6554fedcb342_72 e = .applyLocal action ↔ ready check_6554fedcb342_72 e ∧
      e.provision check_6554fedcb342_72.sources check_6554fedcb342_72.criterion = .no ∧
      ∃ c, check_6554fedcb342_72.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_6554fedcb342_72 e action
example : tests check_6554fedcb342_72 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第三十四条（节选）　违反本条例的行为，《中华人民共和国道路运输条例》及其他有关法律、行政法规已有处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_2306ce51d710_34 : Rule :=
  ⟨"违反本条例的行为", "《中华人民共和国道路运输条例》及其他有关法律、行政法规", "已有处罚规定的", "从其规定", none⟩
theorem rule_2306ce51d710_34 (e : Evidence) (action : String) :
    (review check_2306ce51d710_34 e = .refer check_2306ce51d710_34.referral ↔
      ready check_2306ce51d710_34 e ∧ e.provision check_2306ce51d710_34.sources check_2306ce51d710_34.criterion = .yes) ∧
    (review check_2306ce51d710_34 e = .applyLocal action ↔ ready check_2306ce51d710_34 e ∧
      e.provision check_2306ce51d710_34.sources check_2306ce51d710_34.criterion = .no ∧
      ∃ c, check_2306ce51d710_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_2306ce51d710_34 e action
example : tests check_2306ce51d710_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第三十七条（节选）　违反本条例规定，法律、行政法规有处理规定的，适用有关法律、行政法规的规定。
有外部责任规定时转引
-/
def check_1a6e6038a7bd_37 : Rule :=
  ⟨"违反本条例规定", "法律、行政法规", "有处理规定的", "适用有关法律、行政法规的规定", none⟩
theorem rule_1a6e6038a7bd_37 (e : Evidence) (action : String) :
    (review check_1a6e6038a7bd_37 e = .refer check_1a6e6038a7bd_37.referral ↔
      ready check_1a6e6038a7bd_37 e ∧ e.provision check_1a6e6038a7bd_37.sources check_1a6e6038a7bd_37.criterion = .yes) ∧
    (review check_1a6e6038a7bd_37 e = .applyLocal action ↔ ready check_1a6e6038a7bd_37 e ∧
      e.provision check_1a6e6038a7bd_37.sources check_1a6e6038a7bd_37.criterion = .no ∧
      ∃ c, check_1a6e6038a7bd_37.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1a6e6038a7bd_37 e action
example : tests check_1a6e6038a7bd_37 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第四十五条（节选）　违反本条例规定的行为，《非物质文化遗产法》及其他有关法律、行政法规已有处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_866ab8169fa6_45 : Rule :=
  ⟨"违反本条例规定的行为", "《非物质文化遗产法》及其他有关法律、行政法规", "已有处罚规定的", "从其规定", none⟩
theorem rule_866ab8169fa6_45 (e : Evidence) (action : String) :
    (review check_866ab8169fa6_45 e = .refer check_866ab8169fa6_45.referral ↔
      ready check_866ab8169fa6_45 e ∧ e.provision check_866ab8169fa6_45.sources check_866ab8169fa6_45.criterion = .yes) ∧
    (review check_866ab8169fa6_45 e = .applyLocal action ↔ ready check_866ab8169fa6_45 e ∧
      e.provision check_866ab8169fa6_45.sources check_866ab8169fa6_45.criterion = .no ∧
      ∃ c, check_866ab8169fa6_45.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_866ab8169fa6_45 e action
example : tests check_866ab8169fa6_45 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、行政法规有处理规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_9b22b1f1488f_61 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "有处理规定的", "依照其规定处理", none⟩
theorem rule_9b22b1f1488f_61 (e : Evidence) (action : String) :
    (review check_9b22b1f1488f_61 e = .refer check_9b22b1f1488f_61.referral ↔
      ready check_9b22b1f1488f_61 e ∧ e.provision check_9b22b1f1488f_61.sources check_9b22b1f1488f_61.criterion = .yes) ∧
    (review check_9b22b1f1488f_61 e = .applyLocal action ↔ ready check_9b22b1f1488f_61 e ∧
      e.provision check_9b22b1f1488f_61.sources check_9b22b1f1488f_61.criterion = .no ∧
      ∃ c, check_9b22b1f1488f_61.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9b22b1f1488f_61 e action
example : tests check_9b22b1f1488f_61 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第五十六条（节选）　违反本条例规定，法律、行政法规有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_861079669184_56 : Rule :=
  ⟨"违反本条例规定", "法律、行政法规", "有处理规定的", "从其规定", none⟩
theorem rule_861079669184_56 (e : Evidence) (action : String) :
    (review check_861079669184_56 e = .refer check_861079669184_56.referral ↔
      ready check_861079669184_56 e ∧ e.provision check_861079669184_56.sources check_861079669184_56.criterion = .yes) ∧
    (review check_861079669184_56 e = .applyLocal action ↔ ready check_861079669184_56 e ∧
      e.provision check_861079669184_56.sources check_861079669184_56.criterion = .no ∧
      ∃ c, check_861079669184_56.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_861079669184_56 e action
example : tests check_861079669184_56 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规有处理规定的，依照有关法律、行政法规的规定处理。
有外部责任规定时转引
-/
def check_5afeaa5b644d_50 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "有处理规定的", "依照有关法律、行政法规的规定处理", none⟩
theorem rule_5afeaa5b644d_50 (e : Evidence) (action : String) :
    (review check_5afeaa5b644d_50 e = .refer check_5afeaa5b644d_50.referral ↔
      ready check_5afeaa5b644d_50 e ∧ e.provision check_5afeaa5b644d_50.sources check_5afeaa5b644d_50.criterion = .yes) ∧
    (review check_5afeaa5b644d_50 e = .applyLocal action ↔ ready check_5afeaa5b644d_50 e ∧
      e.provision check_5afeaa5b644d_50.sources check_5afeaa5b644d_50.criterion = .no ∧
      ∃ c, check_5afeaa5b644d_50.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_5afeaa5b644d_50 e action
example : tests check_5afeaa5b644d_50 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第三十九条（节选）　违反本条例规定，有关法律、法规有规定的，按照相关规定进行处罚。
有外部责任规定时转引
-/
def check_f3a39d0f87f2_39 : Rule :=
  ⟨"违反本条例规定", "有关法律、法规", "有规定的", "按照相关规定进行处罚", none⟩
theorem rule_f3a39d0f87f2_39 (e : Evidence) (action : String) :
    (review check_f3a39d0f87f2_39 e = .refer check_f3a39d0f87f2_39.referral ↔
      ready check_f3a39d0f87f2_39 e ∧ e.provision check_f3a39d0f87f2_39.sources check_f3a39d0f87f2_39.criterion = .yes) ∧
    (review check_f3a39d0f87f2_39 e = .applyLocal action ↔ ready check_f3a39d0f87f2_39 e ∧
      e.provision check_f3a39d0f87f2_39.sources check_f3a39d0f87f2_39.criterion = .no ∧
      ∃ c, check_f3a39d0f87f2_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f3a39d0f87f2_39 e action
example : tests check_f3a39d0f87f2_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
