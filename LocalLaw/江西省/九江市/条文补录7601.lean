import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第二十二条（节选）　新建、改建、扩建必要的基础设施或者公共服务设施的，应当符合保护图则要求，
正向行为及其限定核对
-/
def check_7f35c026810a_22 : Rule :=
  ⟨"新建、改建、扩建必要的基础设施或者公共服务设施的，", .duty, none, "符合", "保护图则要求"⟩
theorem rule_7f35c026810a_22 (e : Evidence) :
    review check_7f35c026810a_22 e = .fulfilled ∨ review check_7f35c026810a_22 e = .exercised ∨
      review check_7f35c026810a_22 e = .prohibited ↔ occurred check_7f35c026810a_22 e :=
  event_iff check_7f35c026810a_22 e
example : tests check_7f35c026810a_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第十四条（节选）　公共文化设施的种类、数量、规模和布局，应当结合当地经济社会发展水平、人口状况、环境条件、文化特色以及公共文化事业发展的需要统筹确定。
正向行为及其限定核对
-/
def check_dc5044daa8a9_14 : Rule :=
  ⟨"公共文化设施的种类、数量、规模和布局，", .duty, none, "结合", "当地经济社会发展水平、人口状况、环境条件、文化特色以及公共文化事业发展的需要统筹确定"⟩
theorem rule_dc5044daa8a9_14 (e : Evidence) :
    review check_dc5044daa8a9_14 e = .fulfilled ∨ review check_dc5044daa8a9_14 e = .exercised ∨
      review check_dc5044daa8a9_14 e = .prohibited ↔ occurred check_dc5044daa8a9_14 e :=
  event_iff check_dc5044daa8a9_14 e
example : tests check_dc5044daa8a9_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第十四条（节选）　临街建筑物楼顶不得堆放杂物，
禁止行为与对象同案核对
-/
def check_61f000019b6e_14 : Rule :=
  ⟨"临街建筑物楼顶", .ban, none, "堆放", "杂物"⟩
theorem rule_61f000019b6e_14 (e : Evidence) :
    review check_61f000019b6e_14 e = .fulfilled ∨ review check_61f000019b6e_14 e = .exercised ∨
      review check_61f000019b6e_14 e = .prohibited ↔ occurred check_61f000019b6e_14 e :=
  event_iff check_61f000019b6e_14 e
example : tests check_61f000019b6e_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第二十条（节选）　设置的户外广告、霓虹灯、电子显示牌、标语牌、灯箱、画廊、橱窗等设施应当保持完好、整洁、美观、安全，
正向行为及其限定核对
-/
def check_61f000019b6e_20 : Rule :=
  ⟨"设置的户外广告、霓虹灯、电子显示牌、标语牌、灯箱、画廊、橱窗等设施", .duty, none, "保持", "完好、整洁、美观、安全"⟩
theorem rule_61f000019b6e_20 (e : Evidence) :
    review check_61f000019b6e_20 e = .fulfilled ∨ review check_61f000019b6e_20 e = .exercised ∨
      review check_61f000019b6e_20 e = .prohibited ↔ occurred check_61f000019b6e_20 e :=
  event_iff check_61f000019b6e_20 e
example : tests check_61f000019b6e_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第三十三条（节选）　在城市道路及周边依法施划停车泊位应当符合道路交通标志和标线规范，
正向行为及其限定核对
-/
def check_61f000019b6e_33 : Rule :=
  ⟨"在城市道路及周边依法施划停车泊位", .duty, none, "符合", "道路交通标志和标线规范"⟩
theorem rule_61f000019b6e_33 (e : Evidence) :
    review check_61f000019b6e_33 e = .fulfilled ∨ review check_61f000019b6e_33 e = .exercised ∨
      review check_61f000019b6e_33 e = .prohibited ↔ occurred check_61f000019b6e_33 e :=
  event_iff check_61f000019b6e_33 e
example : tests check_61f000019b6e_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第三十六条（节选）　在建建筑物应当采用密目式安全网封闭，
正向行为及其限定核对
-/
def check_61f000019b6e_36 : Rule :=
  ⟨"在建建筑物", .duty, none, "采用", "密目式安全网封闭"⟩
theorem rule_61f000019b6e_36 (e : Evidence) :
    review check_61f000019b6e_36 e = .fulfilled ∨ review check_61f000019b6e_36 e = .exercised ∨
      review check_61f000019b6e_36 e = .prohibited ↔ occurred check_61f000019b6e_36 e :=
  event_iff check_61f000019b6e_36 e
example : tests check_61f000019b6e_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第四十一条（节选）　绿化管理单位应当保持城市公园绿地的整洁美观，
正向行为及其限定核对
-/
def check_61f000019b6e_41 : Rule :=
  ⟨"绿化管理单位", .duty, none, "保持", "城市公园绿地的整洁美观"⟩
theorem rule_61f000019b6e_41 (e : Evidence) :
    review check_61f000019b6e_41 e = .fulfilled ∨ review check_61f000019b6e_41 e = .exercised ∨
      review check_61f000019b6e_41 e = .prohibited ↔ occurred check_61f000019b6e_41 e :=
  event_iff check_61f000019b6e_41 e
example : tests check_61f000019b6e_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第二十五条（节选）　符合电动摩托车国家标准、列入国家机动车产品公告的电动摩托车，应当进行机动车登记挂牌，
正向行为及其限定核对
-/
def check_b8255bb92e67_25 : Rule :=
  ⟨"符合电动摩托车国家标准、列入国家机动车产品公告的电动摩托车，", .duty, none, "进行", "机动车登记挂牌"⟩
theorem rule_b8255bb92e67_25 (e : Evidence) :
    review check_b8255bb92e67_25 e = .fulfilled ∨ review check_b8255bb92e67_25 e = .exercised ∨
      review check_b8255bb92e67_25 e = .prohibited ↔ occurred check_b8255bb92e67_25 e :=
  event_iff check_b8255bb92e67_25 e
example : tests check_b8255bb92e67_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第三十条（节选）　在电子商务平台上购买的电动车，应当符合国家标准，
正向行为及其限定核对
-/
def check_b8255bb92e67_30 : Rule :=
  ⟨"在电子商务平台上购买的电动车，", .duty, none, "符合", "国家标准"⟩
theorem rule_b8255bb92e67_30 (e : Evidence) :
    review check_b8255bb92e67_30 e = .fulfilled ∨ review check_b8255bb92e67_30 e = .exercised ∨
      review check_b8255bb92e67_30 e = .prohibited ↔ occurred check_b8255bb92e67_30 e :=
  event_iff check_b8255bb92e67_30 e
example : tests check_b8255bb92e67_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第十二条（节选）　3.旅游从业者应当提高专业素质，
正向行为及其限定核对
-/
def check_d3719e2a9378_12 : Rule :=
  ⟨"3.旅游从业者", .duty, none, "提高", "专业素质"⟩
theorem rule_d3719e2a9378_12 (e : Evidence) :
    review check_d3719e2a9378_12 e = .fulfilled ∨ review check_d3719e2a9378_12 e = .exercised ∨
      review check_d3719e2a9378_12 e = .prohibited ↔ occurred check_d3719e2a9378_12 e :=
  event_iff check_d3719e2a9378_12 e
example : tests check_d3719e2a9378_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第二十六条（节选）　报刊、广播、电视、网络媒体、移动客户端、户外广告设施等媒介应当宣传文明行为规范和文明行为先进事迹，
正向行为及其限定核对
-/
def check_d3719e2a9378_26 : Rule :=
  ⟨"报刊、广播、电视、网络媒体、移动客户端、户外广告设施等媒介", .duty, none, "宣传", "文明行为规范和文明行为先进事迹"⟩
theorem rule_d3719e2a9378_26 (e : Evidence) :
    review check_d3719e2a9378_26 e = .fulfilled ∨ review check_d3719e2a9378_26 e = .exercised ∨
      review check_d3719e2a9378_26 e = .prohibited ↔ occurred check_d3719e2a9378_26 e :=
  event_iff check_d3719e2a9378_26 e
example : tests check_d3719e2a9378_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第四十一条（节选）　物业服务人应当服从政府统一指挥，
正向行为及其限定核对
-/
def check_5bcb7bb5ae93_41 : Rule :=
  ⟨"物业服务人", .duty, none, "服从", "政府统一指挥"⟩
theorem rule_5bcb7bb5ae93_41 (e : Evidence) :
    review check_5bcb7bb5ae93_41 e = .fulfilled ∨ review check_5bcb7bb5ae93_41 e = .exercised ∨
      review check_5bcb7bb5ae93_41 e = .prohibited ↔ occurred check_5bcb7bb5ae93_41 e :=
  event_iff check_5bcb7bb5ae93_41 e
example : tests check_5bcb7bb5ae93_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
