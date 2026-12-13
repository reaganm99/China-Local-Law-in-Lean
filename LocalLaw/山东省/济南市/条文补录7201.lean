import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第八条（节选）　市民服务热线工作实行考核制度，
制度运行与推行核对
-/
def check_55188a4fd589_8 : Rule :=
  ⟨"市民服务热线工作", .stated, "", .operate, none, "考核制度"⟩
theorem rule_55188a4fd589_8 (e : Evidence) :
    review check_55188a4fd589_8 e = .matched ↔ confirmed check_55188a4fd589_8 e :=
  matched_iff check_55188a4fd589_8 e
example : tests check_55188a4fd589_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第八条（节选）　本市建立重大事项议题协调机制，
制度建设动作核对
-/
def check_a7862a613140_8 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "重大事项议题协调机制"⟩
theorem rule_a7862a613140_8 (e : Evidence) :
    review check_a7862a613140_8 e = .matched ↔ confirmed check_a7862a613140_8 e :=
  matched_iff check_a7862a613140_8 e
example : tests check_a7862a613140_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第十六条（节选）　市、区县人民政府应当逐步完善扶残助学制度，
制度建设动作核对
-/
def check_1f90cda263ef_16 : Rule :=
  ⟨"市、区县人民政府", .duty, "逐步", .improve, none, "扶残助学制度"⟩
theorem rule_1f90cda263ef_16 (e : Evidence) :
    review check_1f90cda263ef_16 e = .matched ↔ confirmed check_1f90cda263ef_16 e :=
  matched_iff check_1f90cda263ef_16 e
example : tests check_1f90cda263ef_16 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .missing, .matched, .matched, .matched] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第十四条（节选）　农村公路建设项目依法实行招投标制度。
制度运行与推行核对
-/
def check_52e8080f99df_14 : Rule :=
  ⟨"农村公路建设项目", .stated, "依法", .operate, none, "招投标制度"⟩
theorem rule_52e8080f99df_14 (e : Evidence) :
    review check_52e8080f99df_14 e = .matched ↔ confirmed check_52e8080f99df_14 e :=
  matched_iff check_52e8080f99df_14 e
example : tests check_52e8080f99df_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第十五条（节选）　农村公路建设项目实行施工许可制度。
制度运行与推行核对
-/
def check_52e8080f99df_15 : Rule :=
  ⟨"农村公路建设项目", .stated, "", .operate, none, "施工许可制度"⟩
theorem rule_52e8080f99df_15 (e : Evidence) :
    review check_52e8080f99df_15 e = .matched ↔ confirmed check_52e8080f99df_15 e :=
  matched_iff check_52e8080f99df_15 e
example : tests check_52e8080f99df_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第十六条（节选）　农村公路建设项目实行工程监理制度。
制度运行与推行核对
-/
def check_52e8080f99df_16 : Rule :=
  ⟨"农村公路建设项目", .stated, "", .operate, none, "工程监理制度"⟩
theorem rule_52e8080f99df_16 (e : Evidence) :
    review check_52e8080f99df_16 e = .matched ↔ confirmed check_52e8080f99df_16 e :=
  matched_iff check_52e8080f99df_16 e
example : tests check_52e8080f99df_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第九条（节选）　本市实行城市市容维护管理责任制度。
制度运行与推行核对
-/
def check_62465ef20e47_9 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "城市市容维护管理责任制度"⟩
theorem rule_62465ef20e47_9 (e : Evidence) :
    review check_62465ef20e47_9 e = .matched ↔ confirmed check_62465ef20e47_9 e :=
  matched_iff check_62465ef20e47_9 e
example : tests check_62465ef20e47_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第二十七条（节选）　城市轨道交通实行保护区管理制度。
制度运行与推行核对
-/
def check_43b306a64e48_27 : Rule :=
  ⟨"城市轨道交通", .stated, "", .operate, none, "保护区管理制度"⟩
theorem rule_43b306a64e48_27 (e : Evidence) :
    review check_43b306a64e48_27 e = .matched ↔ confirmed check_43b306a64e48_27 e :=
  matched_iff check_43b306a64e48_27 e
example : tests check_43b306a64e48_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第五条（节选）　市人民政府建立联席会议制度，
制度建设动作核对
-/
def check_f1add642c296_5 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "联席会议制度"⟩
theorem rule_f1add642c296_5 (e : Evidence) :
    review check_f1add642c296_5 e = .matched ↔ confirmed check_f1add642c296_5 e :=
  matched_iff check_f1add642c296_5 e
example : tests check_f1add642c296_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第二十条（节选）　养犬管理实行重点管理区登记收费制度。
制度运行与推行核对
-/
def check_d8558067ceb3_20 : Rule :=
  ⟨"养犬管理", .stated, "", .operate, none, "重点管理区登记收费制度"⟩
theorem rule_d8558067ceb3_20 (e : Evidence) :
    review check_d8558067ceb3_20 e = .matched ↔ confirmed check_d8558067ceb3_20 e :=
  matched_iff check_d8558067ceb3_20 e
example : tests check_d8558067ceb3_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第二十五条（节选）　采伐林木实行限额凭证采伐、限期更新的制度。
制度运行与推行核对
-/
def check_600cb1eb0c98_25 : Rule :=
  ⟨"采伐林木", .stated, "", .operate, none, "限额凭证采伐、限期更新的制度"⟩
theorem rule_600cb1eb0c98_25 (e : Evidence) :
    review check_600cb1eb0c98_25 e = .matched ↔ confirmed check_600cb1eb0c98_25 e :=
  matched_iff check_600cb1eb0c98_25 e
example : tests check_600cb1eb0c98_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第二十六条（节选）　水资源管理依法实施取水许可和有偿使用制度。
制度运行与推行核对
-/
def check_c2dd07cbd482_26 : Rule :=
  ⟨"水资源管理", .stated, "依法", .implement, none, "取水许可和有偿使用制度"⟩
theorem rule_c2dd07cbd482_26 (e : Evidence) :
    review check_c2dd07cbd482_26 e = .matched ↔ confirmed check_c2dd07cbd482_26 e :=
  matched_iff check_c2dd07cbd482_26 e
example : tests check_c2dd07cbd482_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第四条（节选）　本市对烟草专卖品的生产、销售、进出口依法实行专卖管理，
制度运行与推行核对
-/
def check_9a2180065b06_4 : Rule :=
  ⟨"本市对烟草专卖品的生产、销售、进出口", .stated, "依法", .operate, none, "专卖管理"⟩
theorem rule_9a2180065b06_4 (e : Evidence) :
    review check_9a2180065b06_4 e = .matched ↔ confirmed check_9a2180065b06_4 e :=
  matched_iff check_9a2180065b06_4 e
example : tests check_9a2180065b06_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第七条（节选）　本市建立济南都市圈矛盾纠纷预防和多元化解机制，
制度建设动作核对
-/
def check_dab875d950e5_7 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "济南都市圈矛盾纠纷预防和多元化解机制"⟩
theorem rule_dab875d950e5_7 (e : Evidence) :
    review check_dab875d950e5_7 e = .matched ↔ confirmed check_dab875d950e5_7 e :=
  matched_iff check_dab875d950e5_7 e
example : tests check_dab875d950e5_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第三十五条（节选）　本市实行永久性绿地保护制度。
制度运行与推行核对
-/
def check_d875caf8823f_35 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "永久性绿地保护制度"⟩
theorem rule_d875caf8823f_35 (e : Evidence) :
    review check_d875caf8823f_35 e = .matched ↔ confirmed check_d875caf8823f_35 e :=
  matched_iff check_d875caf8823f_35 e
example : tests check_d875caf8823f_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第五条（节选）　行政村档案实行集中统一管理，
制度运行与推行核对
-/
def check_3e43724c290b_5 : Rule :=
  ⟨"行政村档案", .stated, "", .operate, none, "集中统一管理"⟩
theorem rule_3e43724c290b_5 (e : Evidence) :
    review check_3e43724c290b_5 e = .matched ↔ confirmed check_3e43724c290b_5 e :=
  matched_iff check_3e43724c290b_5 e
example : tests check_3e43724c290b_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第五十四条（节选）　高新区实行重大决策听证制度。
制度运行与推行核对
-/
def check_83f3af86cb9d_54 : Rule :=
  ⟨"高新区", .stated, "", .operate, none, "重大决策听证制度"⟩
theorem rule_83f3af86cb9d_54 (e : Evidence) :
    review check_83f3af86cb9d_54 e = .matched ↔ confirmed check_83f3af86cb9d_54 e :=
  matched_iff check_83f3af86cb9d_54 e
example : tests check_83f3af86cb9d_54 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
