import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第三条（节选）　公园事业发展应当体现公益性质，
正向行为及其限定核对
-/
def check_d5c8356ed507_3 : Rule :=
  ⟨"公园事业发展", .duty, none, "体现", "公益性质"⟩
theorem rule_d5c8356ed507_3 (e : Evidence) :
    review check_d5c8356ed507_3 e = .fulfilled ∨ review check_d5c8356ed507_3 e = .exercised ∨
      review check_d5c8356ed507_3 e = .prohibited ↔ occurred check_d5c8356ed507_3 e :=
  event_iff check_d5c8356ed507_3 e
example : tests check_d5c8356ed507_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第十五条（节选）　对已经建成的公园应当进行合理改造，
正向行为及其限定核对
-/
def check_d5c8356ed507_15 : Rule :=
  ⟨"对已经建成的公园", .duty, none, "进行", "合理改造"⟩
theorem rule_d5c8356ed507_15 (e : Evidence) :
    review check_d5c8356ed507_15 e = .fulfilled ∨ review check_d5c8356ed507_15 e = .exercised ∨
      review check_d5c8356ed507_15 e = .prohibited ↔ occurred check_d5c8356ed507_15 e :=
  event_iff check_d5c8356ed507_15 e
example : tests check_d5c8356ed507_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第十二条（节选）　北山生态环境保护和利用规划的编制，应当体现人与自然和谐相处、区域协调发展和经济社会全面进步的要求，
正向行为及其限定核对
-/
def check_1083206f7556_12 : Rule :=
  ⟨"北山生态环境保护和利用规划的编制，", .duty, none, "体现", "人与自然和谐相处、区域协调发展和经济社会全面进步的要求"⟩
theorem rule_1083206f7556_12 (e : Evidence) :
    review check_1083206f7556_12 e = .fulfilled ∨ review check_1083206f7556_12 e = .exercised ∨
      review check_1083206f7556_12 e = .prohibited ↔ occurred check_1083206f7556_12 e :=
  event_iff check_1083206f7556_12 e
example : tests check_1083206f7556_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第二十三条（节选）　北山范围内的文物古迹、宗教遗迹、古栈道遗址、古村镇等人文资源，应当保持其整体格局和空间形态，
正向行为及其限定核对
-/
def check_1083206f7556_23 : Rule :=
  ⟨"北山范围内的文物古迹、宗教遗迹、古栈道遗址、古村镇等人文资源，", .duty, none, "保持", "其整体格局和空间形态"⟩
theorem rule_1083206f7556_23 (e : Evidence) :
    review check_1083206f7556_23 e = .fulfilled ∨ review check_1083206f7556_23 e = .exercised ∨
      review check_1083206f7556_23 e = .prohibited ↔ occurred check_1083206f7556_23 e :=
  event_iff check_1083206f7556_23 e
example : tests check_1083206f7556_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第三十一条（节选）　北山范围内的村镇、旅游景区、农家乐经营集中区及其他单位应当优先选择电能、太阳能、水能、天然气、液化气、沼气等清洁能源。
正向行为及其限定核对
-/
def check_1083206f7556_31 : Rule :=
  ⟨"北山范围内的村镇、旅游景区、农家乐经营集中区及其他单位", .duty, (some "优先"), "选择", "电能、太阳能、水能、天然气、液化气、沼气等清洁能源"⟩
theorem rule_1083206f7556_31 (e : Evidence) :
    review check_1083206f7556_31 e = .fulfilled ∨ review check_1083206f7556_31 e = .exercised ∨
      review check_1083206f7556_31 e = .prohibited ↔ occurred check_1083206f7556_31 e :=
  event_iff check_1083206f7556_31 e
example : tests check_1083206f7556_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第三条（节选）　国土空间规划管理工作应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_ad3f4c51018f_3 : Rule :=
  ⟨"国土空间规划管理工作", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_ad3f4c51018f_3 (e : Evidence) :
    review check_ad3f4c51018f_3 e = .fulfilled ∨ review check_ad3f4c51018f_3 e = .exercised ∨
      review check_ad3f4c51018f_3 e = .prohibited ↔ occurred check_ad3f4c51018f_3 e :=
  event_iff check_ad3f4c51018f_3 e
example : tests check_ad3f4c51018f_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第八条（节选）　经依法批准的各类国土空间规划应当纳入国土空间基础信息平台。
正向行为及其限定核对
-/
def check_ad3f4c51018f_8 : Rule :=
  ⟨"经依法批准的各类国土空间规划", .duty, none, "纳入", "国土空间基础信息平台"⟩
theorem rule_ad3f4c51018f_8 (e : Evidence) :
    review check_ad3f4c51018f_8 e = .fulfilled ∨ review check_ad3f4c51018f_8 e = .exercised ∨
      review check_ad3f4c51018f_8 e = .prohibited ↔ occurred check_ad3f4c51018f_8 e :=
  event_iff check_ad3f4c51018f_8 e
example : tests check_ad3f4c51018f_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_2171a2ca3155_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_2171a2ca3155_4 (e : Evidence) :
    review check_2171a2ca3155_4 e = .fulfilled ∨ review check_2171a2ca3155_4 e = .exercised ∨
      review check_2171a2ca3155_4 e = .prohibited ↔ occurred check_2171a2ca3155_4 e :=
  event_iff check_2171a2ca3155_4 e
example : tests check_2171a2ca3155_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_2171a2ca3155_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_2171a2ca3155_5 (e : Evidence) :
    review check_2171a2ca3155_5 e = .fulfilled ∨ review check_2171a2ca3155_5 e = .exercised ∨
      review check_2171a2ca3155_5 e = .prohibited ↔ occurred check_2171a2ca3155_5 e :=
  event_iff check_2171a2ca3155_5 e
example : tests check_2171a2ca3155_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第二十八条（节选）　地方性法规草案与本市的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_2171a2ca3155_28 : Rule :=
  ⟨"地方性法规草案与本市的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_2171a2ca3155_28 (e : Evidence) :
    review check_2171a2ca3155_28 e = .fulfilled ∨ review check_2171a2ca3155_28 e = .exercised ∨
      review check_2171a2ca3155_28 e = .prohibited ↔ occurred check_2171a2ca3155_28 e :=
  event_iff check_2171a2ca3155_28 e
example : tests check_2171a2ca3155_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第三十条（节选）　任何单位和个人不得阻挠环境卫生设施的建设和改造，
禁止行为与对象同案核对
-/
def check_207f9aafe634_30 : Rule :=
  ⟨"任何单位和个人", .ban, none, "阻挠", "环境卫生设施的建设和改造"⟩
theorem rule_207f9aafe634_30 (e : Evidence) :
    review check_207f9aafe634_30 e = .fulfilled ∨ review check_207f9aafe634_30 e = .exercised ∨
      review check_207f9aafe634_30 e = .prohibited ↔ occurred check_207f9aafe634_30 e :=
  event_iff check_207f9aafe634_30 e
example : tests check_207f9aafe634_30 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第三十三条（节选）　沿街店铺和各类摊点经营者应当保持经营场所和周围环境干净整洁，
正向行为及其限定核对
-/
def check_207f9aafe634_33 : Rule :=
  ⟨"沿街店铺和各类摊点经营者", .duty, none, "保持", "经营场所和周围环境干净整洁"⟩
theorem rule_207f9aafe634_33 (e : Evidence) :
    review check_207f9aafe634_33 e = .fulfilled ∨ review check_207f9aafe634_33 e = .exercised ∨
      review check_207f9aafe634_33 e = .prohibited ↔ occurred check_207f9aafe634_33 e :=
  event_iff check_207f9aafe634_33 e
example : tests check_207f9aafe634_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第七条（节选）　城市绿化应当体现生态要求和地方特色，
正向行为及其限定核对
-/
def check_49d37d16ddd2_7 : Rule :=
  ⟨"城市绿化", .duty, none, "体现", "生态要求和地方特色"⟩
theorem rule_49d37d16ddd2_7 (e : Evidence) :
    review check_49d37d16ddd2_7 e = .fulfilled ∨ review check_49d37d16ddd2_7 e = .exercised ∨
      review check_49d37d16ddd2_7 e = .prohibited ↔ occurred check_49d37d16ddd2_7 e :=
  event_iff check_49d37d16ddd2_7 e
example : tests check_49d37d16ddd2_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第二十条（节选）　公园绿地的建设，应当体现地域、历史、文化特色，
正向行为及其限定核对
-/
def check_49d37d16ddd2_20 : Rule :=
  ⟨"公园绿地的建设，", .duty, none, "体现", "地域、历史、文化特色"⟩
theorem rule_49d37d16ddd2_20 (e : Evidence) :
    review check_49d37d16ddd2_20 e = .fulfilled ∨ review check_49d37d16ddd2_20 e = .exercised ∨
      review check_49d37d16ddd2_20 e = .prohibited ↔ occurred check_49d37d16ddd2_20 e :=
  event_iff check_49d37d16ddd2_20 e
example : tests check_49d37d16ddd2_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第三十七条（节选）　进入大沙河水域的船舶应当使用符合国家标准的清洁低碳能源，
正向行为及其限定核对
-/
def check_dbc64dfbe1ad_37 : Rule :=
  ⟨"进入大沙河水域的船舶", .duty, none, "使用", "符合国家标准的清洁低碳能源"⟩
theorem rule_dbc64dfbe1ad_37 (e : Evidence) :
    review check_dbc64dfbe1ad_37 e = .fulfilled ∨ review check_dbc64dfbe1ad_37 e = .exercised ∨
      review check_dbc64dfbe1ad_37 e = .prohibited ↔ occurred check_dbc64dfbe1ad_37 e :=
  event_iff check_dbc64dfbe1ad_37 e
example : tests check_dbc64dfbe1ad_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第二十六条（节选）　已经分类投放的生活垃圾，应当进行分类收集、分类运输。
正向行为及其限定核对
-/
def check_a155eacb85eb_26 : Rule :=
  ⟨"已经分类投放的生活垃圾，", .duty, none, "进行", "分类收集、分类运输"⟩
theorem rule_a155eacb85eb_26 (e : Evidence) :
    review check_a155eacb85eb_26 e = .fulfilled ∨ review check_a155eacb85eb_26 e = .exercised ∨
      review check_a155eacb85eb_26 e = .prohibited ↔ occurred check_a155eacb85eb_26 e :=
  event_iff check_a155eacb85eb_26 e
example : tests check_a155eacb85eb_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
