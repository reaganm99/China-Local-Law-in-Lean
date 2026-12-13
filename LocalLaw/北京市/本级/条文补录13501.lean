import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第六十六条（节选）　历史文化街区、名镇、名村和传统村落根据保护规划要求，发展多样化特色产业，适度开展旅游、传统工艺和传统技艺加工制作等与传统文化相协调的经营活动。
转引依据与办理记录
-/
def check_dfbd274d6aa0_66 : Rule :=
  ⟨"历史文化街区、名镇、名村和传统村落", "保护规划要求", "发展多样化特色产业，适度开展旅游、传统工艺和传统技艺加工制作等与传统文化相协调的经营活动", .direct⟩
theorem rule_dfbd274d6aa0_66 (e : Evidence) :
    documented check_dfbd274d6aa0_66 e = true ↔ e.sameVersion = true ∧ e.inScope check_dfbd274d6aa0_66.matter = .yes ∧
      e.identified check_dfbd274d6aa0_66.basis = .yes ∧ e.fits check_dfbd274d6aa0_66.matter check_dfbd274d6aa0_66.basis = .yes ∧
      condition check_dfbd274d6aa0_66.mode e = true ∧ e.performed check_dfbd274d6aa0_66.basis check_dfbd274d6aa0_66.action = .yes :=
  documented_iff check_dfbd274d6aa0_66 e
example : tests check_dfbd274d6aa0_66 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第三条（节选）　乡、民族乡、镇人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_e99c62bae113_3 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_e99c62bae113_3 (e : Evidence) :
    documented check_e99c62bae113_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_e99c62bae113_3.matter = .yes ∧
      e.identified check_e99c62bae113_3.basis = .yes ∧ e.fits check_e99c62bae113_3.matter check_e99c62bae113_3.basis = .yes ∧
      condition check_e99c62bae113_3.mode e = true ∧ e.performed check_e99c62bae113_3.basis check_e99c62bae113_3.action = .yes :=
  documented_iff check_e99c62bae113_3 e
example : tests check_e99c62bae113_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第四十三条（节选）　乡、民族乡、镇人民代表大会代表依照《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和《北京市实施〈中华人民共和国全国人民代表大会和地方各级人民代表大会代表法〉办法》的规定，享有权利、履行义务。
转引依据与办理记录
-/
def check_e99c62bae113_43 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表", "《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和《北京市实施〈中华人民共和国全国人民代表大会和地方各级人民代表大会代表法〉办法》的规定", "享有权利、履行义务", .direct⟩
theorem rule_e99c62bae113_43 (e : Evidence) :
    documented check_e99c62bae113_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_e99c62bae113_43.matter = .yes ∧
      e.identified check_e99c62bae113_43.basis = .yes ∧ e.fits check_e99c62bae113_43.matter check_e99c62bae113_43.basis = .yes ∧
      condition check_e99c62bae113_43.mode e = true ∧ e.performed check_e99c62bae113_43.basis check_e99c62bae113_43.action = .yes :=
  documented_iff check_e99c62bae113_43 e
example : tests check_e99c62bae113_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第二条（节选）　市人大常委会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，充分发扬民主，实行民主集中制，依照法定权限和程序开展任免本市国家机关工作人员工作。
转引依据与办理记录
-/
def check_95b0e28bf0f0_2 : Rule :=
  ⟨"市人大常委会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，充分发扬民主，实行民主集中制，", "法定权限和程序", "开展任免本市国家机关工作人员工作", .direct⟩
theorem rule_95b0e28bf0f0_2 (e : Evidence) :
    documented check_95b0e28bf0f0_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_95b0e28bf0f0_2.matter = .yes ∧
      e.identified check_95b0e28bf0f0_2.basis = .yes ∧ e.fits check_95b0e28bf0f0_2.matter check_95b0e28bf0f0_2.basis = .yes ∧
      condition check_95b0e28bf0f0_2.mode e = true ∧ e.performed check_95b0e28bf0f0_2.basis check_95b0e28bf0f0_2.action = .yes :=
  documented_iff check_95b0e28bf0f0_2 e
example : tests check_95b0e28bf0f0_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_69b9fa6a7fff_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_69b9fa6a7fff_2 (e : Evidence) :
    documented check_69b9fa6a7fff_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_69b9fa6a7fff_2.matter = .yes ∧
      e.identified check_69b9fa6a7fff_2.basis = .yes ∧ e.fits check_69b9fa6a7fff_2.matter check_69b9fa6a7fff_2.basis = .yes ∧
      condition check_69b9fa6a7fff_2.mode e = true ∧ e.performed check_69b9fa6a7fff_2.basis check_69b9fa6a7fff_2.action = .yes :=
  documented_iff check_69b9fa6a7fff_2 e
example : tests check_69b9fa6a7fff_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第二条（节选）　市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，依照宪法和法律行使职权。
转引依据与办理记录
-/
def check_0c0e9e376f6f_2 : Rule :=
  ⟨"市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，", "宪法和法律", "行使职权", .direct⟩
theorem rule_0c0e9e376f6f_2 (e : Evidence) :
    documented check_0c0e9e376f6f_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_0c0e9e376f6f_2.matter = .yes ∧
      e.identified check_0c0e9e376f6f_2.basis = .yes ∧ e.fits check_0c0e9e376f6f_2.matter check_0c0e9e376f6f_2.basis = .yes ∧
      condition check_0c0e9e376f6f_2.mode e = true ∧ e.performed check_0c0e9e376f6f_2.basis check_0c0e9e376f6f_2.action = .yes :=
  documented_iff check_0c0e9e376f6f_2 e
example : tests check_0c0e9e376f6f_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第五十二条（节选）　公共文化服务相关行业协会依照章程健全各项自律性管理制度，加强行业自律管理，组织行业培训，制定公共文化服务相关团体标准，提高相关行业公共文化服务水平。
转引依据与办理记录
-/
def check_70b7445c1a91_52 : Rule :=
  ⟨"公共文化服务相关行业协会", "章程健全各项自律性管理制度", "加强行业自律管理，组织行业培训，制定公共文化服务相关团体标准，提高相关行业公共文化服务水平", .direct⟩
theorem rule_70b7445c1a91_52 (e : Evidence) :
    documented check_70b7445c1a91_52 e = true ↔ e.sameVersion = true ∧ e.inScope check_70b7445c1a91_52.matter = .yes ∧
      e.identified check_70b7445c1a91_52.basis = .yes ∧ e.fits check_70b7445c1a91_52.matter check_70b7445c1a91_52.basis = .yes ∧
      condition check_70b7445c1a91_52.mode e = true ∧ e.performed check_70b7445c1a91_52.basis check_70b7445c1a91_52.action = .yes :=
  documented_iff check_70b7445c1a91_52 e
example : tests check_70b7445c1a91_52 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第十二条（节选）　本市按照国土空间规划体系要求，通过城市更新专项规划和相关控制性详细规划对资源和任务进行时空统筹和区域统筹，通过国土空间规划“一张图”系统对城市更新规划进行全生命周期管理，统筹配置、高效利用空间资源。
转引依据与办理记录
-/
def check_491eeed24ef3_12 : Rule :=
  ⟨"本市", "国土空间规划体系要求", "通过城市更新专项规划和相关控制性详细规划对资源和任务进行时空统筹和区域统筹，通过国土空间规划“一张图”系统对城市更新规划进行全生命周期管理，统筹配置、高效利用空间资源", .direct⟩
theorem rule_491eeed24ef3_12 (e : Evidence) :
    documented check_491eeed24ef3_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_491eeed24ef3_12.matter = .yes ∧
      e.identified check_491eeed24ef3_12.basis = .yes ∧ e.fits check_491eeed24ef3_12.matter check_491eeed24ef3_12.basis = .yes ∧
      condition check_491eeed24ef3_12.mode e = true ∧ e.performed check_491eeed24ef3_12.basis check_491eeed24ef3_12.action = .yes :=
  documented_iff check_491eeed24ef3_12 e
example : tests check_491eeed24ef3_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第二十八条（节选）　本条例未作规定的事项及基本农田以外耕地的保护管理，按照《中华人民共和国土地管理法》执行。
补充转引与本地空缺记录
-/
def check_afff081e271e_28 : Rule :=
  ⟨"本条例未作规定的事项及基本农田以外耕地的保护管理，", "《中华人民共和国土地管理法》", "执行", .gap⟩
theorem rule_afff081e271e_28 (e : Evidence) :
    documented check_afff081e271e_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_afff081e271e_28.matter = .yes ∧
      e.identified check_afff081e271e_28.basis = .yes ∧ e.fits check_afff081e271e_28.matter check_afff081e271e_28.basis = .yes ∧
      condition check_afff081e271e_28.mode e = true ∧ e.performed check_afff081e271e_28.basis check_afff081e271e_28.action = .yes :=
  documented_iff check_afff081e271e_28 e
example : tests check_afff081e271e_28 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第五十四条（节选）　职工因参加工会活动或者工会工作人员因履行本办法规定的职责而被解除劳动合同的，由人力资源社会保障部门责令单位恢复其工作，按照解除劳动合同前正常工作期间的劳动报酬和福利待遇标准补发应得的报酬。
转引依据与办理记录
-/
def check_b6dee3f2f244_54 : Rule :=
  ⟨"职工因参加工会活动或者工会工作人员因履行本办法规定的职责而被解除劳动合同的，由人力资源社会保障部门责令单位恢复其工作，", "解除劳动合同前正常工作期间的劳动报酬和福利待遇标准", "补发应得的报酬", .direct⟩
theorem rule_b6dee3f2f244_54 (e : Evidence) :
    documented check_b6dee3f2f244_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_b6dee3f2f244_54.matter = .yes ∧
      e.identified check_b6dee3f2f244_54.basis = .yes ∧ e.fits check_b6dee3f2f244_54.matter check_b6dee3f2f244_54.basis = .yes ∧
      condition check_b6dee3f2f244_54.mode e = true ∧ e.performed check_b6dee3f2f244_54.basis check_b6dee3f2f244_54.action = .yes :=
  documented_iff check_b6dee3f2f244_54 e
example : tests check_b6dee3f2f244_54 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第一百零一条（节选）　本条例规定退还的违法所得，应当用于物业管理区域内共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
转引依据与办理记录
-/
def check_f6387d871123_101 : Rule :=
  ⟨"本条例规定退还的违法所得，应当用于物业管理区域内共用部位、共用设施设备的维修、养护，剩余部分", "业主大会的决定", "使用", .direct⟩
theorem rule_f6387d871123_101 (e : Evidence) :
    documented check_f6387d871123_101 e = true ↔ e.sameVersion = true ∧ e.inScope check_f6387d871123_101.matter = .yes ∧
      e.identified check_f6387d871123_101.basis = .yes ∧ e.fits check_f6387d871123_101.matter check_f6387d871123_101.basis = .yes ∧
      condition check_f6387d871123_101.mode e = true ∧ e.performed check_f6387d871123_101.basis check_f6387d871123_101.action = .yes :=
  documented_iff check_f6387d871123_101 e
example : tests check_f6387d871123_101 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
