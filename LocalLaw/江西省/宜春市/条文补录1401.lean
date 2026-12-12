import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文节选
第三条（节选）　四方井水库饮用水水源保护应当坚持科学规划、保护优先、生态补偿、绿色发展的原则。
并列原则核对
-/
def check_8c1344660cc4_3 : Rule := ⟨.principles, "四方井水库饮用水水源保护", "坚持", "科学规划", ["保护优先", "生态补偿", "绿色发展"]⟩
theorem rule_8c1344660cc4_3 (e : Evidence) :
    review check_8c1344660cc4_3 e = .unmet ↔ gap check_8c1344660cc4_3 e :=
  gap_iff check_8c1344660cc4_3 e
example : tests check_8c1344660cc4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第四条（节选）　农贸市场的建设和管理应当遵循统一规划、标准建设、规范管理、市场运作的原则，
并列原则核对
-/
def check_b3ff1089132b_4 : Rule := ⟨.principles, "农贸市场的建设和管理", "遵循", "统一规划", ["标准建设", "规范管理", "市场运作"]⟩
theorem rule_b3ff1089132b_4 (e : Evidence) :
    review check_b3ff1089132b_4 e = .unmet ↔ gap check_b3ff1089132b_4 e :=
  gap_iff check_b3ff1089132b_4 e
example : tests check_b3ff1089132b_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第十四条（节选）　农贸市场经营活动应当遵循自愿公平、诚实信用、合法经营的原则，
并列原则核对
-/
def check_b3ff1089132b_14 : Rule := ⟨.principles, "农贸市场经营活动", "遵循", "自愿公平", ["诚实信用", "合法经营"]⟩
theorem rule_b3ff1089132b_14 (e : Evidence) :
    review check_b3ff1089132b_14 e = .unmet ↔ gap check_b3ff1089132b_14 e :=
  gap_iff check_b3ff1089132b_14 e
example : tests check_b3ff1089132b_14 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第十二条（节选）　建筑物、构筑物和设施应当符合城市容貌标准，
标准规范核对
-/
def check_55eb2ab81a46_12 : Rule := ⟨.technical, "建筑物、构筑物和设施", "符合", "城市容貌标准", []⟩
theorem rule_55eb2ab81a46_12 (e : Evidence) :
    review check_55eb2ab81a46_12 e = .unmet ↔ gap check_55eb2ab81a46_12 e :=
  gap_iff check_55eb2ab81a46_12 e
example : tests check_55eb2ab81a46_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第三十条（节选）　饲养宠物，应当遵守城市管理的相关规定，
规定要求核对
-/
def check_55eb2ab81a46_30 : Rule := ⟨.provisions, "饲养宠物，", "遵守", "城市管理的相关规定", []⟩
theorem rule_55eb2ab81a46_30 (e : Evidence) :
    review check_55eb2ab81a46_30 e = .unmet ↔ gap check_55eb2ab81a46_30 e :=
  gap_iff check_55eb2ab81a46_30 e
example : tests check_55eb2ab81a46_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第四条（节选）　温汤地热水资源的保护，应当坚持统一规划、保护优先、总量控制、综合利用的原则。
并列原则核对
-/
def check_5d64c4002b64_4 : Rule := ⟨.principles, "温汤地热水资源的保护，", "坚持", "统一规划", ["保护优先", "总量控制", "综合利用"]⟩
theorem rule_5d64c4002b64_4 (e : Evidence) :
    review check_5d64c4002b64_4 e = .unmet ↔ gap check_5d64c4002b64_4 e :=
  gap_iff check_5d64c4002b64_4 e
example : tests check_5d64c4002b64_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第十九条（节选）　健康影响评估应当坚持科学、客观、公正、准确的原则，
并列原则核对
-/
def check_1657d9fc1d42_19 : Rule := ⟨.principles, "健康影响评估", "坚持", "科学", ["客观", "公正", "准确"]⟩
theorem rule_1657d9fc1d42_19 (e : Evidence) :
    review check_1657d9fc1d42_19 e = .unmet ↔ gap check_1657d9fc1d42_19 e :=
  gap_iff check_1657d9fc1d42_19 e
example : tests check_1657d9fc1d42_19 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第三十二条（节选）　生活垃圾分类处置设施的建设应当符合国家、省和本市有关标准、技术规范；
标准规范核对
-/
def check_7f6cc3eec192_32 : Rule := ⟨.technical, "生活垃圾分类处置设施的建设", "符合", "国家、省和本市有关标准、技术规范", []⟩
theorem rule_7f6cc3eec192_32 (e : Evidence) :
    review check_7f6cc3eec192_32 e = .unmet ↔ gap check_7f6cc3eec192_32 e :=
  gap_iff check_7f6cc3eec192_32 e
example : tests check_7f6cc3eec192_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第三条（节选）　宜春明月山景区的规划、管理、保护和利用等活动，应当遵循科学规划、统一管理、严格保护、永续利用和区域协同的原则。
并列原则核对
-/
def check_18a097ee3813_3 : Rule := ⟨.principles, "宜春明月山景区的规划、管理、保护和利用等活动，", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用和区域协同"]⟩
theorem rule_18a097ee3813_3 (e : Evidence) :
    review check_18a097ee3813_3 e = .unmet ↔ gap check_18a097ee3813_3 e :=
  gap_iff check_18a097ee3813_3 e
example : tests check_18a097ee3813_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
