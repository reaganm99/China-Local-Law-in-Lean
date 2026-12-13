import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第八条（节选）　公民、法人或者其他组织设立校外托管机构，应当依法办理营业执照。
正向行为及其限定核对
-/
def check_04e56690c44c_8 : Rule :=
  ⟨"公民、法人或者其他组织设立校外托管机构，", .duty, (some "依法"), "办理", "营业执照"⟩
theorem rule_04e56690c44c_8 (e : Evidence) :
    review check_04e56690c44c_8 e = .fulfilled ∨ review check_04e56690c44c_8 e = .exercised ∨
      review check_04e56690c44c_8 e = .prohibited ↔ occurred check_04e56690c44c_8 e :=
  event_iff check_04e56690c44c_8 e
example : tests check_04e56690c44c_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第九条（节选）　中小学校、校外配餐机构、校外托管机构为学生提供集中就餐服务应当依法取得食品经营许可。
正向行为及其限定核对
-/
def check_04e56690c44c_9 : Rule :=
  ⟨"中小学校、校外配餐机构、校外托管机构为学生提供集中就餐服务", .duty, (some "依法"), "取得", "食品经营许可"⟩
theorem rule_04e56690c44c_9 (e : Evidence) :
    review check_04e56690c44c_9 e = .fulfilled ∨ review check_04e56690c44c_9 e = .exercised ∨
      review check_04e56690c44c_9 e = .prohibited ↔ occurred check_04e56690c44c_9 e :=
  event_iff check_04e56690c44c_9 e
example : tests check_04e56690c44c_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第三十七条（节选）　市、县（市、区）人民政府及有关部门、法院、检察院应当保护中小投资者合法权益，
正向行为及其限定核对
-/
def check_fa8180bf238a_37 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门、法院、检察院", .duty, none, "保护", "中小投资者合法权益"⟩
theorem rule_fa8180bf238a_37 (e : Evidence) :
    review check_fa8180bf238a_37 e = .fulfilled ∨ review check_fa8180bf238a_37 e = .exercised ∨
      review check_fa8180bf238a_37 e = .prohibited ↔ occurred check_fa8180bf238a_37 e :=
  event_iff check_fa8180bf238a_37 e
example : tests check_fa8180bf238a_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第五条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_de3dc0281809_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_de3dc0281809_5 (e : Evidence) :
    review check_de3dc0281809_5 e = .fulfilled ∨ review check_de3dc0281809_5 e = .exercised ∨
      review check_de3dc0281809_5 e = .prohibited ↔ occurred check_de3dc0281809_5 e :=
  event_iff check_de3dc0281809_5 e
example : tests check_de3dc0281809_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第六条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_de3dc0281809_6 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_de3dc0281809_6 (e : Evidence) :
    review check_de3dc0281809_6 e = .fulfilled ∨ review check_de3dc0281809_6 e = .exercised ∨
      review check_de3dc0281809_6 e = .prohibited ↔ occurred check_de3dc0281809_6 e :=
  event_iff check_de3dc0281809_6 e
example : tests check_de3dc0281809_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第八条（节选）　制定地方性法规应当适应改革需要，
正向行为及其限定核对
-/
def check_de3dc0281809_8 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "改革需要"⟩
theorem rule_de3dc0281809_8 (e : Evidence) :
    review check_de3dc0281809_8 e = .fulfilled ∨ review check_de3dc0281809_8 e = .exercised ∨
      review check_de3dc0281809_8 e = .prohibited ↔ occurred check_de3dc0281809_8 e :=
  event_iff check_de3dc0281809_8 e
example : tests check_de3dc0281809_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第十七条（节选）　综合交通、城市基础设施、公共服务设施、绿地系统、河湖水系等专项规划应当体现城市设计的内容，
正向行为及其限定核对
-/
def check_6b1adc7dcc75_17 : Rule :=
  ⟨"综合交通、城市基础设施、公共服务设施、绿地系统、河湖水系等专项规划", .duty, none, "体现", "城市设计的内容"⟩
theorem rule_6b1adc7dcc75_17 (e : Evidence) :
    review check_6b1adc7dcc75_17 e = .fulfilled ∨ review check_6b1adc7dcc75_17 e = .exercised ∨
      review check_6b1adc7dcc75_17 e = .prohibited ↔ occurred check_6b1adc7dcc75_17 e :=
  event_iff check_6b1adc7dcc75_17 e
example : tests check_6b1adc7dcc75_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第十八条（节选）　滨州市主城区地域色彩以黄橙雅灰为主，其他城区的地域色彩应当结合当地特色确定。
正向行为及其限定核对
-/
def check_6b1adc7dcc75_18 : Rule :=
  ⟨"滨州市主城区地域色彩以黄橙雅灰为主，其他城区的地域色彩", .duty, none, "结合", "当地特色确定"⟩
theorem rule_6b1adc7dcc75_18 (e : Evidence) :
    review check_6b1adc7dcc75_18 e = .fulfilled ∨ review check_6b1adc7dcc75_18 e = .exercised ∨
      review check_6b1adc7dcc75_18 e = .prohibited ↔ occurred check_6b1adc7dcc75_18 e :=
  event_iff check_6b1adc7dcc75_18 e
example : tests check_6b1adc7dcc75_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第三十一条（节选）　城市景观风貌重点地区内新建、改建、扩建的大型标志性建（构）筑物以及重要文物景点等景观照明设施，应当符合城市景观风貌控制和引导要求，
正向行为及其限定核对
-/
def check_6b1adc7dcc75_31 : Rule :=
  ⟨"城市景观风貌重点地区内新建、改建、扩建的大型标志性建（构）筑物以及重要文物景点等景观照明设施，", .duty, none, "符合", "城市景观风貌控制和引导要求"⟩
theorem rule_6b1adc7dcc75_31 (e : Evidence) :
    review check_6b1adc7dcc75_31 e = .fulfilled ∨ review check_6b1adc7dcc75_31 e = .exercised ∨
      review check_6b1adc7dcc75_31 e = .prohibited ↔ occurred check_6b1adc7dcc75_31 e :=
  event_iff check_6b1adc7dcc75_31 e
example : tests check_6b1adc7dcc75_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第三十二条（节选）　城市雕塑的设置应当符合城市景观风貌控制和引导要求，
正向行为及其限定核对
-/
def check_6b1adc7dcc75_32 : Rule :=
  ⟨"城市雕塑的设置", .duty, none, "符合", "城市景观风貌控制和引导要求"⟩
theorem rule_6b1adc7dcc75_32 (e : Evidence) :
    review check_6b1adc7dcc75_32 e = .fulfilled ∨ review check_6b1adc7dcc75_32 e = .exercised ∨
      review check_6b1adc7dcc75_32 e = .prohibited ↔ occurred check_6b1adc7dcc75_32 e :=
  event_iff check_6b1adc7dcc75_32 e
example : tests check_6b1adc7dcc75_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第十一条（节选）　建设单位应当委托具备相应资质的设计单位按照批准的设计方案进行绿化工程施工图设计，
正向行为及其限定核对
-/
def check_2047fc9d98bc_11 : Rule :=
  ⟨"建设单位", .duty, none, "委托", "具备相应资质的设计单位按照批准的设计方案进行绿化工程施工图设计"⟩
theorem rule_2047fc9d98bc_11 (e : Evidence) :
    review check_2047fc9d98bc_11 e = .fulfilled ∨ review check_2047fc9d98bc_11 e = .exercised ∨
      review check_2047fc9d98bc_11 e = .prohibited ↔ occurred check_2047fc9d98bc_11 e :=
  event_iff check_2047fc9d98bc_11 e
example : tests check_2047fc9d98bc_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第十七条（节选）　架设电力、有线电视、通信等各类管线、杆体、箱体等，应当符合城镇容貌标准，
正向行为及其限定核对
-/
def check_2db1b8a357d7_17 : Rule :=
  ⟨"架设电力、有线电视、通信等各类管线、杆体、箱体等，", .duty, none, "符合", "城镇容貌标准"⟩
theorem rule_2db1b8a357d7_17 (e : Evidence) :
    review check_2db1b8a357d7_17 e = .fulfilled ∨ review check_2db1b8a357d7_17 e = .exercised ∨
      review check_2db1b8a357d7_17 e = .prohibited ↔ occurred check_2db1b8a357d7_17 e :=
  event_iff check_2db1b8a357d7_17 e
example : tests check_2db1b8a357d7_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第三十六条（节选）　公共厕所应当设置明显、规范、统一的标识，
正向行为及其限定核对
-/
def check_2db1b8a357d7_36 : Rule :=
  ⟨"公共厕所", .duty, none, "设置", "明显、规范、统一的标识"⟩
theorem rule_2db1b8a357d7_36 (e : Evidence) :
    review check_2db1b8a357d7_36 e = .fulfilled ∨ review check_2db1b8a357d7_36 e = .exercised ∨
      review check_2db1b8a357d7_36 e = .prohibited ↔ occurred check_2db1b8a357d7_36 e :=
  event_iff check_2db1b8a357d7_36 e
example : tests check_2db1b8a357d7_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第十七条（节选）　禁止破坏自然岸线、沙滩、海岸景观，
禁止行为与对象同案核对
-/
def check_f21cdff5701b_17 : Rule :=
  ⟨"", .ban, none, "破坏", "自然岸线、沙滩、海岸景观"⟩
theorem rule_f21cdff5701b_17 (e : Evidence) :
    review check_f21cdff5701b_17 e = .fulfilled ∨ review check_f21cdff5701b_17 e = .exercised ∨
      review check_f21cdff5701b_17 e = .prohibited ↔ occurred check_f21cdff5701b_17 e :=
  event_iff check_f21cdff5701b_17 e
example : tests check_f21cdff5701b_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第三十二条（节选）　游客应当保护自然岸线、沙滩和海岸景观。
正向行为及其限定核对
-/
def check_f21cdff5701b_32 : Rule :=
  ⟨"游客", .duty, none, "保护", "自然岸线、沙滩和海岸景观"⟩
theorem rule_f21cdff5701b_32 (e : Evidence) :
    review check_f21cdff5701b_32 e = .fulfilled ∨ review check_f21cdff5701b_32 e = .exercised ∨
      review check_f21cdff5701b_32 e = .prohibited ↔ occurred check_f21cdff5701b_32 e :=
  event_iff check_f21cdff5701b_32 e
example : tests check_f21cdff5701b_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
