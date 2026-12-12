import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第四条（节选）　中小学校、幼儿园的规划和建设，应当坚持政府主导、部门负责、科学规划、统筹建设的原则。
并列原则核对
-/
def check_bc5d833a08e2_4 : Rule := ⟨.principles, "中小学校、幼儿园的规划和建设，", "坚持", "政府主导", ["部门负责", "科学规划", "统筹建设"]⟩
theorem rule_bc5d833a08e2_4 (e : Evidence) :
    review check_bc5d833a08e2_4 e = .unmet ↔ gap check_bc5d833a08e2_4 e :=
  gap_iff check_bc5d833a08e2_4 e
example : tests check_bc5d833a08e2_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第二十八条（节选）　中小学校、幼儿园建设应当符合国家规定的设计、建设标准和规范，
规定要求核对
-/
def check_bc5d833a08e2_28 : Rule := ⟨.provisions, "中小学校、幼儿园建设", "符合", "国家规定的设计、建设标准和规范", []⟩
theorem rule_bc5d833a08e2_28 (e : Evidence) :
    review check_bc5d833a08e2_28 e = .unmet ↔ gap check_bc5d833a08e2_28 e :=
  gap_iff check_bc5d833a08e2_28 e
example : tests check_bc5d833a08e2_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第十八条（节选）　共享交通工具经营者应当遵守市、县（市、区）人民政府及其有关部门的管理要求，
规定要求核对
-/
def check_c7acdcf67786_18 : Rule := ⟨.provisions, "共享交通工具经营者", "遵守", "市、县（市、区）人民政府及其有关部门的管理要求", []⟩
theorem rule_c7acdcf67786_18 (e : Evidence) :
    review check_c7acdcf67786_18 e = .unmet ↔ gap check_c7acdcf67786_18 e :=
  gap_iff check_c7acdcf67786_18 e
example : tests check_c7acdcf67786_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第十九条（节选）　行道树的种植，应当符合行人和车辆通行安全要求。
规定要求核对
-/
def check_bb090d543ca6_19 : Rule := ⟨.provisions, "行道树的种植，", "符合", "行人和车辆通行安全要求", []⟩
theorem rule_bb090d543ca6_19 (e : Evidence) :
    review check_bb090d543ca6_19 e = .unmet ↔ gap check_bb090d543ca6_19 e :=
  gap_iff check_bb090d543ca6_19 e
example : tests check_bb090d543ca6_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第十五条（节选）　确需保留的燃煤锅炉，应当符合国家和省规定的污染物排放标准。
标准规范核对
-/
def check_91996095d3f3_15 : Rule := ⟨.technical, "确需保留的燃煤锅炉，", "符合", "国家和省规定的污染物排放标准", []⟩
theorem rule_91996095d3f3_15 (e : Evidence) :
    review check_91996095d3f3_15 e = .unmet ↔ gap check_91996095d3f3_15 e :=
  gap_iff check_91996095d3f3_15 e
example : tests check_91996095d3f3_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第二十三条（节选）　在用重型柴油车、非道路移动机械向大气排放污染物，应当符合国家和省规定的排放标准。
标准规范核对
-/
def check_91996095d3f3_23 : Rule := ⟨.technical, "在用重型柴油车、非道路移动机械向大气排放污染物，", "符合", "国家和省规定的排放标准", []⟩
theorem rule_91996095d3f3_23 (e : Evidence) :
    review check_91996095d3f3_23 e = .unmet ↔ gap check_91996095d3f3_23 e :=
  gap_iff check_91996095d3f3_23 e
example : tests check_91996095d3f3_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第二十条（节选）　在编制控制性详细规划时，对具体的土地利用和建设提出的控制指标，应当符合消防规划的要求。
规划方案核对
-/
def check_589576e42ca4_20 : Rule := ⟨.planning, "在编制控制性详细规划时，对具体的土地利用和建设提出的控制指标，", "符合", "消防规划的要求", []⟩
theorem rule_589576e42ca4_20 (e : Evidence) :
    review check_589576e42ca4_20 e = .unmet ↔ gap check_589576e42ca4_20 e :=
  gap_iff check_589576e42ca4_20 e
example : tests check_589576e42ca4_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第二十七条（节选）　电动自行车、电动三轮车集中停放场所和充电设施应当符合有关安全技术规范要求。
规定要求核对
-/
def check_589576e42ca4_27 : Rule := ⟨.provisions, "电动自行车、电动三轮车集中停放场所和充电设施", "符合", "有关安全技术规范要求", []⟩
theorem rule_589576e42ca4_27 (e : Evidence) :
    review check_589576e42ca4_27 e = .unmet ↔ gap check_589576e42ca4_27 e :=
  gap_iff check_589576e42ca4_27 e
example : tests check_589576e42ca4_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第十一条（节选）　设置户外广告应当符合户外广告设置专项规划、技术规范、设置导则和城市容貌标准，
标准规范核对
-/
def check_fc66f68e80e6_11 : Rule := ⟨.technical, "设置户外广告", "符合", "户外广告设置专项规划、技术规范、设置导则和城市容貌标准", []⟩
theorem rule_fc66f68e80e6_11 (e : Evidence) :
    review check_fc66f68e80e6_11 e = .unmet ↔ gap check_fc66f68e80e6_11 e :=
  gap_iff check_fc66f68e80e6_11 e
example : tests check_fc66f68e80e6_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第三条（节选）　政务服务应当遵循依法规范、公开公正、便民高效、信息共享、廉洁诚信的原则。
并列原则核对
-/
def check_2ddb49be5c22_3 : Rule := ⟨.principles, "政务服务", "遵循", "依法规范", ["公开公正", "便民高效", "信息共享", "廉洁诚信"]⟩
theorem rule_2ddb49be5c22_3 (e : Evidence) :
    review check_2ddb49be5c22_3 e = .unmet ↔ gap check_2ddb49be5c22_3 e :=
  gap_iff check_2ddb49be5c22_3 e
example : tests check_2ddb49be5c22_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第三条（节选）　河道保护与管理应当坚持科学规划、保护优先、系统治理、合理利用的原则，
并列原则核对
-/
def check_1804721f0bae_3 : Rule := ⟨.principles, "河道保护与管理", "坚持", "科学规划", ["保护优先", "系统治理", "合理利用"]⟩
theorem rule_1804721f0bae_3 (e : Evidence) :
    review check_1804721f0bae_3 e = .unmet ↔ gap check_1804721f0bae_3 e :=
  gap_iff check_1804721f0bae_3 e
example : tests check_1804721f0bae_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第二十六条（节选）　河道治理应当符合国家规定的防洪标准、河道保护与管理规划和相关技术规范要求，
规定要求核对
-/
def check_1804721f0bae_26 : Rule := ⟨.provisions, "河道治理", "符合", "国家规定的防洪标准、河道保护与管理规划和相关技术规范要求", []⟩
theorem rule_1804721f0bae_26 (e : Evidence) :
    review check_1804721f0bae_26 e = .unmet ↔ gap check_1804721f0bae_26 e :=
  gap_iff check_1804721f0bae_26 e
example : tests check_1804721f0bae_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第三条（节选）　集中供热应当遵循政府主导、科学规划、统筹建设、安全稳定、节能环保、规范服务的原则。
并列原则核对
-/
def check_31d9dd2d0ee7_3 : Rule := ⟨.principles, "集中供热", "遵循", "政府主导", ["科学规划", "统筹建设", "安全稳定", "节能环保", "规范服务"]⟩
theorem rule_31d9dd2d0ee7_3 (e : Evidence) :
    review check_31d9dd2d0ee7_3 e = .unmet ↔ gap check_31d9dd2d0ee7_3 e :=
  gap_iff check_31d9dd2d0ee7_3 e
example : tests check_31d9dd2d0ee7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第九条（节选）　供热设施建设、维修和改造所采用的设备、材料、计量装置等，应当符合国家规定的产品质量标准。
标准规范核对
-/
def check_31d9dd2d0ee7_9 : Rule := ⟨.technical, "供热设施建设、维修和改造所采用的设备、材料、计量装置等，", "符合", "国家规定的产品质量标准", []⟩
theorem rule_31d9dd2d0ee7_9 (e : Evidence) :
    review check_31d9dd2d0ee7_9 e = .unmet ↔ gap check_31d9dd2d0ee7_9 e :=
  gap_iff check_31d9dd2d0ee7_9 e
example : tests check_31d9dd2d0ee7_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
