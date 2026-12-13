import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第六十三条（节选）　本条例施行后，本省出台的相关政策措施，有利于促进自贸试验区发展的，自贸试验区可以直接适用。
条件与规范方向核对
-/
def check_655c23a0381a_63 : Rule :=
  ⟨"本条例施行后，本省出台的相关政策措施，有利于促进自贸试验区发展", .condition, "自贸试验区", .option, "直接适用"⟩
theorem rule_655c23a0381a_63 (e : Evidence) :
    (review check_655c23a0381a_63 e = .missing ∨ review check_655c23a0381a_63 e = .prohibited) ↔
    conflict check_655c23a0381a_63 e := conflict_iff check_655c23a0381a_63 e
example : tests check_655c23a0381a_63 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第十一条（节选）　省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长因故不能担任职务时，根据主任会议的提名，分别从副省长、副主任、副院长、副检察长中决定代理的人选，提名的人选不是副省长、副主任、副院长、副检察长的，应当由主任会议提名，经常务委员会会议审议先任命其为副省长、副主任、副院长、副检察长，再决定其代理省长、代理主任、代理院长、代理检察长。
条件与规范方向核对
-/
def check_ed6cacded8fd_11 : Rule :=
  ⟨"省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长因故不能担任职务时，根据主任会议的提名，分别从副省长、副主任、副院长、副检察长中决定代理的人选，提名的人选不是副省长、副主任、副院长、副检察长", .condition, "", .duty, "由主任会议提名，经常务委员会会议审议先任命其为副省长、副主任、副院长、副检察长，再决定其代理省长、代理主任、代理院长、代理检察长"⟩
theorem rule_ed6cacded8fd_11 (e : Evidence) :
    (review check_ed6cacded8fd_11 e = .missing ∨ review check_ed6cacded8fd_11 e = .prohibited) ↔
    conflict check_ed6cacded8fd_11 e := conflict_iff check_ed6cacded8fd_11 e
example : tests check_ed6cacded8fd_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第六十三条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_e331197abdc3_63 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_e331197abdc3_63 (e : Evidence) :
    (review check_e331197abdc3_63 e = .missing ∨ review check_e331197abdc3_63 e = .prohibited) ↔
    conflict check_e331197abdc3_63 e := conflict_iff check_e331197abdc3_63 e
example : tests check_e331197abdc3_63 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第二十二条（节选）　以招标、拍卖、公开协商等方式承包农村土地，经依法登记取得土地承包经营权证或者林权证等证书的，其土地承包经营权可以依法采取转让、出租、入股、抵押或者其他方式流转。
条件与规范方向核对
-/
def check_178af47c225c_22 : Rule :=
  ⟨"以招标、拍卖、公开协商等方式承包农村土地，经依法登记取得土地承包经营权证或者林权证等证书", .condition, "其土地承包经营权", .option, "依法采取转让、出租、入股、抵押或者其他方式流转"⟩
theorem rule_178af47c225c_22 (e : Evidence) :
    (review check_178af47c225c_22 e = .missing ∨ review check_178af47c225c_22 e = .prohibited) ↔
    conflict check_178af47c225c_22 e := conflict_iff check_178af47c225c_22 e
example : tests check_178af47c225c_22 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第六十一条（节选）　违反本条例规定，供电企业中断供电，未按照规定程序事先告知电力用户，给用户造成损失的，应当依法承担赔偿责任。
条件与规范方向核对
-/
def check_7cba8fe9d43a_61 : Rule :=
  ⟨"违反本条例规定，供电企业中断供电，未按照规定程序事先告知电力用户，给用户造成损失", .condition, "", .duty, "依法承担赔偿责任"⟩
theorem rule_7cba8fe9d43a_61 (e : Evidence) :
    (review check_7cba8fe9d43a_61 e = .missing ∨ review check_7cba8fe9d43a_61 e = .prohibited) ↔
    conflict check_7cba8fe9d43a_61 e := conflict_iff check_7cba8fe9d43a_61 e
example : tests check_7cba8fe9d43a_61 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第六十七条（节选）　省外科学技术人员到本省工作的，其原专业技术职务任职资格以及获得的各种荣誉、称号应当予以承认，工龄连续计算。
条件与规范方向核对
-/
def check_cbd3cffa2f55_67 : Rule :=
  ⟨"省外科学技术人员到本省工作", .condition, "其原专业技术职务任职资格以及获得的各种荣誉、称号", .duty, "予以承认，工龄连续计算"⟩
theorem rule_cbd3cffa2f55_67 (e : Evidence) :
    (review check_cbd3cffa2f55_67 e = .missing ∨ review check_cbd3cffa2f55_67 e = .prohibited) ↔
    conflict check_cbd3cffa2f55_67 e := conflict_iff check_cbd3cffa2f55_67 e
example : tests check_cbd3cffa2f55_67 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第十五条（节选）　已成年且有独立生活能力的赡养人要求老年人给予经济资助的，老年人有权拒绝。
条件与规范方向核对
-/
def check_278e2a2c3dd0_15 : Rule :=
  ⟨"已成年且有独立生活能力的赡养人要求老年人给予经济资助", .condition, "老年人", .right, "拒绝"⟩
theorem rule_278e2a2c3dd0_15 (e : Evidence) :
    (review check_278e2a2c3dd0_15 e = .missing ∨ review check_278e2a2c3dd0_15 e = .prohibited) ↔
    conflict check_278e2a2c3dd0_15 e := conflict_iff check_278e2a2c3dd0_15 e
example : tests check_278e2a2c3dd0_15 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第十四条（节选）　在作出重大行政执法决定前，由本部门承担法制工作的机构对执法主体、执法权限、执法程序、事实认定、法律适用、执法文书等进行审核，未经法制审核或者审核未通过的，不得作出决定。
条件与规范方向核对
-/
def check_a9b7f9daf9b9_14 : Rule :=
  ⟨"在作出重大行政执法决定前，由本部门承担法制工作的机构对执法主体、执法权限、执法程序、事实认定、法律适用、执法文书等进行审核，未经法制审核或者审核未通过", .condition, "", .ban, "作出决定"⟩
theorem rule_a9b7f9daf9b9_14 (e : Evidence) :
    (review check_a9b7f9daf9b9_14 e = .missing ∨ review check_a9b7f9daf9b9_14 e = .prohibited) ↔
    conflict check_a9b7f9daf9b9_14 e := conflict_iff check_a9b7f9daf9b9_14 e
example : tests check_a9b7f9daf9b9_14 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第八条（节选）　对同一事项，在一个管理环节设定行政许可能够解决的，不得在多个管理环节分别设定行政许可。
条件与规范方向核对
-/
def check_2575c7f92102_8 : Rule :=
  ⟨"对同一事项，在一个管理环节设定行政许可能够解决", .condition, "", .ban, "在多个管理环节分别设定行政许可"⟩
theorem rule_2575c7f92102_8 (e : Evidence) :
    (review check_2575c7f92102_8 e = .missing ∨ review check_2575c7f92102_8 e = .prohibited) ↔
    conflict check_2575c7f92102_8 e := conflict_iff check_2575c7f92102_8 e
example : tests check_2575c7f92102_8 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第三十条（节选）　在经营活动中，发生商品量、服务量短缺的，销售者应当给用户、消费者补足缺量或者赔偿损失。
条件与规范方向核对
-/
def check_e319d6a5d829_30 : Rule :=
  ⟨"在经营活动中，发生商品量、服务量短缺", .condition, "销售者", .duty, "给用户、消费者补足缺量或者赔偿损失"⟩
theorem rule_e319d6a5d829_30 (e : Evidence) :
    (review check_e319d6a5d829_30 e = .missing ∨ review check_e319d6a5d829_30 e = .prohibited) ↔
    conflict check_e319d6a5d829_30 e := conflict_iff check_e319d6a5d829_30 e
example : tests check_e319d6a5d829_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
