import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第八条（节选）　度假区的企事业单位、组织和个人，必须遵守国家法律、法规和本条例。
遵守执行核对
-/
def check_c878bac02b72_8 : Rule := ⟨"度假区的企事业单位、组织和个人，", none, .observe, "国家法律、法规和本条例",
    "国家法律、法规和本条例", [], none⟩
theorem rule_c878bac02b72_8 (e : Evidence) :
    review check_c878bac02b72_8 e = .unmet ↔ gap check_c878bac02b72_8 e :=
  gap_iff check_c878bac02b72_8 e
example : tests check_c878bac02b72_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第四十六条（节选）　乘客乘坐公共汽车应当按照营运收费标准支付车费。
依规办理核对
-/
def check_817154cf3755_46 : Rule := ⟨"乘客乘坐公共汽车", none, .applyRule, "营运收费标准",
    "营运收费标准", [], some "支付车费"⟩
theorem rule_817154cf3755_46 (e : Evidence) :
    review check_817154cf3755_46 e = .unmet ↔ gap check_817154cf3755_46 e :=
  gap_iff check_817154cf3755_46 e
example : tests check_817154cf3755_46 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第三条（节选）　杭州市市区范围内各类公园的规划、建设、管理和使用，应当遵守本条例。
遵守执行核对
-/
def check_f8c0ebd8656b_3 : Rule := ⟨"杭州市市区范围内各类公园的规划、建设、管理和使用，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f8c0ebd8656b_3 (e : Evidence) :
    review check_f8c0ebd8656b_3 e = .unmet ↔ gap check_f8c0ebd8656b_3 e :=
  gap_iff check_f8c0ebd8656b_3 e
example : tests check_f8c0ebd8656b_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第二十六条（节选）　地名的罗马字母拼写，应当符合国家公布的《汉语拼音方案》和《中国地名汉语拼音字母拼写规则》。
符合要求核对
-/
def check_de0b118bafec_26 : Rule := ⟨"地名的罗马字母拼写，", none, .matchRule, "国家公布的《汉语拼音方案》和《中国地名汉语拼音字母拼写规则》",
    "国家公布的《汉语拼音方案》和《中国地名汉语拼音字母拼写规则》", [], none⟩
theorem rule_de0b118bafec_26 (e : Evidence) :
    review check_de0b118bafec_26 e = .unmet ↔ gap check_de0b118bafec_26 e :=
  gap_iff check_de0b118bafec_26 e
example : tests check_de0b118bafec_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第二条（节选）　本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，应当遵守本条例。
遵守执行核对
-/
def check_6e1d1f706004_2 : Rule := ⟨"本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6e1d1f706004_2 (e : Evidence) :
    review check_6e1d1f706004_2 e = .unmet ↔ gap check_6e1d1f706004_2 e :=
  gap_iff check_6e1d1f706004_2 e
example : tests check_6e1d1f706004_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第二十七条（节选）　居民委员会兴办生活服务事业，应当遵守有关法律、法规。
遵守执行核对
-/
def check_ce621314ae84_27 : Rule := ⟨"居民委员会兴办生活服务事业，", none, .observe, "有关法律、法规",
    "有关法律、法规", [], none⟩
theorem rule_ce621314ae84_27 (e : Evidence) :
    review check_ce621314ae84_27 e = .unmet ↔ gap check_ce621314ae84_27 e :=
  gap_iff check_ce621314ae84_27 e
example : tests check_ce621314ae84_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第五条（节选）　工会劳动法律监督工作应当坚持依法监督、实事求是、依靠群众、与有关部门密切合作的原则。
原则适用核对
-/
def check_b19ab68d1b0c_5 : Rule := ⟨"工会劳动法律监督工作", none, .principle, "依法监督、实事求是、依靠群众、与有关部门密切合作的原则",
    "依法监督、实事求是、依靠群众、与有关部门密切合作的原则", [], none⟩
theorem rule_b19ab68d1b0c_5 (e : Evidence) :
    review check_b19ab68d1b0c_5 e = .unmet ↔ gap check_b19ab68d1b0c_5 e :=
  gap_iff check_b19ab68d1b0c_5 e
example : tests check_b19ab68d1b0c_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第三条（节选）　政府投资应当遵循科学决策、规范管理、注重绩效、公开透明、量入为出、适度平衡的原则。
原则适用核对
-/
def check_97a4c46834ed_3 : Rule := ⟨"政府投资", none, .principle, "科学决策、规范管理、注重绩效、公开透明、量入为出、适度平衡的原则",
    "科学决策", ["规范管理", "注重绩效", "公开透明", "量入为出", "适度平衡"], none⟩
theorem rule_97a4c46834ed_3 (e : Evidence) :
    review check_97a4c46834ed_3 e = .unmet ↔ gap check_97a4c46834ed_3 e :=
  gap_iff check_97a4c46834ed_3 e
example : tests check_97a4c46834ed_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第九条（节选）　智能网联汽车测试主体、应用主体和用于道路测试、创新应用的智能网联汽车，应当符合国家规定的相应条件。
符合要求核对
-/
def check_c16ee67cd9bd_9 : Rule := ⟨"智能网联汽车测试主体、应用主体和用于道路测试、创新应用的智能网联汽车，", none, .matchRule, "国家规定的相应条件",
    "国家规定的相应条件", [], none⟩
theorem rule_c16ee67cd9bd_9 (e : Evidence) :
    review check_c16ee67cd9bd_9 e = .unmet ↔ gap check_c16ee67cd9bd_9 e :=
  gap_iff check_c16ee67cd9bd_9 e
example : tests check_c16ee67cd9bd_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第二条（节选）　本市各级国家机关、社会团体、企业、事业单位和其他组织以及个人,均应当遵守本条例。
遵守执行核对
-/
def check_36b6f5904303_2 : Rule := ⟨"本市各级国家机关、社会团体、企业、事业单位和其他组织以及个人,均", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_36b6f5904303_2 (e : Evidence) :
    review check_36b6f5904303_2 e = .unmet ↔ gap check_36b6f5904303_2 e :=
  gap_iff check_36b6f5904303_2 e
example : tests check_36b6f5904303_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第五条（节选）　良渚古城遗址所在地的乡镇人民政府、街道办事处应当按照规定职责做好良渚古城遗址保护管理的相关工作。
依规办理核对
-/
def check_89cebb83f849_5 : Rule := ⟨"良渚古城遗址所在地的乡镇人民政府、街道办事处", none, .applyRule, "规定职责",
    "规定职责", [], some "做好良渚古城遗址保护管理的相关工作"⟩
theorem rule_89cebb83f849_5 (e : Evidence) :
    review check_89cebb83f849_5 e = .unmet ↔ gap check_89cebb83f849_5 e :=
  gap_iff check_89cebb83f849_5 e
example : tests check_89cebb83f849_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第三条（节选）　湘湖度假区的保护、建设和管理，应当坚持科学规划、保护优先、合理利用、注重特色的原则。
原则适用核对
-/
def check_88206e577cde_3 : Rule := ⟨"湘湖度假区的保护、建设和管理，", none, .principle, "科学规划、保护优先、合理利用、注重特色的原则",
    "科学规划", ["保护优先", "合理利用", "注重特色"], none⟩
theorem rule_88206e577cde_3 (e : Evidence) :
    review check_88206e577cde_3 e = .unmet ↔ gap check_88206e577cde_3 e :=
  gap_iff check_88206e577cde_3 e
example : tests check_88206e577cde_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第四条（节选）　西湖龙井茶保护和管理工作应当遵循依法管理、绿色发展、品牌保护、行业自律、公众参与的原则。
原则适用核对
-/
def check_102a912afffd_4 : Rule := ⟨"西湖龙井茶保护和管理工作", none, .principle, "依法管理、绿色发展、品牌保护、行业自律、公众参与的原则",
    "依法管理、绿色发展、品牌保护、行业自律、公众参与的原则", [], none⟩
theorem rule_102a912afffd_4 (e : Evidence) :
    review check_102a912afffd_4 e = .unmet ↔ gap check_102a912afffd_4 e :=
  gap_iff check_102a912afffd_4 e
example : tests check_102a912afffd_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第二条（节选）　在本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守道路交通安全法、道路交通安全法实施条例和省实施道路交通安全法办法及本条例。
遵守执行核对
-/
def check_77762c64847f_2 : Rule := ⟨"在本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "道路交通安全法、道路交通安全法实施条例和省实施道路交通安全法办法及本条例",
    "道路交通安全法、道路交通安全法实施条例和省实施道路交通安全法办法及本条例", [], none⟩
theorem rule_77762c64847f_2 (e : Evidence) :
    review check_77762c64847f_2 e = .unmet ↔ gap check_77762c64847f_2 e :=
  gap_iff check_77762c64847f_2 e
example : tests check_77762c64847f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第三条（节选）　钱塘江综合保护与发展工作应当遵循保护优先、规划引领、协调推进、统筹管理、公众参与的原则。
原则适用核对
-/
def check_151e28daca59_3 : Rule := ⟨"钱塘江综合保护与发展工作", none, .principle, "保护优先、规划引领、协调推进、统筹管理、公众参与的原则",
    "保护优先、规划引领、协调推进、统筹管理、公众参与的原则", [], none⟩
theorem rule_151e28daca59_3 (e : Evidence) :
    review check_151e28daca59_3 e = .unmet ↔ gap check_151e28daca59_3 e :=
  gap_iff check_151e28daca59_3 e
example : tests check_151e28daca59_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第三条（节选）　杭州老字号的传承与发展应当遵循市场主导和政府引导相结合、经济价值和文化价值相结合的原则。
原则适用核对
-/
def check_c161619ed6b6_3 : Rule := ⟨"杭州老字号的传承与发展", none, .principle, "市场主导和政府引导相结合、经济价值和文化价值相结合的原则",
    "市场主导和政府引导相结合、经济价值和文化价值相结合的原则", [], none⟩
theorem rule_c161619ed6b6_3 (e : Evidence) :
    review check_c161619ed6b6_3 e = .unmet ↔ gap check_c161619ed6b6_3 e :=
  gap_iff check_c161619ed6b6_3 e
example : tests check_c161619ed6b6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
