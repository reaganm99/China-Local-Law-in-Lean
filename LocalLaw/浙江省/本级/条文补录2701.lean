import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第七条（节选）　销售者应当采取措施，保持销售产品的质量，
明示途径核对
-/
def check_1987789056d3_7 : Rule := ⟨"销售者", .means, "采取", "措施", "保持销售产品的质量"⟩
theorem rule_1987789056d3_7 (e : Evidence) :
    review check_1987789056d3_7 e = .met ↔ fulfilled check_1987789056d3_7 e :=
  met_iff check_1987789056d3_7 e
example : tests check_1987789056d3_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第十一条（节选）　代表联名提出议案，领衔代表应当采取适当方式，使参加联名附议的代表了解议案内容。
明示途径核对
-/
def check_e3cb0d9b003f_11 : Rule := ⟨"代表联名提出议案，领衔代表", .means, "采取", "适当方式", "使参加联名附议的代表了解议案内容"⟩
theorem rule_e3cb0d9b003f_11 (e : Evidence) :
    review check_e3cb0d9b003f_11 e = .met ↔ fulfilled check_e3cb0d9b003f_11 e :=
  met_iff check_e3cb0d9b003f_11 e
example : tests check_e3cb0d9b003f_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第十八条（节选）　省公共信用信息服务平台、国家企业信用信息系统（浙江）应当通过公共数据平台建立公共信用信息修复结果互认、共享和同步更新机制。
明示途径核对
-/
def check_fd3f4ddfd8a6_18 : Rule := ⟨"省公共信用信息服务平台、国家企业信用信息系统（浙江）", .means, "通过", "公共数据平台", "建立公共信用信息修复结果互认、共享和同步更新机制"⟩
theorem rule_fd3f4ddfd8a6_18 (e : Evidence) :
    review check_fd3f4ddfd8a6_18 e = .met ↔ fulfilled check_fd3f4ddfd8a6_18 e :=
  met_iff check_fd3f4ddfd8a6_18 e
example : tests check_fd3f4ddfd8a6_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第六十六条（节选）　各级人民政府及有关部门应当按照鼓励创新的原则，对新技术、新产业、新业态、新模式实行包容审慎监管，
遵照依据核对
-/
def check_fd3f4ddfd8a6_66 : Rule := ⟨"各级人民政府及有关部门", .source, "按照", "鼓励创新的原则", "对新技术、新产业、新业态、新模式实行包容审慎监管"⟩
theorem rule_fd3f4ddfd8a6_66 (e : Evidence) :
    review check_fd3f4ddfd8a6_66 e = .met ↔ fulfilled check_fd3f4ddfd8a6_66 e :=
  met_iff check_fd3f4ddfd8a6_66 e
example : tests check_fd3f4ddfd8a6_66 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第二十五条（节选）　各级国家机关应当按照本行业、领域严重失信名单列入以及移出条件和信用体系建设规范要求，独立、公正、客观地确定严重失信名单。
遵照依据核对
-/
def check_9254a041d75b_25 : Rule := ⟨"各级国家机关", .source, "按照", "本行业、领域严重失信名单列入以及移出条件和信用体系建设规范要求", "独立、公正、客观地确定严重失信名单"⟩
theorem rule_9254a041d75b_25 (e : Evidence) :
    review check_9254a041d75b_25 e = .met ↔ fulfilled check_9254a041d75b_25 e :=
  met_iff check_9254a041d75b_25 e
example : tests check_9254a041d75b_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第十二条（节选）　新建、改建、扩建居民住宅区，应当按照国家和省有关规定、标准，规划和建设配套的公共文化设施。
遵照依据核对
-/
def check_32640ccc1c9a_12 : Rule := ⟨"新建、改建、扩建居民住宅区，", .source, "按照", "国家和省有关规定、标准", "规划和建设配套的公共文化设施"⟩
theorem rule_32640ccc1c9a_12 (e : Evidence) :
    review check_32640ccc1c9a_12 e = .met ↔ fulfilled check_32640ccc1c9a_12 e :=
  met_iff check_32640ccc1c9a_12 e
example : tests check_32640ccc1c9a_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第十九条（节选）　县级以上人民政府安排退役士兵工作，应当采取考核与考试相结合的方式，量化计算总分，
明示途径核对
-/
def check_bf0e4d708f81_19 : Rule := ⟨"县级以上人民政府安排退役士兵工作，", .means, "采取", "考核与考试相结合的方式", "量化计算总分"⟩
theorem rule_bf0e4d708f81_19 (e : Evidence) :
    review check_bf0e4d708f81_19 e = .met ↔ fulfilled check_bf0e4d708f81_19 e :=
  met_iff check_bf0e4d708f81_19 e
example : tests check_bf0e4d708f81_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第二十三条（节选）　县级以上人民政府对依靠抚恤金生活仍有困难的残疾军人和烈士遗属、因公牺牲军人遗属、病故军人遗属，应当采取适当方式给予临时补助。
明示途径核对
-/
def check_bf0e4d708f81_23 : Rule := ⟨"县级以上人民政府对依靠抚恤金生活仍有困难的残疾军人和烈士遗属、因公牺牲军人遗属、病故军人遗属，", .means, "采取", "适当方式", "给予临时补助"⟩
theorem rule_bf0e4d708f81_23 (e : Evidence) :
    review check_bf0e4d708f81_23 e = .met ↔ fulfilled check_bf0e4d708f81_23 e :=
  met_iff check_bf0e4d708f81_23 e
example : tests check_bf0e4d708f81_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第十条（节选）　县级以上人民政府应当采取有效措施，保障农业机械农业生产作业用燃油的供应，
明示途径核对
-/
def check_a49a5e793ab8_10 : Rule := ⟨"县级以上人民政府", .means, "采取", "有效措施", "保障农业机械农业生产作业用燃油的供应"⟩
theorem rule_a49a5e793ab8_10 (e : Evidence) :
    review check_a49a5e793ab8_10 e = .met ↔ fulfilled check_a49a5e793ab8_10 e :=
  met_iff check_a49a5e793ab8_10 e
example : tests check_a49a5e793ab8_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第二十条（节选）　合作社应当按照国家会计制度的规定，建立健全内部财务管理制度，
遵照依据核对
-/
def check_8f538e7242cf_20 : Rule := ⟨"合作社", .source, "按照", "国家会计制度的规定", "建立健全内部财务管理制度"⟩
theorem rule_8f538e7242cf_20 (e : Evidence) :
    review check_8f538e7242cf_20 e = .met ↔ fulfilled check_8f538e7242cf_20 e :=
  met_iff check_8f538e7242cf_20 e
example : tests check_8f538e7242cf_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第十条（节选）　华侨在本省依法成立的社会团体，应当依照法律、法规和章程开展活动，
遵照依据核对
-/
def check_eeb3a9097f59_10 : Rule := ⟨"华侨在本省依法成立的社会团体，", .source, "依照", "法律、法规和章程", "开展活动"⟩
theorem rule_eeb3a9097f59_10 (e : Evidence) :
    review check_eeb3a9097f59_10 e = .met ↔ fulfilled check_eeb3a9097f59_10 e :=
  met_iff check_eeb3a9097f59_10 e
example : tests check_eeb3a9097f59_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第二十五条（节选）　可再生能源发电项目应当依据国家和行业标准安装电能计量装置并规范使用，
遵照依据核对
-/
def check_b1a3141355f3_25 : Rule := ⟨"可再生能源发电项目", .source, "依据", "国家和行业标准", "安装电能计量装置并规范使用"⟩
theorem rule_b1a3141355f3_25 (e : Evidence) :
    review check_b1a3141355f3_25 e = .met ↔ fulfilled check_b1a3141355f3_25 e :=
  met_iff check_b1a3141355f3_25 e
example : tests check_b1a3141355f3_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第十八条（节选）　台湾同胞投资企业协会应当依照法律、法规和协会章程开展活动，
遵照依据核对
-/
def check_68e78f9bb642_18 : Rule := ⟨"台湾同胞投资企业协会", .source, "依照", "法律、法规和协会章程", "开展活动"⟩
theorem rule_68e78f9bb642_18 (e : Evidence) :
    review check_68e78f9bb642_18 e = .met ↔ fulfilled check_68e78f9bb642_18 e :=
  met_iff check_68e78f9bb642_18 e
example : tests check_68e78f9bb642_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第七条（节选）　司法鉴定行业协会应当依照协会章程开展活动，
遵照依据核对
-/
def check_e4ea9ff0f7c0_7 : Rule := ⟨"司法鉴定行业协会", .source, "依照", "协会章程", "开展活动"⟩
theorem rule_e4ea9ff0f7c0_7 (e : Evidence) :
    review check_e4ea9ff0f7c0_7 e = .met ↔ fulfilled check_e4ea9ff0f7c0_7 e :=
  met_iff check_e4ea9ff0f7c0_7 e
example : tests check_e4ea9ff0f7c0_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第三十四条（节选）　执法检查组应当根据需要采取召开座谈会、公开征求意见、实地检查、第三方评估、问卷调查、抽查、暗访等形式，深入了解情况，
遵照依据核对
-/
def check_7dd7269b174e_34 : Rule := ⟨"执法检查组", .source, "根据", "需要采取召开座谈会、公开征求意见、实地检查、第三方评估、问卷调查、抽查、暗访等形式", "深入了解情况"⟩
theorem rule_7dd7269b174e_34 (e : Evidence) :
    review check_7dd7269b174e_34 e = .met ↔ fulfilled check_7dd7269b174e_34 e :=
  met_iff check_7dd7269b174e_34 e
example : tests check_7dd7269b174e_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第九条（节选）　下级国土空间规划应当依据上级国土空间规划编制和修改，
遵照依据核对
-/
def check_60cad60d0f0b_9 : Rule := ⟨"下级国土空间规划", .source, "依据", "上级国土空间规划", "编制和修改"⟩
theorem rule_60cad60d0f0b_9 (e : Evidence) :
    review check_60cad60d0f0b_9 e = .met ↔ fulfilled check_60cad60d0f0b_9 e :=
  met_iff check_60cad60d0f0b_9 e
example : tests check_60cad60d0f0b_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府作出房屋征收决定前，应当按照重大决策社会稳定风险评估的有关规定，就房屋征收的合法性、合理性、可行性以及可能出现的风险进行社会稳定风险评估，
遵照依据核对
-/
def check_384a6841e707_12 : Rule := ⟨"设区的市、县（市、区）人民政府作出房屋征收决定前，", .source, "按照", "重大决策社会稳定风险评估的有关规定", "就房屋征收的合法性、合理性、可行性以及可能出现的风险进行社会稳定风险评估"⟩
theorem rule_384a6841e707_12 (e : Evidence) :
    review check_384a6841e707_12 e = .met ↔ fulfilled check_384a6841e707_12 e :=
  met_iff check_384a6841e707_12 e
example : tests check_384a6841e707_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第二十八条（节选）　农村建设用地垦造为农用地后腾出的建设用地指标，应当按照国家和省城乡建设用地增减挂钩的规定，优先用于该土地整治项目所在村的农民住房和农业、农村发展建设。
遵照依据核对
-/
def check_0c33a0f57465_28 : Rule := ⟨"农村建设用地垦造为农用地后腾出的建设用地指标，", .source, "按照", "国家和省城乡建设用地增减挂钩的规定", "优先用于该土地整治项目所在村的农民住房和农业、农村发展建设"⟩
theorem rule_0c33a0f57465_28 (e : Evidence) :
    review check_0c33a0f57465_28 e = .met ↔ fulfilled check_0c33a0f57465_28 e :=
  met_iff check_0c33a0f57465_28 e
example : tests check_0c33a0f57465_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第五十一条（节选）　设区的市、县（市、区）人民政府应当按照国家和省有关规定，将被征地农民纳入基本养老保险等社会保障体系，
遵照依据核对
-/
def check_e17812b3f9ad_51 : Rule := ⟨"设区的市、县（市、区）人民政府", .source, "按照", "国家和省有关规定", "将被征地农民纳入基本养老保险等社会保障体系"⟩
theorem rule_e17812b3f9ad_51 (e : Evidence) :
    review check_e17812b3f9ad_51 e = .met ↔ fulfilled check_e17812b3f9ad_51 e :=
  met_iff check_e17812b3f9ad_51 e
example : tests check_e17812b3f9ad_51 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第六十八条（节选）　法制委员会应当根据《中华人民共和国立法法》的要求和各方面的意见进行审议，
遵照依据核对
-/
def check_c36d7bfedabb_68 : Rule := ⟨"法制委员会", .source, "根据", "《中华人民共和国立法法》的要求和各方面的意见", "进行审议"⟩
theorem rule_c36d7bfedabb_68 (e : Evidence) :
    review check_c36d7bfedabb_68 e = .met ↔ fulfilled check_c36d7bfedabb_68 e :=
  met_iff check_c36d7bfedabb_68 e
example : tests check_c36d7bfedabb_68 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第七条（节选）　编制总体城市设计，应当结合城市实际，将城市天际线、城市色彩、建筑风格、街道界面、景观照明、慢行系统、城市雕塑、户外广告等若干要素作为重点内容。
结合情形核对
-/
def check_13650b78b3d6_7 : Rule := ⟨"编制总体城市设计，", .circumstance, "结合", "城市实际", "将城市天际线、城市色彩、建筑风格、街道界面、景观照明、慢行系统、城市雕塑、户外广告等若干要素作为重点内容"⟩
theorem rule_13650b78b3d6_7 (e : Evidence) :
    review check_13650b78b3d6_7 e = .met ↔ fulfilled check_13650b78b3d6_7 e :=
  met_iff check_13650b78b3d6_7 e
example : tests check_13650b78b3d6_7 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第十三条（节选）　城市、县人民政府应当根据总体城市设计，组织制定城市景观风貌管理导则，
遵照依据核对
-/
def check_13650b78b3d6_13 : Rule := ⟨"城市、县人民政府", .source, "根据", "总体城市设计", "组织制定城市景观风貌管理导则"⟩
theorem rule_13650b78b3d6_13 (e : Evidence) :
    review check_13650b78b3d6_13 e = .met ↔ fulfilled check_13650b78b3d6_13 e :=
  met_iff check_13650b78b3d6_13 e
example : tests check_13650b78b3d6_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第九条（节选）　城镇社区更新专项规划应当与其他专项规划相协调，
协调关系核对
-/
def check_a369c3f6ba6e_9 : Rule := ⟨"城镇社区更新专项规划", .relation, "与", "其他专项规划", "相协调"⟩
theorem rule_a369c3f6ba6e_9 (e : Evidence) :
    review check_a369c3f6ba6e_9 e = .met ↔ fulfilled check_a369c3f6ba6e_9 e :=
  met_iff check_a369c3f6ba6e_9 e
example : tests check_a369c3f6ba6e_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第十二条（节选）　省、设区的市、县（市、区）应当采取有效措施，培养和选拔女干部。
明示途径核对
-/
def check_a5c2b52a8d2a_12 : Rule := ⟨"省、设区的市、县（市、区）", .means, "采取", "有效措施", "培养和选拔女干部"⟩
theorem rule_a5c2b52a8d2a_12 (e : Evidence) :
    review check_a5c2b52a8d2a_12 e = .met ↔ fulfilled check_a5c2b52a8d2a_12 e :=
  met_iff check_a5c2b52a8d2a_12 e
example : tests check_a5c2b52a8d2a_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第十八条（节选）　归侨、侨眷要求在本省就业的，各级人民政府及有关部门应当采取培训、推荐等措施，予以扶持和帮助。
明示途径核对
-/
def check_964c4b0f9b44_18 : Rule := ⟨"归侨、侨眷要求在本省就业的，各级人民政府及有关部门", .means, "采取", "培训、推荐等措施", "予以扶持和帮助"⟩
theorem rule_964c4b0f9b44_18 (e : Evidence) :
    review check_964c4b0f9b44_18 e = .met ↔ fulfilled check_964c4b0f9b44_18 e :=
  met_iff check_964c4b0f9b44_18 e
example : tests check_964c4b0f9b44_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第二十三条（节选）　慈善组织招募志愿者参与慈善服务，应当按照国务院《志愿服务条例》《浙江省志愿服务条例》等有关规定，遵守慈善服务信息公示、服务协议签订、意外风险告知、志愿者实名登记、志愿服务记录、专门技能培训、人身意外伤害保险等制度。
遵照依据核对
-/
def check_1d33ab4920b9_23 : Rule := ⟨"慈善组织招募志愿者参与慈善服务，", .source, "按照", "国务院《志愿服务条例》《浙江省志愿服务条例》等有关规定", "遵守慈善服务信息公示、服务协议签订、意外风险告知、志愿者实名登记、志愿服务记录、专门技能培训、人身意外伤害保险等制度"⟩
theorem rule_1d33ab4920b9_23 (e : Evidence) :
    review check_1d33ab4920b9_23 e = .met ↔ fulfilled check_1d33ab4920b9_23 e :=
  met_iff check_1d33ab4920b9_23 e
example : tests check_1d33ab4920b9_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第十一条（节选）　矿山开采必须按照采矿许可证规定的范围进行，
遵照依据核对
-/
def check_faaa796157c7_11 : Rule := ⟨"矿山开采", .source, "按照", "采矿许可证规定的范围", "进行"⟩
theorem rule_faaa796157c7_11 (e : Evidence) :
    review check_faaa796157c7_11 e = .met ↔ fulfilled check_faaa796157c7_11 e :=
  met_iff check_faaa796157c7_11 e
example : tests check_faaa796157c7_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第七条（节选）　各类媒体应当按照国家和省有关规定，尊重民族风俗习惯，
遵照依据核对
-/
def check_adda88e9c657_7 : Rule := ⟨"各类媒体", .source, "按照", "国家和省有关规定", "尊重民族风俗习惯"⟩
theorem rule_adda88e9c657_7 (e : Evidence) :
    review check_adda88e9c657_7 e = .met ↔ fulfilled check_adda88e9c657_7 e :=
  met_iff check_adda88e9c657_7 e
example : tests check_adda88e9c657_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第四十六条（节选）　退役军人事务、人力资源社会保障等部门应当按照规定职责加强对退役军人就业创业的服务和指导，
遵照依据核对
-/
def check_14fe127ce9b8_46 : Rule := ⟨"退役军人事务、人力资源社会保障等部门", .source, "按照", "规定职责", "加强对退役军人就业创业的服务和指导"⟩
theorem rule_14fe127ce9b8_46 (e : Evidence) :
    review check_14fe127ce9b8_46 e = .met ↔ fulfilled check_14fe127ce9b8_46 e :=
  met_iff check_14fe127ce9b8_46 e
example : tests check_14fe127ce9b8_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第二十四条（节选）　人力资源和社会保障等有关部门接到工会劳动法律监督建议书后，应当按照规定时间进行审查，
遵照依据核对
-/
def check_27b8b8410cb3_24 : Rule := ⟨"人力资源和社会保障等有关部门接到工会劳动法律监督建议书后，", .source, "按照", "规定时间", "进行审查"⟩
theorem rule_27b8b8410cb3_24 (e : Evidence) :
    review check_27b8b8410cb3_24 e = .met ↔ fulfilled check_27b8b8410cb3_24 e :=
  met_iff check_27b8b8410cb3_24 e
example : tests check_27b8b8410cb3_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第四十条（节选）　县（市、区）应当按照规定明确平台管理责任主体及其职责和运行、维护要求，提高基层社会治理能力。
遵照依据核对
-/
def check_444d655d7443_40 : Rule := ⟨"县（市、区）", .source, "按照", "规定明确平台管理责任主体及其职责和运行、维护要求", "提高基层社会治理能力"⟩
theorem rule_444d655d7443_40 (e : Evidence) :
    review check_444d655d7443_40 e = .met ↔ fulfilled check_444d655d7443_40 e :=
  met_iff check_444d655d7443_40 e
example : tests check_444d655d7443_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第二十四条（节选）　承包商必须按合同约定和国家、省有关规定向业主提出竣工验收报告，办理竣工决算。
遵照依据核对
-/
def check_f1f575bc8621_24 : Rule := ⟨"承包商", .source, "按", "合同约定和国家、省有关规定向业主提出竣工验收报告", "办理竣工决算"⟩
theorem rule_f1f575bc8621_24 (e : Evidence) :
    review check_f1f575bc8621_24 e = .met ↔ fulfilled check_f1f575bc8621_24 e :=
  met_iff check_f1f575bc8621_24 e
example : tests check_f1f575bc8621_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第二十二条（节选）　建设工程监理费标准应当按照国家和省的规定执行。
遵照依据核对
-/
def check_7de2d199d388_22 : Rule := ⟨"建设工程监理费标准", .source, "按照", "国家和省的规定", "执行"⟩
theorem rule_7de2d199d388_22 (e : Evidence) :
    review check_7de2d199d388_22 e = .met ↔ fulfilled check_7de2d199d388_22 e :=
  met_iff check_7de2d199d388_22 e
example : tests check_7de2d199d388_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第十九条（节选）　考核评价指标应当根据开发区的等级、类型等分类设置。
遵照依据核对
-/
def check_5c1378a6bab0_19 : Rule := ⟨"考核评价指标", .source, "根据", "开发区的等级、类型等分类", "设置"⟩
theorem rule_5c1378a6bab0_19 (e : Evidence) :
    review check_5c1378a6bab0_19 e = .met ↔ fulfilled check_5c1378a6bab0_19 e :=
  met_iff check_5c1378a6bab0_19 e
example : tests check_5c1378a6bab0_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第三十二条（节选）　相关职能部门和开发区管理机构应当按照规定职责统筹规划建设职工生活设施和其他公共服务设施，
遵照依据核对
-/
def check_5c1378a6bab0_32 : Rule := ⟨"相关职能部门和开发区管理机构", .source, "按照", "规定职责统筹规划", "建设职工生活设施和其他公共服务设施"⟩
theorem rule_5c1378a6bab0_32 (e : Evidence) :
    review check_5c1378a6bab0_32 e = .met ↔ fulfilled check_5c1378a6bab0_32 e :=
  met_iff check_5c1378a6bab0_32 e
example : tests check_5c1378a6bab0_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第十九条（节选）　志愿服务组织为志愿者安排志愿服务活动，应当与志愿者的年龄、身心等条件相适应，
适应关系核对
-/
def check_9333a2f21fd9_19 : Rule := ⟨"志愿服务组织为志愿者安排志愿服务活动，", .relation, "与", "志愿者的年龄、身心等条件", "相适应"⟩
theorem rule_9333a2f21fd9_19 (e : Evidence) :
    review check_9333a2f21fd9_19 e = .met ↔ fulfilled check_9333a2f21fd9_19 e :=
  met_iff check_9333a2f21fd9_19 e
example : tests check_9333a2f21fd9_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第八条（节选）　教育督导机构应当根据各级各类学校的教育特点，实施分级、分类督导。
遵照依据核对
-/
def check_2c00c8acf75e_8 : Rule := ⟨"教育督导机构", .source, "根据", "各级各类学校的教育特点", "实施分级、分类督导"⟩
theorem rule_2c00c8acf75e_8 (e : Evidence) :
    review check_2c00c8acf75e_8 e = .met ↔ fulfilled check_2c00c8acf75e_8 e :=
  met_iff check_2c00c8acf75e_8 e
example : tests check_2c00c8acf75e_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第二十条（节选）　文物保护工程施工应当按照文物行政部门批准的工程设计方案进行。
遵照依据核对
-/
def check_50e39c7537f2_20 : Rule := ⟨"文物保护工程施工", .source, "按照", "文物行政部门批准的工程设计方案", "进行"⟩
theorem rule_50e39c7537f2_20 (e : Evidence) :
    review check_50e39c7537f2_20 e = .met ↔ fulfilled check_50e39c7537f2_20 e :=
  met_iff check_50e39c7537f2_20 e
example : tests check_50e39c7537f2_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第二十九条（节选）　受托旅行社应当按照包价旅游合同以及旅游行程单的约定提供旅游服务，
遵照依据核对
-/
def check_41aaf2065c3f_29 : Rule := ⟨"受托旅行社", .source, "按照", "包价旅游合同以及旅游行程单的约定", "提供旅游服务"⟩
theorem rule_41aaf2065c3f_29 (e : Evidence) :
    review check_41aaf2065c3f_29 e = .met ↔ fulfilled check_41aaf2065c3f_29 e :=
  met_iff check_41aaf2065c3f_29 e
example : tests check_41aaf2065c3f_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第二十五条（节选）　河道采砂应当按照河道采砂许可证规定的范围、作业方式进行，
遵照依据核对
-/
def check_cd402b52b1fa_25 : Rule := ⟨"河道采砂", .source, "按照", "河道采砂许可证规定的范围、作业方式", "进行"⟩
theorem rule_cd402b52b1fa_25 (e : Evidence) :
    review check_cd402b52b1fa_25 e = .met ↔ fulfilled check_cd402b52b1fa_25 e :=
  met_iff check_cd402b52b1fa_25 e
example : tests check_cd402b52b1fa_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第二十条（节选）　学校应当按照规定的课程方案和课程标准开展教学活动，
遵照依据核对
-/
def check_ccccba7c81f0_20 : Rule := ⟨"学校", .source, "按照", "规定的课程方案和课程标准", "开展教学活动"⟩
theorem rule_ccccba7c81f0_20 (e : Evidence) :
    review check_ccccba7c81f0_20 e = .met ↔ fulfilled check_ccccba7c81f0_20 e :=
  met_iff check_ccccba7c81f0_20 e
example : tests check_ccccba7c81f0_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第十三条（节选）　省、设区的市标准化主管部门应当根据评估审查结果，制定地方标准立项计划，
遵照依据核对
-/
def check_93dc882ded32_13 : Rule := ⟨"省、设区的市标准化主管部门", .source, "根据", "评估审查结果", "制定地方标准立项计划"⟩
theorem rule_93dc882ded32_13 (e : Evidence) :
    review check_93dc882ded32_13 e = .met ↔ fulfilled check_93dc882ded32_13 e :=
  met_iff check_93dc882ded32_13 e
example : tests check_93dc882ded32_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第二十五条（节选）　文化、广播电影电视、新闻出版等部门和单位，应当通过广播、书报、影视、网络等多种形式，宣传残疾人事业，
明示途径核对
-/
def check_b8ea50ba8504_25 : Rule := ⟨"文化、广播电影电视、新闻出版等部门和单位，", .means, "通过", "广播、书报、影视、网络等多种形式", "宣传残疾人事业"⟩
theorem rule_b8ea50ba8504_25 (e : Evidence) :
    review check_b8ea50ba8504_25 e = .met ↔ fulfilled check_b8ea50ba8504_25 e :=
  met_iff check_b8ea50ba8504_25 e
example : tests check_b8ea50ba8504_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第五条（节选）　确定和实施民生实事项目，应当与人民代表大会听取和审议本级人民政府工作报告、审查和批准国民经济和社会发展年度计划、年度预算等工作相衔接，
衔接关系核对
-/
def check_c7aa86c76a68_5 : Rule := ⟨"确定和实施民生实事项目，", .relation, "与", "人民代表大会听取和审议本级人民政府工作报告、审查和批准国民经济和社会发展年度计划、年度预算等工作", "相衔接"⟩
theorem rule_c7aa86c76a68_5 (e : Evidence) :
    review check_c7aa86c76a68_5 e = .met ↔ fulfilled check_c7aa86c76a68_5 e :=
  met_iff check_c7aa86c76a68_5 e
example : tests check_c7aa86c76a68_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第六条（节选）　通用航空、航空运动等有关行业协会应当依照法律、法规和章程，加强自律管理，
遵照依据核对
-/
def check_a1ecc1898a52_6 : Rule := ⟨"通用航空、航空运动等有关行业协会", .source, "依照", "法律、法规和章程", "加强自律管理"⟩
theorem rule_a1ecc1898a52_6 (e : Evidence) :
    review check_a1ecc1898a52_6 e = .met ↔ fulfilled check_a1ecc1898a52_6 e :=
  met_iff check_a1ecc1898a52_6 e
example : tests check_a1ecc1898a52_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第十八条（节选）　民用机场运营人应当按照公平合理、满足不同层次消费需求的原则与机场内经营者签订协议，明确服务标准、收费水平、安全规范和责任等事项，
遵照依据核对
-/
def check_a1ecc1898a52_18 : Rule := ⟨"民用机场运营人", .source, "按照", "公平合理、满足不同层次消费需求的原则与机场内经营者签订协议", "明确服务标准、收费水平、安全规范和责任等事项"⟩
theorem rule_a1ecc1898a52_18 (e : Evidence) :
    review check_a1ecc1898a52_18 e = .met ↔ fulfilled check_a1ecc1898a52_18 e :=
  met_iff check_a1ecc1898a52_18 e
example : tests check_a1ecc1898a52_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第二十八条（节选）　气象设施因不可抗力遭受损坏时，当地人民政府应当采取紧急措施，组织力量修复，
明示途径核对
-/
def check_7934e130489a_28 : Rule := ⟨"气象设施因不可抗力遭受损坏时，当地人民政府", .means, "采取", "紧急措施", "组织力量修复"⟩
theorem rule_7934e130489a_28 (e : Evidence) :
    review check_7934e130489a_28 e = .met ↔ fulfilled check_7934e130489a_28 e :=
  met_iff check_7934e130489a_28 e
example : tests check_7934e130489a_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第四十五条（节选）　负责水污染事故应急和事故调查处理的人民政府及其生态环境、交通运输、农业农村、渔业、水行政、自然资源、应急管理等部门和海事管理机构，应当按照应对突发事件的要求，启动应急预案，
遵照依据核对
-/
def check_f995474ca4e9_45 : Rule := ⟨"负责水污染事故应急和事故调查处理的人民政府及其生态环境、交通运输、农业农村、渔业、水行政、自然资源、应急管理等部门和海事管理机构，", .source, "按照", "应对突发事件的要求", "启动应急预案"⟩
theorem rule_f995474ca4e9_45 (e : Evidence) :
    review check_f995474ca4e9_45 e = .met ↔ fulfilled check_f995474ca4e9_45 e :=
  met_iff check_f995474ca4e9_45 e
example : tests check_f995474ca4e9_45 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第十六条（节选）　河湖保护治理规划应当与航道、港口、湿地、灌溉、渔业等专项规划相协调。
协调关系核对
-/
def check_0f4c5c2f849f_16 : Rule := ⟨"河湖保护治理规划", .relation, "与", "航道、港口、湿地、灌溉、渔业等专项规划", "相协调"⟩
theorem rule_0f4c5c2f849f_16 (e : Evidence) :
    review check_0f4c5c2f849f_16 e = .met ↔ fulfilled check_0f4c5c2f849f_16 e :=
  met_iff check_0f4c5c2f849f_16 e
example : tests check_0f4c5c2f849f_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第三条（节选）　法律援助是政府的责任，县级以上人民政府应当采取积极措施推动法律援助工作，
明示途径核对
-/
def check_8bd008931384_3 : Rule := ⟨"法律援助是政府的责任，县级以上人民政府", .means, "采取", "积极措施", "推动法律援助工作"⟩
theorem rule_8bd008931384_3 (e : Evidence) :
    review check_8bd008931384_3 e = .met ↔ fulfilled check_8bd008931384_3 e :=
  met_iff check_8bd008931384_3 e
example : tests check_8bd008931384_3 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第十二条（节选）　养殖生产者应当按照养殖证载明的养殖范围、品种、规模、方式和期限进行养殖生产。
遵照依据核对
-/
def check_1ff1733f35b3_12 : Rule := ⟨"养殖生产者", .source, "按照", "养殖证载明的养殖范围、品种、规模、方式和期限", "进行养殖生产"⟩
theorem rule_1ff1733f35b3_12 (e : Evidence) :
    review check_1ff1733f35b3_12 e = .met ↔ fulfilled check_1ff1733f35b3_12 e :=
  met_iff check_1ff1733f35b3_12 e
example : tests check_1ff1733f35b3_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第二十九条（节选）　渔业船舶检验机构应当根据辖区内渔业船舶检验情况和国家有关船龄标准的规定，对达到国家规定船龄的渔业船舶，
遵照依据核对
-/
def check_2b02537c1054_29 : Rule := ⟨"渔业船舶检验机构", .source, "根据", "辖区内渔业船舶检验情况和国家有关船龄标准的规定", "对达到国家规定船龄的渔业船舶"⟩
theorem rule_2b02537c1054_29 (e : Evidence) :
    review check_2b02537c1054_29 e = .met ↔ fulfilled check_2b02537c1054_29 e :=
  met_iff check_2b02537c1054_29 e
example : tests check_2b02537c1054_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第十八条（节选）　省人民政府及其发展改革、能源等部门应当根据国家抽水蓄能中长期发展规划以及区域电网范围，统筹资源和市场、电力发展规划和新能源发展规划、电力系统运行需要和经济性，
遵照依据核对
-/
def check_6b589c75caf0_18 : Rule := ⟨"省人民政府及其发展改革、能源等部门", .source, "根据", "国家抽水蓄能中长期发展规划以及区域电网范围", "统筹资源和市场、电力发展规划和新能源发展规划、电力系统运行需要和经济性"⟩
theorem rule_6b589c75caf0_18 (e : Evidence) :
    review check_6b589c75caf0_18 e = .met ↔ fulfilled check_6b589c75caf0_18 e :=
  met_iff check_6b589c75caf0_18 e
example : tests check_6b589c75caf0_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第三十一条（节选）　存在安全隐患的，港口经营人应当采取相应的补救措施，消除安全隐患。
明示途径核对
-/
def check_8c2858cb0fb8_31 : Rule := ⟨"存在安全隐患的，港口经营人", .means, "采取", "相应的补救措施", "消除安全隐患"⟩
theorem rule_8c2858cb0fb8_31 (e : Evidence) :
    review check_8c2858cb0fb8_31 e = .met ↔ fulfilled check_8c2858cb0fb8_31 e :=
  met_iff check_8c2858cb0fb8_31 e
example : tests check_8c2858cb0fb8_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第三十八条（节选）　引航机构应当按照船舶引航规范及有关规定，为船舶提供及时、安全的引航服务。
遵照依据核对
-/
def check_8c2858cb0fb8_38 : Rule := ⟨"引航机构", .source, "按照", "船舶引航规范及有关规定", "为船舶提供及时、安全的引航服务"⟩
theorem rule_8c2858cb0fb8_38 (e : Evidence) :
    review check_8c2858cb0fb8_38 e = .met ↔ fulfilled check_8c2858cb0fb8_38 e :=
  met_iff check_8c2858cb0fb8_38 e
example : tests check_8c2858cb0fb8_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第三十七条（节选）　燃气用户应当按照燃气燃烧器具及输气软管等配件的设计使用年限及时更新。
遵照依据核对
-/
def check_f8c3d578aea2_37 : Rule := ⟨"燃气用户", .source, "按照", "燃气燃烧器具及输气软管等配件的设计", "使用年限及时更新"⟩
theorem rule_f8c3d578aea2_37 (e : Evidence) :
    review check_f8c3d578aea2_37 e = .met ↔ fulfilled check_f8c3d578aea2_37 e :=
  met_iff check_f8c3d578aea2_37 e
example : tests check_f8c3d578aea2_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第四十条（节选）　管道燃气用户应当按照供气合同的约定缴纳燃气费。
遵照依据核对
-/
def check_f8c3d578aea2_40 : Rule := ⟨"管道燃气用户", .source, "按照", "供气合同的约定", "缴纳燃气费"⟩
theorem rule_f8c3d578aea2_40 (e : Evidence) :
    review check_f8c3d578aea2_40 e = .met ↔ fulfilled check_f8c3d578aea2_40 e :=
  met_iff check_f8c3d578aea2_40 e
example : tests check_f8c3d578aea2_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第五十条（节选）　各级人民政府和负有生态环境保护监督管理职责的部门应当通过报纸、电视、互联网、手机客户端等方式，拓宽生态环境问题线索发现渠道，
明示途径核对
-/
def check_2f965052cd82_50 : Rule := ⟨"各级人民政府和负有生态环境保护监督管理职责的部门", .means, "通过", "报纸、电视、互联网、手机客户端等方式", "拓宽生态环境问题线索发现渠道"⟩
theorem rule_2f965052cd82_50 (e : Evidence) :
    review check_2f965052cd82_50 e = .met ↔ fulfilled check_2f965052cd82_50 e :=
  met_iff check_2f965052cd82_50 e
example : tests check_2f965052cd82_50 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第十五条（节选）　新建公共机构建筑和工业厂房应当按照国家和省规定安装分布式光伏发电设施。
遵照依据核对
-/
def check_db3c70e51283_15 : Rule := ⟨"新建公共机构建筑和工业厂房", .source, "按照", "国家和省规定", "安装分布式光伏发电设施"⟩
theorem rule_db3c70e51283_15 (e : Evidence) :
    review check_db3c70e51283_15 e = .met ↔ fulfilled check_db3c70e51283_15 e :=
  met_iff check_db3c70e51283_15 e
example : tests check_db3c70e51283_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第八条（节选）　县级以上人民政府应当按照国家和省有关规定，对在知识产权保护和促进工作中做出突出贡献的单位和个人，
遵照依据核对
-/
def check_d649c9985651_8 : Rule := ⟨"县级以上人民政府", .source, "按照", "国家和省有关规定", "对在知识产权保护和促进工作中做出突出贡献的单位和个人"⟩
theorem rule_d649c9985651_8 (e : Evidence) :
    review check_d649c9985651_8 e = .met ↔ fulfilled check_d649c9985651_8 e :=
  met_iff check_d649c9985651_8 e
example : tests check_d649c9985651_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第十二条（节选）　矿产资源规划应当与土地利用、环境保护、水土保持、森林保护、城乡建设、旅游开发、水资源开发、防汛抗洪等规划相协调。
协调关系核对
-/
def check_92bb65534183_12 : Rule := ⟨"矿产资源规划", .relation, "与", "土地利用、环境保护、水土保持、森林保护、城乡建设、旅游开发、水资源开发、防汛抗洪等规划", "相协调"⟩
theorem rule_92bb65534183_12 (e : Evidence) :
    review check_92bb65534183_12 e = .met ↔ fulfilled check_92bb65534183_12 e :=
  met_iff check_92bb65534183_12 e
example : tests check_92bb65534183_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第十六条（节选）　矿山开采规模应当与矿产资源状况相适应，
适应关系核对
-/
def check_92bb65534183_16 : Rule := ⟨"矿山开采规模", .relation, "与", "矿产资源状况", "相适应"⟩
theorem rule_92bb65534183_16 (e : Evidence) :
    review check_92bb65534183_16 e = .met ↔ fulfilled check_92bb65534183_16 e :=
  met_iff check_92bb65534183_16 e
example : tests check_92bb65534183_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第三十四条（节选）　最低生活保障家庭、最低生活保障边缘家庭中法定劳动年龄内有劳动能力的成员均处于失业状态的，县级以上人民政府应当采取有针对性的措施，确保该家庭至少有一人就业。
明示途径核对
-/
def check_f99aa438d81a_34 : Rule := ⟨"最低生活保障家庭、最低生活保障边缘家庭中法定劳动年龄内有劳动能力的成员均处于失业状态的，县级以上人民政府", .means, "采取", "有针对性的措施", "确保该家庭至少有一人就业"⟩
theorem rule_f99aa438d81a_34 (e : Evidence) :
    review check_f99aa438d81a_34 e = .met ↔ fulfilled check_f99aa438d81a_34 e :=
  met_iff check_f99aa438d81a_34 e
example : tests check_f99aa438d81a_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第二十四条（节选）　科学技术、教育、财政、农业农村、卫生健康、国有资产监督管理等部门和机构应当按照各自职责，优化职务科技成果产权管理方式，
遵照依据核对
-/
def check_84498656d85e_24 : Rule := ⟨"科学技术、教育、财政、农业农村、卫生健康、国有资产监督管理等部门和机构", .source, "按照", "各自职责", "优化职务科技成果产权管理方式"⟩
theorem rule_84498656d85e_24 (e : Evidence) :
    review check_84498656d85e_24 e = .met ↔ fulfilled check_84498656d85e_24 e :=
  met_iff check_84498656d85e_24 e
example : tests check_84498656d85e_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第五十六条（节选）　县级以上人民政府及其有关部门应当根据本地区产业特点，探索以科技创新为核心的发展模式，
遵照依据核对
-/
def check_84498656d85e_56 : Rule := ⟨"县级以上人民政府及其有关部门", .source, "根据", "本地区产业特点", "探索以科技创新为核心的发展模式"⟩
theorem rule_84498656d85e_56 (e : Evidence) :
    review check_84498656d85e_56 e = .met ↔ fulfilled check_84498656d85e_56 e :=
  met_iff check_84498656d85e_56 e
example : tests check_84498656d85e_56 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第二十六条（节选）　粮食经营者在原粮销售出库时，应当按照粮食质量标准和食品安全标准及有关规定，对相关粮食质量安全项目进行检验。
遵照依据核对
-/
def check_eb63b04da706_26 : Rule := ⟨"粮食经营者在原粮销售出库时，", .source, "按照", "粮食质量标准和食品安全标准及有关规定", "对相关粮食质量安全项目进行检验"⟩
theorem rule_eb63b04da706_26 (e : Evidence) :
    review check_eb63b04da706_26 e = .met ↔ fulfilled check_eb63b04da706_26 e :=
  met_iff check_eb63b04da706_26 e
example : tests check_eb63b04da706_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
原文节选
第二十七条（节选）　县（市、区）人民政府应当通过看护补贴等方式，对生活困难的严重精神障碍患者家庭和履行监护职责的严重精神障碍患者监护人给予补助，
明示途径核对
-/
def check_66259d4643ca_27 : Rule := ⟨"县（市、区）人民政府", .means, "通过", "看护补贴等方式", "对生活困难的严重精神障碍患者家庭和履行监护职责的严重精神障碍患者监护人给予补助"⟩
theorem rule_66259d4643ca_27 (e : Evidence) :
    review check_66259d4643ca_27 e = .met ↔ fulfilled check_66259d4643ca_27 e :=
  met_iff check_66259d4643ca_27 e
example : tests check_66259d4643ca_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第二十六条（节选）　红十字会财产的使用应当与红十字会宗旨相一致，
一致关系核对
-/
def check_2f95ac4c9517_26 : Rule := ⟨"红十字会财产的使用", .relation, "与", "红十字会宗旨", "相一致"⟩
theorem rule_2f95ac4c9517_26 (e : Evidence) :
    review check_2f95ac4c9517_26 e = .met ↔ fulfilled check_2f95ac4c9517_26 e :=
  met_iff check_2f95ac4c9517_26 e
example : tests check_2f95ac4c9517_26 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第八条（节选）　设区的市、县（市、区）综合行政执法部门，应当按照省人民政府批准的综合行政执法事项目录确定的范围，行使相应事项的行政处罚权以及与行政处罚相关的行政检查、行政强制措施等职权。
遵照依据核对
-/
def check_b411474446e1_8 : Rule := ⟨"设区的市、县（市、区）综合行政执法部门，", .source, "按照", "省人民政府批准的综合行政执法事项目录确定的范围", "行使相应事项的行政处罚权以及与行政处罚相关的行政检查、行政强制措施等职权"⟩
theorem rule_b411474446e1_8 (e : Evidence) :
    review check_b411474446e1_8 e = .met ↔ fulfilled check_b411474446e1_8 e :=
  met_iff check_b411474446e1_8 e
example : tests check_b411474446e1_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第二十六条（节选）　设区的市、县（市、区）应当根据本行政区域面积、人口规模、执法事项、案件数量等因素，合理配置执法队伍力量。
遵照依据核对
-/
def check_b411474446e1_26 : Rule := ⟨"设区的市、县（市、区）", .source, "根据", "本行政区域面积、人口规模、执法事项、案件数量等因素", "合理配置执法队伍力量"⟩
theorem rule_b411474446e1_26 (e : Evidence) :
    review check_b411474446e1_26 e = .met ↔ fulfilled check_b411474446e1_26 e :=
  met_iff check_b411474446e1_26 e
example : tests check_b411474446e1_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第十八条（节选）　省人民政府及其发展改革、能源等部门应当根据国家抽水蓄能中长期发展规划以及区域电网范围，统筹资源和市场、电力发展规划和新能源发展规划、电力系统运行需要和经济性，
遵照依据核对
-/
def check_d7b78ac9e847_18 : Rule := ⟨"省人民政府及其发展改革、能源等部门", .source, "根据", "国家抽水蓄能中长期发展规划以及区域电网范围", "统筹资源和市场、电力发展规划和新能源发展规划、电力系统运行需要和经济性"⟩
theorem rule_d7b78ac9e847_18 (e : Evidence) :
    review check_d7b78ac9e847_18 e = .met ↔ fulfilled check_d7b78ac9e847_18 e :=
  met_iff check_d7b78ac9e847_18 e
example : tests check_d7b78ac9e847_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第十一条（节选）　设计单位应当按照绿色建筑强制性标准和建设单位的要求进行设计，明确建筑材料、建筑构配件、设施设备的技术指标要求和采取的绿色建筑技术措施等内容。
遵照依据核对
-/
def check_1084ab218d70_11 : Rule := ⟨"设计单位", .source, "按照", "绿色建筑强制性标准和建设单位的要求进行设计", "明确建筑材料、建筑构配件、设施设备的技术指标要求和采取的绿色建筑技术措施等内容"⟩
theorem rule_1084ab218d70_11 (e : Evidence) :
    review check_1084ab218d70_11 e = .met ↔ fulfilled check_1084ab218d70_11 e :=
  met_iff check_1084ab218d70_11 e
example : tests check_1084ab218d70_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第三条（节选）　职工基本养老保险保障水平应当与本省社会经济发展水平和各方面的承受能力相适应，
适应关系核对
-/
def check_e81b1a594a42_3 : Rule := ⟨"职工基本养老保险保障水平", .relation, "与", "本省社会经济发展水平和各方面的承受能力", "相适应"⟩
theorem rule_e81b1a594a42_3 (e : Evidence) :
    review check_e81b1a594a42_3 e = .met ↔ fulfilled check_e81b1a594a42_3 e :=
  met_iff check_e81b1a594a42_3 e
example : tests check_e81b1a594a42_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第六条（节选）　编制航道规划应当依据国民经济和社会发展规划，符合国土空间规划，
遵照依据核对
-/
def check_ca370df2a79b_6 : Rule := ⟨"编制航道规划", .source, "依据", "国民经济和社会发展规划", "符合国土空间规划"⟩
theorem rule_ca370df2a79b_6 (e : Evidence) :
    review check_ca370df2a79b_6 e = .met ↔ fulfilled check_ca370df2a79b_6 e :=
  met_iff check_ca370df2a79b_6 e
example : tests check_ca370df2a79b_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第十一条（节选）　航道建设应当按照航道规划要求，执行国家规定的基本建设程序，
遵照依据核对
-/
def check_ca370df2a79b_11 : Rule := ⟨"航道建设", .source, "按照", "航道规划要求", "执行国家规定的基本建设程序"⟩
theorem rule_ca370df2a79b_11 (e : Evidence) :
    review check_ca370df2a79b_11 e = .met ↔ fulfilled check_ca370df2a79b_11 e :=
  met_iff check_ca370df2a79b_11 e
example : tests check_ca370df2a79b_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第七条（节选）　鉴湖水域保护范围内已有的污染水体的企业事业单位，必须按照环境保护部门提出的治理计划，限期完成治理任务。
遵照依据核对
-/
def check_d16b582efcd8_7 : Rule := ⟨"鉴湖水域保护范围内已有的污染水体的企业事业单位，", .source, "按照", "环境保护部门提出的治理计划", "限期完成治理任务"⟩
theorem rule_d16b582efcd8_7 (e : Evidence) :
    review check_d16b582efcd8_7 e = .met ↔ fulfilled check_d16b582efcd8_7 e :=
  met_iff check_d16b582efcd8_7 e
example : tests check_d16b582efcd8_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第十四条（节选）　铁路客运车站应当与城市公共交通、道路客运等交通方式相衔接，
衔接关系核对
-/
def check_e87d283d2616_14 : Rule := ⟨"铁路客运车站", .relation, "与", "城市公共交通、道路客运等交通方式", "相衔接"⟩
theorem rule_e87d283d2616_14 (e : Evidence) :
    review check_e87d283d2616_14 e = .met ↔ fulfilled check_e87d283d2616_14 e :=
  met_iff check_e87d283d2616_14 e
example : tests check_e87d283d2616_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第三十二条（节选）　县级以上人民政府防汛防台抗旱指挥机构应当根据雨情、水情、汛情、风情、旱情等实际情况和应急预案确定的权限、程序与标准，决定启动、调整和结束洪涝、台风、干旱等自然灾害应急响应；
遵照依据核对
-/
def check_95084866da84_32 : Rule := ⟨"县级以上人民政府防汛防台抗旱指挥机构", .source, "根据", "雨情、水情、汛情、风情、旱情等实际情况和应急预案确定的权限、程序与标准", "决定启动、调整和结束洪涝、台风、干旱等自然灾害应急响应"⟩
theorem rule_95084866da84_32 (e : Evidence) :
    review check_95084866da84_32 e = .met ↔ fulfilled check_95084866da84_32 e :=
  met_iff check_95084866da84_32 e
example : tests check_95084866da84_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第十七条（节选）　对各类开发区（园区）、特色小镇等区域，县级以上人民政府应当根据需要组织开展区域性地震安全性评价。
遵照依据核对
-/
def check_3c5f1e60fb23_17 : Rule := ⟨"对各类开发区（园区）、特色小镇等区域，县级以上人民政府", .source, "根据", "需要", "组织开展区域性地震安全性评价"⟩
theorem rule_3c5f1e60fb23_17 (e : Evidence) :
    review check_3c5f1e60fb23_17 e = .met ↔ fulfilled check_3c5f1e60fb23_17 e :=
  met_iff check_3c5f1e60fb23_17 e
example : tests check_3c5f1e60fb23_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第二十条（节选）　市、县人民政府应当根据本地实际组织住房城乡建设、自然资源、地震等部门，
遵照依据核对
-/
def check_3c5f1e60fb23_20 : Rule := ⟨"市、县人民政府", .source, "根据", "本地实际", "组织住房城乡建设、自然资源、地震等部门"⟩
theorem rule_3c5f1e60fb23_20 (e : Evidence) :
    review check_3c5f1e60fb23_20 e = .met ↔ fulfilled check_3c5f1e60fb23_20 e :=
  met_iff check_3c5f1e60fb23_20 e
example : tests check_3c5f1e60fb23_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第三十七条（节选）　各级人民政府应当采取有效措施，对与非物质文化遗产相关的、具有较高价值的民居、建筑物、场所等加以维护、修缮，
明示途径核对
-/
def check_27d97e437ab1_37 : Rule := ⟨"各级人民政府", .means, "采取", "有效措施", "对与非物质文化遗产相关的、具有较高价值的民居、建筑物、场所等加以维护、修缮"⟩
theorem rule_27d97e437ab1_37 (e : Evidence) :
    review check_27d97e437ab1_37 e = .met ↔ fulfilled check_27d97e437ab1_37 e :=
  met_iff check_27d97e437ab1_37 e
example : tests check_27d97e437ab1_37 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第十六条（节选）　编制风景名胜区规划，应当采用招标等公平竞争的方式，委托同时具有城乡规划编制资质和风景园林工程设计资质的单位承担。
明示途径核对
-/
def check_5e3d94522811_16 : Rule := ⟨"编制风景名胜区规划，", .means, "采用", "招标等公平竞争的方式", "委托同时具有城乡规划编制资质和风景园林工程设计资质的单位承担"⟩
theorem rule_5e3d94522811_16 (e : Evidence) :
    review check_5e3d94522811_16 e = .met ↔ fulfilled check_5e3d94522811_16 e :=
  met_iff check_5e3d94522811_16 e
example : tests check_5e3d94522811_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
