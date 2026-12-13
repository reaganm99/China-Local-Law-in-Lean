import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第二十一条（节选）　人参生产经营者申请使用通化人参类地理标志证明商标，应当符合该证明商标使用管理规则规定的条件、履行规定的手续、遵守使用许可协议的约定。
正向行为及其限定核对
-/
def check_85df2b7f3237_21 : Rule :=
  ⟨"人参生产经营者申请使用通化人参类地理标志证明商标，", .duty, none, "符合", "该证明商标使用管理规则规定的条件、履行规定的手续、遵守使用许可协议的约定"⟩
theorem rule_85df2b7f3237_21 (e : Evidence) :
    review check_85df2b7f3237_21 e = .fulfilled ∨ review check_85df2b7f3237_21 e = .exercised ∨
      review check_85df2b7f3237_21 e = .prohibited ↔ occurred check_85df2b7f3237_21 e :=
  event_iff check_85df2b7f3237_21 e
example : tests check_85df2b7f3237_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当做好人才住房保障，
正向行为及其限定核对
-/
def check_34d62b761880_39 : Rule :=
  ⟨"市、县（市、区）人民政府", .duty, none, "做好", "人才住房保障"⟩
theorem rule_34d62b761880_39 (e : Evidence) :
    review check_34d62b761880_39 e = .fulfilled ∨ review check_34d62b761880_39 e = .exercised ∨
      review check_34d62b761880_39 e = .prohibited ↔ occurred check_34d62b761880_39 e :=
  event_iff check_34d62b761880_39 e
example : tests check_34d62b761880_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第四十三条（节选）　接受委托提供物业服务的企业应当具有独立法人资格，
正向行为及其限定核对
-/
def check_60b93c32470a_43 : Rule :=
  ⟨"接受委托提供物业服务的企业", .duty, none, "具有", "独立法人资格"⟩
theorem rule_60b93c32470a_43 (e : Evidence) :
    review check_60b93c32470a_43 e = .fulfilled ∨ review check_60b93c32470a_43 e = .exercised ∨
      review check_60b93c32470a_43 e = .prohibited ↔ occurred check_60b93c32470a_43 e :=
  event_iff check_60b93c32470a_43 e
example : tests check_60b93c32470a_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_1eeca84e8c15_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_1eeca84e8c15_5 (e : Evidence) :
    review check_1eeca84e8c15_5 e = .fulfilled ∨ review check_1eeca84e8c15_5 e = .exercised ∨
      review check_1eeca84e8c15_5 e = .prohibited ↔ occurred check_1eeca84e8c15_5 e :=
  event_iff check_1eeca84e8c15_5 e
example : tests check_1eeca84e8c15_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第三十一条（节选）　建设单位可以委托热经营企业对在保修期内的供热设施进行管理与维修，
可选行为及其限定核对
-/
def check_46eb281add11_31 : Rule :=
  ⟨"建设单位", .option, none, "委托", "热经营企业对在保修期内的供热设施进行管理与维修"⟩
theorem rule_46eb281add11_31 (e : Evidence) :
    review check_46eb281add11_31 e = .fulfilled ∨ review check_46eb281add11_31 e = .exercised ∨
      review check_46eb281add11_31 e = .prohibited ↔ occurred check_46eb281add11_31 e :=
  event_iff check_46eb281add11_31 e
example : tests check_46eb281add11_31 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第十二条（节选）　责任人应当保证责任区符合国家或者省、市城市容貌标准、城市环境卫生质量标准。
正向行为及其限定核对
-/
def check_9af5cc345bba_12 : Rule :=
  ⟨"责任人", .duty, none, "保证", "责任区符合国家或者省、市城市容貌标准、城市环境卫生质量标准"⟩
theorem rule_9af5cc345bba_12 (e : Evidence) :
    review check_9af5cc345bba_12 e = .fulfilled ∨ review check_9af5cc345bba_12 e = .exercised ∨
      review check_9af5cc345bba_12 e = .prohibited ↔ occurred check_9af5cc345bba_12 e :=
  event_iff check_9af5cc345bba_12 e
example : tests check_9af5cc345bba_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
