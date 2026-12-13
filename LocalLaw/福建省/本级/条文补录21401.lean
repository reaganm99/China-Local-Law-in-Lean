import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福建省促进两岸标准共通条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43c82f556d05
原文节选
第三条（节选）　台湾同胞、台湾同胞投资企业和台湾地区企业、科研机构、高等院校、有关团体在共通标准制定、修订、实施方面，与本省居民、企业、科研机构、高等院校、社会团体享有同等待遇。
特定人享有权益或待遇的条件
-/
def check_2447ad7fab9c_3 : Rule :=
  ⟨"台湾同胞、台湾同胞投资企业和台湾地区企业、科研机构、高等院校、有关团体在共通标准制定、修订、实施方面，与本省居民、企业、科研机构、高等院校、社会团体", "本分句依上下文确定的适用主体", "", "同等待遇", .right⟩
theorem rule_2447ad7fab9c_3 (e : Evidence) :
    review check_2447ad7fab9c_3 e = outcome check_2447ad7fab9c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2447ad7fab9c_3.context = .yes ∧ e.party check_2447ad7fab9c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2447ad7fab9c_3.action = .yes ∧ qualification check_2447ad7fab9c_3 e = .yes :=
  review_iff check_2447ad7fab9c_3 e
example : tests check_2447ad7fab9c_3 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第二十七条（节选）　各类开发区、园区建立的中小企业技术创新基地、产业化基地和科技孵化基地，享受相关扶持政策。
特定人享有权益或待遇的条件
-/
def check_26a4d8af53d9_27 : Rule :=
  ⟨"各类开发区、园区建立的中小企业技术创新基地、产业化基地和科技孵化基地，", "本分句依上下文确定的适用主体", "", "相关扶持政策", .right⟩
theorem rule_26a4d8af53d9_27 (e : Evidence) :
    review check_26a4d8af53d9_27 e = outcome check_26a4d8af53d9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_26a4d8af53d9_27.context = .yes ∧ e.party check_26a4d8af53d9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26a4d8af53d9_27.action = .yes ∧ qualification check_26a4d8af53d9_27 e = .yes :=
  review_iff check_26a4d8af53d9_27 e
example : tests check_26a4d8af53d9_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第四条（节选）　从事闽台农业合作的台湾同胞，与本省居民享有同等的投资待遇，享受同等的优惠政策和优质服务。
特定人享有权益或待遇的条件
-/
def check_ef0f175013c2_4 : Rule :=
  ⟨"从事闽台农业合作的台湾同胞", "与本省居民", "", "同等的投资待遇", .right⟩
theorem rule_ef0f175013c2_4 (e : Evidence) :
    review check_ef0f175013c2_4 e = outcome check_ef0f175013c2_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef0f175013c2_4.context = .yes ∧ e.party check_ef0f175013c2_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef0f175013c2_4.action = .yes ∧ qualification check_ef0f175013c2_4 e = .yes :=
  review_iff check_ef0f175013c2_4 e
example : tests check_ef0f175013c2_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第四条（节选）　台湾同胞从事闽台职业教育合作的，与本省居民享有同等待遇，并享有国家和本省规定的其他优惠待遇。
特定人享有权益或待遇的条件
-/
def check_52a10519b3e4_4 : Rule :=
  ⟨"台湾同胞从事闽台职业教育合作的", "与本省居民", "", "同等待遇", .right⟩
theorem rule_52a10519b3e4_4 (e : Evidence) :
    review check_52a10519b3e4_4 e = outcome check_52a10519b3e4_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_52a10519b3e4_4.context = .yes ∧ e.party check_52a10519b3e4_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52a10519b3e4_4.action = .yes ∧ qualification check_52a10519b3e4_4 e = .yes :=
  review_iff check_52a10519b3e4_4 e
example : tests check_52a10519b3e4_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第四条（节选）　台湾同胞来闽投资的，与本省居民享有同等待遇，并享有国家和本省规定的其他优惠待遇。
特定人享有权益或待遇的条件
-/
def check_c72ec35c080a_4 : Rule :=
  ⟨"台湾同胞来闽投资的", "与本省居民", "", "同等待遇", .right⟩
theorem rule_c72ec35c080a_4 (e : Evidence) :
    review check_c72ec35c080a_4 e = outcome check_c72ec35c080a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ec35c080a_4.context = .yes ∧ e.party check_c72ec35c080a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ec35c080a_4.action = .yes ∧ qualification check_c72ec35c080a_4 e = .yes :=
  review_iff check_c72ec35c080a_4 e
example : tests check_c72ec35c080a_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第十五条（节选）　归侨、侨眷对其合法拥有的私有房屋，享有占有、使用、收益、处分的权利。
特定人享有权益或待遇的条件
-/
def check_1d876f5b6e0a_15 : Rule :=
  ⟨"归侨、侨眷对其合法拥有的私有房屋，", "本分句依上下文确定的适用主体", "", "占有、使用、收益、处分的权利", .right⟩
theorem rule_1d876f5b6e0a_15 (e : Evidence) :
    review check_1d876f5b6e0a_15 e = outcome check_1d876f5b6e0a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d876f5b6e0a_15.context = .yes ∧ e.party check_1d876f5b6e0a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d876f5b6e0a_15.action = .yes ∧ qualification check_1d876f5b6e0a_15 e = .yes :=
  review_iff check_1d876f5b6e0a_15 e
example : tests check_1d876f5b6e0a_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第十六条（节选）　在民族乡、民族村新办的企业享受国家和省定的税收优惠。
特定人享有权益或待遇的条件
-/
def check_1c6b2fd5b196_16 : Rule :=
  ⟨"本条适用范围与共同条件", "在民族乡、民族村新办的企业", "", "国家和省定的税收优惠", .right⟩
theorem rule_1c6b2fd5b196_16 (e : Evidence) :
    review check_1c6b2fd5b196_16 e = outcome check_1c6b2fd5b196_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c6b2fd5b196_16.context = .yes ∧ e.party check_1c6b2fd5b196_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c6b2fd5b196_16.action = .yes ∧ qualification check_1c6b2fd5b196_16 e = .yes :=
  review_iff check_1c6b2fd5b196_16 e
example : tests check_1c6b2fd5b196_16 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第二十五条（节选）　义务兵服役期间享受优待金待遇。
特定人享有权益或待遇的条件
-/
def check_39a786f2b6fd_25 : Rule :=
  ⟨"义务兵服役期间", "本分句依上下文确定的适用主体", "", "优待金待遇", .right⟩
theorem rule_39a786f2b6fd_25 (e : Evidence) :
    review check_39a786f2b6fd_25 e = outcome check_39a786f2b6fd_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_39a786f2b6fd_25.context = .yes ∧ e.party check_39a786f2b6fd_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39a786f2b6fd_25.action = .yes ∧ qualification check_39a786f2b6fd_25 e = .yes :=
  review_iff check_39a786f2b6fd_25 e
example : tests check_39a786f2b6fd_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第十七条（节选）　献血者享有优先用血权利。
特定人享有权益或待遇的条件
-/
def check_87af5dab2e76_17 : Rule :=
  ⟨"献血者", "本分句依上下文确定的适用主体", "", "优先用血权利", .right⟩
theorem rule_87af5dab2e76_17 (e : Evidence) :
    review check_87af5dab2e76_17 e = outcome check_87af5dab2e76_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_87af5dab2e76_17.context = .yes ∧ e.party check_87af5dab2e76_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87af5dab2e76_17.action = .yes ∧ qualification check_87af5dab2e76_17 e = .yes :=
  review_iff check_87af5dab2e76_17 e
example : tests check_87af5dab2e76_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第四十五条（节选）　科研机构、大专院校和节能服务机构以及其他企事业单位为用能单位提供新技术、新工艺、新材料、新设备（产品）等技术咨询和服务的收入享受国家和本省的有关优惠政策。
特定人享有权益或待遇的条件
-/
def check_d3d7983851b4_45 : Rule :=
  ⟨"科研机构、大专院校和节能服务机构以及其他企事业单位为用能单位提供新技术、新工艺、新材料、新设备（产品）等技术咨询和服务的收入", "本分句依上下文确定的适用主体", "", "国家和本省的有关优惠政策", .right⟩
theorem rule_d3d7983851b4_45 (e : Evidence) :
    review check_d3d7983851b4_45 e = outcome check_d3d7983851b4_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d7983851b4_45.context = .yes ∧ e.party check_d3d7983851b4_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d7983851b4_45.action = .yes ∧ qualification check_d3d7983851b4_45 e = .yes :=
  review_iff check_d3d7983851b4_45 e
example : tests check_d3d7983851b4_45 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第二十四条（节选）　财政监督检查人员在实施监督检查中，对知悉的国家秘密和商业秘密负有保密责任。
特定人义务与承担记录
-/
def check_69957600e75c_24 : Rule :=
  ⟨"财政监督检查人员在实施监督检查中，对知悉的国家秘密和商业秘密", "本分句依上下文确定的适用主体", "", "保密责任", .duty⟩
theorem rule_69957600e75c_24 (e : Evidence) :
    review check_69957600e75c_24 e = outcome check_69957600e75c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_69957600e75c_24.context = .yes ∧ e.party check_69957600e75c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69957600e75c_24.action = .yes ∧ qualification check_69957600e75c_24 e = .yes :=
  review_iff check_69957600e75c_24 e
example : tests check_69957600e75c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
