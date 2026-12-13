import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第十一条（节选）　市、县（区）人民政府应当优化乡村旅游空间布局，
正向行为及其限定核对
-/
def check_63da0db82e1a_11 : Rule :=
  ⟨"市、县（区）人民政府", .duty, none, "优化", "乡村旅游空间布局"⟩
theorem rule_63da0db82e1a_11 (e : Evidence) :
    review check_63da0db82e1a_11 e = .fulfilled ∨ review check_63da0db82e1a_11 e = .exercised ∨
      review check_63da0db82e1a_11 e = .prohibited ↔ occurred check_63da0db82e1a_11 e :=
  event_iff check_63da0db82e1a_11 e
example : tests check_63da0db82e1a_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第九条（节选）　市、县（区）自然资源和规划、水务、电力、交通运输等相关部门应当做好义务植树地域规划、水电设施、道路交通建设等保障工作。
正向行为及其限定核对
-/
def check_6ff530eceab7_9 : Rule :=
  ⟨"市、县（区）自然资源和规划、水务、电力、交通运输等相关部门", .duty, none, "做好", "义务植树地域规划、水电设施、道路交通建设等保障工作"⟩
theorem rule_6ff530eceab7_9 (e : Evidence) :
    review check_6ff530eceab7_9 e = .fulfilled ∨ review check_6ff530eceab7_9 e = .exercised ∨
      review check_6ff530eceab7_9 e = .prohibited ↔ occurred check_6ff530eceab7_9 e :=
  event_iff check_6ff530eceab7_9 e
example : tests check_6ff530eceab7_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第十九条（节选）　市、县（区）绿化委员会可以依法接受专项用于义务植树的社会捐赠资金和物资，
可选行为及其限定核对
-/
def check_6ff530eceab7_19 : Rule :=
  ⟨"市、县（区）绿化委员会", .option, (some "依法"), "接受", "专项用于义务植树的社会捐赠资金和物资"⟩
theorem rule_6ff530eceab7_19 (e : Evidence) :
    review check_6ff530eceab7_19 e = .fulfilled ∨ review check_6ff530eceab7_19 e = .exercised ∨
      review check_6ff530eceab7_19 e = .prohibited ↔ occurred check_6ff530eceab7_19 e :=
  event_iff check_6ff530eceab7_19 e
example : tests check_6ff530eceab7_19 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第二十五条（节选）　城市主要道路两侧和景观区域内的新建建筑物、构筑物和其他设施，应当进行景观亮化设计，
正向行为及其限定核对
-/
def check_acc75c4018f7_25 : Rule :=
  ⟨"城市主要道路两侧和景观区域内的新建建筑物、构筑物和其他设施，", .duty, none, "进行", "景观亮化设计"⟩
theorem rule_acc75c4018f7_25 (e : Evidence) :
    review check_acc75c4018f7_25 e = .fulfilled ∨ review check_acc75c4018f7_25 e = .exercised ∨
      review check_acc75c4018f7_25 e = .prohibited ↔ occurred check_acc75c4018f7_25 e :=
  event_iff check_acc75c4018f7_25 e
example : tests check_acc75c4018f7_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第五条（节选）　河湟文化保护应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_1d37096abfea_5 : Rule :=
  ⟨"河湟文化保护", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_1d37096abfea_5 (e : Evidence) :
    review check_1d37096abfea_5 e = .fulfilled ∨ review check_1d37096abfea_5 e = .exercised ∨
      review check_1d37096abfea_5 e = .prohibited ↔ occurred check_1d37096abfea_5 e :=
  event_iff check_1d37096abfea_5 e
example : tests check_1d37096abfea_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第二十三条（节选）　高等院校、研究机构、学术团体和个人从事河湟文化事项的收集、研究，整理、出版河湟文化资料等，应当保持河湟文化的原生形态。
正向行为及其限定核对
-/
def check_1d37096abfea_23 : Rule :=
  ⟨"高等院校、研究机构、学术团体和个人从事河湟文化事项的收集、研究，整理、出版河湟文化资料等，", .duty, none, "保持", "河湟文化的原生形态"⟩
theorem rule_1d37096abfea_23 (e : Evidence) :
    review check_1d37096abfea_23 e = .fulfilled ∨ review check_1d37096abfea_23 e = .exercised ∨
      review check_1d37096abfea_23 e = .prohibited ↔ occurred check_1d37096abfea_23 e :=
  event_iff check_1d37096abfea_23 e
example : tests check_1d37096abfea_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第十三条（节选）　县（区）人民政府或者其派出机关、乡（镇）人民政府应当指导本区域内村（社区），
正向行为及其限定核对
-/
def check_80f7b6d93112_13 : Rule :=
  ⟨"县（区）人民政府或者其派出机关、乡（镇）人民政府", .duty, none, "指导", "本区域内村（社区）"⟩
theorem rule_80f7b6d93112_13 (e : Evidence) :
    review check_80f7b6d93112_13 e = .fulfilled ∨ review check_80f7b6d93112_13 e = .exercised ∨
      review check_80f7b6d93112_13 e = .prohibited ↔ occurred check_80f7b6d93112_13 e :=
  event_iff check_80f7b6d93112_13 e
example : tests check_80f7b6d93112_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第四十四条（节选）　政府及其工作人员应当自觉接受公民、法人、社会组织和新闻媒体对其履行绿色宜居城市建设职责情况的监督，
正向行为及其限定核对
-/
def check_bb8826a2bb84_44 : Rule :=
  ⟨"政府及其工作人员", .duty, (some "自觉"), "接受", "公民、法人、社会组织和新闻媒体对其履行绿色宜居城市建设职责情况的监督"⟩
theorem rule_bb8826a2bb84_44 (e : Evidence) :
    review check_bb8826a2bb84_44 e = .fulfilled ∨ review check_bb8826a2bb84_44 e = .exercised ∨
      review check_bb8826a2bb84_44 e = .prohibited ↔ occurred check_bb8826a2bb84_44 e :=
  event_iff check_bb8826a2bb84_44 e
example : tests check_bb8826a2bb84_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第二十条（节选）　县（区）、乡（镇）人民政府应当建设具备综合服务功能的便民服务机构，
正向行为及其限定核对
-/
def check_8935f8495fab_20 : Rule :=
  ⟨"县（区）、乡（镇）人民政府", .duty, none, "建设", "具备综合服务功能的便民服务机构"⟩
theorem rule_8935f8495fab_20 (e : Evidence) :
    review check_8935f8495fab_20 e = .fulfilled ∨ review check_8935f8495fab_20 e = .exercised ∨
      review check_8935f8495fab_20 e = .prohibited ↔ occurred check_8935f8495fab_20 e :=
  event_iff check_8935f8495fab_20 e
example : tests check_8935f8495fab_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
