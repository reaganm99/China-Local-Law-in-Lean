import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第八条（节选）　住宅专项维修资金属于业主所有，专项用于住宅共用部位、共用设施设备保修期满后的维修和更新、改造，不得挪作他用。
禁止行为与对象同案核对
-/
def check_28d1f0f418bf_8 : Rule :=
  ⟨"住宅专项维修资金属于业主所有，专项用于住宅共用部位、共用设施设备保修期满后的维修和更新、改造，", .ban, none, "挪作", "他用"⟩
theorem rule_28d1f0f418bf_8 (e : Evidence) :
    review check_28d1f0f418bf_8 e = .fulfilled ∨ review check_28d1f0f418bf_8 e = .exercised ∨
      review check_28d1f0f418bf_8 e = .prohibited ↔ occurred check_28d1f0f418bf_8 e :=
  event_iff check_28d1f0f418bf_8 e
example : tests check_28d1f0f418bf_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第四条（节选）　农村自建房屋的新建、改建、扩建、翻建应当符合建设质量安全标准、相关规范和操作流程。
正向行为及其限定核对
-/
def check_853157b2be41_4 : Rule :=
  ⟨"农村自建房屋的新建、改建、扩建、翻建", .duty, none, "符合", "建设质量安全标准、相关规范和操作流程"⟩
theorem rule_853157b2be41_4 (e : Evidence) :
    review check_853157b2be41_4 e = .fulfilled ∨ review check_853157b2be41_4 e = .exercised ∨
      review check_853157b2be41_4 e = .prohibited ↔ occurred check_853157b2be41_4 e :=
  event_iff check_853157b2be41_4 e
example : tests check_853157b2be41_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第七条（节选）　建房人应当自觉接受乡（镇）人民政府和村民委员会的监督管理，
正向行为及其限定核对
-/
def check_853157b2be41_7 : Rule :=
  ⟨"建房人", .duty, (some "自觉"), "接受", "乡（镇）人民政府和村民委员会的监督管理"⟩
theorem rule_853157b2be41_7 (e : Evidence) :
    review check_853157b2be41_7 e = .fulfilled ∨ review check_853157b2be41_7 e = .exercised ∨
      review check_853157b2be41_7 e = .prohibited ↔ occurred check_853157b2be41_7 e :=
  event_iff check_853157b2be41_7 e
example : tests check_853157b2be41_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第五条（节选）　地方立法应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_88a1a68cbcbc_5 : Rule :=
  ⟨"地方立法", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_88a1a68cbcbc_5 (e : Evidence) :
    review check_88a1a68cbcbc_5 e = .fulfilled ∨ review check_88a1a68cbcbc_5 e = .exercised ∨
      review check_88a1a68cbcbc_5 e = .prohibited ↔ occurred check_88a1a68cbcbc_5 e :=
  event_iff check_88a1a68cbcbc_5 e
example : tests check_88a1a68cbcbc_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第三十四条（节选）　洗浴、洗车、制售饮用水、水上娱乐场所等从事经营服务用水的单位和个人，应当采用节约用水技术、设备和工艺，
正向行为及其限定核对
-/
def check_f00cbfab531b_34 : Rule :=
  ⟨"洗浴、洗车、制售饮用水、水上娱乐场所等从事经营服务用水的单位和个人，", .duty, none, "采用", "节约用水技术、设备和工艺"⟩
theorem rule_f00cbfab531b_34 (e : Evidence) :
    review check_f00cbfab531b_34 e = .fulfilled ∨ review check_f00cbfab531b_34 e = .exercised ∨
      review check_f00cbfab531b_34 e = .prohibited ↔ occurred check_f00cbfab531b_34 e :=
  event_iff check_f00cbfab531b_34 e
example : tests check_f00cbfab531b_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第二十一条（节选）　城市苗圃、草圃、花圃等生产绿地的建设，应当适应城市绿化建设的需要，
正向行为及其限定核对
-/
def check_6b9dbf899700_21 : Rule :=
  ⟨"城市苗圃、草圃、花圃等生产绿地的建设，", .duty, none, "适应", "城市绿化建设的需要"⟩
theorem rule_6b9dbf899700_21 (e : Evidence) :
    review check_6b9dbf899700_21 e = .fulfilled ∨ review check_6b9dbf899700_21 e = .exercised ∨
      review check_6b9dbf899700_21 e = .prohibited ↔ occurred check_6b9dbf899700_21 e :=
  event_iff check_6b9dbf899700_21 e
example : tests check_6b9dbf899700_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第十三条（节选）　禁煤区不得设立散煤销售网点，
禁止行为与对象同案核对
-/
def check_e7df511470a1_13 : Rule :=
  ⟨"禁煤区", .ban, none, "设立", "散煤销售网点"⟩
theorem rule_e7df511470a1_13 (e : Evidence) :
    review check_e7df511470a1_13 e = .fulfilled ∨ review check_e7df511470a1_13 e = .exercised ∨
      review check_e7df511470a1_13 e = .prohibited ↔ occurred check_e7df511470a1_13 e :=
  event_iff check_e7df511470a1_13 e
example : tests check_e7df511470a1_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第九条（节选）　新闻媒体应当宣传社会文明建设成就，
正向行为及其限定核对
-/
def check_4a9ba984cbda_9 : Rule :=
  ⟨"新闻媒体", .duty, none, "宣传", "社会文明建设成就"⟩
theorem rule_4a9ba984cbda_9 (e : Evidence) :
    review check_4a9ba984cbda_9 e = .fulfilled ∨ review check_4a9ba984cbda_9 e = .exercised ∨
      review check_4a9ba984cbda_9 e = .prohibited ↔ occurred check_4a9ba984cbda_9 e :=
  event_iff check_4a9ba984cbda_9 e
example : tests check_4a9ba984cbda_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第十五条（节选）　爱卫会应当督促相关成员单位，
正向行为及其限定核对
-/
def check_3ae52e018cc5_15 : Rule :=
  ⟨"爱卫会", .duty, none, "督促", "相关成员单位"⟩
theorem rule_3ae52e018cc5_15 (e : Evidence) :
    review check_3ae52e018cc5_15 e = .fulfilled ∨ review check_3ae52e018cc5_15 e = .exercised ∨
      review check_3ae52e018cc5_15 e = .prohibited ↔ occurred check_3ae52e018cc5_15 e :=
  event_iff check_3ae52e018cc5_15 e
example : tests check_3ae52e018cc5_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第二十九条（节选）　使用电动自行车从事物流、快递、外卖等配送活动的企业，应当依法建立健全内部交通安全管理制度，
正向行为及其限定核对
-/
def check_6d4f4192b9b5_29 : Rule :=
  ⟨"使用电动自行车从事物流、快递、外卖等配送活动的企业，", .duty, (some "依法"), "建立健全", "内部交通安全管理制度"⟩
theorem rule_6d4f4192b9b5_29 (e : Evidence) :
    review check_6d4f4192b9b5_29 e = .fulfilled ∨ review check_6d4f4192b9b5_29 e = .exercised ∨
      review check_6d4f4192b9b5_29 e = .prohibited ↔ occurred check_6d4f4192b9b5_29 e :=
  event_iff check_6d4f4192b9b5_29 e
example : tests check_6d4f4192b9b5_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第十五条（节选）　开发利用非物质文化遗产代表性项目，应当保持其核心内容、技艺手法、文化生态和文化风貌，
正向行为及其限定核对
-/
def check_3fc70492ab2d_15 : Rule :=
  ⟨"开发利用非物质文化遗产代表性项目，", .duty, none, "保持", "其核心内容、技艺手法、文化生态和文化风貌"⟩
theorem rule_3fc70492ab2d_15 (e : Evidence) :
    review check_3fc70492ab2d_15 e = .fulfilled ∨ review check_3fc70492ab2d_15 e = .exercised ∨
      review check_3fc70492ab2d_15 e = .prohibited ↔ occurred check_3fc70492ab2d_15 e :=
  event_iff check_3fc70492ab2d_15 e
example : tests check_3fc70492ab2d_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
