import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第二条（节选）　本条例所称的口岸，是指供人员、货物、物品和交通工具直接出入国（关、边）境的港口、机场、车站等。
地方用语在完整释义下的个案归类
-/
def check_762eb46939fe_2 : Rule :=
  ⟨"口岸", "供人员、货物、物品和交通工具直接出入国（关、边）境的港口、机场、车站等"⟩
theorem rule_762eb46939fe_2 (e : Review) :
    assess check_762eb46939fe_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_762eb46939fe_2.term = .yes ∧
      ((e.description check_762eb46939fe_2.meaning = .yes ∧ e.usage check_762eb46939fe_2.term = .no) ∨
       (e.description check_762eb46939fe_2.meaning = .no ∧ e.usage check_762eb46939fe_2.term = .yes)) :=
  conflict_iff check_762eb46939fe_2 e
example : tests check_762eb46939fe_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第二条（节选）　本条例所称信访，是指公民、法人和其他组织采用书信、电子邮件、传真、电话和走访等形式，向国家机关提出建议、意见或者投诉请求，依法应当由相关国家机关处理的活动。
地方用语在完整释义下的个案归类
-/
def check_aed97cad5d74_2 : Rule :=
  ⟨"信访", "公民、法人和其他组织采用书信、电子邮件、传真、电话和走访等形式，向国家机关提出建议、意见或者投诉请求，依法应当由相关国家机关处理的活动"⟩
theorem rule_aed97cad5d74_2 (e : Review) :
    assess check_aed97cad5d74_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_aed97cad5d74_2.term = .yes ∧
      ((e.description check_aed97cad5d74_2.meaning = .yes ∧ e.usage check_aed97cad5d74_2.term = .no) ∨
       (e.description check_aed97cad5d74_2.meaning = .no ∧ e.usage check_aed97cad5d74_2.term = .yes)) :=
  conflict_iff check_aed97cad5d74_2 e
example : tests check_aed97cad5d74_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第四十二条（节选）　本条例所称控股股东，是指持有地方金融组织百分之五十以上股权或者表决权，以及持有股权或者表决权比例不足百分之五十但足以对地方金融组织的决策产生重大影响的股东或者其他出资人。
地方用语在完整释义下的个案归类
-/
def check_973b23b2ff80_42 : Rule :=
  ⟨"控股股东", "持有地方金融组织百分之五十以上股权或者表决权，以及持有股权或者表决权比例不足百分之五十但足以对地方金融组织的决策产生重大影响的股东或者其他出资人"⟩
theorem rule_973b23b2ff80_42 (e : Review) :
    assess check_973b23b2ff80_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_973b23b2ff80_42.term = .yes ∧
      ((e.description check_973b23b2ff80_42.meaning = .yes ∧ e.usage check_973b23b2ff80_42.term = .no) ∨
       (e.description check_973b23b2ff80_42.meaning = .no ∧ e.usage check_973b23b2ff80_42.term = .yes)) :=
  conflict_iff check_973b23b2ff80_42 e
example : tests check_973b23b2ff80_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第二条（节选）　本办法所称农业技术推广，是指在本市范围内通过试验、示范、培训、指导以及咨询服务等方式，把农业技术普及应用于农业生产的产前、产中、产后全过程的活动。
地方用语在完整释义下的个案归类
-/
def check_ddc7d9b8d56c_2 : Rule :=
  ⟨"农业技术推广", "在本市范围内通过试验、示范、培训、指导以及咨询服务等方式，把农业技术普及应用于农业生产的产前、产中、产后全过程的活动"⟩
theorem rule_ddc7d9b8d56c_2 (e : Review) :
    assess check_ddc7d9b8d56c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ddc7d9b8d56c_2.term = .yes ∧
      ((e.description check_ddc7d9b8d56c_2.meaning = .yes ∧ e.usage check_ddc7d9b8d56c_2.term = .no) ∨
       (e.description check_ddc7d9b8d56c_2.meaning = .no ∧ e.usage check_ddc7d9b8d56c_2.term = .yes)) :=
  conflict_iff check_ddc7d9b8d56c_2 e
example : tests check_ddc7d9b8d56c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第四条（节选）　本条例所称的应征公民，是指经兵役登记和初步审查合格的适龄公民。
地方用语在完整释义下的个案归类
-/
def check_881baf7c18cf_4 : Rule :=
  ⟨"应征公民", "经兵役登记和初步审查合格的适龄公民"⟩
theorem rule_881baf7c18cf_4 (e : Review) :
    assess check_881baf7c18cf_4 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_881baf7c18cf_4.term = .yes ∧
      ((e.description check_881baf7c18cf_4.meaning = .yes ∧ e.usage check_881baf7c18cf_4.term = .no) ∨
       (e.description check_881baf7c18cf_4.meaning = .no ∧ e.usage check_881baf7c18cf_4.term = .yes)) :=
  conflict_iff check_881baf7c18cf_4 e
example : tests check_881baf7c18cf_4 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第三条（节选）　本条例所称的院内急救医疗服务，是指设置急诊科室的医疗机构（以下称院内急救机构）为院前急救机构送诊的患者或者自行来院就诊的患者提供紧急救治的医疗活动。
地方用语在完整释义下的个案归类
-/
def check_28c4a859cadc_3 : Rule :=
  ⟨"院内急救医疗服务", "设置急诊科室的医疗机构（以下称院内急救机构）为院前急救机构送诊的患者或者自行来院就诊的患者提供紧急救治的医疗活动"⟩
theorem rule_28c4a859cadc_3 (e : Review) :
    assess check_28c4a859cadc_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_28c4a859cadc_3.term = .yes ∧
      ((e.description check_28c4a859cadc_3.meaning = .yes ∧ e.usage check_28c4a859cadc_3.term = .no) ∨
       (e.description check_28c4a859cadc_3.meaning = .no ∧ e.usage check_28c4a859cadc_3.term = .yes)) :=
  conflict_iff check_28c4a859cadc_3 e
example : tests check_28c4a859cadc_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第九条（节选）　本条例所称的医疗保健机构，是指各级妇幼保健所、妇幼保健院、妇产科医院、儿童（儿科）医院和开展母婴保健业务的其他医疗机构。
地方用语在完整释义下的个案归类
-/
def check_014077948906_9 : Rule :=
  ⟨"医疗保健机构", "各级妇幼保健所、妇幼保健院、妇产科医院、儿童（儿科）医院和开展母婴保健业务的其他医疗机构"⟩
theorem rule_014077948906_9 (e : Review) :
    assess check_014077948906_9 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_014077948906_9.term = .yes ∧
      ((e.description check_014077948906_9.meaning = .yes ∧ e.usage check_014077948906_9.term = .no) ∨
       (e.description check_014077948906_9.meaning = .no ∧ e.usage check_014077948906_9.term = .yes)) :=
  conflict_iff check_014077948906_9 e
example : tests check_014077948906_9 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第三条（节选）　本条例所称的驻场单位，是指机场地区内的机关、团体、企业事业单位以及其他组织。
地方用语在完整释义下的个案归类
-/
def check_a263785f8cf4_3 : Rule :=
  ⟨"驻场单位", "机场地区内的机关、团体、企业事业单位以及其他组织"⟩
theorem rule_a263785f8cf4_3 (e : Review) :
    assess check_a263785f8cf4_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a263785f8cf4_3.term = .yes ∧
      ((e.description check_a263785f8cf4_3.meaning = .yes ∧ e.usage check_a263785f8cf4_3.term = .no) ∨
       (e.description check_a263785f8cf4_3.meaning = .no ∧ e.usage check_a263785f8cf4_3.term = .yes)) :=
  conflict_iff check_a263785f8cf4_3 e
example : tests check_a263785f8cf4_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第二条（节选）　本条例所称清真食品，是指按照回族等少数民族（以下简称食用清真食品少数民族）的饮食习惯，屠宰、加工、制作的符合清真要求的饮食、副食品、食品。
地方用语在完整释义下的个案归类
-/
def check_75d74e810280_2 : Rule :=
  ⟨"清真食品", "按照回族等少数民族（以下简称食用清真食品少数民族）的饮食习惯，屠宰、加工、制作的符合清真要求的饮食、副食品、食品"⟩
theorem rule_75d74e810280_2 (e : Review) :
    assess check_75d74e810280_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_75d74e810280_2.term = .yes ∧
      ((e.description check_75d74e810280_2.meaning = .yes ∧ e.usage check_75d74e810280_2.term = .no) ∨
       (e.description check_75d74e810280_2.meaning = .no ∧ e.usage check_75d74e810280_2.term = .yes)) :=
  conflict_iff check_75d74e810280_2 e
example : tests check_75d74e810280_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第二条（节选）　本条例所称的职业病，是指国家规定的在劳动过程中接触职业危害因素而引起的疾病。
地方用语在完整释义下的个案归类
-/
def check_7e65e32e17f3_2 : Rule :=
  ⟨"职业病", "国家规定的在劳动过程中接触职业危害因素而引起的疾病"⟩
theorem rule_7e65e32e17f3_2 (e : Review) :
    assess check_7e65e32e17f3_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7e65e32e17f3_2.term = .yes ∧
      ((e.description check_7e65e32e17f3_2.meaning = .yes ∧ e.usage check_7e65e32e17f3_2.term = .no) ∨
       (e.description check_7e65e32e17f3_2.meaning = .no ∧ e.usage check_7e65e32e17f3_2.term = .yes)) :=
  conflict_iff check_7e65e32e17f3_2 e
example : tests check_7e65e32e17f3_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
