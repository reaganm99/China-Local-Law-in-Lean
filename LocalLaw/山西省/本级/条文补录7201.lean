import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第十三条（节选）　涉企经营许可事项实行分类管理。
制度运行与推行核对
-/
def check_1d01b2bea735_13 : Rule :=
  ⟨"涉企经营许可事项", .stated, "", .operate, none, "分类管理"⟩
theorem rule_1d01b2bea735_13 (e : Evidence) :
    review check_1d01b2bea735_13 e = .matched ↔ confirmed check_1d01b2bea735_13 e :=
  matched_iff check_1d01b2bea735_13 e
example : tests check_1d01b2bea735_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第二十八条（节选）　本省建立健全以知识价值为导向的科技成果权益分配机制，
制度建立和完善分项核对
-/
def check_fdba6997c789_28 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "以知识价值为导向的科技成果权益分配机制"⟩
theorem rule_fdba6997c789_28 (e : Evidence) :
    review check_fdba6997c789_28 e = .matched ↔ confirmed check_fdba6997c789_28 e :=
  matched_iff check_fdba6997c789_28 e
example : tests check_fdba6997c789_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第四条（节选）　生态环境主管部门对本行政区域土壤污染防治工作实施统一监督管理。
制度运行与推行核对
-/
def check_a3f3f8843a0e_4 : Rule :=
  ⟨"生态环境主管部门对本行政区域土壤污染防治工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_a3f3f8843a0e_4 (e : Evidence) :
    review check_a3f3f8843a0e_4 e = .matched ↔ confirmed check_a3f3f8843a0e_4 e :=
  matched_iff check_a3f3f8843a0e_4 e
example : tests check_a3f3f8843a0e_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第二十一条（节选）　城市用水实行总量控制和定额管理相结合的制度。
制度运行与推行核对
-/
def check_30a492a1f802_21 : Rule :=
  ⟨"城市用水", .stated, "", .operate, none, "总量控制和定额管理相结合的制度"⟩
theorem rule_30a492a1f802_21 (e : Evidence) :
    review check_30a492a1f802_21 e = .matched ↔ confirmed check_30a492a1f802_21 e :=
  matched_iff check_30a492a1f802_21 e
example : tests check_30a492a1f802_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第四条（节选）　县级以上人民政府生态环境主管部门对大气污染防治实施统一监督管理，
制度运行与推行核对
-/
def check_224eedd27f0b_4 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门对大气污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_224eedd27f0b_4 (e : Evidence) :
    review check_224eedd27f0b_4 e = .matched ↔ confirmed check_224eedd27f0b_4 e :=
  matched_iff check_224eedd27f0b_4 e
example : tests check_224eedd27f0b_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第二十二条（节选）　本省实行煤炭消费总量控制制度，
制度运行与推行核对
-/
def check_224eedd27f0b_22 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "煤炭消费总量控制制度"⟩
theorem rule_224eedd27f0b_22 (e : Evidence) :
    review check_224eedd27f0b_22 e = .matched ↔ confirmed check_224eedd27f0b_22 e :=
  matched_iff check_224eedd27f0b_22 e
example : tests check_224eedd27f0b_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第三条（节选）　本省实行九年义务教育制度。
制度运行与推行核对
-/
def check_2a9cad52974b_3 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "九年义务教育制度"⟩
theorem rule_2a9cad52974b_3 (e : Evidence) :
    review check_2a9cad52974b_3 e = .matched ↔ confirmed check_2a9cad52974b_3 e :=
  matched_iff check_2a9cad52974b_3 e
example : tests check_2a9cad52974b_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第五十四条（节选）　本省依法实行机动车第三者责任强制保险制度，
制度运行与推行核对
-/
def check_4729a5747ba5_54 : Rule :=
  ⟨"本省", .stated, "依法", .operate, none, "机动车第三者责任强制保险制度"⟩
theorem rule_4729a5747ba5_54 (e : Evidence) :
    review check_4729a5747ba5_54 e = .matched ↔ confirmed check_4729a5747ba5_54 e :=
  matched_iff check_4729a5747ba5_54 e
example : tests check_4729a5747ba5_54 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第三十一条（节选）　建设工程设计推行责任保险制度。
制度运行与推行核对
-/
def check_b38087747f40_31 : Rule :=
  ⟨"建设工程设计", .stated, "", .promote, none, "责任保险制度"⟩
theorem rule_b38087747f40_31 (e : Evidence) :
    review check_b38087747f40_31 e = .matched ↔ confirmed check_b38087747f40_31 e :=
  matched_iff check_b38087747f40_31 e
example : tests check_b38087747f40_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第十三条（节选）　主要林木种子生产经营实行许可制度。
制度运行与推行核对
-/
def check_a376b6d26471_13 : Rule :=
  ⟨"主要林木种子生产经营", .stated, "", .operate, none, "许可制度"⟩
theorem rule_a376b6d26471_13 (e : Evidence) :
    review check_a376b6d26471_13 e = .matched ↔ confirmed check_a376b6d26471_13 e :=
  matched_iff check_a376b6d26471_13 e
example : tests check_a376b6d26471_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第二十五条（节选）　行政事业性收费和政府性基金收费实行目录清单制度，
制度运行与推行核对
-/
def check_f5bc3fadea96_25 : Rule :=
  ⟨"行政事业性收费和政府性基金收费", .stated, "", .operate, none, "目录清单制度"⟩
theorem rule_f5bc3fadea96_25 (e : Evidence) :
    review check_f5bc3fadea96_25 e = .matched ↔ confirmed check_f5bc3fadea96_25 e :=
  matched_iff check_f5bc3fadea96_25 e
example : tests check_f5bc3fadea96_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第三十三条（节选）　永久性生态公益林保护工作实行政府目标责任管理，
制度运行与推行核对
-/
def check_52ff6c746df4_33 : Rule :=
  ⟨"永久性生态公益林保护工作", .stated, "", .operate, none, "政府目标责任管理"⟩
theorem rule_52ff6c746df4_33 (e : Evidence) :
    review check_52ff6c746df4_33 e = .matched ↔ confirmed check_52ff6c746df4_33 e :=
  matched_iff check_52ff6c746df4_33 e
example : tests check_52ff6c746df4_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第七条（节选）　流域水资源实行水量的统一配置与调度制度。
制度运行与推行核对
-/
def check_e47aae4d68ce_7 : Rule :=
  ⟨"流域水资源", .stated, "", .operate, none, "水量的统一配置与调度制度"⟩
theorem rule_e47aae4d68ce_7 (e : Evidence) :
    review check_e47aae4d68ce_7 e = .matched ↔ confirmed check_e47aae4d68ce_7 e :=
  matched_iff check_e47aae4d68ce_7 e
example : tests check_e47aae4d68ce_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第十四条（节选）　流域内水环境保护依法实施污染物总量控制和排污许可制度。
制度运行与推行核对
-/
def check_e47aae4d68ce_14 : Rule :=
  ⟨"流域内水环境保护", .stated, "依法", .implement, none, "污染物总量控制和排污许可制度"⟩
theorem rule_e47aae4d68ce_14 (e : Evidence) :
    review check_e47aae4d68ce_14 e = .matched ↔ confirmed check_e47aae4d68ce_14 e :=
  matched_iff check_e47aae4d68ce_14 e
example : tests check_e47aae4d68ce_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第七条（节选）　汾河流域生态修复与保护实行目标责任制。
制度运行与推行核对
-/
def check_900383ee45fc_7 : Rule :=
  ⟨"汾河流域生态修复与保护", .stated, "", .operate, none, "目标责任制"⟩
theorem rule_900383ee45fc_7 (e : Evidence) :
    review check_900383ee45fc_7 e = .matched ↔ confirmed check_900383ee45fc_7 e :=
  matched_iff check_900383ee45fc_7 e
example : tests check_900383ee45fc_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第十三条（节选）　本省建立和完善知识产权保护行政执法和司法衔接机制，
制度建立和完善分项核对
-/
def check_89a4654f3225_13 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .improve), "知识产权保护行政执法和司法衔接机制"⟩
theorem rule_89a4654f3225_13 (e : Evidence) :
    review check_89a4654f3225_13 e = .matched ↔ confirmed check_89a4654f3225_13 e :=
  matched_iff check_89a4654f3225_13 e
example : tests check_89a4654f3225_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第三条（节选）　探矿权、采矿权实行有偿取得制度。
制度运行与推行核对
-/
def check_d758c040305c_3 : Rule :=
  ⟨"探矿权、采矿权", .stated, "", .operate, none, "有偿取得制度"⟩
theorem rule_d758c040305c_3 (e : Evidence) :
    review check_d758c040305c_3 e = .matched ↔ confirmed check_d758c040305c_3 e :=
  matched_iff check_d758c040305c_3 e
example : tests check_d758c040305c_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第七条（节选）　矿产资源勘查实行统一的区块登记管理制度。
制度运行与推行核对
-/
def check_d758c040305c_7 : Rule :=
  ⟨"矿产资源勘查", .stated, "", .operate, none, "统一的区块登记管理制度"⟩
theorem rule_d758c040305c_7 (e : Evidence) :
    review check_d758c040305c_7 e = .matched ↔ confirmed check_d758c040305c_7 e :=
  matched_iff check_d758c040305c_7 e
example : tests check_d758c040305c_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第十五条（节选）　公共信用信息实行目录制管理。
制度运行与推行核对
-/
def check_6a9c7b1d79ed_15 : Rule :=
  ⟨"公共信用信息", .stated, "", .operate, none, "目录制管理"⟩
theorem rule_6a9c7b1d79ed_15 (e : Evidence) :
    review check_6a9c7b1d79ed_15 e = .matched ↔ confirmed check_6a9c7b1d79ed_15 e :=
  matched_iff check_6a9c7b1d79ed_15 e
example : tests check_6a9c7b1d79ed_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第二十四条（节选）　本省建立守信激励和失信惩戒措施清单管理制度。
制度建设动作核对
-/
def check_6a9c7b1d79ed_24 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "守信激励和失信惩戒措施清单管理制度"⟩
theorem rule_6a9c7b1d79ed_24 (e : Evidence) :
    review check_6a9c7b1d79ed_24 e = .matched ↔ confirmed check_6a9c7b1d79ed_24 e :=
  matched_iff check_6a9c7b1d79ed_24 e
example : tests check_6a9c7b1d79ed_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第五十五条（节选）　省人民政府科学技术行政部门会同有关部门建立统筹协调机制，
制度建设动作核对
-/
def check_ffcac9ec235b_55 : Rule :=
  ⟨"省人民政府科学技术行政部门会同有关部门", .stated, "", .establish, none, "统筹协调机制"⟩
theorem rule_ffcac9ec235b_55 (e : Evidence) :
    review check_ffcac9ec235b_55 e = .matched ↔ confirmed check_ffcac9ec235b_55 e :=
  matched_iff check_ffcac9ec235b_55 e
example : tests check_ffcac9ec235b_55 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第五十九条（节选）　省人民政府建立和健全科学技术统计调查制度，
制度建立和完善分项核对
-/
def check_ffcac9ec235b_59 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, (some .strengthen), "科学技术统计调查制度"⟩
theorem rule_ffcac9ec235b_59 (e : Evidence) :
    review check_ffcac9ec235b_59 e = .matched ↔ confirmed check_ffcac9ec235b_59 e :=
  matched_iff check_ffcac9ec235b_59 e
example : tests check_ffcac9ec235b_59 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第十九条（节选）　对采购进口仪器设备实行备案制管理。
制度运行与推行核对
-/
def check_e0be0ffad8fe_19 : Rule :=
  ⟨"对采购进口仪器设备", .stated, "", .operate, none, "备案制管理"⟩
theorem rule_e0be0ffad8fe_19 (e : Evidence) :
    review check_e0be0ffad8fe_19 e = .matched ↔ confirmed check_e0be0ffad8fe_19 e :=
  matched_iff check_e0be0ffad8fe_19 e
example : tests check_e0be0ffad8fe_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第四条（节选）　红色文化遗址实行分级保护制度。
制度运行与推行核对
-/
def check_22c37e5f6dd7_4 : Rule :=
  ⟨"红色文化遗址", .stated, "", .operate, none, "分级保护制度"⟩
theorem rule_22c37e5f6dd7_4 (e : Evidence) :
    review check_22c37e5f6dd7_4 e = .matched ↔ confirmed check_22c37e5f6dd7_4 e :=
  matched_iff check_22c37e5f6dd7_4 e
example : tests check_22c37e5f6dd7_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第二十四条（节选）　本省建立统计工作督察制度，
制度建设动作核对
-/
def check_53e5fc70fc1e_24 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "统计工作督察制度"⟩
theorem rule_53e5fc70fc1e_24 (e : Evidence) :
    review check_53e5fc70fc1e_24 e = .matched ↔ confirmed check_53e5fc70fc1e_24 e :=
  matched_iff check_53e5fc70fc1e_24 e
example : tests check_53e5fc70fc1e_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第六条（节选）　本省实行节能目标责任制和节能考核评价制度，
制度运行与推行核对
-/
def check_97994a3462b1_6 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "节能目标责任制和节能考核评价制度"⟩
theorem rule_97994a3462b1_6 (e : Evidence) :
    review check_97994a3462b1_6 e = .matched ↔ confirmed check_97994a3462b1_6 e :=
  matched_iff check_97994a3462b1_6 e
example : tests check_97994a3462b1_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第九条（节选）　行政执法人员实行持证上岗和资格管理制度。
制度运行与推行核对
-/
def check_c7eb78371378_9 : Rule :=
  ⟨"行政执法人员", .stated, "", .operate, none, "持证上岗和资格管理制度"⟩
theorem rule_c7eb78371378_9 (e : Evidence) :
    review check_c7eb78371378_9 e = .matched ↔ confirmed check_c7eb78371378_9 e :=
  matched_iff check_c7eb78371378_9 e
example : tests check_c7eb78371378_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第十四条（节选）　计算机信息系统实行安全等级保护制度。
制度运行与推行核对
-/
def check_8412fa87a1a9_14 : Rule :=
  ⟨"计算机信息系统", .stated, "", .operate, none, "安全等级保护制度"⟩
theorem rule_8412fa87a1a9_14 (e : Evidence) :
    review check_8412fa87a1a9_14 e = .matched ↔ confirmed check_8412fa87a1a9_14 e :=
  matched_iff check_8412fa87a1a9_14 e
example : tests check_8412fa87a1a9_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第二十八条（节选）　县级以上人民代表大会常务委员会建立健全运用预算联网监督系统发现问题、反馈处理问题的工作机制，
制度建立和完善分项核对
-/
def check_b4b156ea0d40_28 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", .stated, "", .establish, (some .strengthen), "运用预算联网监督系统发现问题、反馈处理问题的工作机制"⟩
theorem rule_b4b156ea0d40_28 (e : Evidence) :
    review check_b4b156ea0d40_28 e = .matched ↔ confirmed check_b4b156ea0d40_28 e :=
  matched_iff check_b4b156ea0d40_28 e
example : tests check_b4b156ea0d40_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第七条（节选）　预防职务犯罪工作实行领导责任制，
制度运行与推行核对
-/
def check_cbf45a24c78a_7 : Rule :=
  ⟨"预防职务犯罪工作", .stated, "", .operate, none, "领导责任制"⟩
theorem rule_cbf45a24c78a_7 (e : Evidence) :
    review check_cbf45a24c78a_7 e = .matched ↔ confirmed check_cbf45a24c78a_7 e :=
  matched_iff check_cbf45a24c78a_7 e
example : tests check_cbf45a24c78a_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
