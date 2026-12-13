import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_d463517bf8b4_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_d463517bf8b4_5 (e : Evidence) :
    review check_d463517bf8b4_5 e = .fulfilled ∨ review check_d463517bf8b4_5 e = .exercised ∨
      review check_d463517bf8b4_5 e = .prohibited ↔ occurred check_d463517bf8b4_5 e :=
  event_iff check_d463517bf8b4_5 e
example : tests check_d463517bf8b4_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第六条（节选）　地方立法应当体现人民意志，
正向行为及其限定核对
-/
def check_d463517bf8b4_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民意志"⟩
theorem rule_d463517bf8b4_6 (e : Evidence) :
    review check_d463517bf8b4_6 e = .fulfilled ∨ review check_d463517bf8b4_6 e = .exercised ∨
      review check_d463517bf8b4_6 e = .prohibited ↔ occurred check_d463517bf8b4_6 e :=
  event_iff check_d463517bf8b4_6 e
example : tests check_d463517bf8b4_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第七条（节选）　地方立法应当适应经济社会发展和全面深化改革的要求，
正向行为及其限定核对
-/
def check_d463517bf8b4_7 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "经济社会发展和全面深化改革的要求"⟩
theorem rule_d463517bf8b4_7 (e : Evidence) :
    review check_d463517bf8b4_7 e = .fulfilled ∨ review check_d463517bf8b4_7 e = .exercised ∨
      review check_d463517bf8b4_7 e = .prohibited ↔ occurred check_d463517bf8b4_7 e :=
  event_iff check_d463517bf8b4_7 e
example : tests check_d463517bf8b4_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_d463517bf8b4_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_d463517bf8b4_9 (e : Evidence) :
    review check_d463517bf8b4_9 e = .fulfilled ∨ review check_d463517bf8b4_9 e = .exercised ∨
      review check_d463517bf8b4_9 e = .prohibited ↔ occurred check_d463517bf8b4_9 e :=
  event_iff check_d463517bf8b4_9 e
example : tests check_d463517bf8b4_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第二十三条（节选）　在传统地方戏剧活跃的乡村建设村级公共文化服务平台时应当建设简易戏台。
正向行为及其限定核对
-/
def check_4b4f180cab7f_23 : Rule :=
  ⟨"在传统地方戏剧活跃的乡村建设村级公共文化服务平台时", .duty, none, "建设", "简易戏台"⟩
theorem rule_4b4f180cab7f_23 (e : Evidence) :
    review check_4b4f180cab7f_23 e = .fulfilled ∨ review check_4b4f180cab7f_23 e = .exercised ∨
      review check_4b4f180cab7f_23 e = .prohibited ↔ occurred check_4b4f180cab7f_23 e :=
  event_iff check_4b4f180cab7f_23 e
example : tests check_4b4f180cab7f_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第四条（节选）　城市景观风貌保护应当体现自然人文和谐共融的理念，
正向行为及其限定核对
-/
def check_cff42ec3936d_4 : Rule :=
  ⟨"城市景观风貌保护", .duty, none, "体现", "自然人文和谐共融的理念"⟩
theorem rule_cff42ec3936d_4 (e : Evidence) :
    review check_cff42ec3936d_4 e = .fulfilled ∨ review check_cff42ec3936d_4 e = .exercised ∨
      review check_cff42ec3936d_4 e = .prohibited ↔ occurred check_cff42ec3936d_4 e :=
  event_iff check_cff42ec3936d_4 e
example : tests check_cff42ec3936d_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第十五条（节选）　建筑色彩应当符合城市景观风貌管控要求，
正向行为及其限定核对
-/
def check_cff42ec3936d_15 : Rule :=
  ⟨"建筑色彩", .duty, none, "符合", "城市景观风貌管控要求"⟩
theorem rule_cff42ec3936d_15 (e : Evidence) :
    review check_cff42ec3936d_15 e = .fulfilled ∨ review check_cff42ec3936d_15 e = .exercised ∨
      review check_cff42ec3936d_15 e = .prohibited ↔ occurred check_cff42ec3936d_15 e :=
  event_iff check_cff42ec3936d_15 e
example : tests check_cff42ec3936d_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第十九条（节选）　城市临街建（构）筑物立面应当保持整洁、完好，
正向行为及其限定核对
-/
def check_cff42ec3936d_19 : Rule :=
  ⟨"城市临街建（构）筑物立面", .duty, none, "保持", "整洁、完好"⟩
theorem rule_cff42ec3936d_19 (e : Evidence) :
    review check_cff42ec3936d_19 e = .fulfilled ∨ review check_cff42ec3936d_19 e = .exercised ∨
      review check_cff42ec3936d_19 e = .prohibited ↔ occurred check_cff42ec3936d_19 e :=
  event_iff check_cff42ec3936d_19 e
example : tests check_cff42ec3936d_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第三十一条（节选）　印象嘉陵江湿地公园、黄金江岸公园、缤纷水岸湿地公园、清泉公园、双女石公园、西河体育公园、南门坝公园、猪山公园、朱凤寺公园、嘉陵江青居曲流、西河景观长廊等滨水绿地应当纳入城市景观风貌保护专项规划予以保护；
正向行为及其限定核对
-/
def check_cff42ec3936d_31 : Rule :=
  ⟨"印象嘉陵江湿地公园、黄金江岸公园、缤纷水岸湿地公园、清泉公园、双女石公园、西河体育公园、南门坝公园、猪山公园、朱凤寺公园、嘉陵江青居曲流、西河景观长廊等滨水绿地", .duty, none, "纳入", "城市景观风貌保护专项规划予以保护"⟩
theorem rule_cff42ec3936d_31 (e : Evidence) :
    review check_cff42ec3936d_31 e = .fulfilled ∨ review check_cff42ec3936d_31 e = .exercised ∨
      review check_cff42ec3936d_31 e = .prohibited ↔ occurred check_cff42ec3936d_31 e :=
  event_iff check_cff42ec3936d_31 e
example : tests check_cff42ec3936d_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第三十九条（节选）　城市绿地的设计和建设应当符合绿地功能要求，
正向行为及其限定核对
-/
def check_cff42ec3936d_39 : Rule :=
  ⟨"城市绿地的设计和建设", .duty, none, "符合", "绿地功能要求"⟩
theorem rule_cff42ec3936d_39 (e : Evidence) :
    review check_cff42ec3936d_39 e = .fulfilled ∨ review check_cff42ec3936d_39 e = .exercised ∨
      review check_cff42ec3936d_39 e = .prohibited ↔ occurred check_cff42ec3936d_39 e :=
  event_iff check_cff42ec3936d_39 e
example : tests check_cff42ec3936d_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第四十七条（节选）　南充历史文化街区保护应当符合城市景观风貌保护管控要求，
正向行为及其限定核对
-/
def check_cff42ec3936d_47 : Rule :=
  ⟨"南充历史文化街区保护", .duty, none, "符合", "城市景观风貌保护管控要求"⟩
theorem rule_cff42ec3936d_47 (e : Evidence) :
    review check_cff42ec3936d_47 e = .fulfilled ∨ review check_cff42ec3936d_47 e = .exercised ∨
      review check_cff42ec3936d_47 e = .prohibited ↔ occurred check_cff42ec3936d_47 e :=
  event_iff check_cff42ec3936d_47 e
example : tests check_cff42ec3936d_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第十三条（节选）　责任区的责任人应当确定专人进行清扫保洁，
正向行为及其限定核对
-/
def check_421bb1e539e8_13 : Rule :=
  ⟨"责任区的责任人", .duty, none, "确定", "专人进行清扫保洁"⟩
theorem rule_421bb1e539e8_13 (e : Evidence) :
    review check_421bb1e539e8_13 e = .fulfilled ∨ review check_421bb1e539e8_13 e = .exercised ∨
      review check_421bb1e539e8_13 e = .prohibited ↔ occurred check_421bb1e539e8_13 e :=
  event_iff check_421bb1e539e8_13 e
example : tests check_421bb1e539e8_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第十七条（节选）　城镇道路上行驶的车辆应当保持车身整洁，
正向行为及其限定核对
-/
def check_421bb1e539e8_17 : Rule :=
  ⟨"城镇道路上行驶的车辆", .duty, none, "保持", "车身整洁"⟩
theorem rule_421bb1e539e8_17 (e : Evidence) :
    review check_421bb1e539e8_17 e = .fulfilled ∨ review check_421bb1e539e8_17 e = .exercised ∨
      review check_421bb1e539e8_17 e = .prohibited ↔ occurred check_421bb1e539e8_17 e :=
  event_iff check_421bb1e539e8_17 e
example : tests check_421bb1e539e8_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第二十九条（节选）　从事餐厨废弃物处置活动的单位，其转运餐厨废弃物的集散点、储存场地及设施应当符合环境卫生要求。
正向行为及其限定核对
-/
def check_421bb1e539e8_29 : Rule :=
  ⟨"从事餐厨废弃物处置活动的单位，其转运餐厨废弃物的集散点、储存场地及设施", .duty, none, "符合", "环境卫生要求"⟩
theorem rule_421bb1e539e8_29 (e : Evidence) :
    review check_421bb1e539e8_29 e = .fulfilled ∨ review check_421bb1e539e8_29 e = .exercised ∨
      review check_421bb1e539e8_29 e = .prohibited ↔ occurred check_421bb1e539e8_29 e :=
  event_iff check_421bb1e539e8_29 e
example : tests check_421bb1e539e8_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第八条（节选）　编制或者修编国土空间总体规划、详细规划以及道路、绿地、水系、排水防涝等相关专项规划，应当贯彻海绵城市理念，
正向行为及其限定核对
-/
def check_5e3af66f11c0_8 : Rule :=
  ⟨"编制或者修编国土空间总体规划、详细规划以及道路、绿地、水系、排水防涝等相关专项规划，", .duty, none, "贯彻", "海绵城市理念"⟩
theorem rule_5e3af66f11c0_8 (e : Evidence) :
    review check_5e3af66f11c0_8 e = .fulfilled ∨ review check_5e3af66f11c0_8 e = .exercised ∨
      review check_5e3af66f11c0_8 e = .prohibited ↔ occurred check_5e3af66f11c0_8 e :=
  event_iff check_5e3af66f11c0_8 e
example : tests check_5e3af66f11c0_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第十四条（节选）　发展和改革部门审批或者核准建设项目，应当督促建设单位在项目建议书、可行性研究报告或者项目申请报告中包含海绵设施建设内容，
正向行为及其限定核对
-/
def check_5e3af66f11c0_14 : Rule :=
  ⟨"发展和改革部门审批或者核准建设项目，", .duty, none, "督促", "建设单位在项目建议书、可行性研究报告或者项目申请报告中包含海绵设施建设内容"⟩
theorem rule_5e3af66f11c0_14 (e : Evidence) :
    review check_5e3af66f11c0_14 e = .fulfilled ∨ review check_5e3af66f11c0_14 e = .exercised ∨
      review check_5e3af66f11c0_14 e = .prohibited ↔ occurred check_5e3af66f11c0_14 e :=
  event_iff check_5e3af66f11c0_14 e
example : tests check_5e3af66f11c0_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当依法使用红色资源保护传承的上级专项补助资金、本级预算专项资金、社会捐赠资金和其他依法筹集的资金，
正向行为及其限定核对
-/
def check_fc50e20508c1_22 : Rule :=
  ⟨"市、县（市、区）人民政府", .duty, (some "依法"), "使用", "红色资源保护传承的上级专项补助资金、本级预算专项资金、社会捐赠资金和其他依法筹集的资金"⟩
theorem rule_fc50e20508c1_22 (e : Evidence) :
    review check_fc50e20508c1_22 e = .fulfilled ∨ review check_fc50e20508c1_22 e = .exercised ∨
      review check_fc50e20508c1_22 e = .prohibited ↔ occurred check_fc50e20508c1_22 e :=
  event_iff check_fc50e20508c1_22 e
example : tests check_fc50e20508c1_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
