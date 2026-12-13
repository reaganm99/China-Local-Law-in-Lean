import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第十八条（节选）　环境协调区重点保护历史文化名城的整体格局，新建、改建的建筑物应当体现当地文化传统、建筑工艺特色。
正向行为及其限定核对
-/
def check_726f3aaf580b_18 : Rule :=
  ⟨"环境协调区重点保护历史文化名城的整体格局，新建、改建的建筑物", .duty, none, "体现", "当地文化传统、建筑工艺特色"⟩
theorem rule_726f3aaf580b_18 (e : Evidence) :
    review check_726f3aaf580b_18 e = .fulfilled ∨ review check_726f3aaf580b_18 e = .exercised ∨
      review check_726f3aaf580b_18 e = .prohibited ↔ occurred check_726f3aaf580b_18 e :=
  event_iff check_726f3aaf580b_18 e
example : tests check_726f3aaf580b_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第十六条（节选）　建房人应当选择符合要求的设计图、施工方和监理方，
正向行为及其限定核对
-/
def check_43854c23a3e5_16 : Rule :=
  ⟨"建房人", .duty, none, "选择", "符合要求的设计图、施工方和监理方"⟩
theorem rule_43854c23a3e5_16 (e : Evidence) :
    review check_43854c23a3e5_16 e = .fulfilled ∨ review check_43854c23a3e5_16 e = .exercised ∨
      review check_43854c23a3e5_16 e = .prohibited ↔ occurred check_43854c23a3e5_16 e :=
  event_iff check_43854c23a3e5_16 e
example : tests check_43854c23a3e5_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第五条（节选）　地方立法应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_d7404f1a78c8_5 : Rule :=
  ⟨"地方立法", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_d7404f1a78c8_5 (e : Evidence) :
    review check_d7404f1a78c8_5 e = .fulfilled ∨ review check_d7404f1a78c8_5 e = .exercised ∨
      review check_d7404f1a78c8_5 e = .prohibited ↔ occurred check_d7404f1a78c8_5 e :=
  event_iff check_d7404f1a78c8_5 e
example : tests check_d7404f1a78c8_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第六条（节选）　地方立法应当体现人民意志，
正向行为及其限定核对
-/
def check_d7404f1a78c8_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民意志"⟩
theorem rule_d7404f1a78c8_6 (e : Evidence) :
    review check_d7404f1a78c8_6 e = .fulfilled ∨ review check_d7404f1a78c8_6 e = .exercised ∨
      review check_d7404f1a78c8_6 e = .prohibited ↔ occurred check_d7404f1a78c8_6 e :=
  event_iff check_d7404f1a78c8_6 e
example : tests check_d7404f1a78c8_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_d7404f1a78c8_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_d7404f1a78c8_9 (e : Evidence) :
    review check_d7404f1a78c8_9 e = .fulfilled ∨ review check_d7404f1a78c8_9 e = .exercised ∨
      review check_d7404f1a78c8_9 e = .prohibited ↔ occurred check_d7404f1a78c8_9 e :=
  event_iff check_d7404f1a78c8_9 e
example : tests check_d7404f1a78c8_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第十一条（节选）　勘查地热水资源应当依法取得勘查许可证。
正向行为及其限定核对
-/
def check_dd9d1d476297_11 : Rule :=
  ⟨"勘查地热水资源", .duty, (some "依法"), "取得", "勘查许可证"⟩
theorem rule_dd9d1d476297_11 (e : Evidence) :
    review check_dd9d1d476297_11 e = .fulfilled ∨ review check_dd9d1d476297_11 e = .exercised ∨
      review check_dd9d1d476297_11 e = .prohibited ↔ occurred check_dd9d1d476297_11 e :=
  event_iff check_dd9d1d476297_11 e
example : tests check_dd9d1d476297_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第二十五条（节选）　禁止利用渗井、渗坑或者无防渗漏措施的沟渠、坑塘等排放、输送和存贮地热污水。
禁止行为与对象同案核对
-/
def check_dd9d1d476297_25 : Rule :=
  ⟨"", .ban, none, "利用", "渗井、渗坑或者无防渗漏措施的沟渠、坑塘等排放、输送和存贮地热污水"⟩
theorem rule_dd9d1d476297_25 (e : Evidence) :
    review check_dd9d1d476297_25 e = .fulfilled ∨ review check_dd9d1d476297_25 e = .exercised ∨
      review check_dd9d1d476297_25 e = .prohibited ↔ occurred check_dd9d1d476297_25 e :=
  event_iff check_dd9d1d476297_25 e
example : tests check_dd9d1d476297_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第十条（节选）　户外广告设施和招牌内容应当符合社会主义核心价值观，
正向行为及其限定核对
-/
def check_67704c2485db_10 : Rule :=
  ⟨"户外广告设施和招牌内容", .duty, none, "符合", "社会主义核心价值观"⟩
theorem rule_67704c2485db_10 (e : Evidence) :
    review check_67704c2485db_10 e = .fulfilled ∨ review check_67704c2485db_10 e = .exercised ∨
      review check_67704c2485db_10 e = .prohibited ↔ occurred check_67704c2485db_10 e :=
  event_iff check_67704c2485db_10 e
example : tests check_67704c2485db_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第二十一条（节选）　供水单位应当采用先进制水技术,减少制水水量损耗,加强对供水设施的维修管理，
正向行为及其限定核对
-/
def check_7661bf7ace8c_21 : Rule :=
  ⟨"供水单位", .duty, none, "采用", "先进制水技术,减少制水水量损耗,加强对供水设施的维修管理"⟩
theorem rule_7661bf7ace8c_21 (e : Evidence) :
    review check_7661bf7ace8c_21 e = .fulfilled ∨ review check_7661bf7ace8c_21 e = .exercised ∨
      review check_7661bf7ace8c_21 e = .prohibited ↔ occurred check_7661bf7ace8c_21 e :=
  event_iff check_7661bf7ace8c_21 e
example : tests check_7661bf7ace8c_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第八条（节选）　对在湿地公园保护过程中，做出特殊贡献的组织或者个人，静乐县人民政府应当给予表彰或者奖励。
正向行为及其限定核对
-/
def check_f2c6e0804ee0_8 : Rule :=
  ⟨"对在湿地公园保护过程中，做出特殊贡献的组织或者个人，静乐县人民政府", .duty, none, "给予", "表彰或者奖励"⟩
theorem rule_f2c6e0804ee0_8 (e : Evidence) :
    review check_f2c6e0804ee0_8 e = .fulfilled ∨ review check_f2c6e0804ee0_8 e = .exercised ∨
      review check_f2c6e0804ee0_8 e = .prohibited ↔ occurred check_f2c6e0804ee0_8 e :=
  event_iff check_f2c6e0804ee0_8 e
example : tests check_f2c6e0804ee0_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
