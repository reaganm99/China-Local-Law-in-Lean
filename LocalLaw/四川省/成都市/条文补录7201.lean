import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第六十四条（节选）　本市建立多元化涉企纠纷解决机制，
制度建设动作核对
-/
def check_aafa900937ca_64 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "多元化涉企纠纷解决机制"⟩
theorem rule_aafa900937ca_64 (e : Evidence) :
    review check_aafa900937ca_64 e = .matched ↔ confirmed check_aafa900937ca_64 e :=
  matched_iff check_aafa900937ca_64 e
example : tests check_aafa900937ca_64 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第三十三条（节选）　本市建立住房租赁行业信用管理制度，
制度建设动作核对
-/
def check_5fd4f1b8ea7f_33 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "住房租赁行业信用管理制度"⟩
theorem rule_5fd4f1b8ea7f_33 (e : Evidence) :
    review check_5fd4f1b8ea7f_33 e = .matched ↔ confirmed check_5fd4f1b8ea7f_33 e :=
  matched_iff check_5fd4f1b8ea7f_33 e
example : tests check_5fd4f1b8ea7f_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第十九条（节选）　本市建立园林绿化企业诚信管理制度，
制度建设动作核对
-/
def check_09c8087cfe6e_19 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "园林绿化企业诚信管理制度"⟩
theorem rule_09c8087cfe6e_19 (e : Evidence) :
    review check_09c8087cfe6e_19 e = .matched ↔ confirmed check_09c8087cfe6e_19 e :=
  matched_iff check_09c8087cfe6e_19 e
example : tests check_09c8087cfe6e_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第四十二条（节选）　市和区(市)县人力资源社会保障部门建立就业援助基地申报、认定和退出制度，
制度建设动作核对
-/
def check_b038cac912cf_42 : Rule :=
  ⟨"市和区(市)县人力资源社会保障部门", .stated, "", .establish, none, "就业援助基地申报、认定和退出制度"⟩
theorem rule_b038cac912cf_42 (e : Evidence) :
    review check_b038cac912cf_42 e = .matched ↔ confirmed check_b038cac912cf_42 e :=
  matched_iff check_b038cac912cf_42 e
example : tests check_b038cac912cf_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第十九条（节选）　本市建筑垃圾运输实行公司化、规模化、专业化运营管理。
制度运行与推行核对
-/
def check_56daf865b7ca_19 : Rule :=
  ⟨"本市建筑垃圾运输", .stated, "", .operate, none, "公司化、规模化、专业化运营管理"⟩
theorem rule_56daf865b7ca_19 (e : Evidence) :
    review check_56daf865b7ca_19 e = .matched ↔ confirmed check_56daf865b7ca_19 e :=
  matched_iff check_56daf865b7ca_19 e
example : tests check_56daf865b7ca_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第五条（节选）　生态环境主管部门对水污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_709a0cf85ff7_5 : Rule :=
  ⟨"生态环境主管部门对水污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_709a0cf85ff7_5 (e : Evidence) :
    review check_709a0cf85ff7_5 e = .matched ↔ confirmed check_709a0cf85ff7_5 e :=
  matched_iff check_709a0cf85ff7_5 e
example : tests check_709a0cf85ff7_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第九条（节选）　烟草专卖品的运输实行准运证制度。
制度运行与推行核对
-/
def check_ccabcc784b16_9 : Rule :=
  ⟨"烟草专卖品的运输", .stated, "", .operate, none, "准运证制度"⟩
theorem rule_ccabcc784b16_9 (e : Evidence) :
    review check_ccabcc784b16_9 e = .matched ↔ confirmed check_ccabcc784b16_9 e :=
  matched_iff check_ccabcc784b16_9 e
example : tests check_ccabcc784b16_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第十六条（节选）　燃气经营依法实行许可证制度。
制度运行与推行核对
-/
def check_4188d2d5268c_16 : Rule :=
  ⟨"燃气经营", .stated, "依法", .operate, none, "许可证制度"⟩
theorem rule_4188d2d5268c_16 (e : Evidence) :
    review check_4188d2d5268c_16 e = .matched ↔ confirmed check_4188d2d5268c_16 e :=
  matched_iff check_4188d2d5268c_16 e
example : tests check_4188d2d5268c_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第十六条（节选）　市教育主管部门会同相关部门完善全市社区教育课程体系，
制度建设动作核对
-/
def check_946588ca726c_16 : Rule :=
  ⟨"市教育主管部门会同相关部门", .stated, "", .improve, none, "全市社区教育课程体系"⟩
theorem rule_946588ca726c_16 (e : Evidence) :
    review check_946588ca726c_16 e = .matched ↔ confirmed check_946588ca726c_16 e :=
  matched_iff check_946588ca726c_16 e
example : tests check_946588ca726c_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第十一条（节选）　本市建立以企业为主体、市场为导向、产学研用结合的技术创新体系。
制度建设动作核对
-/
def check_dc9e860d555c_11 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "以企业为主体、市场为导向、产学研用结合的技术创新体系"⟩
theorem rule_dc9e860d555c_11 (e : Evidence) :
    review check_dc9e860d555c_11 e = .matched ↔ confirmed check_dc9e860d555c_11 e :=
  matched_iff check_dc9e860d555c_11 e
example : tests check_dc9e860d555c_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第五十一条（节选）　本市建立健全首台（套）重大技术装备的奖励、应用补助机制，
制度建立和完善分项核对
-/
def check_dc9e860d555c_51 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "首台（套）重大技术装备的奖励、应用补助机制"⟩
theorem rule_dc9e860d555c_51 (e : Evidence) :
    review check_dc9e860d555c_51 e = .matched ↔ confirmed check_dc9e860d555c_51 e :=
  matched_iff check_dc9e860d555c_51 e
example : tests check_dc9e860d555c_51 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第二十六条（节选）　本市建立以企业为主体、市场为导向、产学研用深度融合的技术创新体系，
制度建设动作核对
-/
def check_74e310a9e7a9_26 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "以企业为主体、市场为导向、产学研用深度融合的技术创新体系"⟩
theorem rule_74e310a9e7a9_26 (e : Evidence) :
    review check_74e310a9e7a9_26 e = .matched ↔ confirmed check_74e310a9e7a9_26 e :=
  matched_iff check_74e310a9e7a9_26 e
example : tests check_74e310a9e7a9_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第四十七条（节选）　本市建立科技创新守信激励和失信惩戒机制，
制度建设动作核对
-/
def check_74e310a9e7a9_47 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "科技创新守信激励和失信惩戒机制"⟩
theorem rule_74e310a9e7a9_47 (e : Evidence) :
    review check_74e310a9e7a9_47 e = .matched ↔ confirmed check_74e310a9e7a9_47 e :=
  matched_iff check_74e310a9e7a9_47 e
example : tests check_74e310a9e7a9_47 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第九条（节选）　节约用水实行居民用户和非居民用户分类管理。
制度运行与推行核对
-/
def check_62f076ed3d17_9 : Rule :=
  ⟨"节约用水", .stated, "", .operate, none, "居民用户和非居民用户分类管理"⟩
theorem rule_62f076ed3d17_9 (e : Evidence) :
    review check_62f076ed3d17_9 e = .matched ↔ confirmed check_62f076ed3d17_9 e :=
  matched_iff check_62f076ed3d17_9 e
example : tests check_62f076ed3d17_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第二条（节选）　行政执法机关实行行政执法责任制，
制度运行与推行核对
-/
def check_007131cf00a5_2 : Rule :=
  ⟨"行政执法机关", .stated, "", .operate, none, "行政执法责任制"⟩
theorem rule_007131cf00a5_2 (e : Evidence) :
    review check_007131cf00a5_2 e = .matched ↔ confirmed check_007131cf00a5_2 e :=
  matched_iff check_007131cf00a5_2 e
example : tests check_007131cf00a5_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第三十二条（节选）　行政执法人员实施行政执法责任制，
制度运行与推行核对
-/
def check_007131cf00a5_32 : Rule :=
  ⟨"行政执法人员", .stated, "", .implement, none, "行政执法责任制"⟩
theorem rule_007131cf00a5_32 (e : Evidence) :
    review check_007131cf00a5_32 e = .matched ↔ confirmed check_007131cf00a5_32 e :=
  matched_iff check_007131cf00a5_32 e
example : tests check_007131cf00a5_32 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
