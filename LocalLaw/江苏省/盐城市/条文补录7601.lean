import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第二十一条（节选）　养犬人是养犬管理的责任主体，应当尊重社会公德，
正向行为及其限定核对
-/
def check_4fa7f10b09c5_21 : Rule :=
  ⟨"养犬人是养犬管理的责任主体，", .duty, none, "尊重", "社会公德"⟩
theorem rule_4fa7f10b09c5_21 (e : Evidence) :
    review check_4fa7f10b09c5_21 e = .fulfilled ∨ review check_4fa7f10b09c5_21 e = .exercised ∨
      review check_4fa7f10b09c5_21 e = .prohibited ↔ occurred check_4fa7f10b09c5_21 e :=
  event_iff check_4fa7f10b09c5_21 e
example : tests check_4fa7f10b09c5_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第五条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_3cc0e546483a_5 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_3cc0e546483a_5 (e : Evidence) :
    review check_3cc0e546483a_5 e = .fulfilled ∨ review check_3cc0e546483a_5 e = .exercised ∨
      review check_3cc0e546483a_5 e = .prohibited ↔ occurred check_3cc0e546483a_5 e :=
  event_iff check_3cc0e546483a_5 e
example : tests check_3cc0e546483a_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第六条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_3cc0e546483a_6 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_3cc0e546483a_6 (e : Evidence) :
    review check_3cc0e546483a_6 e = .fulfilled ∨ review check_3cc0e546483a_6 e = .exercised ∨
      review check_3cc0e546483a_6 e = .prohibited ↔ occurred check_3cc0e546483a_6 e :=
  event_iff check_3cc0e546483a_6 e
example : tests check_3cc0e546483a_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第九条（节选）　立法应当适应改革需要，
正向行为及其限定核对
-/
def check_3cc0e546483a_9 : Rule :=
  ⟨"立法", .duty, none, "适应", "改革需要"⟩
theorem rule_3cc0e546483a_9 (e : Evidence) :
    review check_3cc0e546483a_9 e = .fulfilled ∨ review check_3cc0e546483a_9 e = .exercised ∨
      review check_3cc0e546483a_9 e = .prohibited ↔ occurred check_3cc0e546483a_9 e :=
  event_iff check_3cc0e546483a_9 e
example : tests check_3cc0e546483a_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第六十三条（节选）　基层立法联系点所在单位应当提高基层立法联系点履职能力，
正向行为及其限定核对
-/
def check_3cc0e546483a_63 : Rule :=
  ⟨"基层立法联系点所在单位", .duty, none, "提高", "基层立法联系点履职能力"⟩
theorem rule_3cc0e546483a_63 (e : Evidence) :
    review check_3cc0e546483a_63 e = .fulfilled ∨ review check_3cc0e546483a_63 e = .exercised ∨
      review check_3cc0e546483a_63 e = .prohibited ↔ occurred check_3cc0e546483a_63 e :=
  event_iff check_3cc0e546483a_63 e
example : tests check_3cc0e546483a_63 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第四条（节选）　生产经营单位是安全生产的责任主体，应当严格遵守本条例和有关安全生产法律、法规，
正向行为及其限定核对
-/
def check_0919c8706069_4 : Rule :=
  ⟨"生产经营单位是安全生产的责任主体，", .duty, (some "严格"), "遵守", "本条例和有关安全生产法律、法规"⟩
theorem rule_0919c8706069_4 (e : Evidence) :
    review check_0919c8706069_4 e = .fulfilled ∨ review check_0919c8706069_4 e = .exercised ∨
      review check_0919c8706069_4 e = .prohibited ↔ occurred check_0919c8706069_4 e :=
  event_iff check_0919c8706069_4 e
example : tests check_0919c8706069_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第十条（节选）　报刊、广播、电视、新媒体、网站等公共媒体，应当宣传文明行为促进工作，
正向行为及其限定核对
-/
def check_cee220edd7db_10 : Rule :=
  ⟨"报刊、广播、电视、新媒体、网站等公共媒体，", .duty, none, "宣传", "文明行为促进工作"⟩
theorem rule_cee220edd7db_10 (e : Evidence) :
    review check_cee220edd7db_10 e = .fulfilled ∨ review check_cee220edd7db_10 e = .exercised ∨
      review check_cee220edd7db_10 e = .prohibited ↔ occurred check_cee220edd7db_10 e :=
  event_iff check_cee220edd7db_10 e
example : tests check_cee220edd7db_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第十四条（节选）　公民应当维护社区文明，
正向行为及其限定核对
-/
def check_cee220edd7db_14 : Rule :=
  ⟨"公民", .duty, none, "维护", "社区文明"⟩
theorem rule_cee220edd7db_14 (e : Evidence) :
    review check_cee220edd7db_14 e = .fulfilled ∨ review check_cee220edd7db_14 e = .exercised ∨
      review check_cee220edd7db_14 e = .prohibited ↔ occurred check_cee220edd7db_14 e :=
  event_iff check_cee220edd7db_14 e
example : tests check_cee220edd7db_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第十八条（节选）　科学技术、卫生健康、财政等部门和残疾人联合会应当推动残疾人康复辅助器具的科技赋能工作，
正向行为及其限定核对
-/
def check_2b8fd40a3316_18 : Rule :=
  ⟨"科学技术、卫生健康、财政等部门和残疾人联合会", .duty, none, "推动", "残疾人康复辅助器具的科技赋能工作"⟩
theorem rule_2b8fd40a3316_18 (e : Evidence) :
    review check_2b8fd40a3316_18 e = .fulfilled ∨ review check_2b8fd40a3316_18 e = .exercised ∨
      review check_2b8fd40a3316_18 e = .prohibited ↔ occurred check_2b8fd40a3316_18 e :=
  event_iff check_2b8fd40a3316_18 e
example : tests check_2b8fd40a3316_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第十九条（节选）　物业管理委员会应当推动设立业主大会。
正向行为及其限定核对
-/
def check_f185a5f37f86_19 : Rule :=
  ⟨"物业管理委员会", .duty, none, "推动", "设立业主大会"⟩
theorem rule_f185a5f37f86_19 (e : Evidence) :
    review check_f185a5f37f86_19 e = .fulfilled ∨ review check_f185a5f37f86_19 e = .exercised ∨
      review check_f185a5f37f86_19 e = .prohibited ↔ occurred check_f185a5f37f86_19 e :=
  event_iff check_f185a5f37f86_19 e
example : tests check_f185a5f37f86_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第二十五条（节选）　电梯使用单位对电梯进行修理、改造的，应当事先编制施工方案，
正向行为及其限定核对
-/
def check_47ce0af61449_25 : Rule :=
  ⟨"电梯使用单位对电梯进行修理、改造的，", .duty, (some "事先"), "编制", "施工方案"⟩
theorem rule_47ce0af61449_25 (e : Evidence) :
    review check_47ce0af61449_25 e = .fulfilled ∨ review check_47ce0af61449_25 e = .exercised ∨
      review check_47ce0af61449_25 e = .prohibited ↔ occurred check_47ce0af61449_25 e :=
  event_iff check_47ce0af61449_25 e
example : tests check_47ce0af61449_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第二十条（节选）　畜禽养殖场（小区）建设无害化处理和综合利用设施应当符合经批准的生态环境影响报告书、生态环境影响报告表的要求，
正向行为及其限定核对
-/
def check_7429da386683_20 : Rule :=
  ⟨"畜禽养殖场（小区）建设无害化处理和综合利用设施", .duty, none, "符合", "经批准的生态环境影响报告书、生态环境影响报告表的要求"⟩
theorem rule_7429da386683_20 (e : Evidence) :
    review check_7429da386683_20 e = .fulfilled ∨ review check_7429da386683_20 e = .exercised ∨
      review check_7429da386683_20 e = .prohibited ↔ occurred check_7429da386683_20 e :=
  event_iff check_7429da386683_20 e
example : tests check_7429da386683_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
