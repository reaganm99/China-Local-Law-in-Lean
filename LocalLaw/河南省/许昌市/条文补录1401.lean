import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第三条（节选）　水系保护应当坚持统一规划、分级负责、保护优先、综合治理的原则。
并列原则核对
-/
def check_27ec65d568d8_3 : Rule := ⟨.principles, "水系保护", "坚持", "统一规划", ["分级负责", "保护优先", "综合治理"]⟩
theorem rule_27ec65d568d8_3 (e : Evidence) :
    review check_27ec65d568d8_3 e = .unmet ↔ gap check_27ec65d568d8_3 e :=
  gap_iff check_27ec65d568d8_3 e
example : tests check_27ec65d568d8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第三十四条（节选）　在游泳水域和时段，游泳人员和组织者应当遵守安全管理规定，
规定要求核对
-/
def check_27ec65d568d8_34 : Rule := ⟨.provisions, "在游泳水域和时段，游泳人员和组织者", "遵守", "安全管理规定", []⟩
theorem rule_27ec65d568d8_34 (e : Evidence) :
    review check_27ec65d568d8_34 e = .unmet ↔ gap check_27ec65d568d8_34 e :=
  gap_iff check_27ec65d568d8_34 e
example : tests check_27ec65d568d8_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第四条（节选）　建筑垃圾管理应当坚持减量化、资源化、无害化和谁产生、谁承担处理责任的原则，
并列原则核对
-/
def check_8a509f1694d2_4 : Rule := ⟨.principles, "建筑垃圾管理", "坚持", "减量化", ["资源化", "无害化和谁产生", "谁承担处理责任"]⟩
theorem rule_8a509f1694d2_4 (e : Evidence) :
    review check_8a509f1694d2_4 e = .unmet ↔ gap check_8a509f1694d2_4 e :=
  gap_iff check_8a509f1694d2_4 e
example : tests check_8a509f1694d2_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第十八条（节选）　建筑垃圾综合利用产品，应当符合国家标准、行业标准、地方标准。
标准规范核对
-/
def check_8a509f1694d2_18 : Rule := ⟨.technical, "建筑垃圾综合利用产品，", "符合", "国家标准、行业标准、地方标准", []⟩
theorem rule_8a509f1694d2_18 (e : Evidence) :
    review check_8a509f1694d2_18 e = .unmet ↔ gap check_8a509f1694d2_18 e :=
  gap_iff check_8a509f1694d2_18 e
example : tests check_8a509f1694d2_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第九条（节选）　绿地设计和建设，应当符合相关技术规范。
标准规范核对
-/
def check_a4212af67cb9_9 : Rule := ⟨.technical, "绿地设计和建设，", "符合", "相关技术规范", []⟩
theorem rule_a4212af67cb9_9 (e : Evidence) :
    review check_a4212af67cb9_9 e = .unmet ↔ gap check_a4212af67cb9_9 e :=
  gap_iff check_a4212af67cb9_9 e
example : tests check_a4212af67cb9_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第二十九条（节选）　新建和改造公共厕所应当符合国家规定标准。
标准规范核对
-/
def check_f5baf8e9b95c_29 : Rule := ⟨.technical, "新建和改造公共厕所", "符合", "国家规定标准", []⟩
theorem rule_f5baf8e9b95c_29 (e : Evidence) :
    review check_f5baf8e9b95c_29 e = .unmet ↔ gap check_f5baf8e9b95c_29 e :=
  gap_iff check_f5baf8e9b95c_29 e
example : tests check_f5baf8e9b95c_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第十五条（节选）　本市销售、在用的机动车、非道路移动机械及其发动机的大气污染物排放，应当符合国家和本省规定的机动车、非道路移动机械及其发动机相应排放标准，
标准规范核对
-/
def check_52e7d72d2274_15 : Rule := ⟨.technical, "本市销售、在用的机动车、非道路移动机械及其发动机的大气污染物排放，", "符合", "国家和本省规定的机动车、非道路移动机械及其发动机相应排放标准", []⟩
theorem rule_52e7d72d2274_15 (e : Evidence) :
    review check_52e7d72d2274_15 e = .unmet ↔ gap check_52e7d72d2274_15 e :=
  gap_iff check_52e7d72d2274_15 e
example : tests check_52e7d72d2274_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第十八条（节选）　在本市销售的机动车和非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂，应当符合国家标准和本省规定。
规定要求核对
-/
def check_52e7d72d2274_18 : Rule := ⟨.provisions, "在本市销售的机动车和非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂，", "符合", "国家标准和本省规定", []⟩
theorem rule_52e7d72d2274_18 (e : Evidence) :
    review check_52e7d72d2274_18 e = .unmet ↔ gap check_52e7d72d2274_18 e :=
  gap_iff check_52e7d72d2274_18 e
example : tests check_52e7d72d2274_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第三条（节选）　贾鲁河流域保护应当坚持统筹规划、绿色发展、系统治理、协同推进的原则。
并列原则核对
-/
def check_603d82e533de_3 : Rule := ⟨.principles, "贾鲁河流域保护", "坚持", "统筹规划", ["绿色发展", "系统治理", "协同推进"]⟩
theorem rule_603d82e533de_3 (e : Evidence) :
    review check_603d82e533de_3 e = .unmet ↔ gap check_603d82e533de_3 e :=
  gap_iff check_603d82e533de_3 e
example : tests check_603d82e533de_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第二十四条（节选）　贾鲁河流域水资源开发利用应当遵循保护优先、适度开发利用的原则，
并列原则核对
-/
def check_603d82e533de_24 : Rule := ⟨.principles, "贾鲁河流域水资源开发利用", "遵循", "保护优先", ["适度开发利用"]⟩
theorem rule_603d82e533de_24 (e : Evidence) :
    review check_603d82e533de_24 e = .unmet ↔ gap check_603d82e533de_24 e :=
  gap_iff check_603d82e533de_24 e
example : tests check_603d82e533de_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第三条（节选）　集中供热应当遵循政府主导、企业经营、统筹规划、保障安全、节能环保、规范服务的原则。
并列原则核对
-/
def check_c1de39ad20a4_3 : Rule := ⟨.principles, "集中供热", "遵循", "政府主导", ["企业经营", "统筹规划", "保障安全", "节能环保", "规范服务"]⟩
theorem rule_c1de39ad20a4_3 (e : Evidence) :
    review check_c1de39ad20a4_3 e = .unmet ↔ gap check_c1de39ad20a4_3 e :=
  gap_iff check_c1de39ad20a4_3 e
example : tests check_c1de39ad20a4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第四条（节选）　餐厨垃圾管理应当坚持减量化、资源化、无害化的原则，
并列原则核对
-/
def check_00fb21695229_4 : Rule := ⟨.principles, "餐厨垃圾管理", "坚持", "减量化", ["资源化", "无害化"]⟩
theorem rule_00fb21695229_4 (e : Evidence) :
    review check_00fb21695229_4 e = .unmet ↔ gap check_00fb21695229_4 e :=
  gap_iff check_00fb21695229_4 e
example : tests check_00fb21695229_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
