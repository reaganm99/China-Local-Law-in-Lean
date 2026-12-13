import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第三十四条（节选）　对无生活来源、丧失劳动能力、生活困难的归侨、侨眷，开发区应当予以适当救助。
正向行为及其限定核对
-/
def check_da0d7566ae59_34 : Rule :=
  ⟨"对无生活来源、丧失劳动能力、生活困难的归侨、侨眷，开发区", .duty, none, "予以", "适当救助"⟩
theorem rule_da0d7566ae59_34 (e : Evidence) :
    review check_da0d7566ae59_34 e = .fulfilled ∨ review check_da0d7566ae59_34 e = .exercised ∨
      review check_da0d7566ae59_34 e = .prohibited ↔ occurred check_da0d7566ae59_34 e :=
  event_iff check_da0d7566ae59_34 e
example : tests check_da0d7566ae59_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第七条（节选）　农村中小学校、幼儿园专项规划应当纳入镇规划、乡规划和村庄规划。
正向行为及其限定核对
-/
def check_b0480dd66ff8_7 : Rule :=
  ⟨"农村中小学校、幼儿园专项规划", .duty, none, "纳入", "镇规划、乡规划和村庄规划"⟩
theorem rule_b0480dd66ff8_7 (e : Evidence) :
    review check_b0480dd66ff8_7 e = .fulfilled ∨ review check_b0480dd66ff8_7 e = .exercised ∨
      review check_b0480dd66ff8_7 e = .prohibited ↔ occurred check_b0480dd66ff8_7 e :=
  event_iff check_b0480dd66ff8_7 e
example : tests check_b0480dd66ff8_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第十一条（节选）　2．每7000—12000人口区域内应当规划设置一所18—30个班规模的小学；
正向行为及其限定核对
-/
def check_b0480dd66ff8_11 : Rule :=
  ⟨"2．每7000—12000人口区域内", .duty, none, "规划", "设置一所18—30个班规模的小学"⟩
theorem rule_b0480dd66ff8_11 (e : Evidence) :
    review check_b0480dd66ff8_11 e = .fulfilled ∨ review check_b0480dd66ff8_11 e = .exercised ∨
      review check_b0480dd66ff8_11 e = .prohibited ↔ occurred check_b0480dd66ff8_11 e :=
  event_iff check_b0480dd66ff8_11 e
example : tests check_b0480dd66ff8_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第三条（节选）　发展全域旅游应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_3a54d505a63c_3 : Rule :=
  ⟨"发展全域旅游", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_3a54d505a63c_3 (e : Evidence) :
    review check_3a54d505a63c_3 e = .fulfilled ∨ review check_3a54d505a63c_3 e = .exercised ∨
      review check_3a54d505a63c_3 e = .prohibited ↔ occurred check_3a54d505a63c_3 e :=
  event_iff check_3a54d505a63c_3 e
example : tests check_3a54d505a63c_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第十四条（节选）　公园的出入口、主要园路、建（构）筑物、停车场出入口以及公共厕所等场所应当设置无障碍设施。
正向行为及其限定核对
-/
def check_53f630ee850d_14 : Rule :=
  ⟨"公园的出入口、主要园路、建（构）筑物、停车场出入口以及公共厕所等场所", .duty, none, "设置", "无障碍设施"⟩
theorem rule_53f630ee850d_14 (e : Evidence) :
    review check_53f630ee850d_14 e = .fulfilled ∨ review check_53f630ee850d_14 e = .exercised ∨
      review check_53f630ee850d_14 e = .prohibited ↔ occurred check_53f630ee850d_14 e :=
  event_iff check_53f630ee850d_14 e
example : tests check_53f630ee850d_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第三十七条（节选）　公园内不得设置商业性广告，
禁止行为与对象同案核对
-/
def check_53f630ee850d_37 : Rule :=
  ⟨"公园内", .ban, none, "设置", "商业性广告"⟩
theorem rule_53f630ee850d_37 (e : Evidence) :
    review check_53f630ee850d_37 e = .fulfilled ∨ review check_53f630ee850d_37 e = .exercised ∨
      review check_53f630ee850d_37 e = .prohibited ↔ occurred check_53f630ee850d_37 e :=
  event_iff check_53f630ee850d_37 e
example : tests check_53f630ee850d_37 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第十二条（节选）　在本市城市建成区依法设置的农贸市场周边五百米范围内，有关行政主管部门不得批准设置销售食用农产品的临时摊点。
禁止行为与对象同案核对
-/
def check_2a2244430007_12 : Rule :=
  ⟨"在本市城市建成区依法设置的农贸市场周边五百米范围内，有关行政主管部门", .ban, none, "批准", "设置销售食用农产品的临时摊点"⟩
theorem rule_2a2244430007_12 (e : Evidence) :
    review check_2a2244430007_12 e = .fulfilled ∨ review check_2a2244430007_12 e = .exercised ∨
      review check_2a2244430007_12 e = .prohibited ↔ occurred check_2a2244430007_12 e :=
  event_iff check_2a2244430007_12 e
example : tests check_2a2244430007_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第二十三条（节选）　市场开办者应当维护消费者合法权益，
正向行为及其限定核对
-/
def check_2a2244430007_23 : Rule :=
  ⟨"市场开办者", .duty, none, "维护", "消费者合法权益"⟩
theorem rule_2a2244430007_23 (e : Evidence) :
    review check_2a2244430007_23 e = .fulfilled ∨ review check_2a2244430007_23 e = .exercised ∨
      review check_2a2244430007_23 e = .prohibited ↔ occurred check_2a2244430007_23 e :=
  event_iff check_2a2244430007_23 e
example : tests check_2a2244430007_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文节选
第十一条（节选）　市、城区人民政府应当加强城市内河湖泊水域保护，
正向行为及其限定核对
-/
def check_fc0bdabb3c50_11 : Rule :=
  ⟨"市、城区人民政府", .duty, none, "加强", "城市内河湖泊水域保护"⟩
theorem rule_fc0bdabb3c50_11 (e : Evidence) :
    review check_fc0bdabb3c50_11 e = .fulfilled ∨ review check_fc0bdabb3c50_11 e = .exercised ∨
      review check_fc0bdabb3c50_11 e = .prohibited ↔ occurred check_fc0bdabb3c50_11 e :=
  event_iff check_fc0bdabb3c50_11 e
example : tests check_fc0bdabb3c50_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第三十四条（节选）　进入湿地公园的人员，应当服从管理机构的管理，
正向行为及其限定核对
-/
def check_73f5c7c48a90_34 : Rule :=
  ⟨"进入湿地公园的人员，", .duty, none, "服从", "管理机构的管理"⟩
theorem rule_73f5c7c48a90_34 (e : Evidence) :
    review check_73f5c7c48a90_34 e = .fulfilled ∨ review check_73f5c7c48a90_34 e = .exercised ∨
      review check_73f5c7c48a90_34 e = .prohibited ↔ occurred check_73f5c7c48a90_34 e :=
  event_iff check_73f5c7c48a90_34 e
example : tests check_73f5c7c48a90_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第五条（节选）　市政设施管理工作应当贯彻加强维护、积极改善、逐步提高的方针，
正向行为及其限定核对
-/
def check_8307063fe04e_5 : Rule :=
  ⟨"市政设施管理工作", .duty, none, "贯彻", "加强维护、积极改善、逐步提高的方针"⟩
theorem rule_8307063fe04e_5 (e : Evidence) :
    review check_8307063fe04e_5 e = .fulfilled ∨ review check_8307063fe04e_5 e = .exercised ∨
      review check_8307063fe04e_5 e = .prohibited ↔ occurred check_8307063fe04e_5 e :=
  event_iff check_8307063fe04e_5 e
example : tests check_8307063fe04e_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第十五条（节选）　在城市道路设置地下管线的检查井，应当符合道路设计要求，
正向行为及其限定核对
-/
def check_8307063fe04e_15 : Rule :=
  ⟨"在城市道路设置地下管线的检查井，", .duty, none, "符合", "道路设计要求"⟩
theorem rule_8307063fe04e_15 (e : Evidence) :
    review check_8307063fe04e_15 e = .fulfilled ∨ review check_8307063fe04e_15 e = .exercised ∨
      review check_8307063fe04e_15 e = .prohibited ↔ occurred check_8307063fe04e_15 e :=
  event_iff check_8307063fe04e_15 e
example : tests check_8307063fe04e_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第二十六条（节选）　在古镇保护范围内从事经营服务，应当服从古镇保护管理机构管理，
正向行为及其限定核对
-/
def check_7983f969d207_26 : Rule :=
  ⟨"在古镇保护范围内从事经营服务，", .duty, none, "服从", "古镇保护管理机构管理"⟩
theorem rule_7983f969d207_26 (e : Evidence) :
    review check_7983f969d207_26 e = .fulfilled ∨ review check_7983f969d207_26 e = .exercised ∨
      review check_7983f969d207_26 e = .prohibited ↔ occurred check_7983f969d207_26 e :=
  event_iff check_7983f969d207_26 e
example : tests check_7983f969d207_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第二十条（节选）　在昆仑关内举办大型活动或者从事科研、考察或者影视剧、广告拍摄等活动的，应当服从昆仑关管理机构的管理，
正向行为及其限定核对
-/
def check_7ffb79c0b015_20 : Rule :=
  ⟨"在昆仑关内举办大型活动或者从事科研、考察或者影视剧、广告拍摄等活动的，", .duty, none, "服从", "昆仑关管理机构的管理"⟩
theorem rule_7ffb79c0b015_20 (e : Evidence) :
    review check_7ffb79c0b015_20 e = .fulfilled ∨ review check_7ffb79c0b015_20 e = .exercised ∨
      review check_7ffb79c0b015_20 e = .prohibited ↔ occurred check_7ffb79c0b015_20 e :=
  event_iff check_7ffb79c0b015_20 e
example : tests check_7ffb79c0b015_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第十七条（节选）　办理丧事活动，不得损害公共卫生、侵犯他人合法权益，
禁止行为与对象同案核对
-/
def check_cb2c1575f409_17 : Rule :=
  ⟨"办理丧事活动，", .ban, none, "损害", "公共卫生、侵犯他人合法权益"⟩
theorem rule_cb2c1575f409_17 (e : Evidence) :
    review check_cb2c1575f409_17 e = .fulfilled ∨ review check_cb2c1575f409_17 e = .exercised ∨
      review check_cb2c1575f409_17 e = .prohibited ↔ occurred check_cb2c1575f409_17 e :=
  event_iff check_cb2c1575f409_17 e
example : tests check_cb2c1575f409_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第十六条（节选）　水库管理机构、专职管理人员或者水库所有人应当加强汛期水库巡查，
正向行为及其限定核对
-/
def check_1577178cee66_16 : Rule :=
  ⟨"水库管理机构、专职管理人员或者水库所有人", .duty, none, "加强", "汛期水库巡查"⟩
theorem rule_1577178cee66_16 (e : Evidence) :
    review check_1577178cee66_16 e = .fulfilled ∨ review check_1577178cee66_16 e = .exercised ∨
      review check_1577178cee66_16 e = .prohibited ↔ occurred check_1577178cee66_16 e :=
  event_iff check_1577178cee66_16 e
example : tests check_1577178cee66_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第十六条（节选）　轨道交通地下区域的广告等附属设施应当采用不燃材料。
正向行为及其限定核对
-/
def check_4ce3e9d15f02_16 : Rule :=
  ⟨"轨道交通地下区域的广告等附属设施", .duty, none, "采用", "不燃材料"⟩
theorem rule_4ce3e9d15f02_16 (e : Evidence) :
    review check_4ce3e9d15f02_16 e = .fulfilled ∨ review check_4ce3e9d15f02_16 e = .exercised ∨
      review check_4ce3e9d15f02_16 e = .prohibited ↔ occurred check_4ce3e9d15f02_16 e :=
  event_iff check_4ce3e9d15f02_16 e
example : tests check_4ce3e9d15f02_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第八条（节选）　从事燃气经营的企业应当具备国家和自治区规定的条件。
正向行为及其限定核对
-/
def check_03e98c852a3e_8 : Rule :=
  ⟨"从事燃气经营的企业", .duty, none, "具备", "国家和自治区规定的条件"⟩
theorem rule_03e98c852a3e_8 (e : Evidence) :
    review check_03e98c852a3e_8 e = .fulfilled ∨ review check_03e98c852a3e_8 e = .exercised ∨
      review check_03e98c852a3e_8 e = .prohibited ↔ occurred check_03e98c852a3e_8 e :=
  event_iff check_03e98c852a3e_8 e
example : tests check_03e98c852a3e_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第八条（节选）　工业生产及加工、维修、餐饮、娱乐等可能产生环境噪声污染的建设项目应当依法进行环境噪声影响评价，
正向行为及其限定核对
-/
def check_19822b9404c3_8 : Rule :=
  ⟨"工业生产及加工、维修、餐饮、娱乐等可能产生环境噪声污染的建设项目", .duty, (some "依法"), "进行", "环境噪声影响评价"⟩
theorem rule_19822b9404c3_8 (e : Evidence) :
    review check_19822b9404c3_8 e = .fulfilled ∨ review check_19822b9404c3_8 e = .exercised ∨
      review check_19822b9404c3_8 e = .prohibited ↔ occurred check_19822b9404c3_8 e :=
  event_iff check_19822b9404c3_8 e
example : tests check_19822b9404c3_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第三十五条（节选）　造成环境噪声污染危害的单位和个人，应当依法承担民事责任。
正向行为及其限定核对
-/
def check_19822b9404c3_35 : Rule :=
  ⟨"造成环境噪声污染危害的单位和个人，", .duty, (some "依法"), "承担", "民事责任"⟩
theorem rule_19822b9404c3_35 (e : Evidence) :
    review check_19822b9404c3_35 e = .fulfilled ∨ review check_19822b9404c3_35 e = .exercised ∨
      review check_19822b9404c3_35 e = .prohibited ↔ occurred check_19822b9404c3_35 e :=
  event_iff check_19822b9404c3_35 e
example : tests check_19822b9404c3_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第七条（节选）　电动自行车应当符合国家强制性标准，
正向行为及其限定核对
-/
def check_35a80e532b79_7 : Rule :=
  ⟨"电动自行车", .duty, none, "符合", "国家强制性标准"⟩
theorem rule_35a80e532b79_7 (e : Evidence) :
    review check_35a80e532b79_7 e = .fulfilled ∨ review check_35a80e532b79_7 e = .exercised ∨
      review check_35a80e532b79_7 e = .prohibited ↔ occurred check_35a80e532b79_7 e :=
  event_iff check_35a80e532b79_7 e
example : tests check_35a80e532b79_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第二十七条（节选）　进入湿地公园的单位和个人，应当服从管理机构的管理，
正向行为及其限定核对
-/
def check_c5f3aacb4d97_27 : Rule :=
  ⟨"进入湿地公园的单位和个人，", .duty, none, "服从", "管理机构的管理"⟩
theorem rule_c5f3aacb4d97_27 (e : Evidence) :
    review check_c5f3aacb4d97_27 e = .fulfilled ∨ review check_c5f3aacb4d97_27 e = .exercised ∨
      review check_c5f3aacb4d97_27 e = .prohibited ↔ occurred check_c5f3aacb4d97_27 e :=
  event_iff check_c5f3aacb4d97_27 e
example : tests check_c5f3aacb4d97_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第十六条（节选）　在经济技术开发区投资兴办企业事业项目，应当符合国家产业政策和经济技术开发区产业导向。
正向行为及其限定核对
-/
def check_be165f0c0486_16 : Rule :=
  ⟨"在经济技术开发区投资兴办企业事业项目，", .duty, none, "符合", "国家产业政策和经济技术开发区产业导向"⟩
theorem rule_be165f0c0486_16 (e : Evidence) :
    review check_be165f0c0486_16 e = .fulfilled ∨ review check_be165f0c0486_16 e = .exercised ∨
      review check_be165f0c0486_16 e = .prohibited ↔ occurred check_be165f0c0486_16 e :=
  event_iff check_be165f0c0486_16 e
example : tests check_be165f0c0486_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第三十条（节选）　经济技术开发区的能源、交通、环保设施和其他公用设施应当纳入本市相关规划和计划，
正向行为及其限定核对
-/
def check_be165f0c0486_30 : Rule :=
  ⟨"经济技术开发区的能源、交通、环保设施和其他公用设施", .duty, none, "纳入", "本市相关规划和计划"⟩
theorem rule_be165f0c0486_30 (e : Evidence) :
    review check_be165f0c0486_30 e = .fulfilled ∨ review check_be165f0c0486_30 e = .exercised ∨
      review check_be165f0c0486_30 e = .prohibited ↔ occurred check_be165f0c0486_30 e :=
  event_iff check_be165f0c0486_30 e
example : tests check_be165f0c0486_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
