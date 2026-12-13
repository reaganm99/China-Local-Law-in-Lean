import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第十八条（节选）　除法律、行政法规或者国务院另有规定外，不得对自贸试验区企业设置检查和评比项目。
禁止事项明示除外核对
-/
def check_ad3144615eaa_18 : Rule :=
  ⟨"", .ban, "对自贸试验区企业设置检查和评比项目", "法律、行政法规或者国务院另有规定"⟩
theorem rule_ad3144615eaa_18 (e : Evidence) :
    (review check_ad3144615eaa_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_ad3144615eaa_18.exception = .yes) ∧
    (review check_ad3144615eaa_18 e = ordinary check_ad3144615eaa_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_ad3144615eaa_18.exception = .no ∧ e.happened check_ad3144615eaa_18.action = .yes) :=
  ⟨exception_iff check_ad3144615eaa_18 e, main_iff check_ad3144615eaa_18 e⟩
example : tests check_ad3144615eaa_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第十三条（节选）　提请省人民代表大会常务委员会讨论、决定重大事项的议案或者报告，以及提请省人民代表大会常务委员会审议的重大决策，应当在省人民代表大会常务委员会举行会议的二十日前报送省人民代表大会常务委员会。特殊情况经主任会议同意的除外。
义务事项明示除外核对
-/
def check_efa39aeb7dc5_13 : Rule :=
  ⟨"提请省人民代表大会常务委员会讨论、决定重大事项的议案或者报告，以及提请省人民代表大会常务委员会审议的重大决策，", .duty, "在省人民代表大会常务委员会举行会议的二十日前报送省人民代表大会常务委员会", "特殊情况经主任会议同意的"⟩
theorem rule_efa39aeb7dc5_13 (e : Evidence) :
    (review check_efa39aeb7dc5_13 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_efa39aeb7dc5_13.exception = .yes) ∧
    (review check_efa39aeb7dc5_13 e = ordinary check_efa39aeb7dc5_13.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_efa39aeb7dc5_13.exception = .no ∧ e.happened check_efa39aeb7dc5_13.action = .yes) :=
  ⟨exception_iff check_efa39aeb7dc5_13 e, main_iff check_efa39aeb7dc5_13 e⟩
example : tests check_efa39aeb7dc5_13 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第二十八条（节选）　除法律、行政法规规定外，政务服务部门提供政务服务不得收取任何费用。
禁止事项明示除外核对
-/
def check_30b9508c6962_28 : Rule :=
  ⟨"政务服务部门提供政务服务", .ban, "收取任何费用", "法律、行政法规规定"⟩
theorem rule_30b9508c6962_28 (e : Evidence) :
    (review check_30b9508c6962_28 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_30b9508c6962_28.exception = .yes) ∧
    (review check_30b9508c6962_28 e = ordinary check_30b9508c6962_28.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_30b9508c6962_28.exception = .no ∧ e.happened check_30b9508c6962_28.action = .yes) :=
  ⟨exception_iff check_30b9508c6962_28 e, main_iff check_30b9508c6962_28 e⟩
example : tests check_30b9508c6962_28 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文节选
第十四条（节选）　除《中华人民共和国法律援助法》规定的情形外，其他适用普通程序审理的刑事案件，被告人没有委托辩护人的，人民法院应当通知法律援助机构指派律师担任辩护人。
义务事项明示除外核对
-/
def check_7debec27dd99_14 : Rule :=
  ⟨"其他适用普通程序审理的刑事案件，被告人没有委托辩护人的，人民法院", .duty, "通知法律援助机构指派律师担任辩护人", "《中华人民共和国法律援助法》规定的情形"⟩
theorem rule_7debec27dd99_14 (e : Evidence) :
    (review check_7debec27dd99_14 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_7debec27dd99_14.exception = .yes) ∧
    (review check_7debec27dd99_14 e = ordinary check_7debec27dd99_14.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_7debec27dd99_14.exception = .no ∧ e.happened check_7debec27dd99_14.action = .yes) :=
  ⟨exception_iff check_7debec27dd99_14 e, main_iff check_7debec27dd99_14 e⟩
example : tests check_7debec27dd99_14 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第十条（节选）　消费者通过邮购、电视电话销售、网络销售、上门推销等无店铺销售形式购买商品的，在取得商品七日内未开封的，可以无理由退货。但商品的保质期短于七日的除外。
可选事项明示除外核对
-/
def check_4ba3cd5029e6_10 : Rule :=
  ⟨"消费者通过邮购、电视电话销售、网络销售、上门推销等无店铺销售形式购买商品的，在取得商品七日内未开封的，", .option, "无理由退货", "商品的保质期短于七日的"⟩
theorem rule_4ba3cd5029e6_10 (e : Evidence) :
    (review check_4ba3cd5029e6_10 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_4ba3cd5029e6_10.exception = .yes) ∧
    (review check_4ba3cd5029e6_10 e = ordinary check_4ba3cd5029e6_10.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_4ba3cd5029e6_10.exception = .no ∧ e.happened check_4ba3cd5029e6_10.action = .yes) :=
  ⟨exception_iff check_4ba3cd5029e6_10 e, main_iff check_4ba3cd5029e6_10 e⟩
example : tests check_4ba3cd5029e6_10 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第四十二条（节选）　承租人应当承担日常燃气使用安全责任。房屋租赁合同另有约定的除外。
义务事项明示除外核对
-/
def check_ce5c5d4d2554_42 : Rule :=
  ⟨"承租人", .duty, "承担日常燃气使用安全责任", "房屋租赁合同另有约定的"⟩
theorem rule_ce5c5d4d2554_42 (e : Evidence) :
    (review check_ce5c5d4d2554_42 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_ce5c5d4d2554_42.exception = .yes) ∧
    (review check_ce5c5d4d2554_42 e = ordinary check_ce5c5d4d2554_42.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_ce5c5d4d2554_42.exception = .no ∧ e.happened check_ce5c5d4d2554_42.action = .yes) :=
  ⟨exception_iff check_ce5c5d4d2554_42 e, main_iff check_ce5c5d4d2554_42 e⟩
example : tests check_ce5c5d4d2554_42 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第十七条（节选）　科研、教学单位从事以经营、销售为目的的蚕种生产应当申领生产许可证，但从事以科研、教学为目的的蚕种生产除外。
义务事项明示除外核对
-/
def check_d25c6b33b03c_17 : Rule :=
  ⟨"科研、教学单位从事以经营、销售为目的的蚕种生产", .duty, "申领生产许可证", "从事以科研、教学为目的的蚕种生产"⟩
theorem rule_d25c6b33b03c_17 (e : Evidence) :
    (review check_d25c6b33b03c_17 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d25c6b33b03c_17.exception = .yes) ∧
    (review check_d25c6b33b03c_17 e = ordinary check_d25c6b33b03c_17.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d25c6b33b03c_17.exception = .no ∧ e.happened check_d25c6b33b03c_17.action = .yes) :=
  ⟨exception_iff check_d25c6b33b03c_17 e, main_iff check_d25c6b33b03c_17 e⟩
example : tests check_d25c6b33b03c_17 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第十八条（节选）　禁止在赤水河干流岸线一公里范围内新建、改建、扩建尾矿库；但是以提升安全、生态环境保护水平为目的的改建除外。
禁止事项明示除外核对
-/
def check_f328f43bb027_18 : Rule :=
  ⟨"", .ban, "在赤水河干流岸线一公里范围内新建、改建、扩建尾矿库", "以提升安全、生态环境保护水平为目的的改建"⟩
theorem rule_f328f43bb027_18 (e : Evidence) :
    (review check_f328f43bb027_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f328f43bb027_18.exception = .yes) ∧
    (review check_f328f43bb027_18 e = ordinary check_f328f43bb027_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f328f43bb027_18.exception = .no ∧ e.happened check_f328f43bb027_18.action = .yes) :=
  ⟨exception_iff check_f328f43bb027_18 e, main_iff check_f328f43bb027_18 e⟩
example : tests check_f328f43bb027_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第五十九条（节选）　未取得食品经营许可或者备案的，不得从事网络食品经营活动。法律、法规规定不需要办理许可或者备案的除外。
禁止事项明示除外核对
-/
def check_d040942681ff_59 : Rule :=
  ⟨"未取得食品经营许可或者备案的，", .ban, "从事网络食品经营活动", "法律、法规规定不需要办理许可或者备案的"⟩
theorem rule_d040942681ff_59 (e : Evidence) :
    (review check_d040942681ff_59 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d040942681ff_59.exception = .yes) ∧
    (review check_d040942681ff_59 e = ordinary check_d040942681ff_59.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d040942681ff_59.exception = .no ∧ e.happened check_d040942681ff_59.action = .yes) :=
  ⟨exception_iff check_d040942681ff_59 e, main_iff check_d040942681ff_59 e⟩
example : tests check_d040942681ff_59 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
