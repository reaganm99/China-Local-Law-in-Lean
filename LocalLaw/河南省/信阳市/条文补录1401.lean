import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第十九条（节选）　传统村落规划保护范围内的土地、林地、湿地、水域等资源利用和各项建设活动，应当符合传统村落保护发展规划的要求。
规划方案核对
-/
def check_ef7065c37e97_19 : Rule := ⟨.planning, "传统村落规划保护范围内的土地、林地、湿地、水域等资源利用和各项建设活动，", "符合", "传统村落保护发展规划的要求", []⟩
theorem rule_ef7065c37e97_19 (e : Evidence) :
    review check_ef7065c37e97_19 e = .unmet ↔ gap check_ef7065c37e97_19 e :=
  gap_iff check_ef7065c37e97_19 e
example : tests check_ef7065c37e97_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第二十九条（节选）　城镇规划区内公共厕所建设应当符合国家标准，
标准规范核对
-/
def check_37343e54f7f2_29 : Rule := ⟨.technical, "城镇规划区内公共厕所建设", "符合", "国家标准", []⟩
theorem rule_37343e54f7f2_29 (e : Evidence) :
    review check_37343e54f7f2_29 e = .unmet ↔ gap check_37343e54f7f2_29 e :=
  gap_iff check_37343e54f7f2_29 e
example : tests check_37343e54f7f2_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第十六条（节选）　建筑物、构筑物应当符合城市容貌标准。
标准规范核对
-/
def check_e96b4b3ef705_16 : Rule := ⟨.technical, "建筑物、构筑物", "符合", "城市容貌标准", []⟩
theorem rule_e96b4b3ef705_16 (e : Evidence) :
    review check_e96b4b3ef705_16 e = .unmet ↔ gap check_e96b4b3ef705_16 e :=
  gap_iff check_e96b4b3ef705_16 e
example : tests check_e96b4b3ef705_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第三十五条（节选）　新建的公共厕所应当符合国家规定的建设标准。
标准规范核对
-/
def check_e96b4b3ef705_35 : Rule := ⟨.technical, "新建的公共厕所", "符合", "国家规定的建设标准", []⟩
theorem rule_e96b4b3ef705_35 (e : Evidence) :
    review check_e96b4b3ef705_35 e = .unmet ↔ gap check_e96b4b3ef705_35 e :=
  gap_iff check_e96b4b3ef705_35 e
example : tests check_e96b4b3ef705_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第七条（节选）　排水规划应当遵循国土空间规划，
规划方案核对
-/
def check_667813961dc9_7 : Rule := ⟨.planning, "排水规划", "遵循", "国土空间规划", []⟩
theorem rule_667813961dc9_7 (e : Evidence) :
    review check_667813961dc9_7 e = .unmet ↔ gap check_667813961dc9_7 e :=
  gap_iff check_667813961dc9_7 e
example : tests check_667813961dc9_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第四条（节选）　城市道路交通安全设施的建设和管理应当遵循统一规划、合理布局、科学设置、安全便民、配套建设、分级管理的原则。
并列原则核对
-/
def check_946462194ae8_4 : Rule := ⟨.principles, "城市道路交通安全设施的建设和管理", "遵循", "统一规划", ["合理布局", "科学设置", "安全便民", "配套建设", "分级管理"]⟩
theorem rule_946462194ae8_4 (e : Evidence) :
    review check_946462194ae8_4 e = .unmet ↔ gap check_946462194ae8_4 e :=
  gap_iff check_946462194ae8_4 e
example : tests check_946462194ae8_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第四条（节选）　政务服务应当遵循依法规范、简政便民、公开公正、共享高效、廉洁诚信的原则。
并列原则核对
-/
def check_1b4553b9c3f5_4 : Rule := ⟨.principles, "政务服务", "遵循", "依法规范", ["简政便民", "公开公正", "共享高效", "廉洁诚信"]⟩
theorem rule_1b4553b9c3f5_4 (e : Evidence) :
    review check_1b4553b9c3f5_4 e = .unmet ↔ gap check_1b4553b9c3f5_4 e :=
  gap_iff check_1b4553b9c3f5_4 e
example : tests check_1b4553b9c3f5_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第四条（节选）　河道采砂应当遵循生态优先、科学规划、总量控制、属地管理、规范开采、依法监管的原则。
并列原则核对
-/
def check_2438e3e147ed_4 : Rule := ⟨.principles, "河道采砂", "遵循", "生态优先", ["科学规划", "总量控制", "属地管理", "规范开采", "依法监管"]⟩
theorem rule_2438e3e147ed_4 (e : Evidence) :
    review check_2438e3e147ed_4 e = .unmet ↔ gap check_2438e3e147ed_4 e :=
  gap_iff check_2438e3e147ed_4 e
example : tests check_2438e3e147ed_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
