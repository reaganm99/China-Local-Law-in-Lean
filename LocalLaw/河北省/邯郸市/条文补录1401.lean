import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、科学谋划、合理布局、节约土地、集约发展和先规划后建设的原则。
并列原则核对
-/
def check_9bed9089730c_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["科学谋划", "合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_9bed9089730c_3 (e : Evidence) :
    review check_9bed9089730c_3 e = .unmet ↔ gap check_9bed9089730c_3 e :=
  gap_iff check_9bed9089730c_3 e
example : tests check_9bed9089730c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第五条（节选）　任何单位和个人都应当遵守经依法批准并公布的城乡规划，
规划方案核对
-/
def check_9bed9089730c_5 : Rule := ⟨.planning, "任何单位和个人都", "遵守", "经依法批准并公布的城乡规划", []⟩
theorem rule_9bed9089730c_5 (e : Evidence) :
    review check_9bed9089730c_5 e = .unmet ↔ gap check_9bed9089730c_5 e :=
  gap_iff check_9bed9089730c_5 e
example : tests check_9bed9089730c_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第十一条（节选）　城市规划区内的镇规划、乡和村庄的规划应当符合城市总体规划的要求。
规划方案核对
-/
def check_9bed9089730c_11 : Rule := ⟨.planning, "城市规划区内的镇规划、乡和村庄的规划", "符合", "城市总体规划的要求", []⟩
theorem rule_9bed9089730c_11 (e : Evidence) :
    review check_9bed9089730c_11 e = .unmet ↔ gap check_9bed9089730c_11 e :=
  gap_iff check_9bed9089730c_11 e
example : tests check_9bed9089730c_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第三十五条（节选）　严格控制单家独户建房，对已建成的村民住宅进行改造的，应当符合规划要求。
规划方案核对
-/
def check_9bed9089730c_35 : Rule := ⟨.planning, "严格控制单家独户建房，对已建成的村民住宅进行改造的，", "符合", "规划要求", []⟩
theorem rule_9bed9089730c_35 (e : Evidence) :
    review check_9bed9089730c_35 e = .unmet ↔ gap check_9bed9089730c_35 e :=
  gap_iff check_9bed9089730c_35 e
example : tests check_9bed9089730c_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第三十八条（节选）　在乡、村庄规划区内使用原有宅基地进行村民住宅建设，应当符合乡、村庄规划，
规划方案核对
-/
def check_9bed9089730c_38 : Rule := ⟨.planning, "在乡、村庄规划区内使用原有宅基地进行村民住宅建设，", "符合", "乡、村庄规划", []⟩
theorem rule_9bed9089730c_38 (e : Evidence) :
    review check_9bed9089730c_38 e = .unmet ↔ gap check_9bed9089730c_38 e :=
  gap_iff check_9bed9089730c_38 e
example : tests check_9bed9089730c_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第七条（节选）　城市供水水质应当符合国家有关标准的规定。
规定要求核对
-/
def check_fa176c358cbc_7 : Rule := ⟨.provisions, "城市供水水质", "符合", "国家有关标准的规定", []⟩
theorem rule_fa176c358cbc_7 (e : Evidence) :
    review check_fa176c358cbc_7 e = .unmet ↔ gap check_fa176c358cbc_7 e :=
  gap_iff check_fa176c358cbc_7 e
example : tests check_fa176c358cbc_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第十七条（节选）　城市供水工程的设计、施工应当符合国家、地方的有关技术标准和规范。
规定要求核对
-/
def check_fa176c358cbc_17 : Rule := ⟨.provisions, "城市供水工程的设计、施工", "符合", "国家、地方的有关技术标准和规范", []⟩
theorem rule_fa176c358cbc_17 (e : Evidence) :
    review check_fa176c358cbc_17 e = .unmet ↔ gap check_fa176c358cbc_17 e :=
  gap_iff check_fa176c358cbc_17 e
example : tests check_fa176c358cbc_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第四条（节选）　城市公共汽车客运应当坚持政府主导、市场运作、优先发展、规划引导、服务群众、安全便捷、经济高效、绿色低碳的原则。
并列原则核对
-/
def check_ff77a28c0f33_4 : Rule := ⟨.principles, "城市公共汽车客运", "坚持", "政府主导", ["市场运作", "优先发展", "规划引导", "服务群众", "安全便捷", "经济高效", "绿色低碳"]⟩
theorem rule_ff77a28c0f33_4 (e : Evidence) :
    review check_ff77a28c0f33_4 e = .unmet ↔ gap check_ff77a28c0f33_4 e :=
  gap_iff check_ff77a28c0f33_4 e
example : tests check_ff77a28c0f33_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第十条（节选）　编制城市公共交通规划和城市公共汽车线网规划应当遵循科学合理、安全方便、适度超前的原则，
并列原则核对
-/
def check_ff77a28c0f33_10 : Rule := ⟨.principles, "编制城市公共交通规划和城市公共汽车线网规划", "遵循", "科学合理", ["安全方便", "适度超前"]⟩
theorem rule_ff77a28c0f33_10 (e : Evidence) :
    review check_ff77a28c0f33_10 e = .unmet ↔ gap check_ff77a28c0f33_10 e :=
  gap_iff check_ff77a28c0f33_10 e
example : tests check_ff77a28c0f33_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第十二条（节选）　城市更新专项规划应当符合国民经济和社会发展规划、国土空间总体规划要求，
规划方案核对
-/
def check_6e7ba13f4f1d_12 : Rule := ⟨.planning, "城市更新专项规划", "符合", "国民经济和社会发展规划、国土空间总体规划要求", []⟩
theorem rule_6e7ba13f4f1d_12 (e : Evidence) :
    review check_6e7ba13f4f1d_12 e = .unmet ↔ gap check_6e7ba13f4f1d_12 e :=
  gap_iff check_6e7ba13f4f1d_12 e
example : tests check_6e7ba13f4f1d_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第三十四条（节选）　城市更新中既有建筑改造应当符合法律法规和有关消防技术标准要求。
规定要求核对
-/
def check_6e7ba13f4f1d_34 : Rule := ⟨.provisions, "城市更新中既有建筑改造", "符合", "法律法规和有关消防技术标准要求", []⟩
theorem rule_6e7ba13f4f1d_34 (e : Evidence) :
    review check_6e7ba13f4f1d_34 e = .unmet ↔ gap check_6e7ba13f4f1d_34 e :=
  gap_iff check_6e7ba13f4f1d_34 e
example : tests check_6e7ba13f4f1d_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第三十三条（节选）　学生应当遵守法律、法规、学生日常行为规范和学校规章制度，
规定要求核对
-/
def check_a968ed3179a0_33 : Rule := ⟨.provisions, "学生", "遵守", "法律、法规、学生日常行为规范和学校规章制度", []⟩
theorem rule_a968ed3179a0_33 (e : Evidence) :
    review check_a968ed3179a0_33 e = .unmet ↔ gap check_a968ed3179a0_33 e :=
  gap_iff check_a968ed3179a0_33 e
example : tests check_a968ed3179a0_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第四条（节选）　建筑垃圾的处置和管理应当遵循减量化、无害化、资源化、产业化和谁产生、谁承担处置责任的原则。
并列原则核对
-/
def check_72e9a35c3025_4 : Rule := ⟨.principles, "建筑垃圾的处置和管理", "遵循", "减量化", ["无害化", "资源化", "产业化和谁产生", "谁承担处置责任"]⟩
theorem rule_72e9a35c3025_4 (e : Evidence) :
    review check_72e9a35c3025_4 e = .unmet ↔ gap check_72e9a35c3025_4 e :=
  gap_iff check_72e9a35c3025_4 e
example : tests check_72e9a35c3025_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文节选
第八条（节选）　新型墙体材料与建筑保温材料的生产单位应当执行国家、行业、地方制定的产品质量标准；
标准规范核对
-/
def check_7c5832d1aa36_8 : Rule := ⟨.technical, "新型墙体材料与建筑保温材料的生产单位", "执行", "国家、行业、地方制定的产品质量标准", []⟩
theorem rule_7c5832d1aa36_8 (e : Evidence) :
    review check_7c5832d1aa36_8 e = .unmet ↔ gap check_7c5832d1aa36_8 e :=
  gap_iff check_7c5832d1aa36_8 e
example : tests check_7c5832d1aa36_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文节选
第十六条（节选）　村庄规划建设应当符合国家消防技术标准，
标准规范核对
-/
def check_27c0784fdc5b_16 : Rule := ⟨.technical, "村庄规划建设", "符合", "国家消防技术标准", []⟩
theorem rule_27c0784fdc5b_16 (e : Evidence) :
    review check_27c0784fdc5b_16 e = .unmet ↔ gap check_27c0784fdc5b_16 e :=
  gap_iff check_27c0784fdc5b_16 e
example : tests check_27c0784fdc5b_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第三条（节选）　滏阳河管理应当遵循科学规划、统一管理、合理利用、严格保护的原则。
并列原则核对
-/
def check_f146e5a771be_3 : Rule := ⟨.principles, "滏阳河管理", "遵循", "科学规划", ["统一管理", "合理利用", "严格保护"]⟩
theorem rule_f146e5a771be_3 (e : Evidence) :
    review check_f146e5a771be_3 e = .unmet ↔ gap check_f146e5a771be_3 e :=
  gap_iff check_f146e5a771be_3 e
example : tests check_f146e5a771be_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第三十八条（节选）　燃气经营者、自供单位在燃气生产、储存、输配和使用中所采用的锅炉、压力容器、管道等燃气设施应当符合国家有关安全标准、规范和规定，
规定要求核对
-/
def check_d2e797ab5d2c_38 : Rule := ⟨.provisions, "燃气经营者、自供单位在燃气生产、储存、输配和使用中所采用的锅炉、压力容器、管道等燃气设施", "符合", "国家有关安全标准、规范和规定", []⟩
theorem rule_d2e797ab5d2c_38 (e : Evidence) :
    review check_d2e797ab5d2c_38 e = .unmet ↔ gap check_d2e797ab5d2c_38 e :=
  gap_iff check_d2e797ab5d2c_38 e
example : tests check_d2e797ab5d2c_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第六条（节选）　在本市生产、销售的电动自行车及其蓄电池、充电器等零部件，应当符合相关国家标准和行业标准的安全要求。
规定要求核对
-/
def check_780e22bf05d0_6 : Rule := ⟨.provisions, "在本市生产、销售的电动自行车及其蓄电池、充电器等零部件，", "符合", "相关国家标准和行业标准的安全要求", []⟩
theorem rule_780e22bf05d0_6 (e : Evidence) :
    review check_780e22bf05d0_6 e = .unmet ↔ gap check_780e22bf05d0_6 e :=
  gap_iff check_780e22bf05d0_6 e
example : tests check_780e22bf05d0_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第十四条（节选）　电动自行车集中停放场所和充电设施应当符合相关消防安全技术标准，
标准规范核对
-/
def check_780e22bf05d0_14 : Rule := ⟨.technical, "电动自行车集中停放场所和充电设施", "符合", "相关消防安全技术标准", []⟩
theorem rule_780e22bf05d0_14 (e : Evidence) :
    review check_780e22bf05d0_14 e = .unmet ↔ gap check_780e22bf05d0_14 e :=
  gap_iff check_780e22bf05d0_14 e
example : tests check_780e22bf05d0_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第三条（节选）　职业教育校企合作应当遵循自愿协商、优势互补、利益共享的原则，
并列原则核对
-/
def check_68c7473b2872_3 : Rule := ⟨.principles, "职业教育校企合作", "遵循", "自愿协商", ["优势互补", "利益共享"]⟩
theorem rule_68c7473b2872_3 (e : Evidence) :
    review check_68c7473b2872_3 e = .unmet ↔ gap check_68c7473b2872_3 e :=
  gap_iff check_68c7473b2872_3 e
example : tests check_68c7473b2872_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
