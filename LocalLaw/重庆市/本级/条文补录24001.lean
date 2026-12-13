import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第三条（节选）　本条例所称规范性文件，是指人民代表大会（以下称人大）及其常务委员会（以下称人大常委会）、人民政府、监察委员会、人民法院、人民检察院等（以下称制定机关）制定的涉及公民、法人和其他组织的权利与义务，具有普遍约束力，可以反复适用的文件。
地方文件明列术语与完整释义
-/
def check_db50c4654fe3_3 : Rule :=
  ⟨"规范性文件", "人民代表大会（以下称人大）及其常务委员会（以下称人大常委会）、人民政府、监察委员会、人民法院、人民检察院等（以下称制定机关）制定的涉及公民、法人和其他组织的权利与义务，具有普遍约束力，可以反复适用的文件"⟩
theorem rule_db50c4654fe3_3 (e : Review) :
    assess check_db50c4654fe3_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_db50c4654fe3_3.term = .yes ∧
      ((e.description check_db50c4654fe3_3.meaning = .yes ∧ e.usage check_db50c4654fe3_3.term = .no) ∨
       (e.description check_db50c4654fe3_3.meaning = .no ∧ e.usage check_db50c4654fe3_3.term = .yes)) :=
  conflict_iff check_db50c4654fe3_3 e
example : tests check_db50c4654fe3_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第五十二条（节选）　（二）限额以下村镇建设工程，是指限额以上工程范围之外的其他村镇建设项目。
地方文件明列术语与完整释义
-/
def check_1130839cb8ba_52 : Rule :=
  ⟨"限额以下村镇建设工程", "限额以上工程范围之外的其他村镇建设项目"⟩
theorem rule_1130839cb8ba_52 (e : Review) :
    assess check_1130839cb8ba_52 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1130839cb8ba_52.term = .yes ∧
      ((e.description check_1130839cb8ba_52.meaning = .yes ∧ e.usage check_1130839cb8ba_52.term = .no) ∨
       (e.description check_1130839cb8ba_52.meaning = .no ∧ e.usage check_1130839cb8ba_52.term = .yes)) :=
  conflict_iff check_1130839cb8ba_52 e
example : tests check_1130839cb8ba_52 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第四十九条（节选）　（三）半专业森林火灾扑救队伍，是指有组织，有保障，队员相对集中，具有较好的森林火灾扑救技能和装备的队伍。
地方文件明列术语与完整释义
-/
def check_d4537728a74d_49 : Rule :=
  ⟨"半专业森林火灾扑救队伍", "有组织，有保障，队员相对集中，具有较好的森林火灾扑救技能和装备的队伍"⟩
theorem rule_d4537728a74d_49 (e : Review) :
    assess check_d4537728a74d_49 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d4537728a74d_49.term = .yes ∧
      ((e.description check_d4537728a74d_49.meaning = .yes ∧ e.usage check_d4537728a74d_49.term = .no) ∨
       (e.description check_d4537728a74d_49.meaning = .no ∧ e.usage check_d4537728a74d_49.term = .yes)) :=
  conflict_iff check_d4537728a74d_49 e
example : tests check_d4537728a74d_49 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第二条（节选）　本条例所称价格认定，是指经有关国家机关（以下简称提出机关）提出，由价格认定机构对案件中价格不明或者价格有争议的，实行市场调节价的有形产品、无形资产和各类有偿服务进行价格确认的行为。
地方文件明列术语与完整释义
-/
def check_8bf2674a0b5d_2 : Rule :=
  ⟨"价格认定", "经有关国家机关（以下简称提出机关）提出，由价格认定机构对案件中价格不明或者价格有争议的，实行市场调节价的有形产品、无形资产和各类有偿服务进行价格确认的行为"⟩
theorem rule_8bf2674a0b5d_2 (e : Review) :
    assess check_8bf2674a0b5d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8bf2674a0b5d_2.term = .yes ∧
      ((e.description check_8bf2674a0b5d_2.meaning = .yes ∧ e.usage check_8bf2674a0b5d_2.term = .no) ∨
       (e.description check_8bf2674a0b5d_2.meaning = .no ∧ e.usage check_8bf2674a0b5d_2.term = .yes)) :=
  conflict_iff check_8bf2674a0b5d_2 e
example : tests check_8bf2674a0b5d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第九十八条（节选）　本条例所称污染防治设施，是指为防治生产经营活动产生的废水、废气、粉尘、烟尘、固体废弃物、噪声、振动、辐射等污染而建设的处理（处置）设施，包括污染治理设施（设备）、污染物收集传输系统、排污口、污染物监测、监控设备和污染事故防控设施等。
地方文件明列术语与完整释义
-/
def check_35b3ceb95a12_98 : Rule :=
  ⟨"污染防治设施", "为防治生产经营活动产生的废水、废气、粉尘、烟尘、固体废弃物、噪声、振动、辐射等污染而建设的处理（处置）设施，包括污染治理设施（设备）、污染物收集传输系统、排污口、污染物监测、监控设备和污染事故防控设施等"⟩
theorem rule_35b3ceb95a12_98 (e : Review) :
    assess check_35b3ceb95a12_98 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_35b3ceb95a12_98.term = .yes ∧
      ((e.description check_35b3ceb95a12_98.meaning = .yes ∧ e.usage check_35b3ceb95a12_98.term = .no) ∨
       (e.description check_35b3ceb95a12_98.meaning = .no ∧ e.usage check_35b3ceb95a12_98.term = .yes)) :=
  conflict_iff check_35b3ceb95a12_98 e
example : tests check_35b3ceb95a12_98 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
