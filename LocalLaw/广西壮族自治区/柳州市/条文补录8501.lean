import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第二条（节选）　本市市区以及县人民政府所在地镇范围内的农贸市场的规划建设、经营规范、监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_6182c57cd7c0_2 : Rule :=
  ⟨none, "本市市区以及县人民政府所在地镇范围内的农贸市场的规划建设、经营规范、监督管理等活动", .direct, "本条例", false⟩
theorem rule_6182c57cd7c0_2 (e : Evidence) :
    review check_6182c57cd7c0_2 e = expected check_6182c57cd7c0_2 ↔ applies check_6182c57cd7c0_2 e :=
  conclusion_iff check_6182c57cd7c0_2 e
example : tests check_6182c57cd7c0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第三十八条（节选）　各县对其他乡（镇）农贸市场的监督管理可参照本条例执行。
可选参照与事项核对
-/
def check_6182c57cd7c0_38 : Rule :=
  ⟨none, "各县对其他乡（镇）农贸市场的监督管理", .optional, "本条例执行", false⟩
theorem rule_6182c57cd7c0_38 (e : Evidence) :
    review check_6182c57cd7c0_38 e = expected check_6182c57cd7c0_38 ↔ applies check_6182c57cd7c0_38 e :=
  conclusion_iff check_6182c57cd7c0_38 e
example : tests check_6182c57cd7c0_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第五十五条（节选）　市辖县行政区域内的历史文化名城、名镇、历史文化街区、历史地段、历史建筑、传统地名、工业遗产的保护、管理和利用可参照本条例执行。
可选参照与事项核对
-/
def check_9134ee6f3886_55 : Rule :=
  ⟨none, "市辖县行政区域内的历史文化名城、名镇、历史文化街区、历史地段、历史建筑、传统地名、工业遗产的保护、管理和利用", .optional, "本条例执行", false⟩
theorem rule_9134ee6f3886_55 (e : Evidence) :
    review check_9134ee6f3886_55 e = expected check_9134ee6f3886_55 ↔ applies check_9134ee6f3886_55 e :=
  conclusion_iff check_9134ee6f3886_55 e
example : tests check_9134ee6f3886_55 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第二条（节选）　本条例适用于本市城市规划区范围内的城市绿化规划、建设、保护和管理等活动。
直接适用与事项核对
-/
def check_ee089d6b8452_2 : Rule :=
  ⟨none, "本市城市规划区范围内的城市绿化规划、建设、保护和管理等活动", .direct, "本条例", false⟩
theorem rule_ee089d6b8452_2 (e : Evidence) :
    review check_ee089d6b8452_2 e = expected check_ee089d6b8452_2 ↔ applies check_ee089d6b8452_2 e :=
  conclusion_iff check_ee089d6b8452_2 e
example : tests check_ee089d6b8452_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第四十五条（节选）　县辖区域的建制镇规划区范围内绿化管理可以参照本条例执行。
可选参照与事项核对
-/
def check_ee089d6b8452_45 : Rule :=
  ⟨none, "县辖区域的建制镇规划区范围内绿化管理", .optional, "本条例执行", false⟩
theorem rule_ee089d6b8452_45 (e : Evidence) :
    review check_ee089d6b8452_45 e = expected check_ee089d6b8452_45 ↔ applies check_ee089d6b8452_45 e :=
  conclusion_iff check_ee089d6b8452_45 e
example : tests check_ee089d6b8452_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第三十三条（节选）　实施职业教育的普通高等学校、职业培训机构等可以参照本条例执行。
可选参照与事项核对
-/
def check_e7f245f3fbe7_33 : Rule :=
  ⟨none, "实施职业教育的普通高等学校、职业培训机构等", .optional, "本条例执行", false⟩
theorem rule_e7f245f3fbe7_33 (e : Evidence) :
    review check_e7f245f3fbe7_33 e = expected check_e7f245f3fbe7_33 ↔ applies check_e7f245f3fbe7_33 e :=
  conclusion_iff check_e7f245f3fbe7_33 e
example : tests check_e7f245f3fbe7_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第二条（节选）　莲花山的规划、建设、保护和管理，适用本条例。
直接适用与事项核对
-/
def check_eea38aadb2d2_2 : Rule :=
  ⟨none, "莲花山的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_eea38aadb2d2_2 (e : Evidence) :
    review check_eea38aadb2d2_2 e = expected check_eea38aadb2d2_2 ↔ applies check_eea38aadb2d2_2 e :=
  conclusion_iff check_eea38aadb2d2_2 e
example : tests check_eea38aadb2d2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文节选
第二条（节选）　本市市区范围内餐厨垃圾的产生、收集、运输、处置等活动及相关的监督管理适用本规定。
直接适用与事项核对
-/
def check_fc52fb5af7e9_2 : Rule :=
  ⟨some "本市市区范围内", "餐厨垃圾的产生、收集、运输、处置等活动及相关的监督管理", .direct, "本规定", false⟩
theorem rule_fc52fb5af7e9_2 (e : Evidence) :
    review check_fc52fb5af7e9_2 e = expected check_fc52fb5af7e9_2 ↔ applies check_fc52fb5af7e9_2 e :=
  conclusion_iff check_fc52fb5af7e9_2 e
example : tests check_fc52fb5af7e9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
