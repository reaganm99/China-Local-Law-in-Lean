import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第三十一条（节选）　支持建立健全海南热带雨林国家公园生态产品价值实现机制，开展生态产品调查监测，推进生态产品价值核算及结果应用，合理利用热带雨林资源创新开发生态产品，鼓励创建海南热带雨林国家公园生态产品公用品牌，培育交易市场，促进生态产品价值增值。
地方行动与政策成效分开记录
-/
def check_498efbd5e64d_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "建立健全海南热带雨林国家公园生态产品价值实现机制，开展生态产品调查监测，推进生态产品价值核算及结果应用，合理利用热带雨林资源创新开发生态产品，鼓励创建海南热带雨林国家公园生态产品公用品牌，培育交易市场，促进生态产品价值增值"⟩
theorem rule_498efbd5e64d_31 (e : Evidence) (f : String → Fact) :
    ((review check_498efbd5e64d_31 e).1 = .recorded ↔
      check_498efbd5e64d_31.verbs ≠ [] ∧ e.scope check_498efbd5e64d_31.context = .yes ∧
      e.sameSubject check_498efbd5e64d_31.subject = .yes ∧
      ∀ v ∈ check_498efbd5e64d_31.verbs, e.measure v check_498efbd5e64d_31.subject = .yes) ∧
    review check_498efbd5e64d_31 {e with outcome := f} = ((review check_498efbd5e64d_31 e).1, f check_498efbd5e64d_31.subject) :=
  ⟨recorded_iff check_498efbd5e64d_31 e, outcome_independent check_498efbd5e64d_31 e f⟩
example : tests check_498efbd5e64d_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第四条（节选）　乡镇人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_3763467d367c_4 : Rule :=
  ⟨"乡镇人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_3763467d367c_4 (e : Evidence) (f : String → Fact) :
    ((review check_3763467d367c_4 e).1 = .recorded ↔
      check_3763467d367c_4.verbs ≠ [] ∧ e.scope check_3763467d367c_4.context = .yes ∧
      e.sameSubject check_3763467d367c_4.subject = .yes ∧
      ∀ v ∈ check_3763467d367c_4.verbs, e.measure v check_3763467d367c_4.subject = .yes) ∧
    review check_3763467d367c_4 {e with outcome := f} = ((review check_3763467d367c_4 e).1, f check_3763467d367c_4.subject) :=
  ⟨recorded_iff check_3763467d367c_4 e, outcome_independent check_3763467d367c_4 e f⟩
example : tests check_3763467d367c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第九条（节选）　实行报检、检验、监管机构职能分离的产品质量监督管理体制。
地方行动与政策成效分开记录
-/
def check_817c99c75cae_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "报检、检验、监管机构职能分离的产品质量监督管理体制"⟩
theorem rule_817c99c75cae_9 (e : Evidence) (f : String → Fact) :
    ((review check_817c99c75cae_9 e).1 = .recorded ↔
      check_817c99c75cae_9.verbs ≠ [] ∧ e.scope check_817c99c75cae_9.context = .yes ∧
      e.sameSubject check_817c99c75cae_9.subject = .yes ∧
      ∀ v ∈ check_817c99c75cae_9.verbs, e.measure v check_817c99c75cae_9.subject = .yes) ∧
    review check_817c99c75cae_9 {e with outcome := f} = ((review check_817c99c75cae_9 e).1, f check_817c99c75cae_9.subject) :=
  ⟨recorded_iff check_817c99c75cae_9 e, outcome_independent check_817c99c75cae_9 e f⟩
example : tests check_817c99c75cae_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第二条（节选）　常务委员会坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主、依法治国有机统一，依照法定职权和法定程序举行会议、开展工作。
地方行动与政策成效分开记录
-/
def check_03894ebd38e9_2 : Rule :=
  ⟨"常务委员会", ["坚持"], "以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主、依法治国有机统一，依照法定职权和法定程序举行会议、开展工作"⟩
theorem rule_03894ebd38e9_2 (e : Evidence) (f : String → Fact) :
    ((review check_03894ebd38e9_2 e).1 = .recorded ↔
      check_03894ebd38e9_2.verbs ≠ [] ∧ e.scope check_03894ebd38e9_2.context = .yes ∧
      e.sameSubject check_03894ebd38e9_2.subject = .yes ∧
      ∀ v ∈ check_03894ebd38e9_2.verbs, e.measure v check_03894ebd38e9_2.subject = .yes) ∧
    review check_03894ebd38e9_2 {e with outcome := f} = ((review check_03894ebd38e9_2 e).1, f check_03894ebd38e9_2.subject) :=
  ⟨recorded_iff check_03894ebd38e9_2 e, outcome_independent check_03894ebd38e9_2 e f⟩
example : tests check_03894ebd38e9_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第三条（节选）　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_03894ebd38e9_3 : Rule :=
  ⟨"常务委员会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_03894ebd38e9_3 (e : Evidence) (f : String → Fact) :
    ((review check_03894ebd38e9_3 e).1 = .recorded ↔
      check_03894ebd38e9_3.verbs ≠ [] ∧ e.scope check_03894ebd38e9_3.context = .yes ∧
      e.sameSubject check_03894ebd38e9_3.subject = .yes ∧
      ∀ v ∈ check_03894ebd38e9_3.verbs, e.measure v check_03894ebd38e9_3.subject = .yes) ∧
    review check_03894ebd38e9_3 {e with outcome := f} = ((review check_03894ebd38e9_3 e).1, f check_03894ebd38e9_3.subject) :=
  ⟨recorded_iff check_03894ebd38e9_3 e, outcome_independent check_03894ebd38e9_3 e f⟩
example : tests check_03894ebd38e9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第二条（节选）　省人民代表大会坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主、依法治国有机统一，实行民主集中制原则，集体行使宪法和法律赋予的职权。
地方行动与政策成效分开记录
-/
def check_0b5ffb63b6d9_2 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主、依法治国有机统一，实行民主集中制原则，集体行使宪法和法律赋予的职权"⟩
theorem rule_0b5ffb63b6d9_2 (e : Evidence) (f : String → Fact) :
    ((review check_0b5ffb63b6d9_2 e).1 = .recorded ↔
      check_0b5ffb63b6d9_2.verbs ≠ [] ∧ e.scope check_0b5ffb63b6d9_2.context = .yes ∧
      e.sameSubject check_0b5ffb63b6d9_2.subject = .yes ∧
      ∀ v ∈ check_0b5ffb63b6d9_2.verbs, e.measure v check_0b5ffb63b6d9_2.subject = .yes) ∧
    review check_0b5ffb63b6d9_2 {e with outcome := f} = ((review check_0b5ffb63b6d9_2 e).1, f check_0b5ffb63b6d9_2.subject) :=
  ⟨recorded_iff check_0b5ffb63b6d9_2 e, outcome_independent check_0b5ffb63b6d9_2 e f⟩
example : tests check_0b5ffb63b6d9_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第三条（节选）　省人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_0b5ffb63b6d9_3 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_0b5ffb63b6d9_3 (e : Evidence) (f : String → Fact) :
    ((review check_0b5ffb63b6d9_3 e).1 = .recorded ↔
      check_0b5ffb63b6d9_3.verbs ≠ [] ∧ e.scope check_0b5ffb63b6d9_3.context = .yes ∧
      e.sameSubject check_0b5ffb63b6d9_3.subject = .yes ∧
      ∀ v ∈ check_0b5ffb63b6d9_3.verbs, e.measure v check_0b5ffb63b6d9_3.subject = .yes) ∧
    review check_0b5ffb63b6d9_3 {e with outcome := f} = ((review check_0b5ffb63b6d9_3 e).1, f check_0b5ffb63b6d9_3.subject) :=
  ⟨recorded_iff check_0b5ffb63b6d9_3 e, outcome_independent check_0b5ffb63b6d9_3 e f⟩
example : tests check_0b5ffb63b6d9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第二十九条（节选）　省和南繁所在地市、县、自治县人民政府设立南繁管理机构，负责本辖区内南繁管理和服务工作；
地方行动与政策成效分开记录
-/
def check_d9e6a14006ed_29 : Rule :=
  ⟨"省和南繁所在地市、县、自治县人民政府", ["设立"], "南繁管理机构，负责本辖区内南繁管理和服务工作"⟩
theorem rule_d9e6a14006ed_29 (e : Evidence) (f : String → Fact) :
    ((review check_d9e6a14006ed_29 e).1 = .recorded ↔
      check_d9e6a14006ed_29.verbs ≠ [] ∧ e.scope check_d9e6a14006ed_29.context = .yes ∧
      e.sameSubject check_d9e6a14006ed_29.subject = .yes ∧
      ∀ v ∈ check_d9e6a14006ed_29.verbs, e.measure v check_d9e6a14006ed_29.subject = .yes) ∧
    review check_d9e6a14006ed_29 {e with outcome := f} = ((review check_d9e6a14006ed_29 e).1, f check_d9e6a14006ed_29.subject) :=
  ⟨recorded_iff check_d9e6a14006ed_29 e, outcome_independent check_d9e6a14006ed_29 e f⟩
example : tests check_d9e6a14006ed_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第四条（节选）　建立基本医疗保险基金。
地方行动与政策成效分开记录
-/
def check_42f4603e0bfc_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "基本医疗保险基金"⟩
theorem rule_42f4603e0bfc_4 (e : Evidence) (f : String → Fact) :
    ((review check_42f4603e0bfc_4 e).1 = .recorded ↔
      check_42f4603e0bfc_4.verbs ≠ [] ∧ e.scope check_42f4603e0bfc_4.context = .yes ∧
      e.sameSubject check_42f4603e0bfc_4.subject = .yes ∧
      ∀ v ∈ check_42f4603e0bfc_4.verbs, e.measure v check_42f4603e0bfc_4.subject = .yes) ∧
    review check_42f4603e0bfc_4 {e with outcome := f} = ((review check_42f4603e0bfc_4 e).1, f check_42f4603e0bfc_4.subject) :=
  ⟨recorded_iff check_42f4603e0bfc_4 e, outcome_independent check_42f4603e0bfc_4 e f⟩
example : tests check_42f4603e0bfc_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第三十二条（节选）　支持运用大数据提升投资贸易自由化便利化水平，建设具有国际先进水平的国际投资、贸易“单一窗口”，推动数据协同、简化和标准化，为企业提供全程数据服务。
地方行动与政策成效分开记录
-/
def check_9693e8ff41f2_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "运用大数据提升投资贸易自由化便利化水平，建设具有国际先进水平的国际投资、贸易“单一窗口”，推动数据协同、简化和标准化，为企业提供全程数据服务"⟩
theorem rule_9693e8ff41f2_32 (e : Evidence) (f : String → Fact) :
    ((review check_9693e8ff41f2_32 e).1 = .recorded ↔
      check_9693e8ff41f2_32.verbs ≠ [] ∧ e.scope check_9693e8ff41f2_32.context = .yes ∧
      e.sameSubject check_9693e8ff41f2_32.subject = .yes ∧
      ∀ v ∈ check_9693e8ff41f2_32.verbs, e.measure v check_9693e8ff41f2_32.subject = .yes) ∧
    review check_9693e8ff41f2_32 {e with outcome := f} = ((review check_9693e8ff41f2_32 e).1, f check_9693e8ff41f2_32.subject) :=
  ⟨recorded_iff check_9693e8ff41f2_32 e, outcome_independent check_9693e8ff41f2_32 e f⟩
example : tests check_9693e8ff41f2_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第三十三条（节选）　推动大数据与旅游业、现代服务业、高新技术产业和种业、医疗、教育、体育、电信、互联网、文化、维修、金融、航运等重点领域深度融合，开发新产品新服务，推动产业融合发展。
地方行动与政策成效分开记录
-/
def check_9693e8ff41f2_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "大数据与旅游业、现代服务业、高新技术产业和种业、医疗、教育、体育、电信、互联网、文化、维修、金融、航运等重点领域深度融合，开发新产品新服务，推动产业融合发展"⟩
theorem rule_9693e8ff41f2_33 (e : Evidence) (f : String → Fact) :
    ((review check_9693e8ff41f2_33 e).1 = .recorded ↔
      check_9693e8ff41f2_33.verbs ≠ [] ∧ e.scope check_9693e8ff41f2_33.context = .yes ∧
      e.sameSubject check_9693e8ff41f2_33.subject = .yes ∧
      ∀ v ∈ check_9693e8ff41f2_33.verbs, e.measure v check_9693e8ff41f2_33.subject = .yes) ∧
    review check_9693e8ff41f2_33 {e with outcome := f} = ((review check_9693e8ff41f2_33 e).1, f check_9693e8ff41f2_33.subject) :=
  ⟨recorded_iff check_9693e8ff41f2_33 e, outcome_independent check_9693e8ff41f2_33 e f⟩
example : tests check_9693e8ff41f2_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第三十八条（节选）　推动大数据与云计算、移动互联网、物联网、卫星导航、人工智能、区块链等信息技术的融合，培育大数据服务新技术、新业态，促进数字经济创新发展。
地方行动与政策成效分开记录
-/
def check_9693e8ff41f2_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "大数据与云计算、移动互联网、物联网、卫星导航、人工智能、区块链等信息技术的融合，培育大数据服务新技术、新业态，促进数字经济创新发展"⟩
theorem rule_9693e8ff41f2_38 (e : Evidence) (f : String → Fact) :
    ((review check_9693e8ff41f2_38 e).1 = .recorded ↔
      check_9693e8ff41f2_38.verbs ≠ [] ∧ e.scope check_9693e8ff41f2_38.context = .yes ∧
      e.sameSubject check_9693e8ff41f2_38.subject = .yes ∧
      ∀ v ∈ check_9693e8ff41f2_38.verbs, e.measure v check_9693e8ff41f2_38.subject = .yes) ∧
    review check_9693e8ff41f2_38 {e with outcome := f} = ((review check_9693e8ff41f2_38 e).1, f check_9693e8ff41f2_38.subject) :=
  ⟨recorded_iff check_9693e8ff41f2_38 e, outcome_independent check_9693e8ff41f2_38 e f⟩
example : tests check_9693e8ff41f2_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第三条（节选）　积极推进渔区建设，改善渔村环境，建设以现代渔港为依托、特色鲜明的渔业风情小镇，推进休闲渔业发展。
地方行动与政策成效分开记录
-/
def check_0e1f08581592_3 : Rule :=
  ⟨"积极", ["推进"], "渔区建设，改善渔村环境，建设以现代渔港为依托、特色鲜明的渔业风情小镇，推进休闲渔业发展"⟩
theorem rule_0e1f08581592_3 (e : Evidence) (f : String → Fact) :
    ((review check_0e1f08581592_3 e).1 = .recorded ↔
      check_0e1f08581592_3.verbs ≠ [] ∧ e.scope check_0e1f08581592_3.context = .yes ∧
      e.sameSubject check_0e1f08581592_3.subject = .yes ∧
      ∀ v ∈ check_0e1f08581592_3.verbs, e.measure v check_0e1f08581592_3.subject = .yes) ∧
    review check_0e1f08581592_3 {e with outcome := f} = ((review check_0e1f08581592_3 e).1, f check_0e1f08581592_3.subject) :=
  ⟨recorded_iff check_0e1f08581592_3 e, outcome_independent check_0e1f08581592_3 e f⟩
example : tests check_0e1f08581592_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第十一条（节选）　县级以上人民政府设立征兵办公室，具体指导和组织本行政区域内的征兵工作。
地方行动与政策成效分开记录
-/
def check_01ae8465a5f7_11 : Rule :=
  ⟨"县级以上人民政府", ["设立"], "征兵办公室，具体指导和组织本行政区域内的征兵工作"⟩
theorem rule_01ae8465a5f7_11 (e : Evidence) (f : String → Fact) :
    ((review check_01ae8465a5f7_11 e).1 = .recorded ↔
      check_01ae8465a5f7_11.verbs ≠ [] ∧ e.scope check_01ae8465a5f7_11.context = .yes ∧
      e.sameSubject check_01ae8465a5f7_11.subject = .yes ∧
      ∀ v ∈ check_01ae8465a5f7_11.verbs, e.measure v check_01ae8465a5f7_11.subject = .yes) ∧
    review check_01ae8465a5f7_11 {e with outcome := f} = ((review check_01ae8465a5f7_11 e).1, f check_01ae8465a5f7_11.subject) :=
  ⟨recorded_iff check_01ae8465a5f7_11 e, outcome_independent check_01ae8465a5f7_11 e f⟩
example : tests check_01ae8465a5f7_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第十四条（节选）　本省实行适龄公民兵役登记证制度。
地方行动与政策成效分开记录
-/
def check_01ae8465a5f7_14 : Rule :=
  ⟨"本省", ["实行"], "适龄公民兵役登记证制度"⟩
theorem rule_01ae8465a5f7_14 (e : Evidence) (f : String → Fact) :
    ((review check_01ae8465a5f7_14 e).1 = .recorded ↔
      check_01ae8465a5f7_14.verbs ≠ [] ∧ e.scope check_01ae8465a5f7_14.context = .yes ∧
      e.sameSubject check_01ae8465a5f7_14.subject = .yes ∧
      ∀ v ∈ check_01ae8465a5f7_14.verbs, e.measure v check_01ae8465a5f7_14.subject = .yes) ∧
    review check_01ae8465a5f7_14 {e with outcome := f} = ((review check_01ae8465a5f7_14 e).1, f check_01ae8465a5f7_14.subject) :=
  ⟨recorded_iff check_01ae8465a5f7_14 e, outcome_independent check_01ae8465a5f7_14 e f⟩
example : tests check_01ae8465a5f7_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第二十六条（节选）　弘扬尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结的家庭美德，倡导现代家庭文明观念，开展文明家庭创建活动，推动形成爱国爱家、相亲相爱、礼让互助、向上向善、共建共享的社会主义家庭文明新风尚。
地方行动与政策成效分开记录
-/
def check_d75aef215379_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结的家庭美德，倡导现代家庭文明观念，开展文明家庭创建活动，推动形成爱国爱家、相亲相爱、礼让互助、向上向善、共建共享的社会主义家庭文明新风尚"⟩
theorem rule_d75aef215379_26 (e : Evidence) (f : String → Fact) :
    ((review check_d75aef215379_26 e).1 = .recorded ↔
      check_d75aef215379_26.verbs ≠ [] ∧ e.scope check_d75aef215379_26.context = .yes ∧
      e.sameSubject check_d75aef215379_26.subject = .yes ∧
      ∀ v ∈ check_d75aef215379_26.verbs, e.measure v check_d75aef215379_26.subject = .yes) ∧
    review check_d75aef215379_26 {e with outcome := f} = ((review check_d75aef215379_26 e).1, f check_d75aef215379_26.subject) :=
  ⟨recorded_iff check_d75aef215379_26 e, outcome_independent check_d75aef215379_26 e f⟩
example : tests check_d75aef215379_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第二十条（节选）　加强基层社区网格化管理，做好防控工作。
地方行动与政策成效分开记录
-/
def check_1e8dbf9f5a46_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "基层社区网格化管理，做好防控工作"⟩
theorem rule_1e8dbf9f5a46_20 (e : Evidence) (f : String → Fact) :
    ((review check_1e8dbf9f5a46_20 e).1 = .recorded ↔
      check_1e8dbf9f5a46_20.verbs ≠ [] ∧ e.scope check_1e8dbf9f5a46_20.context = .yes ∧
      e.sameSubject check_1e8dbf9f5a46_20.subject = .yes ∧
      ∀ v ∈ check_1e8dbf9f5a46_20.verbs, e.measure v check_1e8dbf9f5a46_20.subject = .yes) ∧
    review check_1e8dbf9f5a46_20 {e with outcome := f} = ((review check_1e8dbf9f5a46_20 e).1, f check_1e8dbf9f5a46_20.subject) :=
  ⟨recorded_iff check_1e8dbf9f5a46_20 e, outcome_independent check_1e8dbf9f5a46_20 e f⟩
example : tests check_1e8dbf9f5a46_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第三十四条（节选）　鼓励绿色建筑执行更高的建筑节能和碳排放标准，降低建筑能耗，推进超低能耗建筑、近零能耗建筑、低碳建筑等规模化发展，鼓励开展零碳建筑示范应用，推动建设零碳示范区，促进产业生态化。
地方行动与政策成效分开记录
-/
def check_6f95e019e52d_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "绿色建筑执行更高的建筑节能和碳排放标准，降低建筑能耗，推进超低能耗建筑、近零能耗建筑、低碳建筑等规模化发展，鼓励开展零碳建筑示范应用，推动建设零碳示范区，促进产业生态化"⟩
theorem rule_6f95e019e52d_34 (e : Evidence) (f : String → Fact) :
    ((review check_6f95e019e52d_34 e).1 = .recorded ↔
      check_6f95e019e52d_34.verbs ≠ [] ∧ e.scope check_6f95e019e52d_34.context = .yes ∧
      e.sameSubject check_6f95e019e52d_34.subject = .yes ∧
      ∀ v ∈ check_6f95e019e52d_34.verbs, e.measure v check_6f95e019e52d_34.subject = .yes) ∧
    review check_6f95e019e52d_34 {e with outcome := f} = ((review check_6f95e019e52d_34 e).1, f check_6f95e019e52d_34.subject) :=
  ⟨recorded_iff check_6f95e019e52d_34 e, outcome_independent check_6f95e019e52d_34 e f⟩
example : tests check_6f95e019e52d_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南省防震减灾规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189950f105c1ce5
原文节选
第十七条（节选）　鼓励科研机构、院校等加大对海洋地震监测的研究，以新科技、新方式推进海洋地震监测设施建设。
地方行动与政策成效分开记录
-/
def check_eb04e487786f_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "科研机构、院校等加大对海洋地震监测的研究，以新科技、新方式推进海洋地震监测设施建设"⟩
theorem rule_eb04e487786f_17 (e : Evidence) (f : String → Fact) :
    ((review check_eb04e487786f_17 e).1 = .recorded ↔
      check_eb04e487786f_17.verbs ≠ [] ∧ e.scope check_eb04e487786f_17.context = .yes ∧
      e.sameSubject check_eb04e487786f_17.subject = .yes ∧
      ∀ v ∈ check_eb04e487786f_17.verbs, e.measure v check_eb04e487786f_17.subject = .yes) ∧
    review check_eb04e487786f_17 {e with outcome := f} = ((review check_eb04e487786f_17 e).1, f check_eb04e487786f_17.subject) :=
  ⟨recorded_iff check_eb04e487786f_17 e, outcome_independent check_eb04e487786f_17 e f⟩
example : tests check_eb04e487786f_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第四十五条（节选）　建立国际船舶商事纠纷化解机制，与境内外仲裁机构、调解机构等争议解决机构开展合作，提高化解商事纠纷服务水平。
地方行动与政策成效分开记录
-/
def check_b4a055744cc3_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "国际船舶商事纠纷化解机制，与境内外仲裁机构、调解机构等争议解决机构开展合作，提高化解商事纠纷服务水平"⟩
theorem rule_b4a055744cc3_45 (e : Evidence) (f : String → Fact) :
    ((review check_b4a055744cc3_45 e).1 = .recorded ↔
      check_b4a055744cc3_45.verbs ≠ [] ∧ e.scope check_b4a055744cc3_45.context = .yes ∧
      e.sameSubject check_b4a055744cc3_45.subject = .yes ∧
      ∀ v ∈ check_b4a055744cc3_45.verbs, e.measure v check_b4a055744cc3_45.subject = .yes) ∧
    review check_b4a055744cc3_45 {e with outcome := f} = ((review check_b4a055744cc3_45 e).1, f check_b4a055744cc3_45.subject) :=
  ⟨recorded_iff check_b4a055744cc3_45 e, outcome_independent check_b4a055744cc3_45 e f⟩
example : tests check_b4a055744cc3_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
