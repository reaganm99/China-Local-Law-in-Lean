import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第五条（节选）　市、县（市）区人民政府劳动行政部门会同同级工会和企业方面代表建立协调劳动关系三方机制，
制度建设动作核对
-/
def check_64ea01b7d744_5 : Rule :=
  ⟨"市、县（市）区人民政府劳动行政部门会同同级工会和企业方面代表", .stated, "", .establish, none, "协调劳动关系三方机制"⟩
theorem rule_64ea01b7d744_5 (e : Evidence) :
    review check_64ea01b7d744_5 e = .matched ↔ confirmed check_64ea01b7d744_5 e :=
  matched_iff check_64ea01b7d744_5 e
example : tests check_64ea01b7d744_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第十条（节选）　供热经营实行许可制度。
制度运行与推行核对
-/
def check_320040013689_10 : Rule :=
  ⟨"供热经营", .stated, "", .operate, none, "许可制度"⟩
theorem rule_320040013689_10 (e : Evidence) :
    review check_320040013689_10 e = .matched ↔ confirmed check_320040013689_10 e :=
  matched_iff check_320040013689_10 e
example : tests check_320040013689_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第二十八条（节选）　销（预）售商品房屋实行许可证制度。
制度运行与推行核对
-/
def check_0b7d940cc60a_28 : Rule :=
  ⟨"销（预）售商品房屋", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_0b7d940cc60a_28 (e : Evidence) :
    review check_0b7d940cc60a_28 e = .matched ↔ confirmed check_0b7d940cc60a_28 e :=
  matched_iff check_0b7d940cc60a_28 e
example : tests check_0b7d940cc60a_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第二十条（节选）　本市燃气经营实行许可证制度。
制度运行与推行核对
-/
def check_8474f0cee302_20 : Rule :=
  ⟨"本市燃气经营", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_8474f0cee302_20 (e : Evidence) :
    review check_8474f0cee302_20 e = .matched ↔ confirmed check_8474f0cee302_20 e :=
  matched_iff check_8474f0cee302_20 e
example : tests check_8474f0cee302_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第十二条（节选）　志愿服务组织应当实行志愿者注册制度，
制度运行与推行核对
-/
def check_984b0df7da74_12 : Rule :=
  ⟨"志愿服务组织", .duty, "", .operate, none, "志愿者注册制度"⟩
theorem rule_984b0df7da74_12 (e : Evidence) :
    review check_984b0df7da74_12 e = .matched ↔ confirmed check_984b0df7da74_12 e :=
  matched_iff check_984b0df7da74_12 e
example : tests check_984b0df7da74_12 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第二十六条（节选）　注册志愿者实行星级评价制度，
制度运行与推行核对
-/
def check_984b0df7da74_26 : Rule :=
  ⟨"注册志愿者", .stated, "", .operate, none, "星级评价制度"⟩
theorem rule_984b0df7da74_26 (e : Evidence) :
    review check_984b0df7da74_26 e = .matched ↔ confirmed check_984b0df7da74_26 e :=
  matched_iff check_984b0df7da74_26 e
example : tests check_984b0df7da74_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第八条（节选）　市人民政府建立科学技术奖励制度，
制度建设动作核对
-/
def check_fa3276c16b72_8 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "科学技术奖励制度"⟩
theorem rule_fa3276c16b72_8 (e : Evidence) :
    review check_fa3276c16b72_8 e = .matched ↔ confirmed check_fa3276c16b72_8 e :=
  matched_iff check_fa3276c16b72_8 e
example : tests check_fa3276c16b72_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第七条（节选）　节约用水实行居民生活用户和单位用户分类管理。
制度运行与推行核对
-/
def check_28f13bc2917b_7 : Rule :=
  ⟨"节约用水", .stated, "", .operate, none, "居民生活用户和单位用户分类管理"⟩
theorem rule_28f13bc2917b_7 (e : Evidence) :
    review check_28f13bc2917b_7 e = .matched ↔ confirmed check_28f13bc2917b_7 e :=
  matched_iff check_28f13bc2917b_7 e
example : tests check_28f13bc2917b_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
