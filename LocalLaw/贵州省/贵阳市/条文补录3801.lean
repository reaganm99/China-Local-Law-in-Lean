import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第三条（节选）　人民调解委员会调解民间纠纷，应当遵循依法合理、自愿平等、公平公正、及时便民、尊重当事人诉讼权利的原则。
原则适用核对
-/
def check_619a5241e8c3_3 : Rule := ⟨"人民调解委员会调解民间纠纷，", none, .principle, "依法合理、自愿平等、公平公正、及时便民、尊重当事人诉讼权利的原则",
    "依法合理、自愿平等、公平公正、及时便民、尊重当事人诉讼权利的原则", [], none⟩
theorem rule_619a5241e8c3_3 (e : Evidence) :
    review check_619a5241e8c3_3 e = .unmet ↔ gap check_619a5241e8c3_3 e :=
  gap_iff check_619a5241e8c3_3 e
example : tests check_619a5241e8c3_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第三条（节选）　城市供水用水应当遵循开发水源、安全供水、计划用水、节约用水相结合的原则。
原则适用核对
-/
def check_22bbf3183a68_3 : Rule := ⟨"城市供水用水", none, .principle, "开发水源、安全供水、计划用水、节约用水相结合的原则",
    "开发水源、安全供水、计划用水、节约用水相结合的原则", [], none⟩
theorem rule_22bbf3183a68_3 (e : Evidence) :
    review check_22bbf3183a68_3 e = .unmet ↔ gap check_22bbf3183a68_3 e :=
  gap_iff check_22bbf3183a68_3 e
example : tests check_22bbf3183a68_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第十条（节选）　新建、扩建、改建城市道路、交通枢纽、商业街区、旅游景点、体育场馆、住宅小区，应当按照城市综合交通体系规划配建、增建公共客运设施。
依规办理核对
-/
def check_77ce5fab741e_10 : Rule := ⟨"新建、扩建、改建城市道路、交通枢纽、商业街区、旅游景点、体育场馆、住宅小区，", none, .applyRule, "城市综合交通体系规划",
    "城市综合交通体系规划", [], some "配建、增建公共客运设施"⟩
theorem rule_77ce5fab741e_10 (e : Evidence) :
    review check_77ce5fab741e_10 e = .unmet ↔ gap check_77ce5fab741e_10 e :=
  gap_iff check_77ce5fab741e_10 e
example : tests check_77ce5fab741e_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文节选
第二十三条（节选）　单位和个人承办建筑垃圾消纳场，应当依照法律、行政法规规定的条件、程序。
依规办理核对
-/
def check_6b2af3438952_23 : Rule := ⟨"单位和个人承办建筑垃圾消纳场，", none, .applyRule, "法律、行政法规",
    "法律、行政法规", [], some "规定的条件、程序"⟩
theorem rule_6b2af3438952_23 (e : Evidence) :
    review check_6b2af3438952_23 e = .unmet ↔ gap check_6b2af3438952_23 e :=
  gap_iff check_6b2af3438952_23 e
example : tests check_6b2af3438952_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第二条（节选）　在城市规划区内使用城市公共供水和自建设施供水的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_09ed195d39de_2 : Rule := ⟨"在城市规划区内使用城市公共供水和自建设施供水的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_09ed195d39de_2 (e : Evidence) :
    review check_09ed195d39de_2 e = .unmet ↔ gap check_09ed195d39de_2 e :=
  gap_iff check_09ed195d39de_2 e
example : tests check_09ed195d39de_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第二条（节选）　在本市行政区域内从事建设工程活动以及对建设工程安全生产的监督管理，应当遵守本规定。
遵守执行核对
-/
def check_922c6e07c633_2 : Rule := ⟨"在本市行政区域内从事建设工程活动以及对建设工程安全生产的监督管理，", some "本市行政区域内", .observe, "本规定",
    "本规定", [], none⟩
theorem rule_922c6e07c633_2 (e : Evidence) :
    review check_922c6e07c633_2 e = .unmet ↔ gap check_922c6e07c633_2 e :=
  gap_iff check_922c6e07c633_2 e
example : tests check_922c6e07c633_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第二条（节选）　本市行政区域内的机关、企业事业单位、社会团体、其他组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_870b444ca203_2 : Rule := ⟨"本市行政区域内的机关、企业事业单位、社会团体、其他组织和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_870b444ca203_2 (e : Evidence) :
    review check_870b444ca203_2 e = .unmet ↔ gap check_870b444ca203_2 e :=
  gap_iff check_870b444ca203_2 e
example : tests check_870b444ca203_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第二条（节选）　本市行政区域内的单位和个人，应当遵守本规定。
遵守执行核对
-/
def check_064d3b7bbd89_2 : Rule := ⟨"本市行政区域内的单位和个人，", some "本市行政区域内", .observe, "本规定",
    "本规定", [], none⟩
theorem rule_064d3b7bbd89_2 (e : Evidence) :
    review check_064d3b7bbd89_2 e = .unmet ↔ gap check_064d3b7bbd89_2 e :=
  gap_iff check_064d3b7bbd89_2 e
example : tests check_064d3b7bbd89_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第三条（节选）　殡葬活动及其管理，应当坚持实行火葬、节约土地、保护环境、文明节俭的原则。
原则适用核对
-/
def check_db227fe0cec8_3 : Rule := ⟨"殡葬活动及其管理，", none, .principle, "实行火葬、节约土地、保护环境、文明节俭的原则",
    "实行火葬", ["节约土地", "保护环境", "文明节俭"], none⟩
theorem rule_db227fe0cec8_3 (e : Evidence) :
    review check_db227fe0cec8_3 e = .unmet ↔ gap check_db227fe0cec8_3 e :=
  gap_iff check_db227fe0cec8_3 e
example : tests check_db227fe0cec8_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第二条（节选）　本市行政区域内的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_cf892b4be120_2 : Rule := ⟨"本市行政区域内的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_cf892b4be120_2 (e : Evidence) :
    review check_cf892b4be120_2 e = .unmet ↔ gap check_cf892b4be120_2 e :=
  gap_iff check_cf892b4be120_2 e
example : tests check_cf892b4be120_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第二十条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等群团组织，应当结合各自职责协助政府及其有关部门开展社区戒毒康复工作。
结合因素核对
-/
def check_454554ce01c4_20 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等群团组织，", none, .consider, "各自职责",
    "各自职责", [], some "协助政府及其有关部门开展社区戒毒康复工作"⟩
theorem rule_454554ce01c4_20 (e : Evidence) :
    review check_454554ce01c4_20 e = .unmet ↔ gap check_454554ce01c4_20 e :=
  gap_iff check_454554ce01c4_20 e
example : tests check_454554ce01c4_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文节选
第二条（节选）　本市行政区域内妊娠14周以上的妇女进行人工终止妊娠，以及实施、管理的机构和有关行政部门应当遵守本规定。
遵守执行核对
-/
def check_4eca6855f486_2 : Rule := ⟨"本市行政区域内妊娠14周以上的妇女进行人工终止妊娠，以及实施、管理的机构和有关行政部门", some "本市行政区域内", .observe, "本规定",
    "本规定", [], none⟩
theorem rule_4eca6855f486_2 (e : Evidence) :
    review check_4eca6855f486_2 e = .unmet ↔ gap check_4eca6855f486_2 e :=
  gap_iff check_4eca6855f486_2 e
example : tests check_4eca6855f486_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第三条（节选）　阿哈水库流域水资源环境保护管理应当坚持科学规划、绿色发展、保护优先、合理利用、公众参与的原则。
原则适用核对
-/
def check_97601d8be6a2_3 : Rule := ⟨"阿哈水库流域水资源环境保护管理", none, .principle, "科学规划、绿色发展、保护优先、合理利用、公众参与的原则",
    "科学规划、绿色发展、保护优先、合理利用、公众参与的原则", [], none⟩
theorem rule_97601d8be6a2_3 (e : Evidence) :
    review check_97601d8be6a2_3 e = .unmet ↔ gap check_97601d8be6a2_3 e :=
  gap_iff check_97601d8be6a2_3 e
example : tests check_97601d8be6a2_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第二条（节选）　在高新区从事高新技术产业以及与高新技术产业相关的活动，应当遵守本条例。
遵守执行核对
-/
def check_fbb5fd33cf3d_2 : Rule := ⟨"在高新区从事高新技术产业以及与高新技术产业相关的活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fbb5fd33cf3d_2 (e : Evidence) :
    review check_fbb5fd33cf3d_2 e = .unmet ↔ gap check_fbb5fd33cf3d_2 e :=
  gap_iff check_fbb5fd33cf3d_2 e
example : tests check_fbb5fd33cf3d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第七条（节选）　对高新区引进的高层次人才，市人民政府有关部门应当按照本市引进人才的有关规定优先办理聘用、录用、户籍等有关手续。
依规办理核对
-/
def check_fbb5fd33cf3d_7 : Rule := ⟨"对高新区引进的高层次人才，市人民政府有关部门", none, .applyRule, "本市引进人才的有关规定",
    "本市引进人才的有关规定", [], some "优先办理聘用、录用、户籍等有关手续"⟩
theorem rule_fbb5fd33cf3d_7 (e : Evidence) :
    review check_fbb5fd33cf3d_7 e = .unmet ↔ gap check_fbb5fd33cf3d_7 e :=
  gap_iff check_fbb5fd33cf3d_7 e
example : tests check_fbb5fd33cf3d_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
